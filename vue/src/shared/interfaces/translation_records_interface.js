import BaseRecordsInterface from '@/shared/record_store/base_records_interface';
import TranslationModel     from '@/shared/models/translation_model';
import Flash                from '@/shared/services/flash';
import { snakeCase, camelCase, upperFirst } from 'lodash-es';

export default class TranslationRecordsInterface extends BaseRecordsInterface {
  constructor(recordStore) {
    super(recordStore);
    this.model = TranslationModel;
    this.baseConstructor(recordStore);
  }

  addTo(model, locale) {
    return this.findOrFetchByModel(model, locale).then((translation) => {
      if (translation) model.translationId = translation.id;
      return translation;
    }).catch((error) => {
      if (error && (error.status === 429 || error.status === 503)) {
        Flash.serverError(error);
        return null;
      }
      throw error;
    });
  }

  findOrFetchByModel(model, locale) {
    const record = this.findByModel(model, locale);
    if (record) {
      return Promise.resolve(record);
    } else {
      // The server stores the translation under its translation-service
      // language, such as pt for pt_BR, so use the record it returns.
      return this.fetchByModel(model, locale).then((data) => {
        return this.find(data.translations[0].id);
      });
    }
  }

  findByModel(model, locale) {
    return this.find({
      translatableType: upperFirst(camelCase(model.constructor.singular)),
      translatableId: model.id,
      language: locale
    })[0];
  }

  fetchByModel(model, locale) {
    return this.fetch({
      path: 'inline',
      params: {
        model: snakeCase(model.constructor.singular),
        id: model.id,
        to: locale
      }
    });
  }
};
