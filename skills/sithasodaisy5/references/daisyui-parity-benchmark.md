---
name: daisyui-parity-benchmark
description: Static component mapping benchmark between upstream daisyUI v5 components and SithasoDaisy5 SDUI5* modules, derived from crossref_report.json.
---

# daisyUI v5 Parity Benchmark (SithasoDaisy5)

> **Honest scope:** Derived statically from `skills/sd5-web-verify/scripts/crossref_report.json` and `skills/sd5-web-verify/scripts/crossref_daisyui.py`.
> Mapping coverage measures **documented `SDUI5*` class availability**, not runtime behavioral equivalence across every CSS modifier.

## Summary

- **Upstream daisyUI v5 components:** 68
- **Mapped `SDUI5*` components:** 63 / 68 (92.6%)
- **No direct `SDUI5*` equivalent:** 5 (`calendar`, `mockup-code`, `pagination`, `theme-controller`, `validator`)
- **Additional SithasoDaisy5 UI classes beyond daisyUI v5:** 87
- **Unregistered source notes (`_unused/`):** `SDUI5RibbonWeb`

## 1. daisyUI v5 -> SithasoDaisy5 Mapping

| daisyUI v5 Component | SithasoDaisy5 Class | Mapping Status | Component Reference |
|---|---|---|---|
| `accordion` | `SDUI5Accordion` | OK | [SDUI5Accordion.md](../components/SDUI5Accordion.md) |
| `alert` | `SDUI5Alert` | OK | [SDUI5Alert.md](../components/SDUI5Alert.md) |
| `aura` | `SDUI5Aura` | OK | [SDUI5Aura.md](../components/SDUI5Aura.md) |
| `avatar` | `SDUI5Avatar` | OK | [SDUI5Avatar.md](../components/SDUI5Avatar.md) |
| `badge` | `SDUI5Badge` | OK | [SDUI5Badge.md](../components/SDUI5Badge.md) |
| `breadcrumbs` | `SDUI5BreadCrumbs` | OK | [SDUI5BreadCrumbs.md](../components/SDUI5BreadCrumbs.md) |
| `button` | `SDUI5Button` | OK | [SDUI5Button.md](../components/SDUI5Button.md) |
| `card` | `SDUI5Card` | OK | [SDUI5Card.md](../components/SDUI5Card.md) |
| `carousel` | `SDUI5Carousel` | OK | [SDUI5Carousel.md](../components/SDUI5Carousel.md) |
| `chat` | `SDUI5ChatBubble` | OK | [SDUI5ChatBubble.md](../components/SDUI5ChatBubble.md) |
| `checkbox` | `SDUI5CheckBox` | OK | [SDUI5CheckBox.md](../components/SDUI5CheckBox.md) |
| `collapse` | `SDUI5Collapse` | OK | [SDUI5Collapse.md](../components/SDUI5Collapse.md) |
| `countdown` | `SDUI5CountDown` | OK | [SDUI5CountDown.md](../components/SDUI5CountDown.md) |
| `diff` | `SDUI5Diff` | OK | [SDUI5Diff.md](../components/SDUI5Diff.md) |
| `divider` | `SDUI5Divider` | OK | [SDUI5Divider.md](../components/SDUI5Divider.md) |
| `dock` | `SDUI5Dock` | OK | [SDUI5Dock.md](../components/SDUI5Dock.md) |
| `drawer` | `SDUI5Drawer` | OK | [SDUI5Drawer.md](../components/SDUI5Drawer.md) |
| `dropdown` | `SDUI5DropDown` | OK | [SDUI5DropDown.md](../components/SDUI5DropDown.md) |
| `fab` | `SDUI5Fab` | OK | [SDUI5Fab.md](../components/SDUI5Fab.md) |
| `fieldset` | `SDUI5FieldSet` | OK | [SDUI5FieldSet.md](../components/SDUI5FieldSet.md) |
| `file-input` | `SDUI5FileInput` | OK | [SDUI5FileInput.md](../components/SDUI5FileInput.md) |
| `filter` | `SDUI5Filter` | OK | [SDUI5Filter.md](../components/SDUI5Filter.md) |
| `footer` | `SDUI5Footer` | OK | [SDUI5Footer.md](../components/SDUI5Footer.md) |
| `hero` | `SDUI5Hero` | OK | [SDUI5Hero.md](../components/SDUI5Hero.md) |
| `hover-3d` | `SDUI5Hover3D` | OK | [SDUI5Hover3D.md](../components/SDUI5Hover3D.md) |
| `hover-gallery` | `SDUI5HoverGallery` | OK | [SDUI5HoverGallery.md](../components/SDUI5HoverGallery.md) |
| `indicator` | `SDUI5Indicator` | OK | [SDUI5Indicator.md](../components/SDUI5Indicator.md) |
| `input` | `SDUI5TextBox` | OK | [SDUI5TextBox.md](../components/SDUI5TextBox.md) |
| `join` | `SDUI5Join` | OK | [SDUI5Join.md](../components/SDUI5Join.md) |
| `kbd` | `SDUI5Kbd` | OK | [SDUI5Kbd.md](../components/SDUI5Kbd.md) |
| `label` | `SDUI5Label` | OK | [SDUI5Label.md](../components/SDUI5Label.md) |
| `link` | `SDUI5Link` | OK | [SDUI5Link.md](../components/SDUI5Link.md) |
| `list` | `SDUI5List` | OK | [SDUI5List.md](../components/SDUI5List.md) |
| `loading` | `SDUI5Loading` | OK | [SDUI5Loading.md](../components/SDUI5Loading.md) |
| `mask` | `SDUI5Avatar` | OK | [SDUI5Avatar.md](../components/SDUI5Avatar.md) |
| `megamenu` | `SDUI5MegaMenu` | OK | [SDUI5MegaMenu.md](../components/SDUI5MegaMenu.md) |
| `menu` | `SDUI5Menu` | OK | [SDUI5Menu.md](../components/SDUI5Menu.md) |
| `mockup-browser` | `SDUI5Browser` | OK | [SDUI5Browser.md](../components/SDUI5Browser.md) |
| `mockup-phone` | `SDUI5Phone` | OK | [SDUI5Phone.md](../components/SDUI5Phone.md) |
| `mockup-window` | `SDUI5Window` | OK | [SDUI5Window.md](../components/SDUI5Window.md) |
| `modal` | `SDUI5Modal` | OK | [SDUI5Modal.md](../components/SDUI5Modal.md) |
| `navbar` | `SDUI5NavBar` | OK | [SDUI5NavBar.md](../components/SDUI5NavBar.md) |
| `otp` | `SDUI5OTP` | OK | [SDUI5OTP.md](../components/SDUI5OTP.md) |
| `progress` | `SDUI5Progress` | OK | [SDUI5Progress.md](../components/SDUI5Progress.md) |
| `radial-progress` | `SDUI5RadialProgress` | OK | [SDUI5RadialProgress.md](../components/SDUI5RadialProgress.md) |
| `radio` | `SDUI5Radio` | OK | [SDUI5Radio.md](../components/SDUI5Radio.md) |
| `range` | `SDUI5Range` | OK | [SDUI5Range.md](../components/SDUI5Range.md) |
| `rating` | `SDUI5Rating` | OK | [SDUI5Rating.md](../components/SDUI5Rating.md) |
| `select` | `SDUI5Select` | OK | [SDUI5Select.md](../components/SDUI5Select.md) |
| `skeleton` | `SDUI5Skeleton` | OK | [SDUI5Skeleton.md](../components/SDUI5Skeleton.md) |
| `stack` | `SDUI5Stack` | OK | [SDUI5Stack.md](../components/SDUI5Stack.md) |
| `stat` | `SDUI5Stat` | OK | [SDUI5Stat.md](../components/SDUI5Stat.md) |
| `status` | `SDUI5Status` | OK | [SDUI5Status.md](../components/SDUI5Status.md) |
| `steps` | `SDUI5Steps` | OK | [SDUI5Steps.md](../components/SDUI5Steps.md) |
| `swap` | `SDUI5Swap` | OK | [SDUI5Swap.md](../components/SDUI5Swap.md) |
| `tab` | `SDUI5Tabs` | OK | [SDUI5Tabs.md](../components/SDUI5Tabs.md) |
| `table` | `SDUI5Table` | OK | [SDUI5Table.md](../components/SDUI5Table.md) |
| `text-rotate` | `SDUI5TextRotate` | OK | [SDUI5TextRotate.md](../components/SDUI5TextRotate.md) |
| `textarea` | `SDUI5TextArea` | OK | [SDUI5TextArea.md](../components/SDUI5TextArea.md) |
| `timeline` | `SDUI5Timeline` | OK | [SDUI5Timeline.md](../components/SDUI5Timeline.md) |
| `toast` | `SDUI5Toast` | OK | [SDUI5Toast.md](../components/SDUI5Toast.md) |
| `toggle` | `SDUI5Toggle` | OK | [SDUI5Toggle.md](../components/SDUI5Toggle.md) |
| `tooltip` | `SDUI5ToolTip` | OK | [SDUI5ToolTip.md](../components/SDUI5ToolTip.md) |
| `calendar` | — | No direct `SDUI5*` equivalent | See [daisyui-compatibility.md](daisyui-compatibility.md) |
| `mockup-code` | — | No direct `SDUI5*` equivalent | See [daisyui-compatibility.md](daisyui-compatibility.md) |
| `pagination` | — | No direct `SDUI5*` equivalent | See [daisyui-compatibility.md](daisyui-compatibility.md) |
| `theme-controller` | — | No direct `SDUI5*` equivalent | See [daisyui-compatibility.md](daisyui-compatibility.md) |
| `validator` | — | No direct `SDUI5*` equivalent | See [daisyui-compatibility.md](daisyui-compatibility.md) |

