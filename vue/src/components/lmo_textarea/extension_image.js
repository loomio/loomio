import Image from '@tiptap/extension-image'
import { Plugin, PluginKey } from '@tiptap/pm/state'
import {Decoration, DecorationSet} from '@tiptap/pm/view'
import {
  Node,
  nodeInputRule,
  mergeAttributes,
} from '@tiptap/core'

let count = 0;
import FileUploader from '@/shared/services/file_uploader'
import { clipboardUploadFiles } from '@/shared/helpers/clipboard_upload_files.mjs'

export const inputRegex = /!\[(.+|:?)]\((\S+)(?:(?:\s+)["'](\S+)["'])?\)/

const uploadPlaceholderPlugin = new Plugin({
   state: {
    key: new PluginKey('uploadPlaceholder'),
    init() { return DecorationSet.empty },
    apply(tr, set)  {
      // Adjust decoration positions to changes made by the transaction
      set = set.map(tr.mapping, tr.doc)
      // See if the transaction adds or removes any placeholders
      let action = tr.getMeta('uploadPlaceholder')
      if (action && action.add) {
        let widget = document.createElement("progress")
        widget.setAttribute("id", action.add.id)
        widget.setAttribute("max", 100)
        widget.setAttribute("value", 0)
        let deco = Decoration.widget(action.add.pos, widget, {id: action.add.id})
        set = set.add(tr.doc, [deco])
      } else if (action && action.remove) {
        set = set.remove(set.find(null, null, spec => spec.id == action.remove.id))
      }
      return set
    }
  },
  props: {
    decorations(state) { return this.getState(state) }
  }
})


function finduploadPlaceholder(state, id) {
  let decos = uploadPlaceholderPlugin.getState(state)
  let found = decos.find(null, null, spec => spec.id == id)
  return found.length ? found[0].from : null
}

function handleUploads({files, view, attachFile, attachImageFile, coordinates}) {
  Array.from(files || []).forEach(file => {
    if ((/image|video/i).test(file.type)) {
      insertImage(file, view, coordinates, attachImageFile)
    } else {
      attachFile({file})
    }
  })
}

export function insertImage(file, view, coordinates, attachImageFile) {
  const { schema } = view.state

  const id = "image"+(count++)
  // Replace the selection with a placeholder
  let tr = view.state.tr
  if (!tr.selection.empty) {
    tr.deleteSelection()
    tr.setMeta('uploadPlaceholder', {add: {id, pos: tr.selection.from}})
  } else if (coordinates) {
    tr.setMeta('uploadPlaceholder', {add: {id, pos: coordinates.pos}})
  } else {
    tr.setMeta('uploadPlaceholder', {add: {id, pos: tr.selection.from}})
  }
  view.dispatch(tr)

  attachImageFile({
    file: file,
    onProgress: (e) => {
      const progress = document.getElementById(id)
      if (!progress || !e?.total) return
      progress.setAttribute("value", parseInt(e.loaded / e.total * 100))
    },
    onComplete: (blob) => {
      if (view.isDestroyed) return

      if ((/image/i).test(file.type)) {
        var img = document.createElement('img');
        img.src = blob.preview_url
        img.onload = function() {
          if (view.isDestroyed) return
          let pos = finduploadPlaceholder(view.state, id)
          // If the content around the placeholder has been deleted, drop
          // the image
          if (pos == null) return
          // Otherwise, insert it at the placeholder's position, and remove
          // the placeholder
          view.dispatch(view.state.tr
           .replaceWith(pos, pos, schema.nodes.image.create({src: blob.preview_url, height: img.naturalHeight, width:img.naturalWidth}))
           .setMeta('uploadPlaceholder', {remove: {id}}))
        }
      }

      if ((/video/i).test(file.type)) {
        let pos = finduploadPlaceholder(view.state, id)
        if (pos == null) return
        view.dispatch(view.state.tr
         .replaceWith(pos, pos, schema.nodes.video.create({src: blob.download_url, poster: blob.preview_url, height: 640, width: 320}))
         .setMeta('uploadPlaceholder', {remove: {id}}))
      }

      if ((/audio/i).test(file.type)) {
        let pos = finduploadPlaceholder(view.state, id)
        if (pos == null) return
        view.dispatch(view.state.tr
         .replaceWith(pos, pos, schema.nodes.audio.create({src: blob.download_url}))
         .setMeta('uploadPlaceholder', {remove: {id}}))
      }
    },
    onFailure: () => {
      // On failure, just clean up the placeholder
      if (view.isDestroyed) return
      view.dispatch(view.state.tr.setMeta('uploadPlaceholder', {remove: {id}}))
    }
  })
}

export const Video = Node.create({
  name: 'video',
  group: 'block',
  selectable: true,
  draggable: true,
  atom: true,
  parseHTML() {
    return [
      {
        tag: 'video',
      },
    ]
  },
  renderHTML({ HTMLAttributes }) {
      return ['video', mergeAttributes(HTMLAttributes)];
  },

  addAttributes() {
    return {
      "src": {
        default: null
      },
      "controls": {
        default: true
      },
      "poster": {
        default: null
      }
    }
  },
});

export const Audio = Node.create({
  name: 'audio',
  group: 'block',
  selectable: true,
  draggable: true,
  atom: true,
  parseHTML() {
    return [
      {
        tag: 'audio',
      },
    ]
  },
  
  renderHTML({ HTMLAttributes }) {
      return ['audio', mergeAttributes(HTMLAttributes)];
  },

  addAttributes() {
    return {
      "src": {
        default: null
      },
      "controls": {
        default: true
      }
    }
  },
});

export const CustomImage = Image.extend({
  addAttributes() {
    return {
      src: {
        default: null,
      },
      alt: {
        default: null,
      },
      title: {
        default: null,
      },
      width: {
        default: null,
      },
      height: {
        default: null,
      },
    }
  },
  addInputRules() {
    return [
      nodeInputRule({
        find: inputRegex,
        type: this.type,
        getAttributes: match => {
          const [, alt, src, title, width, height] = match
          return { src, alt, title, width, height }
        }
      }),
    ]
  },
  addProseMirrorPlugins() {
    const canAttachFiles = this.options.canAttachFiles || (() => true)
    const attachFile = this.options.attachFile
    const attachImageFile = this.options.attachImageFile
    return [
      uploadPlaceholderPlugin,
      new Plugin({
        props: {
          handleDOMEvents: {
            paste(view, event) {
              const files = clipboardUploadFiles(event.clipboardData)

              if (files.length === 0) {
                return
              }

              event.preventDefault()
              if (!canAttachFiles()) { return true }
              const coordinates = null;
              handleUploads({files, view, attachFile, attachImageFile, coordinates})
            },
            drop(view, event) {
              // first -> upload the file and callback with progress and when it's done
              // display an uploading image, and when the upload is complete, replace the src with the url.
              const hasFiles = event.dataTransfer
              && event.dataTransfer.files
              && event.dataTransfer.files.length

              if (!hasFiles) {
                return
              }
              event.preventDefault()

              if (!canAttachFiles()) { return true }
              const coordinates = view.posAtCoords({ left: event.clientX, top: event.clientY })

              handleUploads({files: event.dataTransfer.files, view, attachFile, attachImageFile, coordinates})
            },
          },
        },
      }),
    ]
  },
})
