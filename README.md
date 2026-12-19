<p align="center">
  <a href="https://github.com/SurfacePHP/surface"><img src="docs/banner.svg" alt="SurfacePHP Shortcuts" width="100%"></a>
</p>

<p align="center"><strong>Put frequent actions on the Android launcher.</strong></p>

<p align="center">
  <a href="https://packagist.org/packages/surfacephp/shortcuts"><img alt="Packagist downloads" src="https://img.shields.io/packagist/dt/surfacephp/shortcuts?style=flat-square&amp;logo=packagist"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#usage">Usage</a> ·
  <a href="src/Shortcuts.php">PHP API</a> ·
  <a href="https://github.com/SurfacePHP/surface/blob/main/docs/plugins.md">Plugin guide</a> ·
  <a href="LICENSE">MIT</a> ·
  <a href="#sponsors">Sponsors</a>
</p>

## Installation

```sh
composer require surfacephp/shortcuts
```

Rebuild your Android app (API 33+).

On iOS the development backend provides up to four dynamic Home Screen
quick actions. `take()` consumes the launch or resume action. `pin()` returns false.

## Usage

Add a shortcut, then use `take()` on startup or resume to read the selected ID:

```php
use Surface\Shortcuts\Shortcuts;

$shortcut = Shortcuts::set('compose', 'New message');
```

<details>
<summary>API notes and limitations</summary>

Dynamic launcher shortcuts. set adds or updates one shortcut. take returns the launch ID once or null; treat it as untrusted input. Check on startup and resume. Launcher limits and rate limits apply.

- `Shortcuts::set(string $id, string $label)`
- `Shortcuts::pin(string $id, string $label)` requests a home screen icon from a user action. `true` means the launcher accepted the request, not that the user approved it. To remove a pinned icon use the launcher; `remove` and `ids` apply to dynamic shortcuts only.
- `Shortcuts::remove(string $id)`
- `Shortcuts::ids()`
- `Shortcuts::take()`

</details>

## Sponsors

**Fully funded by [Layeron](https://layeron.dev).** · [Open Collective](https://opencollective.com/surfacephp) · [Become a sponsor](https://github.com/SurfacePHP/surface#sponsors)


## Desktop support

Packaged desktop apps: set creates an XDG launcher, Start Menu link or macOS .command under ~/Applications. Requires SDK feat/platform-bridges and unique SURFACE_APP_ID. IDs use up to 64 ASCII letters, digits, _ or -. take reads the process launch once. No taskbar pinning; pin returns false. Treat shortcut IDs as untrusted.
