const isValidBase64Url = (value) => (
  typeof value === 'string' &&
  value.length > 0 &&
  value.length % 4 !== 1 &&
  /^[A-Za-z0-9_-]+$/.test(value)
);

export const syncAcceptedPasskeys = async (
  { rpId, userId, credentials = [] } = {},
  credentialClass = globalThis.PublicKeyCredential
) => {
  if (!credentialClass?.signalAllAcceptedCredentials) return;
  if (!rpId || !userId) return;

  const allAcceptedCredentialIds = credentials.map(credential => credential.external_id);
  if (!isValidBase64Url(userId) || !allAcceptedCredentialIds.every(isValidBase64Url)) {
    console.warn('Passkey Signal API sync skipped: invalid Base64URL user or credential ID.');
    return;
  }

  try {
    await credentialClass.signalAllAcceptedCredentials({
      rpId,
      userId,
      allAcceptedCredentialIds
    });
  } catch (error) {
    console.warn('Passkey Signal API sync warning:', error);
  }
};
