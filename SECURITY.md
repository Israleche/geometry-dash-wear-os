# Security Policy

## Supported Versions

This repository is a tutorial plus helper scripts. Only the latest released
version receives security updates. Older versions are supported on a
best-effort basis.

| Version | Supported          |
| ------- | ------------------ |
| latest  | :white_check_mark: |
| older   | :x:                |

## Reporting a Vulnerability

If you discover a security vulnerability in this repository (for example, a
script executing untrusted commands, downloading from an unverified source,
or failing to respect its documented behavior), please **do not open a
public issue**.

Instead, report it privately:

- **GitHub Security Advisories:** use the
  [Report a vulnerability](https://github.com/Israleche/geometry-dash-wear-os/security/advisories/new)
  tab on the repository's Security page.
- **Email:** israleche@users.noreply.github.com

You can expect an acknowledgement within **72 hours**. Once the issue is
confirmed, we will work on a fix and coordinate a disclosure timeline with
you. Credit will be given in the fix unless you prefer to remain anonymous.

## Scope Notes

This repository does **not** distribute the Geometry Dash APK. It documents
a procedure for installing software you already own. The scripts invoke
third-party tools (apktool, uber-apk-signer, adb). Vulnerabilities in those
upstream projects should be reported to their respective maintainers; this
policy covers this repository's own code and documentation only.

## Security Best Practices for Users

- Only download the Geometry Dash APK from sources you trust, and verify its
  integrity (ZIP check + antivirus) before installing.
- Review the scripts before running them. They are short and documented.
- The patched APK is signed with a debug key. Do not install it on a device
  you use for sensitive data unless you understand the implications.