const listeners = new Map();

function on(name, callback, context) {
  let entries = listeners.get(name);
  if (!entries) {
    entries = [];
    listeners.set(name, entries);
  }
  entries.push({ fn: callback, ctx: context });
}

function once(name, callback, context) {
  function wrapper(...args) {
    off(name, wrapper);
    callback.apply(context, args);
  }
  wrapper._ = callback;
  on(name, wrapper, context);
}

function off(name, callback) {
  if (!callback) {
    listeners.delete(name);
    return;
  }
  const entries = listeners.get(name);
  if (!entries) return;

  const remaining = entries.filter(entry => entry.fn !== callback && entry.fn._ !== callback);
  if (remaining.length > 0) {
    listeners.set(name, remaining);
  } else {
    listeners.delete(name);
  }
}

function emit(name, ...args) {
  const entries = listeners.get(name);
  if (!entries) return;

  for (const entry of entries.slice()) {
    entry.fn.apply(entry.ctx, args);
  }
}

export default {
  $on: on,
  $once: once,
  $off: off,
  $emit: emit
};