## 2. SithasoDaisy5 Extensions Beyond daisyUI v5

The remaining **87** `SDUI5*` UI modules provide charts, data grids, editors, calendars, maps, wizards, and BANano/JS wrappers outside the core 68 daisyUI v5 components:

`SDUI5AOS`, `SDUI5AdvancedCheckGroup`, `SDUI5App`, `SDUI5AvatarGroup`, `SDUI5BankCard`, `SDUI5BarCode`, `SDUI5BarcodeReader`, `SDUI5BasicLabel`, `SDUI5BottomDrawer`, `SDUI5BottomNavigation`, `SDUI5Browser`, `SDUI5CarouselItem`, `SDUI5ChatBubble`, `SDUI5ChatItem`, `SDUI5CheckBoxGroup`, `SDUI5Client`, `SDUI5Code`, `SDUI5Column`, `SDUI5Component`, `SDUI5Container`, `SDUI5ContextMenu`, `SDUI5Conversation`, `SDUI5DatePickerTimeLine`, `SDUI5Device`, `SDUI5DrawerUser`, `SDUI5DropZone`, `SDUI5EasyMDE`, `SDUI5EmojiMart`, `SDUI5EnjoyHint`, `SDUI5EvoCalendar`, `SDUI5ExcelReport`, `SDUI5FAIconPicker`, `SDUI5FooterTitle`, `SDUI5Form`, `SDUI5FrappeGantt`, `SDUI5FullCalendar`, `SDUI5GenderChart`, `SDUI5GoogleAdSense`, `SDUI5GroupSelect`, `SDUI5Image`, `SDUI5InfoCard`, `SDUI5JsonEditor`, `SDUI5JsonTree`, `SDUI5KanBan`, `SDUI5Leaflet`, `SDUI5ListItem`, `SDUI5LottiePlayer`, `SDUI5MDToast`, `SDUI5MenuItem`, `SDUI5MultiSelect`, `SDUI5NoUISlider`, `SDUI5OfficeRibbon`, `SDUI5PDFViewer`, `SDUI5Page`, `SDUI5Panel`, `SDUI5Phone`, `SDUI5Pivot`, `SDUI5Preferences`, `SDUI5QRCode`, `SDUI5QuillEditor`, `SDUI5RadioGroup`, `SDUI5Row`, `SDUI5Segment`, `SDUI5SignaturePad`, `SDUI5Slider`, `SDUI5SliderItem`, `SDUI5SpeedDial`, `SDUI5StatItem`, `SDUI5StepsItem`, `SDUI5Svg`, `SDUI5Swal`, `SDUI5Swiper`, `SDUI5SwiperSlide`, `SDUI5Tabs`, `SDUI5TabsItem`, `SDUI5Text`, `SDUI5TextBox`, `SDUI5TimelineItem`, `SDUI5ToastChart`, `SDUI5TreeSpider`, `SDUI5TreeView`, `SDUI5TrendChart`, `SDUI5VideoPlayer`, `SDUI5WebChart`, `SDUI5WhatsApp`, `SDUI5Window`, `SDUI5Wizard`
