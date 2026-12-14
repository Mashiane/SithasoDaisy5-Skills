---
name: component-index
description: SithasoDaisy5 component index for 143 documented UI classes and 20 support modules, with a prop-to-component topic index. On-demand reference for discovery and comparison.
---

# Component Index

Index of available component references for discovery and comparison. Per-component API files remain on demand.

**Coverage note (2026-12-14):** the live framework registry and this index contain all 143 UI classes and 20 support modules. The four recently added component pages are documented from the configured framework source snapshot; its checkout has no Git metadata. The older 139-component accessor aggregate remains tied to the 2026-11 extraction snapshot because the full extraction JSON is unavailable.

Use the per-component **Designer Properties** table for both the designer key
and its actual setter/getter method names. `Not declared` means that component does not
declare a named accessor for that side; it does not imply that the designer
value is ignored at creation time. See [the accessor audit](designer-property-accessors.md)
for the 3,636 properties in its 2026-11 extraction snapshot, missing accessors, and keys whose methods use a
different name. For built-in defaults and their override rules, see [the default properties & setters reference](component-default-setters.md). Preserve those source API names in app code; do not infer
`set<Key>` or `get<Key>` when the table shows another name.

| Component | Props | Events | Key daisyUI classes emitted |
|---|---:|---:|---|
| [SDUI5Accordion](../components/SDUI5Accordion.md) | 17 | 1 | join join-vertical |
| [SDUI5AdvancedCheckGroup](../components/SDUI5AdvancedCheckGroup.md) | 26 | 1 | — |
| [SDUI5Alert](../components/SDUI5Alert.md) | 27 | 1 | alert, alert-dash, alert-outline, alert-soft |
| [SDUI5AOS](../components/SDUI5AOS.md) | 13 | 0 | — |
| [SDUI5App](../components/SDUI5App.md) | 0 | 8 | — |
| [SDUI5Aura](../components/SDUI5Aura.md) | 14 | 1 | aura |
| [SDUI5Avatar](../components/SDUI5Avatar.md) | 37 | 1 | avatar, chat-image, rounded-field, avatar-placeholder |
| [SDUI5AvatarGroup](../components/SDUI5AvatarGroup.md) | 14 | 0 | — |
| [SDUI5Badge](../components/SDUI5Badge.md) | 41 | 3 | badge flex-nowrap inline-flex items-center, badge-dash, badge-ghost, badge-outline |
| [SDUI5BankCard](../components/SDUI5BankCard.md) | 25 | 1 | card |
| [SDUI5BarCode](../components/SDUI5BarCode.md) | 31 | 1 | — |
| [SDUI5BarcodeReader](../components/SDUI5BarcodeReader.md) | 21 | 3 | — |
| [SDUI5BasicLabel](../components/SDUI5BasicLabel.md) | 46 | 0 | — |
| [SDUI5BottomDrawer](../components/SDUI5BottomDrawer.md) | 14 | 0 | z-99 |
| [SDUI5BottomNavigation](../components/SDUI5BottomNavigation.md) | 16 | 1 | — |
| [SDUI5BreadCrumbs](../components/SDUI5BreadCrumbs.md) | 14 | 0 | breadcrumbs |
| [SDUI5Browser](../components/SDUI5Browser.md) | 14 | 0 | mockup-browser border-base-300 border |
| [SDUI5Button](../components/SDUI5Button.md) | 74 | 1 | join-item, dock-active, btn-active, rounded-field |
| [SDUI5Card](../components/SDUI5Card.md) | 47 | 0 | card, card-border, card-dash, image-full |
| [SDUI5Carousel](../components/SDUI5Carousel.md) | 24 | 0 | carousel, rounded-box |
| [SDUI5CarouselItem](../components/SDUI5CarouselItem.md) | 22 | 0 | carousel-item, relative |
| [SDUI5ChatBubble](../components/SDUI5ChatBubble.md) | 23 | 0 | chat |
| [SDUI5ChatItem](../components/SDUI5ChatItem.md) | 26 | 1 | list-row flex items-center gap-3 p-2 hover:bg-base-200 cursor-pointer wa-sidebar-chat, rounded-box |
| [SDUI5CheckBox](../components/SDUI5CheckBox.md) | 37 | 1 | — |
| [SDUI5CheckBoxGroup](../components/SDUI5CheckBoxGroup.md) | 29 | 1 | fieldset, border, rounded-box |
| [SDUI5Client](../components/SDUI5Client.md) | 0 | 0 | — |
| [SDUI5Code](../components/SDUI5Code.md) | 27 | 4 | rounded-box |
| [SDUI5Collapse](../components/SDUI5Collapse.md) | 34 | 0 | collapse, border, join-item |
| [SDUI5Column](../components/SDUI5Column.md) | 44 | 0 | p-2 |
| [SDUI5Component](../components/SDUI5Component.md) | 18 | 0 | — |
| [SDUI5Container](../components/SDUI5Container.md) | 40 | 0 | max-w-[100vw] px-6 pb-16 xl:pe-2 relative, container, container-fluid, container-lg |
| [SDUI5ContextMenu](../components/SDUI5ContextMenu.md) | 21 | 1 | — |
| [SDUI5Conversation](../components/SDUI5Conversation.md) | 23 | 1 | — |
| [SDUI5CountDown](../components/SDUI5CountDown.md) | 12 | 0 | countdown |
| [SDUI5DatePickerTimeLine](../components/SDUI5DatePickerTimeLine.md) | 31 | 1 | carousel rounded-box gap-1 |
| [SDUI5Device](../components/SDUI5Device.md) | 14 | 0 | device |
| [SDUI5Diff](../components/SDUI5Diff.md) | 25 | 0 | diff aspect-16/9, rounded-box |
| [SDUI5Divider](../components/SDUI5Divider.md) | 16 | 0 | divider |
| [SDUI5Dock](../components/SDUI5Dock.md) | 13 | 0 | dock |
| [SDUI5Drawer](../components/SDUI5Drawer.md) | 29 | 1 | drawer, lg:drawer-open, md:drawer-open, drawer-open |
| [SDUI5DrawerUser](../components/SDUI5DrawerUser.md) | 15 | 2 | flex justify-between items-center p-2 |
| [SDUI5DropDown](../components/SDUI5DropDown.md) | 13 | 0 | dropdown, dropdown-hover, dropdown-open |
| [SDUI5DropZone](../components/SDUI5DropZone.md) | 24 | 1 | rounded-box, dropzone flex flex-wrap justify-center items-center |
| [SDUI5EasyMDE](../components/SDUI5EasyMDE.md) | 12 | 0 | — |
| [SDUI5EmojiMart](../components/SDUI5EmojiMart.md) | 21 | 2 | — |
| [SDUI5EnjoyHint](../components/SDUI5EnjoyHint.md) | 0 | 3 | — |
| [SDUI5EvoCalendar](../components/SDUI5EvoCalendar.md) | 24 | 7 | — |
| [SDUI5ExcelReport](../components/SDUI5ExcelReport.md) | 0 | 0 | — |
| [SDUI5Fab](../components/SDUI5Fab.md) | 19 | 0 | — |
| [SDUI5FAIconPicker](../components/SDUI5FAIconPicker.md) | 18 | 2 | — |
| [SDUI5FieldSet](../components/SDUI5FieldSet.md) | 24 | 0 | fieldset, border, rounded-box |
| [SDUI5FileInput](../components/SDUI5FileInput.md) | 35 | 1 | — |
| [SDUI5Filter](../components/SDUI5Filter.md) | 25 | 1 | w-full |
| [SDUI5Footer](../components/SDUI5Footer.md) | 17 | 0 | footer, footer-center |
| [SDUI5FooterTitle](../components/SDUI5FooterTitle.md) | 12 | 0 | footer-title |
| [SDUI5FrappeGantt](../components/SDUI5FrappeGantt.md) | 50 | 7 | — |
| [SDUI5Form](../components/SDUI5Form.md) | 19 | 1 | — |
| [SDUI5FullCalendar](../components/SDUI5FullCalendar.md) | 43 | 11 | — |
| [SDUI5GenderChart](../components/SDUI5GenderChart.md) | 25 | 0 | — |
| [SDUI5GoogleAdSense](../components/SDUI5GoogleAdSense.md) | 18 | 0 | adsbygoogle |
| [SDUI5GroupSelect](../components/SDUI5GroupSelect.md) | 28 | 1 | fieldset, border, rounded-box |
| [SDUI5Hero](../components/SDUI5Hero.md) | 31 | 0 | hero |
| [SDUI5Hover3D](../components/SDUI5Hover3D.md) | 15 | 1 | — |
| [SDUI5HoverGallery](../components/SDUI5HoverGallery.md) | 15 | 0 | hover-gallery |
| [SDUI5Image](../components/SDUI5Image.md) | 31 | 1 | bg-cover, bg-center, bg-no-repeat, rounded-box |
| [SDUI5Indicator](../components/SDUI5Indicator.md) | 9 | 0 | indicator |
| [SDUI5InfoCard](../components/SDUI5InfoCard.md) | 29 | 1 | cursor-pointer pl-0 rounded-box, cursor-pointer relative rounded-box shadow-md |
| [SDUI5Join](../components/SDUI5Join.md) | 11 | 0 | join, grid |
| [SDUI5JsonEditor](../components/SDUI5JsonEditor.md) | 24 | 7 | — |
| [SDUI5JsonTree](../components/SDUI5JsonTree.md) | 20 | 0 | — |
| [SDUI5KanBan](../components/SDUI5KanBan.md) | 21 | 13 | — |
| [SDUI5Kbd](../components/SDUI5Kbd.md) | 12 | 0 | kbd |
| [SDUI5Label](../components/SDUI5Label.md) | 29 | 0 | floating-label |
| [SDUI5Leaflet](../components/SDUI5Leaflet.md) | 30 | 50 | — |
| [SDUI5Link](../components/SDUI5Link.md) | 22 | 1 | link, link-hover |
| [SDUI5List](../components/SDUI5List.md) | 16 | 0 | list, rounded-box |
| [SDUI5ListItem](../components/SDUI5ListItem.md) | 18 | 0 | cursor-pointer, list-row |
| [SDUI5Loading](../components/SDUI5Loading.md) | 13 | 0 | loading |
| [SDUI5LottiePlayer](../components/SDUI5LottiePlayer.md) | 21 | 0 | — |
| [SDUI5MDToast](../components/SDUI5MDToast.md) | 0 | 0 | — |
| [SDUI5MegaMenu](../components/SDUI5MegaMenu.md) | 15 | 1 | megamenu |
| [SDUI5Menu](../components/SDUI5Menu.md) | 52 | 2 | menu, flex-nowrap, overflow-y-auto, dropdown |
| [SDUI5MenuItem](../components/SDUI5MenuItem.md) | 45 | 0 | menu-active, menu-focus |
| [SDUI5Modal](../components/SDUI5Modal.md) | 59 | 7 | card, card-border, card-dash, rounded-box |
| [SDUI5MultiSelect](../components/SDUI5MultiSelect.md) | 56 | 4 | — |
| [SDUI5NavBar](../components/SDUI5NavBar.md) | 50 | 9 | navbar justify-center, glass, sticky |
| [SDUI5NoUISlider](../components/SDUI5NoUISlider.md) | 50 | 3 | — |
| [SDUI5OfficeRibbon](../components/SDUI5OfficeRibbon.md) | 19 | 8 | — |
| [SDUI5OTP](../components/SDUI5OTP.md) | 13 | 1 | — |
| [SDUI5Page](../components/SDUI5Page.md) | 49 | 0 | glass, container, mx-auto, flex |
| [SDUI5Panel](../components/SDUI5Panel.md) | 59 | 0 | grow, shrink, flex, grid |
| [SDUI5PDFViewer](../components/SDUI5PDFViewer.md) | 15 | 1 | — |
| [SDUI5Phone](../components/SDUI5Phone.md) | 16 | 0 | mockup-phone |
| [SDUI5Pivot](../components/SDUI5Pivot.md) | 15 | 0 | — |
| [SDUI5Preferences](../components/SDUI5Preferences.md) | 63 | 22 | card, card-border, w-full bg-base-100 |
| [SDUI5Progress](../components/SDUI5Progress.md) | 37 | 0 | — |
| [SDUI5QRCode](../components/SDUI5QRCode.md) | 21 | 1 | rounded-box |
| [SDUI5QuillEditor](../components/SDUI5QuillEditor.md) | 13 | 1 | — |
| [SDUI5RadialProgress](../components/SDUI5RadialProgress.md) | 17 | 0 | radial-progress |
| [SDUI5Radio](../components/SDUI5Radio.md) | 25 | 1 | — |
| [SDUI5RadioGroup](../components/SDUI5RadioGroup.md) | 28 | 1 | fieldset, border, rounded-box |
| [SDUI5Range](../components/SDUI5Range.md) | 31 | 1 | — |
| [SDUI5Rating](../components/SDUI5Rating.md) | 30 | 1 | — |
| [SDUI5Row](../components/SDUI5Row.md) | 38 | 0 | grid |
| [SDUI5Segment](../components/SDUI5Segment.md) | 21 | 1 | tabs tabs-box inline-flex flex-nowrap whitespace-nowrap |
| [SDUI5Select](../components/SDUI5Select.md) | 42 | 3 | — |
| [SDUI5SignaturePad](../components/SDUI5SignaturePad.md) | 33 | 1 | — |
| [SDUI5Skeleton](../components/SDUI5Skeleton.md) | 14 | 0 | skeleton, shrink |
| [SDUI5Slider](../components/SDUI5Slider.md) | 23 | 2 | — |
| [SDUI5SliderItem](../components/SDUI5SliderItem.md) | 15 | 0 | jcarousel-item |
| [SDUI5SpeedDial](../components/SDUI5SpeedDial.md) | 30 | 0 | fab flex!, fab-flower |
| [SDUI5Stack](../components/SDUI5Stack.md) | 13 | 0 | stack |
| [SDUI5Stat](../components/SDUI5Stat.md) | 21 | 0 | stats overflow-hidden, border, rounded-box |
| [SDUI5StatItem](../components/SDUI5StatItem.md) | 31 | 0 | stat, place-items-center, rounded-box |
| [SDUI5Status](../components/SDUI5Status.md) | 17 | 0 | status, indicator-item |
| [SDUI5Steps](../components/SDUI5Steps.md) | 25 | 1 | rounded-box |
| [SDUI5StepsItem](../components/SDUI5StepsItem.md) | 14 | 0 | step |
| [SDUI5Svg](../components/SDUI5Svg.md) | 24 | 1 | — |
| [SDUI5Swal](../components/SDUI5Swal.md) | 0 | 0 | — |
| [SDUI5Swap](../components/SDUI5Swap.md) | 25 | 1 | — |
| [SDUI5Swiper](../components/SDUI5Swiper.md) | 61 | 1 | swiper |
| [SDUI5SwiperSlide](../components/SDUI5SwiperSlide.md) | 19 | 2 | swiper-slide |
| [SDUI5Table](../components/SDUI5Table.md) | 96 | 50 | card card-border w-full bg-base-100 |
| [SDUI5Tabs](../components/SDUI5Tabs.md) | 22 | 1 | tabs whitespace-nowrap |
| [SDUI5TabsItem](../components/SDUI5TabsItem.md) | 23 | 0 | tab-active, tab flex items-center justify-center gap-2 relative |
| [SDUI5Text](../components/SDUI5Text.md) | 46 | 6 | — |
| [SDUI5TextArea](../components/SDUI5TextArea.md) | 45 | 4 | — |
| [SDUI5TextBox](../components/SDUI5TextBox.md) | 66 | 7 | — |
| [SDUI5TextRotate](../components/SDUI5TextRotate.md) | 16 | 0 | text-rotate |
| [SDUI5Timeline](../components/SDUI5Timeline.md) | 17 | 0 | timeline, timeline-compact, timeline-snap-con |
| [SDUI5TimelineItem](../components/SDUI5TimelineItem.md) | 25 | 0 | — |
| [SDUI5Toast](../components/SDUI5Toast.md) | 3 | 0 | toast |
| [SDUI5ToastChart](../components/SDUI5ToastChart.md) | 36 | 0 | rounded-box |
| [SDUI5Toggle](../components/SDUI5Toggle.md) | 31 | 1 | — |
| [SDUI5ToolTip](../components/SDUI5ToolTip.md) | 8 | 0 | tooltip, tooltip-open |
| [SDUI5TreeSpider](../components/SDUI5TreeSpider.md) | 29 | 0 | — |
| [SDUI5TreeView](../components/SDUI5TreeView.md) | 36 | 10 | menu, overflow-y-auto |
| [SDUI5TrendChart](../components/SDUI5TrendChart.md) | 49 | 0 | — |
| [SDUI5VideoPlayer](../components/SDUI5VideoPlayer.md) | 31 | 0 | rounded-box |
| [SDUI5WebChart](../components/SDUI5WebChart.md) | 140 | 11 | — |
| [SDUI5WhatsApp](../components/SDUI5WhatsApp.md) | 34 | 12 | flex overflow-hidden shadow-sm rounded-box w-full h-full |
| [SDUI5Window](../components/SDUI5Window.md) | 13 | 0 | mockup-window border-base-300 border |
| [SDUI5Wizard](../components/SDUI5Wizard.md) | 30 | 1 | card |

