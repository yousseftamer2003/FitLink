# Android signing

FitLink signs every build, debug and release, with `android/app/fitlink-signing.jks`,
using the alias `fitlink`.

Why: Google Sign-In on Android only works when the app's signing certificate SHA-1 is
registered for the Android OAuth client of the Google Cloud project (`fitlink-softora`).
Android's default debug keystore is generated per machine, so without a fixed keystore
every new build machine would produce an APK Google refuses to sign in with, and an
update could not be installed over an older build.

Registered certificate:

- SHA-1: `73:C0:04:91:D9:51:E8:9E:C5:B0:BE:26:33:1A:4C:1F:B1:BC:C8:40`
- SHA-256: `55:E6:A5:25:01:40:5C:8D:17:7B:1F:EE:26:D6:F9:EF:BA:22:43:52:D2:42:91:42:66:BD:32:1D:47:77:31:A5`
- Package: `com.softora.fitlink`

## Building

Both the keystore and `android/key.properties` are committed. The repository is private
and every build machine has to sign with the same certificate, so the build works for
anyone with repo access and nothing depends on a password manager.

```properties
storePassword=<in key.properties>
keyPassword=<in key.properties>
keyAlias=fitlink
```

If this repository is ever made public or shared outside the team, rotate the key
immediately: generate a new keystore, update `key.properties`, and register the new
SHA-1 in the Google Cloud project.

## Publishing to Google Play

This is a development key, not a Play upload key. If FitLink goes on Google Play, create
a separate upload keystore, enable Play App Signing, and register the Play signing
certificate's SHA-1 in the Google Cloud project as well. Replacing this keystore means
registering the new SHA-1 in the console, and every device with the old build has to
uninstall and reinstall.
