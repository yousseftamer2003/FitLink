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

The keystore itself is committed, because the repository is private and every build
has to use the same identity. Its passwords are not: create `android/key.properties`
next to the keystore:

```properties
storePassword=<from the vault>
keyPassword=<from the vault>
keyAlias=fitlink
```

The passwords are in the password manager under "FitLink Android signing key". Without
that file the Gradle build stops with a message saying it is missing, rather than
silently signing with a machine-specific key.

## Publishing to Google Play

This is a development key, not a Play upload key. If FitLink goes on Google Play, create
a separate upload keystore, enable Play App Signing, and register the Play signing
certificate's SHA-1 in the Google Cloud project as well. Replacing this keystore means
registering the new SHA-1 in the console, and every device with the old build has to
uninstall and reinstall.
