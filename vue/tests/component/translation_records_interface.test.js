import { describe, expect, it, vi, afterEach } from 'vitest';
import Records from '@/shared/services/records';
import Flash from '@/shared/services/flash';

describe('TranslationRecordsInterface.addTo', () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it('flashes the server error and resolves cleanly on HTTP 429', async () => {
    const error = Object.assign(new Error('HTTP 429: Translation limit reached'), {
      status: 429,
      error: 'Translation limit reached',
      restfulClientError: true
    });
    vi.spyOn(Records.translations, 'findOrFetchByModel').mockRejectedValue(error);
    const serverError = vi.spyOn(Flash, 'serverError').mockImplementation(() => {});
    const model = { id: 42, translationId: null };

    const result = await Records.translations.addTo(model, 'nl_NL');

    expect(result).toBeNull();
    expect(model.translationId).toBeNull();
    expect(serverError).toHaveBeenCalledWith(error);
  });

  it('flashes the server error and resolves cleanly on HTTP 503', async () => {
    const error = Object.assign(new Error('HTTP 503: translation unavailable'), {
      status: 503,
      error: 'translation unavailable',
      restfulClientError: true
    });
    vi.spyOn(Records.translations, 'findOrFetchByModel').mockRejectedValue(error);
    const serverError = vi.spyOn(Flash, 'serverError').mockImplementation(() => {});
    const model = { id: 43, translationId: null };

    const result = await Records.translations.addTo(model, 'fr');

    expect(result).toBeNull();
    expect(model.translationId).toBeNull();
    expect(serverError).toHaveBeenCalledWith(error);
  });

  it('rethrows unexpected errors', async () => {
    const error = Object.assign(new Error('HTTP 500: Internal Server Error'), {
      status: 500,
      restfulClientError: true
    });
    vi.spyOn(Records.translations, 'findOrFetchByModel').mockRejectedValue(error);
    const serverError = vi.spyOn(Flash, 'serverError').mockImplementation(() => {});
    const model = { id: 44, translationId: null };

    await expect(Records.translations.addTo(model, 'fr')).rejects.toThrow('HTTP 500');
    expect(serverError).not.toHaveBeenCalled();
  });
});