_Total: 143 documented registered `SDUI5*` UI classes (143 currently registered)._

## Registered Support Modules (20)

| Module | Reference |
|---|---|
| BANanoAnimeJS | [components/BANanoAnimeJS.md](../components/BANanoAnimeJS.md) |
| BANanoAnimeJSItem | [components/BANanoAnimeJSItem.md](../components/BANanoAnimeJSItem.md) |
| BANanoAnimeJSTimeLine | [components/BANanoAnimeJSTimeLine.md](../components/BANanoAnimeJSTimeLine.md) |
| BANanoGreenAPI | [components/BANanoGreenAPI.md](../components/BANanoGreenAPI.md) |
| modSD5 | [components/modSD5.md](../components/modSD5.md) |
| SDUIDocxTemplator | [components/SDUIDocxTemplator.md](../components/SDUIDocxTemplator.md) |
| SDUIExcel | [components/SDUIExcel.md](../components/SDUIExcel.md) |
| SDUIFetch | [components/SDUIFetch.md](../components/SDUIFetch.md) |
| SDUIGoogleSheetsAPI | [components/SDUIGoogleSheetsAPI.md](../components/SDUIGoogleSheetsAPI.md) |
| SDUIJSONQuery | [components/SDUIJSONQuery.md](../components/SDUIJSONQuery.md) |
| SDUILocalStorage | [components/SDUILocalStorage.md](../components/SDUILocalStorage.md) |
| SDUIMap | [components/SDUIMap.md](../components/SDUIMap.md) |
| SDUIMySQLREST | [components/SDUIMySQLREST.md](../components/SDUIMySQLREST.md) |
| SDUIMySQLRESTNative | [components/SDUIMySQLRESTNative.md](../components/SDUIMySQLRESTNative.md) |
| SDUIPocketBase | [components/SDUIPocketBase.md](../components/SDUIPocketBase.md) |
| SDUIPouchDB | [components/SDUIPouchDB.md](../components/SDUIPouchDB.md) |
| SDUIRestApi | [components/SDUIRestApi.md](../components/SDUIRestApi.md) |
| SDUISQLiteBrowser | [components/SDUISQLiteBrowser.md](../components/SDUISQLiteBrowser.md) |
| SithasoDaisy5 | [components/SithasoDaisy5.md](../components/SithasoDaisy5.md) |
| UIShared | [components/UIShared.md](../components/UIShared.md) |

