# ReyDecrypt (separate branch)

Native SwiftUI companion shell for validating App Store links. This is deliberately separate from ReyLab.

## Build

GitHub Actions builds an **unsigned** iOS IPA on a macOS runner. Open the Actions run and download the `ReyDecrypt-unsigned-IPA` artifact.

## Scope and limitations

- Accepts and validates standard App Store app URLs and displays the numeric App Store ID.
- Does not download App Store binaries, authenticate to an Apple ID, bypass FairPlay, or decrypt paid apps.
- An App Store URL is not itself an IPA. Paid apps must be acquired under an Apple ID that owns the app.
- The unsigned artifact is a build output, not install-ready. It must be signed with a valid provisioning profile/certificate for installation.

For authorized on-device FairPlay research, see [FairPlayed](https://github.com/morzelowski/FairPlayed). Follow that project's prerequisites and use only apps for which you hold a license.
