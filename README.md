
My personal theme(s) for [oh-my-posh](https://ohmyposh.dev/).

## Installation

These scripts select a theme and configure [oh-my-posh](https://ohmyposh.dev/) in your shell profile. Re-running an install script is safe: if an oh-my-posh init line is already present in the profile, it is left unchanged.

### Linux / macOS / WSL (bash)

Install:

```bash
./install.sh
```

Uninstall:

```bash
./uninstall.sh
```

This updates `~/.bashrc`.

### Windows (PowerShell 7+)

Requires [PowerShell 7](https://github.com/PowerShell/PowerShell) (`pwsh`) and [oh-my-posh](https://ohmyposh.dev/) on your `PATH`.

Install:

```powershell
pwsh -ExecutionPolicy Bypass -File .\install.ps1
```

Uninstall:

```powershell
pwsh -ExecutionPolicy Bypass -File .\uninstall.ps1
```

This updates the PowerShell 7 current-user profile (`$PROFILE.CurrentUserCurrentHost`, typically `%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`). Restart PowerShell (or run `. $PROFILE`) to apply changes.

#### Note on PowerShell script execution

If running `.ps1` files is blocked on your system, use the commands above (`-ExecutionPolicy Bypass` applies only to that single PowerShell process and does not change system settings). If you prefer to allow locally created scripts to run normally, you can set a user-level policy once:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

You can review the current policy with `Get-ExecutionPolicy -List`.

## Themes

There are 2 variants in 3 colors:

| leftonly variant   | description                                                                       |
| ------------------ | --------------------------------------------------------------------------------- |
| `blue-leftonly`    | **blue** with powerlines only on the **left** side of the terminal                |
| `red-leftonly`     | **red** with powerlines only on the **left** side of the terminal                 |
| `green-leftonly`   | **green** with powerlines only on the **left** side of the terminal               |

| leftright variant  | description                                                                       |
| ------------------ | --------------------------------------------------------------------------------- |
| `blue-leftright`   | **blue** with powerlines on on the **left** and **right** side of the terminal    |
| `red-leftright`    | **red** with powerlines only on the **left** and **right** side of the terminal   |
| `green-leftright`  | **green** with powerlines only on the **left** and **right** side of the terminal |
