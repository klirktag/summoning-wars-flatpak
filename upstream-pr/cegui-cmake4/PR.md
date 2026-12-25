# Upstream PR: CEGUI v0-8 CMake 4 compatibility

## Suggested PR title

`CMake: Fix configuration with CMake 4`

## Base branch

`cegui/cegui` `v0-8` (backport of the CMake 4 compatibility already present on `master`)

## Branch / commit

- Branch: `cmake4-compat`
- Commit: `7c7eaca` (`CMake: Fix configuration with CMake 4`)
- Patch file: `0001-cmake-Fix-configuration-with-CMake-4.patch`

## PR body

CMake 4 removed support for setting policies `CMP0017` and `CMP0045` to `OLD`,
so configuring CEGUI 0.8.7 currently fails with errors such as:

```
CMake Error at CMakeLists.txt:6 (cmake_policy):
  Policy CMP0017 may not be set to OLD behavior because this version of CMake
  no longer supports it.
```

This backports the CMake 4 compatibility already present on `master` to the
`v0-8` branch:

- Bump `cmake_minimum_required` from 3.1 to 3.5 and remove the obsolete
  `CMP0017` / `CMP0045` `OLD` policy overrides.
- Replace `get_target_property()` checks for potentially non-existent targets
  with `if (TARGET ...)` checks in `cmake/CEGUIMacros.cmake`. This avoids the
  `CMP0045 NEW` error when building the default shared-only configuration
  (`CEGUI_BUILD_STATIC_CONFIGURATION=OFF`).

Tested by configuring and building the default shared-only configuration with
CMake 4.4 / GCC 16 on the freedesktop SDK 26.08.

## Submitting

```sh
cd cegui
# Create your fork on GitHub first, then:
git remote add fork git@github.com:<your-user>/cegui.git
git push fork cmake4-compat
```

Then open a PR from `<your-user>:cmake4-compat` into `cegui/cegui:v0-8` using
the title/body above.
