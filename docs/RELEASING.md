# Releasing to Google Play

Merging a new version in `pubspec.yaml` to `main` runs the checks, builds a
signed app bundle, uploads it to the **internal** track and tags the commit as
`v<version>`. Nothing is uploaded when that tag exists or a secret is missing.

```yaml
version: 0.1.0+4 # name shown to users + version code
```

The number after `+` has to be higher than any version code Play has seen.

To send a version straight to another track, run **Deploy to Google Play** by
hand from the Actions tab. To move a tested build onwards, promote it in Play
Console instead: a version is only uploaded once.

## Secrets

Add these under *Settings > Secrets and variables > Actions*.

| Secret | Value |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | The upload keystore: `base64 -i split-receipt-keystore.jks \| pbcopy` |
| `ANDROID_KEYSTORE_PASSWORD` | Password of the keystore |
| `ANDROID_KEY_ALIAS` | Alias of the key, from `keytool -list -keystore split-receipt-keystore.jks` |
| `ANDROID_KEY_PASSWORD` | Password of the key; the same as the keystore password for PKCS12 |
| `PLAY_SERVICE_ACCOUNT_JSON` | Contents of the JSON key described below |

### Play service account

1. In [Google Cloud Console](https://console.cloud.google.com/), create or
   pick a project and enable the **Google Play Android Developer API**.
2. Under *IAM & Admin > Service Accounts*, create a service account. It needs
   no Google Cloud roles.
3. Open it, choose *Keys > Add key > Create new key > JSON*, and store the
   contents of the downloaded file as `PLAY_SERVICE_ACCOUNT_JSON`.
4. In [Play Console](https://play.google.com/console/), go to *Users and
   permissions > Invite new users*, enter the email address of the service
   account, and give it access to this app with permission to **release apps to
   testing tracks**. Add **release to production** if you want to use that
   track from the workflow.

### First release

Play does not accept the first upload of an app through its API. If the app has
no release yet, upload one bundle by hand in Play Console.

Until the app has been published, Play also refuses finished releases with
"Only releases with status draft may be created on draft app". Set the Actions
*variable* `PLAY_RELEASE_STATUS` to `draft` until then.

## Building a release on your machine

Copy `android/key.properties.example` to `android/key.properties`, fill it in
and run `flutter build appbundle --release`. Git ignores that file; never
commit it.
