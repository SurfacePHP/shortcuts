# surfacephp/shortcuts

Dynamic launcher shortcuts. set adds or updates one shortcut. take returns the launch ID once or null; treat it as untrusted input. Check on startup and resume. Launcher limits and rate limits apply.

Android 13+ · MIT. Install from a private Composer repository and rebuild the app.
Each call returns a `Surface\NativeRequest`; handle errors and cancellation.

```php
use Surface\Shortcuts\Shortcuts;
```

- `Shortcuts::set(string $id, string $label)`
- `Shortcuts::pin(string $id, string $label)` requests a home screen icon from a user action. `true` means the launcher accepted the request, not that the user approved it. To remove a pinned icon use the launcher; `remove` and `ids` apply to dynamic shortcuts only.
- `Shortcuts::remove(string $id)`
- `Shortcuts::ids()`
- `Shortcuts::take()`
