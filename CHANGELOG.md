## 1.2.0

- Fixed a rich-text toolbar range error when a selection starts at the first character.
- Updated `flutter_lucide` to ^1.94.0. Migrated the size picker and rich-text toolbar and preserved the six legacy icon names in saved panel configurations.
- Updated `textf` to ^3.0.0 (CommonMark inline parsing), `color_picker_plus` and `json_view_plus` to ^1.0.1, and `shared_preferences` to ^2.5.6.
- The package and example now require Dart 3.13 and Flutter 3.47 or later for `textf` 3.

## 1.1.1

- Updated `flutter_lucide` minimum to 1.48.0 and migrated the example's removed `building_2` icon to `building_complex`.
- Updated the example to `cupertino_icons` 2.0.0.
- Raised minimum supported SDKs to Dart 3.12 and Flutter 3.44 for the updated dependencies (package and example).

## 1.1.0

- Added properties-only panel usage: schemas can now initialize an internal controller from `defaultValue` entries without passing `values`.
- Added `emptyWidget` and made explicit `properties: []` render an empty state instead of falling back to inferred controls.
- Added typed map value schemas via the `value` field for `Map<String, T>` controls, including icon-picker map values and map entry defaults.
- Improved widget-list editing with the shared reorderable list shell, add/remove/reorder support, maximum-item bounds, and correct nested slot updates.
- Expanded the example app with storyboard state architecture, live feature block tiles, reach/conversion cards, scoped property demos, and architecture documentation.
- Added a full API reference and refreshed README guidance for controller-based, properties-only, and map-based usage.
- Normalized public documentation comments across SoftSaaS UI components.

### Changed

- `controller` and `values` are now mutually exclusive; use `controller` for externally managed state or `values` for an internally owned controller.

## 1.0.0

- Initial release.