## Topic Index (prop -> components)

- **ParentID** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5AOS, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, ... (+125 more)
- **Visible** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+118 more)
- **RawAttributes** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+116 more)
- **RawClasses** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+116 more)
- **RawStyles** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+116 more)
- **MarginAXYTBLR** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BottomNavigation, SDUI5BreadCrumbs, ... (+115 more)
- **PaddingAXYTBLR** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BottomNavigation, SDUI5BreadCrumbs, ... (+115 more)
- **Position** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BottomNavigation, SDUI5BreadCrumbs, ... (+111 more)
- **PositionStyle** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+111 more)
- **Enabled** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomNavigation, ... (+107 more)
- **Width** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5BottomDrawer, SDUI5Browser, SDUI5Button, SDUI5Card, ... (+74 more)
- **Height** -> SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Badge, SDUI5BankCard, SDUI5BarCode, SDUI5BarcodeReader, SDUI5BasicLabel, SDUI5Browser, SDUI5Button, SDUI5Card, SDUI5Carousel, SDUI5CarouselItem, ... (+65 more)
- **Shadow** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Avatar, SDUI5Badge, SDUI5BankCard, SDUI5BarcodeReader, SDUI5Button, SDUI5Card, SDUI5Carousel, SDUI5ChatItem, SDUI5CheckBox, SDUI5CheckBoxGroup, ... (+55 more)
- **BackgroundColor** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5Badge, SDUI5BasicLabel, SDUI5BottomDrawer, SDUI5BottomNavigation, SDUI5Browser, SDUI5Button, SDUI5Card, ... (+50 more)
- **Rounded** -> SDUI5Accordion, SDUI5AdvancedCheckGroup, SDUI5Badge, SDUI5BankCard, SDUI5BarcodeReader, SDUI5Card, SDUI5Carousel, SDUI5ChatItem, SDUI5Code, SDUI5Collapse, SDUI5Column, SDUI5Container, ... (+30 more)
- **Size** -> SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5AvatarGroup, SDUI5Badge, SDUI5Button, SDUI5Card, SDUI5CheckBox, SDUI5CheckBoxGroup, SDUI5Column, SDUI5ContextMenu, SDUI5Dock, ... (+29 more)
- **RoundedBox** -> SDUI5AdvancedCheckGroup, SDUI5BarcodeReader, SDUI5Card, SDUI5Carousel, SDUI5ChatItem, SDUI5CheckBox, SDUI5CheckBoxGroup, SDUI5Code, SDUI5ContextMenu, SDUI5Diff, SDUI5DropZone, SDUI5FieldSet, ... (+27 more)
- **Color** -> SDUI5AdvancedCheckGroup, SDUI5Alert, SDUI5Badge, SDUI5Button, SDUI5ChatBubble, SDUI5CheckBox, SDUI5CheckBoxGroup, SDUI5Divider, SDUI5Fab, SDUI5FileInput, SDUI5Filter, SDUI5Indicator, ... (+22 more)
- **TextColor** -> SDUI5Alert, SDUI5Aura, SDUI5Avatar, SDUI5Badge, SDUI5BankCard, SDUI5BasicLabel, SDUI5Button, SDUI5Card, SDUI5ChatBubble, SDUI5Collapse, SDUI5Column, SDUI5Component, ... (+21 more)
- **BorderColor** -> SDUI5AdvancedCheckGroup, SDUI5BasicLabel, SDUI5CheckBox, SDUI5CheckBoxGroup, SDUI5Collapse, SDUI5FieldSet, SDUI5FileInput, SDUI5Filter, SDUI5GroupSelect, SDUI5MultiSelect, SDUI5NoUISlider, SDUI5Phone, ... (+12 more)
