# SithasoDaisy5 B4J/BANano Component API Cheat Sheet

Auto-generated from `component-api.json`, `component-events.json`, and `component-properties.json` across all **163 registered modules** on 2026-12-14 18:15 UTC. Do not edit by hand; regenerate with `python tools/generate_api_cheat_sheet.py`.

## Table of Contents

- [BANanoAnimeJS](#bananoanimejs)
- [BANanoAnimeJSItem](#bananoanimejsitem)
- [BANanoAnimeJSTimeLine](#bananoanimejstimeline)
- [BANanoGreenAPI](#bananogreenapi)
- [SDUI5AOS](#sdui5aos)
- [SDUI5Accordion](#sdui5accordion)
- [SDUI5AdvancedCheckGroup](#sdui5advancedcheckgroup)
- [SDUI5Alert](#sdui5alert)
- [SDUI5App](#sdui5app)
- [SDUI5Aura](#sdui5aura)
- [SDUI5Avatar](#sdui5avatar)
- [SDUI5AvatarGroup](#sdui5avatargroup)
- [SDUI5Badge](#sdui5badge)
- [SDUI5BankCard](#sdui5bankcard)
- [SDUI5BarCode](#sdui5barcode)
- [SDUI5BarcodeReader](#sdui5barcodereader)
- [SDUI5BasicLabel](#sdui5basiclabel)
- [SDUI5BottomDrawer](#sdui5bottomdrawer)
- [SDUI5BottomNavigation](#sdui5bottomnavigation)
- [SDUI5BreadCrumbs](#sdui5breadcrumbs)
- [SDUI5Browser](#sdui5browser)
- [SDUI5Button](#sdui5button)
- [SDUI5Card](#sdui5card)
- [SDUI5Carousel](#sdui5carousel)
- [SDUI5CarouselItem](#sdui5carouselitem)
- [SDUI5ChatBubble](#sdui5chatbubble)
- [SDUI5ChatItem](#sdui5chatitem)
- [SDUI5CheckBox](#sdui5checkbox)
- [SDUI5CheckBoxGroup](#sdui5checkboxgroup)
- [SDUI5Client](#sdui5client)
- [SDUI5Code](#sdui5code)
- [SDUI5Collapse](#sdui5collapse)
- [SDUI5Column](#sdui5column)
- [SDUI5Component](#sdui5component)
- [SDUI5Container](#sdui5container)
- [SDUI5ContextMenu](#sdui5contextmenu)
- [SDUI5Conversation](#sdui5conversation)
- [SDUI5CountDown](#sdui5countdown)
- [SDUI5DatePickerTimeLine](#sdui5datepickertimeline)
- [SDUI5Device](#sdui5device)
- [SDUI5Diff](#sdui5diff)
- [SDUI5Divider](#sdui5divider)
- [SDUI5Dock](#sdui5dock)
- [SDUI5Drawer](#sdui5drawer)
- [SDUI5DrawerUser](#sdui5draweruser)
- [SDUI5DropDown](#sdui5dropdown)
- [SDUI5DropZone](#sdui5dropzone)
- [SDUI5EasyMDE](#sdui5easymde)
- [SDUI5EmojiMart](#sdui5emojimart)
- [SDUI5EnjoyHint](#sdui5enjoyhint)
- [SDUI5EvoCalendar](#sdui5evocalendar)
- [SDUI5ExcelReport](#sdui5excelreport)
- [SDUI5FAIconPicker](#sdui5faiconpicker)
- [SDUI5Fab](#sdui5fab)
- [SDUI5FieldSet](#sdui5fieldset)
- [SDUI5FileInput](#sdui5fileinput)
- [SDUI5Filter](#sdui5filter)
- [SDUI5Footer](#sdui5footer)
- [SDUI5FooterTitle](#sdui5footertitle)
- [SDUI5Form](#sdui5form)
- [SDUI5FrappeGantt](#sdui5frappegantt)
- [SDUI5FullCalendar](#sdui5fullcalendar)
- [SDUI5GenderChart](#sdui5genderchart)
- [SDUI5GoogleAdSense](#sdui5googleadsense)
- [SDUI5GroupSelect](#sdui5groupselect)
- [SDUI5Hero](#sdui5hero)
- [SDUI5Hover3D](#sdui5hover3d)
- [SDUI5HoverGallery](#sdui5hovergallery)
- [SDUI5Image](#sdui5image)
- [SDUI5Indicator](#sdui5indicator)
- [SDUI5InfoCard](#sdui5infocard)
- [SDUI5Join](#sdui5join)
- [SDUI5JsonEditor](#sdui5jsoneditor)
- [SDUI5JsonTree](#sdui5jsontree)
- [SDUI5KanBan](#sdui5kanban)
- [SDUI5Kbd](#sdui5kbd)
- [SDUI5Label](#sdui5label)
- [SDUI5Leaflet](#sdui5leaflet)
- [SDUI5Link](#sdui5link)
- [SDUI5List](#sdui5list)
- [SDUI5ListItem](#sdui5listitem)
- [SDUI5Loading](#sdui5loading)
- [SDUI5LottiePlayer](#sdui5lottieplayer)
- [SDUI5MDToast](#sdui5mdtoast)
- [SDUI5MegaMenu](#sdui5megamenu)
- [SDUI5Menu](#sdui5menu)
- [SDUI5MenuItem](#sdui5menuitem)
- [SDUI5Modal](#sdui5modal)
- [SDUI5MultiSelect](#sdui5multiselect)
- [SDUI5NavBar](#sdui5navbar)
- [SDUI5NoUISlider](#sdui5nouislider)
- [SDUI5OTP](#sdui5otp)
- [SDUI5OfficeRibbon](#sdui5officeribbon)
- [SDUI5PDFViewer](#sdui5pdfviewer)
- [SDUI5Page](#sdui5page)
- [SDUI5Panel](#sdui5panel)
- [SDUI5Phone](#sdui5phone)
- [SDUI5Pivot](#sdui5pivot)
- [SDUI5Preferences](#sdui5preferences)
- [SDUI5Progress](#sdui5progress)
- [SDUI5QRCode](#sdui5qrcode)
- [SDUI5QuillEditor](#sdui5quilleditor)
- [SDUI5RadialProgress](#sdui5radialprogress)
- [SDUI5Radio](#sdui5radio)
- [SDUI5RadioGroup](#sdui5radiogroup)
- [SDUI5Range](#sdui5range)
- [SDUI5Rating](#sdui5rating)
- [SDUI5Row](#sdui5row)
- [SDUI5Segment](#sdui5segment)
- [SDUI5Select](#sdui5select)
- [SDUI5SignaturePad](#sdui5signaturepad)
- [SDUI5Skeleton](#sdui5skeleton)
- [SDUI5Slider](#sdui5slider)
- [SDUI5SliderItem](#sdui5slideritem)
- [SDUI5SpeedDial](#sdui5speeddial)
- [SDUI5Stack](#sdui5stack)
- [SDUI5Stat](#sdui5stat)
- [SDUI5StatItem](#sdui5statitem)
- [SDUI5Status](#sdui5status)
- [SDUI5Steps](#sdui5steps)
- [SDUI5StepsItem](#sdui5stepsitem)
- [SDUI5Svg](#sdui5svg)
- [SDUI5Swal](#sdui5swal)
- [SDUI5Swap](#sdui5swap)
- [SDUI5Swiper](#sdui5swiper)
- [SDUI5SwiperSlide](#sdui5swiperslide)
- [SDUI5Table](#sdui5table)
- [SDUI5Tabs](#sdui5tabs)
- [SDUI5TabsItem](#sdui5tabsitem)
- [SDUI5Text](#sdui5text)
- [SDUI5TextArea](#sdui5textarea)
- [SDUI5TextBox](#sdui5textbox)
- [SDUI5TextRotate](#sdui5textrotate)
- [SDUI5Timeline](#sdui5timeline)
- [SDUI5TimelineItem](#sdui5timelineitem)
- [SDUI5Toast](#sdui5toast)
- [SDUI5ToastChart](#sdui5toastchart)
- [SDUI5Toggle](#sdui5toggle)
- [SDUI5ToolTip](#sdui5tooltip)
- [SDUI5TreeSpider](#sdui5treespider)
- [SDUI5TreeView](#sdui5treeview)
- [SDUI5TrendChart](#sdui5trendchart)
- [SDUI5VideoPlayer](#sdui5videoplayer)
- [SDUI5WebChart](#sdui5webchart)
- [SDUI5WhatsApp](#sdui5whatsapp)
- [SDUI5Window](#sdui5window)
- [SDUI5Wizard](#sdui5wizard)
- [SDUIDocxTemplator](#sduidocxtemplator)
- [SDUIExcel](#sduiexcel)
- [SDUIFetch](#sduifetch)
- [SDUIGoogleSheetsAPI](#sduigooglesheetsapi)
- [SDUIJSONQuery](#sduijsonquery)
- [SDUILocalStorage](#sduilocalstorage)
- [SDUIMap](#sduimap)
- [SDUIMySQLREST](#sduimysqlrest)
- [SDUIMySQLRESTNative](#sduimysqlrestnative)
- [SDUIPocketBase](#sduipocketbase)
- [SDUIPouchDB](#sduipouchdb)
- [SDUIRestApi](#sduirestapi)
- [SDUISQLiteBrowser](#sduisqlitebrowser)
- [SithasoDaisy5](#sithasodaisy5)
- [UIShared](#uishared)
- [modSD5](#modsd5)

## BANanoAnimeJS

### Events

- `Update(anim As BANanoObject)`
- `Begin(anim As BANanoObject)`
- `Complete(anim As BANanoObject)`
- `LoopComplete(anim As BANanoObject)`
- `LoopBegin(anim As BANanoObject)`
- `Change`
- `ChangeBegin(anim As BANanoObject)`
- `ChangeComplete(anim As BananoObject)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, EventName As String, targetx As Object) As BANanoAnimeJS`
- `animation As BANanoAnimeJSItem`
- `keyframes(kf As BANanoAnimeJSItem) As BANanoAnimeJS`
- `target(jTarget As String) As BANanoAnimeJS`
- `create`
- `play`
- `pause`
- `restart`
- `reverse`

## BANanoAnimeJSItem

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize As BANanoAnimeJSItem`
- `borderRadius(toValue As Object) As BANanoAnimeJSItem`
- `fontSize(toValue As Object) As BANanoAnimeJSItem`
- `alternate(b As Boolean) As BANanoAnimeJSItem`
- `propertyEndValue(prop As String, propEndValue As Object) As BANanoAnimeJSItem`
- `delay(d As Object) As BANanoAnimeJSItem`
- `delayCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `translateXCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `updateCallBack(Module As Object, methodName As String, elID As String, obj As Map) As BANanoAnimeJSItem`
- `translateYCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `scaleCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `rotateCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `borderRadiusCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `durationCallBack(Module As Object, methodName As String) As BANanoAnimeJSItem`
- `value(v As Object) As BANanoAnimeJSItem`
- `opacity(v As Double) As BANanoAnimeJSItem`
- `easing(e As Object) As BANanoAnimeJSItem`
- `steps(numberOfSteps As Int) As BANanoAnimeJSItem`
- `cubicBezier(x1 As Object, y1 As Object, x2 As Object, y2 As Object) As BANanoAnimeJSItem`
- `spring(mass As Object, stiffness As Object, damping As Object, velocity As Object) As BANanoAnimeJSItem`
- `easeInElastic(amplitude As Object, period As Object) As BANanoAnimeJSItem`
- `easeOutElastic(amplitude As Object, period As Object) As BANanoAnimeJSItem`
- `easeInOutElastic(amplitude As Object, period As Object) As BANanoAnimeJSItem`
- `easeOutInElastic(amplitude As Object, period As Object) As BANanoAnimeJSItem`
- `duration(d As Object) As BANanoAnimeJSItem`
- `pop As Map`
- `left(l As Object) As BANanoAnimeJSItem`
- `right(l As Object) As BANanoAnimeJSItem`
- `bottom(l As Object) As BANanoAnimeJSItem`
- `backgroundColor(bg As String) As BANanoAnimeJSItem`
- `visibility(b As Boolean) As BANanoAnimeJSItem`
- `color(bg As String) As BANanoAnimeJSItem`
- `marginTop(bg As String) As BANanoAnimeJSItem`
- `marginRight(bg As String) As BANanoAnimeJSItem`
- `marginBottom(bg As String) As BANanoAnimeJSItem`
- `marginLeft(bg As String) As BANanoAnimeJSItem`
- `backgroundColor1(bg1 As String, bg2 As String) As BANanoAnimeJSItem`
- `color1(bg1 As String, bg2 As String) As BANanoAnimeJSItem`
- `borderRadius1(fromValue As Object, toValue As Object) As BANanoAnimeJSItem`
- `scale1(fromValue As Object, toValue As Object) As BANanoAnimeJSItem`
- `translateX(x As Object) As BANanoAnimeJSItem`
- `translateX1(x0 As Object, x1 As Object) As BANanoAnimeJSItem`
- `translateY(x As Object) As BANanoAnimeJSItem`
- `translateZ(x As Object) As BANanoAnimeJSItem`
- `rotate(r As Int) As BANanoAnimeJSItem`
- `rotateX(r As Object) As BANanoAnimeJSItem`
- `rotateY(r As Object) As BANanoAnimeJSItem`
- `rotateZ(r As Object) As BANanoAnimeJSItem`
- `scale(s As Object) As BANanoAnimeJSItem`
- `scaleX(s As Object) As BANanoAnimeJSItem`
- `scaleY(s As Object) As BANanoAnimeJSItem`
- `scaleZ(s As Object) As BANanoAnimeJSItem`
- `skew(s As Object) As BANanoAnimeJSItem`
- `skewX(s As Object) As BANanoAnimeJSItem`
- `skewY(s As Object) As BANanoAnimeJSItem`
- `perspective(s As Object) As BANanoAnimeJSItem`
- `roundIT(s As Object) As BANanoAnimeJSItem`
- `loopIT(s As Boolean) As BANanoAnimeJSItem`
- `baseFrequency(s As Object) As BANanoAnimeJSItem`
- `direction(d As Object) As BANanoAnimeJSItem`
- `endDelay(s As Object) As BANanoAnimeJSItem`
- `innerHTML(fromValue As Object, toValue As Object) As BANanoAnimeJSItem`
- `autoplay(b As Boolean) As BANanoAnimeJSItem`
- `width(w As Object) As BANanoAnimeJSItem`
- `top(w As Object) As BANanoAnimeJSItem`
- `height(h As Object) As BANanoAnimeJSItem`
- `target(jTarget As String) As BANanoAnimeJSItem`

## BANanoAnimeJSTimeLine

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object) As BANanoAnimeJSTimeLine`
- `animation As BANanoAnimeJSItem`
- `add(anim As BANanoAnimeJSItem) As BANanoAnimeJSTimeLine`
- `addOffset(anim As BANanoAnimeJSItem, offSet As Object) As BANanoAnimeJSTimeLine`
- `play`
- `pause`
- `restart`
- `reverse`

## BANanoGreenAPI

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `Initialize(Callback As Object, EventName As String, myIdInstance As String, myApiTokenInstance As String)`
- `GetStateInstance As String`
- `ReBoot As Boolean`
- `LogOut As Boolean`
- `GetAuthorizationCode As String`
- `getPhoneNumber As Long`
- `GetWaSettings`
- `getDeviceID As String`
- `QR As String`
- `GetSettings`
- `setEditedMessageWebhook(s As String)`
- `getEditedMessageWebhook As String`
- `setDeletedMessageWebhook(s As String)`
- `getDeletedMessageWebhook As String`
- `getWebhookUrlToken As String`
- `getWebhookUrl As String`
- `getStatusInstanceWebhook As String`
- `getStateWebhook As String`
- `getProxyInstance As String`
- `getPollMessageWebhook As String`
- `getOutgoingWebhook As String`
- `getOutgoingMessageWebhook As String`
- `getOutgoingAPIMessageWebhook As String`
- `getMarkIncomingMessagesReadedOnReply As String`
- `getMarkIncomingMessagesReaded As String`
- `getKeepOnlineStatus As String`
- `getIncomingWebhook As String`
- `getIncomingCallWebhook As String`
- `getIncomingBlockWebhook As String`
- `getDeviceWebhook As String`
- `getDelaySendMessagesMilliseconds As Int`
- `getWid As String`
- `setWebhookUrlToken(s As String)`
- `setWebhookUrl(s As String)`
- `setStatusInstanceWebhook(s As String)`
- `setStateWebhook(s As String)`
- `setProxyInstance(s As String)`
- `setPollMessageWebhook(s As String)`
- `setOutgoingWebhook(s As String)`
- `setOutgoingMessageWebhook(s As String)`
- `setOutgoingAPIMessageWebhook(s As String)`
- `setMarkIncomingMessagesReadedOnReply(s As String)`
- `setMarkIncomingMessagesReaded(s As String)`
- `setKeepOnlineStatus(s As String)`
- `setIncomingWebhook(s As String)`
- `setIncomingCallWebhook(s As String)`
- `setIncomingBlockWebhook(s As String)`
- `setDeviceWebhook(s As String)`
- `setDelaySendMessagesMilliseconds(s As Int)`
- `getMediaUrl As String`
- `getApiUrl As String`
- `setApiUrl(s As String)`
- `setMediaUrl(s As String)`
- `getAvatar As String`
- `SetSettings As Boolean`
- `SendMessage(chatId As String, message As String, quotedMessageId As String, linkPreview As Boolean) As String`
- `SendFileByUrl(chatId As String, urlFile As String, fileNameChat As String, caption As String, quotedMessageId As String) As String`
- `SendFileByUpload(chatId As String, caption As String, fileObj As Object, fileNameChat As String, quotedMessageId As String) As Map`
- `SetProfilePicture(fileObj As Object) As Map`
- `UploadFile(fileObj As Object) As String`
- `ShowMessagesQueue As List`
- `ClearMessagesQueue As Boolean`
- `SendLocation(chatId As String, latitude As Double, longitude As Double, nameLocation As String, Address As String, quotedMessageId As String) As String`
- `SendContact(chatId As String, firstName As String, middleName As String, lastName As String, phoneNumber As String, company As String, quotedMessageId As String) As String`
- `CheckWhatsApp(sPhone As String) As Boolean`
- `GetAvatarFor(sPhone As String) As String`
- `GetContacts(groupsOnly As Boolean) As List`
- `GetContactsMap(groupsOnly As Boolean) As Map`
- `GetContactsWidthAvatar(groupsOnly As Boolean) As List`
- `GetContactInfo(chatID As String) As ContactInfo`
- `DeleteMessage(chatID As String, idMessage As String) As Boolean`
- `ArchiveChat(chatID As String) As Boolean`
- `UnarchiveChat(chatID As String) As Boolean`
- `SetDisappearingChat(chatID As String, ephemeralExpiration As Int) As Boolean`
- `CreateGroup(groupName As String, chatIds As List) As Map`
- `UpdateGroupName(groupId As String, groupName As String) As Boolean`
- `UpdateGroupSettings(groupId As String, allowParticipantsEditGroupSettings As Boolean, allowParticipantsSendMessages As Boolean) As Boolean`
- `GetGroupData(groupId As String) As GroupData`
- `AddGroupParticipant(groupId As String, participantChatId As String) As Boolean`
- `RemoveGroupParticipant(groupId As String, participantChatId As String) As Boolean`
- `SetGroupAdmin(groupId As String, participantChatId As String) As Boolean`
- `RemoveAdmin(groupId As String, participantChatId As String) As Boolean`
- `SetGroupPicture(groupId As String, fileObj As Object) As Map`
- `GetMessage(chatId As String, idMessage As String) As Message`
- `LeaveGroup(groupId As String) As Boolean`
- `GetChatHistory(chatId As String, icount As Int) As List`
- `GetChats As List`
- `ReceiveNotification(receiveTimeout As Int) As MessageNotification`
- `DeleteNotification(receiptId As Int) As Boolean`
- `ForwardMessages(chatId As String, chatIdFrom As String, messages As List) As List`
- `DownloadFile(chatId As String, idMessage As String) As String`
- `SendPoll(chatId As String, message As String, options As List, multipleAnswers As Boolean, quotedMessageId As String) As String`
- `LastIncomingMessages(minutes As Int) As List`
- `LastOutgoingMessages(minutes As Int) As List`
- `MessageFromMap(response As Map) As Message`
- `LocationFromMap(response As Map) As MessageLocation`
- `ContactFromMap(response As Map) As MessageContact`
- `ExtendedTextMessageFromMap(response As Map) As MessageExtendedText`
- `ExtendedTextDataMessageFromMap(response As Map) As MessageExtendedTextData`
- `PollMessageDataFromMap(response As Map) As MessagePollMessageData`
- `QuotedMessageFromMap(response As Map) As MessageQuoted`
- `PutRecursive(data As Map, path As String, value As Object)`
- `GetRecursive(data As Map, path As String) As Object`
- `ParticipantInGroup(grpID As String, chatID As String) As Boolean`
- `ReadChats(chatId As String) As Boolean`
- `ReadChat(chatId As String, idMessage As String) As Boolean`

## SDUI5AOS

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Duration` | `Int` |
| `Delay` | `Int` |
| `Offset` | `Int` |
| `Easing` | `String` |
| `Once` | `Boolean` |
| `Mirror` | `Boolean` |
| `AnchorPlacement` | `String` |
| `Disable` | `String` |
| `StartEvent` | `String` |
| `ThrottleDelay` | `Int` |
| `DebounceDelay` | `Int` |
| `DisableMutationObserver` | `Boolean` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `OnEvent(event As String, methodName As String)`
- `setDuration(i As Int)`
- `getDuration As Int`
- `setDelay(i As Int)`
- `getDelay As Int`
- `setOffset(i As Int)`
- `getOffset As Int`
- `setEasing(s As String)`
- `getEasing As String`
- `setOnce(b As Boolean)`
- `getOnce As Boolean`
- `setMirror(b As Boolean)`
- `getMirror As Boolean`
- `setAnchorPlacement(s As String)`
- `getAnchorPlacement As String`
- `setDisable(s As String)`
- `getDisable As String`
- `setStartEvent(s As String)`
- `getStartEvent As String`
- `setThrottleDelay(i As Int)`
- `getThrottleDelay As Int`
- `setDebounceDelay(i As Int)`
- `getDebounceDelay As Int`
- `setDisableMutationObserver(b As Boolean)`
- `getDisableMutationObserver As Boolean`
- `BuildOptions As Map`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Init`
- `InitWithOptions(options As Map)`
- `Refresh`
- `RefreshHard`
- `Animate(selectorOrID As String, animation As String) As SDUI5AOS`
- `AnimateAdvanced(selectorOrID As String, animation As String, duration As Int, delay As Int, once As Boolean, offset As Int, easing As String) As SDUI5AOS`
- `SetAnimation(selectorOrID As String, animation As String) As SDUI5AOS`
- `SetDurationOn(selectorOrID As String, duration As Int) As SDUI5AOS`
- `SetDelayOn(selectorOrID As String, delay As Int) As SDUI5AOS`
- `SetEasingOn(selectorOrID As String, easing As String) As SDUI5AOS`
- `SetAnchorOn(selectorOrID As String, anchorSelector As String) As SDUI5AOS`
- `SetAnchorPlacementOn(selectorOrID As String, placement As String) As SDUI5AOS`
- `SetOnceOn(selectorOrID As String, once As Boolean) As SDUI5AOS`

## SDUI5Accordion

### Events

- `Change(Item As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Width` | `String` |
| `RawOptions` | `String` |
| `Active` | `String` |
| `ClearContents` | `Boolean` |
| `BackgroundColor` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `getID As String`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setClearContents(b As Boolean)`
- `getClearContents As Boolean`
- `setOptions(s As String)`
- `ContentAt(key As String) As String`
- `getOptions As String`
- `AddOption(sKey As String, sText As String)`
- `setActive(item As String)`
- `getActive As String`
- `Clear`
- `setBackgroundColor(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getRounded As String`
- `getShadow As String`
- `CollapseItem(skey As String) As SDUI5Collapse`
- `SetCollapseItemText(btnID As String, text As String)`
- `SetCollapseItemIcon(btnID As String, text As String)`
- `setWidth(s As String)`
- `getWidth As String`

## SDUI5AdvancedCheckGroup

### Events

- `Change(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `LegendLabel` | `String` |
| `Color` | `String` |
| `Columns` | `String` |
| `RawOptions` | `String` |
| `Selected` | `String` |
| `ActiveBorderColor` | `String` |
| `ActiveColor` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setActiveBorderColor(s As String)`
- `setActiveColor(s As String)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setColor(s As String)`
- `setColumns(s As String)`
- `setHeight(s As String)`
- `setLegendLabel(s As String)`
- `setOptions(s As String)`
- `getOptions As String`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setTypeOf(s As String)`
- `setWidth(s As String)`
- `getActiveBorderColor As String`
- `getActiveColor As String`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getColor As String`
- `getColumns As String`
- `getHeight As String`
- `getLegendLabel As String`
- `getRawOptions As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getTypeOf As String`
- `getWidth As String`
- `clear`
- `toggleCheckBox(key As String)`
- `toggleState(key As String, state As Boolean)`
- `clearChecked`
- `SetOptionsMap(lst As Map)`
- `getChecked As List`
- `setChecked(lst As List)`
- `setCheckedMV(s As String)`
- `setSelected(s As String)`
- `getSelected As String`
- `getCheckedMV As String`
- `areKeysChecked(k As List) As Boolean`
- `addOption(k As String, v As String)`

## SDUI5Alert

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Title` | `String` |
| `Text` | `String` |
| `TextColor` | `String` |
| `Alignment` | `String` |
| `Color` | `String` |
| `BackgroundColor` | `String` |
| `Dash` | `Boolean` |
| `Icon` | `String` |
| `IconSize` | `String` |
| `IconColor` | `String` |
| `Outline` | `Boolean` |
| `Size` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Soft` | `Boolean` |
| `HasActions` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `setHasActions(b As Boolean)`
- `getHasActions As Boolean`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setTitle(text As String)`
- `getTitle As String`
- `setAlignment(s As String)`
- `setBackgroundColor(s As String)`
- `setColor(s As String)`
- `setDash(b As Boolean)`
- `setIcon(s As String)`
- `setIconColor(s As String)`
- `setOutline(b As Boolean)`
- `setSize(s As String)`
- `setSoft(b As Boolean)`
- `setTextColor(s As String)`
- `getAlignment As String`
- `getBackgroundColor As String`
- `getColor As String`
- `getDash As Boolean`
- `getIcon As String`
- `getIconColor As String`
- `getOutline As Boolean`
- `getSize As String`
- `getSoft As Boolean`
- `getTextColor As String`

## SDUI5App

### Events

- `ConnectionChange(status As Boolean)`
- `Notification_Show`
- `Notification_Close`
- `Notification_Error`
- `Notification_Click(link As String)`
- `TemplateItem_Click(e As BANanoEvent)`
- `DarkTheme(e As BANanoEvent)`
- `WindowResize(e As BANanoEvent)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(mCallback As Object)`
- `RemoveDefaultSettings`
- `SetRTL(b As Boolean)`
- `CreateList As List`
- `NextID As String`
- `SetTheme(s As String)`
- `isBase64FileString(dataURL As String) As Boolean`
- `isBase64Image(imgURL As String) As Boolean`
- `DownloadTextFile(content As String, fileName As String)`
- `StartEruda`
- `UsesGenderChart`
- `UsesQuill`
- `UsesBottomNavigation`
- `UsesGifPlayer`
- `UsesKanBan`
- `UsesPocketBase`
- `UsesDevices`
- `UsesPivot`
- `UsesFrappeGantt`
- `UsesColorWheel`
- `UsesWhatsApp`
- `UsesLeaflet`
- `UsesAOS`
- `InitAOS(options As Map)`
- `RefreshAOS`
- `RefreshHardAOS`
- `UsesTreeSpider`
- `UsesAnime`
- `UseAnime`
- `UsesExcel`
- `UsesMarkDownEditor`
- `UsesLottiePlayer`
- `UsesQRCode`
- `UsesBarCodeReader`
- `UsesDropZone`
- `UsesVideoAudioPlayer`
- `UsesSQLiteBrowser`
- `UsesHTMLParser`
- `UsesDocxTemplate`
- `UsesCode`
- `UsesB4JConverter`
- `UsesSignaturePad`
- `UsesLZCompressString`
- `UsesDatePicker`
- `UsesSlider`
- `UsesNoUISlider`
- `UsesEnjoyHint`
- `UsesOfficeRibbon`
- `UsesFontAwesome`
- `ShowToast(msg As String)`
- `ShowToastSuccess(msg As String)`
- `ShowToastError(msg As String)`
- `ShowToastWarning(msg As String)`
- `ShowToastInfo(msg As String)`
- `IsDarkMode As Boolean`
- `AddLoader`
- `AddTheme(themeName As String, classes As List)`
- `ApplyTheme(themeName As String, items As List)`
- `getName As String`
- `getHere As String`
- `OpenDrawer(drawerID As String, b As Boolean)`
- `ClearDrawerMainContent(drawerID As String)`
- `ClearDrawerSideContent(drawerID As String)`
- `ClearDrawerActions(drawerID As String)`
- `ToggleDrawer(drawerID As String)`
- `ForceCloseDrawer(drawerID As String)`
- `ShowSwal(s As String)`
- `ShowSwalError(message As String)`
- `ShowSwalSuccess(message As String)`
- `ShowSwalInfo(message As String)`
- `ShowSwalWarning(message As String)`
- `ShowSwalSuccessToast(message As String, time As Int)`
- `ShowSwalErrorToast(message As String, time As Int)`
- `ShowSwalWarningToast(message As String, time As Int)`
- `ShowSwalInfoToast(message As String, time As Int)`
- `ShowSwalSuccessNotification(message As String, time As Int)`
- `ShowSwalErrorNotification(message As String, time As Int)`
- `ShowSwalInfoNotification(message As String, time As Int)`
- `ShowSwalWarningNotification(message As String, time As Int)`
- `ShowSwalInputWait(title As String, message As String, okText As String, cancelText As String) As String`
- `ShowSwalInputWaitDefault(title As String, message As String, defaultText As String, okText As String, cancelText As String) As String`
- `ShowSwalTextAreaWaitDefault(title As String, message As String, defaultText As String, okText As String, cancelText As String) As String`
- `ShowSwalTextAreaRowsWaitDefault(title As String, message As String, defaultText As String, okText As String, cancelText As String, rows As String, width As String) As String`
- `ShowSwalConfirmWait(title As String, message As String, okText As String, cancelText As String) As Boolean`
- `ShowSwalAlertWait(title As String, message As String, okText As String) As Boolean`
- `ShowSwalInfoWait(title As String, message As String, okText As String) As Boolean`
- `ShowSwalSuccessWait(title As String, message As String, okText As String) As Boolean`
- `ShowSwalErrorWait(title As String, message As String, okText As String) As Boolean`
- `ShowSwalWarningWait(title As String, message As String, okText As String) As Boolean`
- `ParseHTML(sinput As String) As List`
- `ParseTree(Rootx As Map)`
- `PlaceholderImage As String`
- `GetIDFromEvent(e As BANanoEvent) As String`
- `GetIDText(id As String) As String`
- `FuzzySearch(lst As List, searchFor As String) As List`
- `LZCompressString(source As String) As Object`
- `LZDeCompressString(source As String) As Object`
- `SetTimeOut(Module As Object, MethodName As String, delay As Int, args As List) As Int`
- `ClearTimeOut(i As Int)`
- `ClearInterval(i As Int)`
- `SetInterval(Module As Object, MethodName As String, seconds As Int, args As List) As Int`
- `ShowBrowserNotification(Title As String, Desc As String, Url As String, Icon As String, Image As String, Vibrate As Boolean, Seconds As Int)`
- `AddDataModel(TableName As String, PrimaryKey As String, AutoIncrement As Boolean)`
- `AddDataModelStrings(TableName As String, FieldNames As List)`
- `AddDataModelLongTexts(TableName As String, FieldNames As List)`
- `AddDataModelIntegers(TableName As String, FieldNames As List)`
- `AddDataModelDoubles(TableName As String, FieldNames As List)`
- `AddDataModelBlobs(TableName As String, FieldNames As List)`
- `AddDataModelBooleans(TableName As String, FieldNames As List)`
- `AddDataModelFiles(TableName As String, FieldNames As List)`
- `AddDataModelDates(TableName As String, FieldNames As List)`
- `AddDataModelFromPocketBase(tblName As String, flds As Map)`
- `AddDataModelFromMySQL(tblm As Map)`
- `AddDataModelFrom(targetTable As String, sourceTable As String)`
- `OpenPocketBase(url As String, autoCancellation As Boolean) As BANanoObject`
- `PagePause`
- `PageResume`
- `GetMapFromEventDetail(e As BANanoEvent) As Map`
- `CopyToClipboard(txt As String)`
- `CopyFromClipBoard As String`
- `UsesCSVParser`
- `UsesJSONEditor`
- `UsesJSONTree`
- `UsesTrendCharts`
- `UsesTreeView`
- `UsesContextMenu`
- `UsesBarCode`
- `UsesEvoCalendar`
- `UsesFullCalendar`
- `UsesAES`
- `UsesEncryption`
- `UsesClient`
- `UsesToastChart`
- `UsesWebCharts`
- `UsesPouchDB`
- `UsesSwiper`
- `UsesFontAwesomePicker`
- `UsesMultiSelect`
- `UsesInfoBox`
- `UsesJSONQuery`
- `UsesMath`
- `AddDynamicCode(codeLink As String, codeJS As String)`
- `RunDynamicCode(codelink As String)`
- `ClearDynamicEvents`
- `AddMyLayoutFile(tempID As String, fileName As String)`
- `AddMyLayout(tempID As String, tempHTML As String)`
- `ClearMyLayout(tempID As String)`
- `LoadMyLayout(targetID As String, tempID As String, content As Map) As Int`
- `LoadMyLayoutPrepend(targetID As String, tempID As String, content As Map) As Int`
- `GetMyViews(tempID As String, pos As Int, content As Map) As Object`
- `GetMyViewsOnly(tempID As String, pos As Int) As Object`
- `SetMyTag(be As BANanoElement, xtag As Object)`
- `GetMyTag(elID As String) As Object`
- `GetMyPos(elID As String) As String`
- `ListToTree(list As List, idKey As String, parentKey As String, childrenKey As String) As List`
- `TreeToList(tree As List, idKey As String, parentKey As String, childrenKey As String) As List`
- `GetBranch(pRecords As List, sRootId As String, sIdKey As String, sParentKey As String) As List`
- `ResetValidation`
- `Validate(response As Boolean)`
- `IsValid As Boolean`
- `ClearPageView`
- `IndexFromEventID(eID As String) As String`
- `readAsText(fr As Map) As BANanoPromise`
- `readAsBinaryString(fr As Map) As BANanoPromise`
- `readAsDataURL(fr As Map) As BANanoPromise`
- `readAsArrayBuffer(fr As Map) As BANanoPromise`
- `readAsDataURLFromBlob(blb As Map) As BANanoPromise`
- `GetBase64ImageFromURLWait(url As String) As String`
- `readAsJsonWait(fr As Map) As Object`
- `readAsTextWait(fr As Map) As String`
- `readAsBinaryStringWait(fr As Map) As String`
- `readAsDataURLWait(fr As Map) As String`
- `readAsArrayBufferWait(fr As Map) As String`
- `ProgressDone(currentCount As Long, totalCount As Long) As Int`
- `GetFileFromEvent(e As BANanoEvent) As Map`
- `GetFilesFromEvent(e As BANanoEvent) As List`
- `AddJavaScriptModuleURL(urlLink As String, bAsync As Boolean)`
- `AddJavaScriptURL(urlLink As String, bAsync As Boolean)`
- `AddGoogleAdSenseURL(urlLink As String)`
- `AddCSSURL(urlLink As String, bAsync As Boolean)`
- `ImportCSV(Module As Object, event As String, content As String, delimiter As String, hasHeader As Boolean, dynamicTyping As Boolean, encoding As String)`
- `DownloadGoogleSheet(Module As Object, event As String, urlLink As String, hasHeader As Boolean, dynamicTyping As Boolean)`
- `GetString(m As Map, fld As String) As String`
- `GetBoolean(m As Map, fld As String) As Boolean`
- `GetInt(m As Map, fld As String) As Int`
- `GetDouble(m As Map, fld As String) As Double`
- `GetLong(m As Map, fld As String) As Long`
- `UploadFileWait(fileO As Map) As FileObject`
- `UploadFileOptionsWait(fileO As Map, targetPath As String, bRename As String) As FileObject`
- `UploadFileRenameToWait(fileO As Map, targetPath As String, newFileName As String) As FileObject`
- `GetFileDetails(fileObj As Map) As FileObject`
- `PocketBase_DateTime(url As String) As Map`
- `GetClientIP As String`
- `compressBase64(s As String) As String`
- `decompressBase64(s As String) As String`
- `GetAddressFromLatLon(dLat As Double, dLon As Double, limitTo As Int) As Address`
- `isValidEmail(s As String) As Boolean`
- `isStrongPassword(s As String) As Boolean`
- `PageViewToFullScreenHeight(otherElements As List)`
- `ListOfMapsSort(lst As List, orderBy As String, ascdesc As Boolean) As List`
- `GetQueryString As Map`
- `URLQueryStringFromMap(params As Map) As String`
- `NavigateToRootWithParams(params As Map)`
- `NavigateToRootWithParamsSelf(params As Map)`
- `NavigateToRootWithParamsSelfChange(params As Map)`
- `NavigateTo(url As String, params As Map)`
- `DownloadPDF(pdfPath As String, pdfName As String, DownloadPdfName As String)`
- `DownloadFileByURLNewName(url As String, pdfName As String, DownloadPdfName As String)`
- `DownloadBlob(blob As Object, fileName As String)`
- `DownloadFileByURL(urlLink As String)`
- `GetHTML(id As String) As String`
- `Download(content As String, FileName As String)`
- `DownloadText2File(content As String, fileName As String)`
- `DownloadAsZip(content As String, FileName As String, ZipFileName As String)`
- `GetFileFromAsset(path As String, name As String) As BANanoObject`
- `FetchAsFile(path As String, name As String) As BANanoObject`
- `FetchAsFileFromURL(url As String, name As String) As BANanoObject`
- `Text2FileObject(contents As String, fn As String) As BANanoObject`
- `JoinIfNotBlank(Delim As String, lst As List) As String`
- `GetMyGeoPosition As BANanoGeoPosition`
- `HideFullPhoneNumber(PhoneNumber As String) As String`
- `SetMxAuto(b As Boolean)`
- `SetMaxWidth(smw As String)`
- `RemoveClass(s As String)`
- `AddClass(s As String)`
- `AddStyle(k As String, v As String)`
- `AddAttribute(k As String, v As String)`
- `GetElementFromArray(eID As String) As BANanoElement`
- `EnsureVisibleByID(sID As String)`
- `GetCommonValues(list1 As List, list2 As List) As List`
- `ListHasAnyCommonValues(list1 As List, list2 As List) As Boolean`
- `ScrollToTop`
- `GetCheckedValueByName(sName As String) As List`
- `SetSEO(stitle As String, sdescription As String)`
- `OnWindowResize(Module As Object, MethodName As String)`
- `GetTableColumnID(tblName As String, colName As String) As String`
- `ReadConfiguration(fn As String) As Map`

## SDUI5Aura

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Size` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setTypeOf(s As String)`
- `getTypeOf As String`
- `getTextColor As String`
- `getBackgroundColor As String`
- `setBackgroundColor(s As String)`
- `setTextColor(s As String)`
- `setSize(s As String)`
- `getSize As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`

## SDUI5Avatar

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `AvatarType` | `String` |
| `AvatarColor` | `Boolean` |
| `Image` | `String` |
| `Mask` | `String` |
| `ChatImage` | `Boolean` |
| `Placeholder` | `String` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `HasBadge` | `Boolean` |
| `Badge` | `String` |
| `BadgeColor` | `String` |
| `BadgePosition` | `String` |
| `BadgeSize` | `String` |
| `BadgeVisible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Size` | `String` |
| `OnlineStatus` | `Boolean` |
| `Online` | `Boolean` |
| `OnlineColor` | `String` |
| `Ring` | `Boolean` |
| `RingColor` | `String` |
| `RingOffset` | `String` |
| `RingOffsetColor` | `String` |
| `Activator` | `Boolean` |
| `PopOverTarget` | `String` |
| `RoundedField` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasBadge(b As Boolean)`
- `getHasBadge As Boolean`
- `setAvatarColor(b As Boolean)`
- `getAvatarColor As Boolean`
- `setPopOverTarget(s As String)`
- `getPopOverTarget As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setBadgeSize(s As String)`
- `setBadgeVisible(b As Boolean)`
- `getBadgeSize As String`
- `getBadgeVisible As Boolean`
- `setBadge(s As String)`
- `setBadgeColor(s As String)`
- `setBadgePosition(s As String)`
- `getBadge As String`
- `getBadgeColor As String`
- `getBadgePosition As String`
- `setTextSize(s As String)`
- `getTextSize As String`
- `setAvatarType(s As String)`
- `setBackgroundColor(s As String)`
- `setSize(s As String)`
- `setImage(s As String)`
- `setSrc(s As String)`
- `setMask(s As String)`
- `setOnline(b As Boolean)`
- `setOnlineColor(s As String)`
- `setOnlineStatus(b As Boolean)`
- `setPlaceholder(s As String)`
- `setRing(b As Boolean)`
- `setRingColor(s As String)`
- `setRingOffset(s As String)`
- `setRingOffsetColor(s As String)`
- `setTextColor(s As String)`
- `getAvatarType As String`
- `getBackgroundColor As String`
- `getSize As String`
- `getImage As String`
- `getSrc As String`
- `getMask As String`
- `getOnline As Boolean`
- `getOnlineColor As String`
- `getOnlineStatus As Boolean`
- `getPlaceholder As String`
- `getRing As Boolean`
- `getRingColor As String`
- `getRingOffset As String`
- `getRingOffsetColor As String`
- `getTextColor As String`
- `getParentID As String`
- `setActivator(b As Boolean)`
- `setRoundedField(b As Boolean)`
- `getActivator As Boolean`
- `getRoundedField As Boolean`
- `setChatImage(b As Boolean)`
- `getChatImage As Boolean`

## SDUI5AvatarGroup

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `RawImages` | `String` |
| `Mask` | `String` |
| `Size` | `String` |
| `Space` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setMask(s As String)`
- `getMask As String`
- `setSize(s As String)`
- `getSize As String`
- `setImages(s As String)`
- `getImages As String`
- `Clear`
- `setSpace(s As String)`
- `getSpace As String`
- `getParentID As String`

## SDUI5Badge

### Events

- `Click(e As BANanoEvent)`
- `LeftClick(e As BANanoEvent)`
- `RightClick(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `UseSpan` | `Boolean` |
| `Text` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `BackgroundColor` | `String` |
| `Dash` | `Boolean` |
| `Ghost` | `Boolean` |
| `Outline` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `LeftIcon` | `String` |
| `LeftIconColor` | `String` |
| `LeftIconSize` | `String` |
| `LeftImage` | `String` |
| `LeftImageSize` | `String` |
| `RightIcon` | `String` |
| `RightIconColor` | `String` |
| `RightIconSize` | `String` |
| `RightImage` | `String` |
| `RightImageSize` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `HasLeftIcon` | `Boolean` |
| `HasLeftImage` | `Boolean` |
| `HasRightIcon` | `Boolean` |
| `HasRightImage` | `Boolean` |
| `Soft` | `Boolean` |
| `IndicatorItem` | `Boolean` |
| `IndicatorPosition` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasLeftImage(b As Boolean)`
- `getHasLeftImage As Boolean`
- `setHasLeftIcon(b As Boolean)`
- `getHasLeftIcon As Boolean`
- `setHasRightIcon(b As Boolean)`
- `getHasRightIcon As Boolean`
- `setHasRightImage(b As Boolean)`
- `getHasRightImage As Boolean`
- `setLeftImage(s As String)`
- `setLeftImageSize(s As String)`
- `setRightImage(s As String)`
- `setRightImageSize(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getLeftImage As String`
- `getLeftImageSize As String`
- `getRightImage As String`
- `getRightImageSize As String`
- `getRounded As String`
- `getShadow As String`
- `setBackgroundColor(s As String)`
- `setColor(s As String)`
- `setDash(b As Boolean)`
- `setGhost(b As Boolean)`
- `setHeight(s As String)`
- `setLeftIcon(s As String)`
- `setLeftIconColor(s As String)`
- `setLeftIconSize(s As String)`
- `setOutline(b As Boolean)`
- `setRightIcon(s As String)`
- `setRightIconColor(s As String)`
- `setRightIconSize(s As String)`
- `setSize(s As String)`
- `setSoft(b As Boolean)`
- `setTextColor(s As String)`
- `setTextSize(s As String)`
- `setUseSpan(b As Boolean)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getColor As String`
- `getDash As Boolean`
- `getGhost As Boolean`
- `getHeight As String`
- `getLeftIcon As String`
- `getLeftIconColor As String`
- `getLeftIconSize As String`
- `getOutline As Boolean`
- `getRightIcon As String`
- `getRightIconColor As String`
- `getRightIconSize As String`
- `getSize As String`
- `getSoft As Boolean`
- `getTextColor As String`
- `getTextSize As String`
- `getUseSpan As Boolean`
- `getWidth As String`
- `setIndicatorPosition(s As String)`
- `setIndicatorItem(b As Boolean)`
- `getIndicatorPosition As String`
- `getIndicatorItem As Boolean`
- `getParentID As String`

## SDUI5BankCard

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `BankName` | `String` |
| `CardNumber` | `String` |
| `CardHolder` | `String` |
| `ExpiresMonth` | `String` |
| `ExpiresYear` | `String` |
| `CardBrand` | `String` |
| `TextColor` | `Color` |
| `GradientActive` | `Boolean` |
| `Gradient` | `String` |
| `GradientColor1` | `Color` |
| `GradientColor2` | `Color` |
| `BackgroundColor` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBankName(s As String)`
- `getBankName As String`
- `setCardNumber(s As String)`
- `getCardNumber As String`
- `setCardHolder(s As String)`
- `getCardHolder As String`
- `setExpiresMonth(s As String)`
- `getExpiresMonth As String`
- `setExpiresYear(s As String)`
- `getExpiresYear As String`
- `setCardBrand(s As String)`
- `getCardBrand As String`
- `setTextColor(s As String)`
- `getTextColor As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`
- `setGradientActive(b As Boolean)`
- `getGradientActive As Boolean`
- `setGradient(s As String)`
- `getGradient As String`
- `setGradientColor1(s As String)`
- `getGradientColor1 As String`
- `setGradientColor2(s As String)`
- `getGradientColor2 As String`

## SDUI5BarCode

### Events

- `Valid(valid as Boolan)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Format` | `String` |
| `Value` | `String` |
| `Text` | `String` |
| `Background` | `String` |
| `DisplayValue` | `Boolean` |
| `Flat` | `Boolean` |
| `Font` | `String` |
| `FontBold` | `Boolean` |
| `FontItalic` | `Boolean` |
| `FontSize` | `Int` |
| `Height` | `Int` |
| `Width` | `Int` |
| `LineColor` | `String` |
| `Margin` | `Int` |
| `MarginBottom` | `Int` |
| `MarginLeft` | `Int` |
| `MarginRight` | `Int` |
| `MarginTop` | `Int` |
| `TextAlign` | `String` |
| `TextMargin` | `Int` |
| `TextPosition` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(s As String)`
- `getText As String`
- `setValue(text As String)`
- `getValue As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Refresh`
- `toBlob As Object`
- `ToDataURL As String`
- `setBackground(s As String)`
- `setDisplayValue(b As Boolean)`
- `setFlat(b As Boolean)`
- `setFont(s As String)`
- `setFontBold(b As Boolean)`
- `setFontItalic(b As Boolean)`
- `setFontSize(i As Int)`
- `setFormat(s As String)`
- `setHeight(i As Int)`
- `setLineColor(s As String)`
- `setMargin(i As Int)`
- `setMarginBottom(i As Int)`
- `setMarginLeft(i As Int)`
- `setMarginRight(i As Int)`
- `setMarginTop(i As Int)`
- `setTextAlign(s As String)`
- `setTextMargin(i As Int)`
- `setTextPosition(s As String)`
- `setWidth(i As Int)`
- `getBackground As String`
- `getDisplayValue As Boolean`
- `getFlat As Boolean`
- `getFont As String`
- `getFontBold As Boolean`
- `getFontItalic As Boolean`
- `getFontSize As Int`
- `getFormat As String`
- `getHeight As Int`
- `getLineColor As String`
- `getMargin As Int`
- `getMarginBottom As Int`
- `getMarginLeft As Int`
- `getMarginRight As Int`
- `getMarginTop As Int`
- `getTextAlign As String`
- `getTextMargin As Int`
- `getTextPosition As String`
- `getWidth As Int`

## SDUI5BarcodeReader

### Events

- `Click(e As BANanoEvent)`
- `ScanFailure(error As Object)`
- `ScanSuccess(decodedText As String, decodedResult As Map)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Camera` | `String` |
| `Fps` | `Int` |
| `Torch` | `Boolean` |
| `RememberLastUsedCamera` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `QrboxHeight` | `Int` |
| `QrboxWidth` | `Int` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Restart`
- `StopScanWait As Boolean`
- `Pause(shouldPauseVideo As Boolean)`
- `Resume`
- `StartScanWait As Boolean`
- `setCamera(s As String)`
- `setFps(i As Int)`
- `setHeight(s As String)`
- `setQrboxHeight(i As Int)`
- `setQrboxWidth(i As Int)`
- `setRememberLastUsedCamera(b As Boolean)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setTorch(b As Boolean)`
- `setWidth(s As String)`
- `getCamera As String`
- `getFps As Int`
- `getHeight As String`
- `getQrboxHeight As Int`
- `getQrboxWidth As Int`
- `getRememberLastUsedCamera As Boolean`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getTorch As Boolean`
- `getWidth As String`

## SDUI5BasicLabel

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TagType` | `String` |
| `HorizontalAnchor` | `String` |
| `VerticalAnchor` | `String` |
| `PositionStyle` | `String` |
| `BoxSizing` | `String` |
| `LineHeight` | `String` |
| `Left` | `String` |
| `Right` | `String` |
| `Top` | `String` |
| `Bottom` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Enabled` | `Boolean` |
| `Visible` | `Boolean` |
| `BorderSet` | `Boolean` |
| `BorderColor` | `Color` |
| `BorderWidth` | `String` |
| `BorderRadius` | `String` |
| `BorderStyle` | `String` |
| `Text` | `String` |
| `WrapText` | `Boolean` |
| `TextColor` | `Color` |
| `Alignment` | `String` |
| `BackgroundColor` | `String` |
| `FontAwesomeIcon` | `String` |
| `MaterialIcon` | `String` |
| `FontName` | `String` |
| `FontBold` | `Boolean` |
| `FontSize` | `String` |
| `FontItalic` | `Boolean` |
| `GradientActive` | `Boolean` |
| `Gradient` | `String` |
| `GradientColor1` | `Color` |
| `GradientColor2` | `Color` |
| `MarginLeft` | `String` |
| `MarginRight` | `String` |
| `MarginTop` | `String` |
| `MarginBottom` | `String` |
| `PaddingLeft` | `String` |
| `PaddingRight` | `String` |
| `PaddingTop` | `String` |
| `PaddingBottom` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `setText(s As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAlignment(s As String)`
- `setBackgroundColor(s As String)`
- `setBorderColor(c As String)`
- `setBorderRadius(s As String)`
- `setBorderSet(b As Boolean)`
- `setBorderStyle(s As String)`
- `setBorderWidth(s As String)`
- `setBottom(s As String)`
- `setBoxSizing(s As String)`
- `setFontBold(b As Boolean)`
- `setFontItalic(b As Boolean)`
- `setFontName(s As String)`
- `setFontSize(s As String)`
- `setHeight(s As String)`
- `setHorizontalAnchor(s As String)`
- `setLeft(s As String)`
- `setLineHeight(s As String)`
- `setMarginBottom(s As String)`
- `setMarginLeft(s As String)`
- `setMarginRight(s As String)`
- `setMarginTop(s As String)`
- `setPaddingBottom(s As String)`
- `setPaddingLeft(s As String)`
- `setPaddingRight(s As String)`
- `setPaddingTop(s As String)`
- `setRight(s As String)`
- `setTagType(s As String)`
- `setTextColor(c As String)`
- `setTop(s As String)`
- `setVerticalAnchor(s As String)`
- `setWidth(s As String)`
- `setWrapText(b As Boolean)`
- `getAlignment As String`
- `getBackgroundColor As String`
- `getBorderColor As Object`
- `getBorderRadius As String`
- `getBorderSet As Boolean`
- `getBorderStyle As String`
- `getBorderWidth As String`
- `getBottom As String`
- `getBoxSizing As String`
- `getFontBold As Boolean`
- `getFontItalic As Boolean`
- `getFontName As String`
- `getFontSize As String`
- `getHeight As String`
- `getHorizontalAnchor As String`
- `getLeft As String`
- `getLineHeight As String`
- `getMarginBottom As String`
- `getMarginLeft As String`
- `getMarginRight As String`
- `getMarginTop As String`
- `getPaddingBottom As String`
- `getPaddingLeft As String`
- `getPaddingRight As String`
- `getPaddingTop As String`
- `getRight As String`
- `getTagType As String`
- `getTextColor As Object`
- `getTop As String`
- `getVerticalAnchor As String`
- `getWidth As String`
- `getWrapText As Boolean`
- `setFontAwesomeIcon(s As String)`
- `getFontAwesomeIcon As String`
- `setMaterialIcon(s As String)`
- `getMaterialIcon As String`
- `setGradientActive(b As Boolean)`
- `getGradientActive As Boolean`
- `setGradient(s As String)`
- `getGradient As String`

## SDUI5BottomDrawer

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Open` | `Boolean` |
| `BackgroundColor` | `String` |
| `Breakpoints` | `String` |
| `InitialBreakpoint` | `String` |
| `Duration` | `Int` |
| `ShowHandle` | `Boolean` |
| `HandleBg` | `String` |
| `HandleShadow` | `String` |
| `MaxWidth` | `String` |
| `Width` | `String` |
| `Showbackdrop` | `Boolean` |
| `BackdropColor` | `String` |
| `Backdropdismiss` | `Boolean` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `OnEvent(event As String, methodName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackdropColor(s As String)`
- `setBackdropdismiss(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setBreakpoints(s As String)`
- `setDuration(i As Int)`
- `setHandleBg(s As String)`
- `setHandleShadow(s As String)`
- `setInitialBreakpoint(s As String)`
- `setMaxWidth(s As String)`
- `setOpen(b As Boolean)`
- `setShowHandle(b As Boolean)`
- `setShowbackdrop(b As Boolean)`
- `setWidth(s As String)`
- `Show`
- `ShowOnBreakPoint(bp As Double)`
- `Hide`
- `getBackdropColor As String`
- `getBackdropdismiss As Boolean`
- `getBackgroundColor As String`
- `getBreakpoints As String`
- `getDuration As Int`
- `getHandleBg As String`
- `getHandleShadow As String`
- `getInitialBreakpoint As String`
- `getMaxWidth As String`
- `getOpen As Boolean`
- `getShowHandle As Boolean`
- `getShowbackdrop As Boolean`
- `getWidth As String`

## SDUI5BottomNavigation

### Events

- `Change(value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ModelValue` | `String` |
| `ForegroundColor` | `String` |
| `BackgroundColor` | `String` |
| `BadgeColor` | `String` |
| `IconColor` | `String` |
| `ReplaceRoute` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setModelValue(v As String)`
- `getModelValue As String`
- `setForegroundColor(c As String)`
- `getForegroundColor As String`
- `setBackgroundColor(c As String)`
- `getBackgroundColor As String`
- `setBadgeColor(c As String)`
- `getBadgeColor As String`
- `setIconColor(c As String)`
- `getIconColor As String`
- `setReplaceRoute(b As Boolean)`
- `getReplaceRoute As Boolean`
- `SetOptions(OptionsList As List)`
- `AddButton(id As String, icon As String, title As String, badge As String)`
- `AddButtonItem(parentId As String, id As String, icon As String, title As String, badge As String)`
- `RemoveButton(buttonId As String) As Boolean`
- `RemoveButtonItem(parentId As String, childId As String) As Boolean`
- `UpdateBadge(id As String, badgeValue As Object) As Boolean`
- `GetActive As String`
- `SetActive(id As String)`
- `Clear`
- `Refresh`
- `SetButtonDisabled(id As String, disabled As Boolean)`
- `SetButtonHidden(id As String, hidden As Boolean)`
- `GetHeight As Int`

## SDUI5BreadCrumbs

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `RawOptions` | `String` |
| `MaxWidth` | `String` |
| `TextSize` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setOptions(s As String)`
- `AddOption(k As String, v As String)`
- `getOptions As String`
- `Clear`
- `setMaxWidth(s As String)`
- `setTextSize(s As String)`
- `getMaxWidth As String`
- `getTextSize As String`

## SDUI5Browser

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `URL` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setURL(text As String)`
- `getURL As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHeight As String`
- `getWidth As String`

## SDUI5Button

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DockItem` | `Boolean` |
| `ButtonIcon` | `Boolean` |
| `Text` | `String` |
| `TextVisible` | `Boolean` |
| `TextSize` | `String` |
| `TextColor` | `String` |
| `Color` | `String` |
| `Badge` | `String` |
| `BadgeColor` | `String` |
| `BadgeSize` | `String` |
| `Active` | `Boolean` |
| `Tooltip` | `String` |
| `TooltipColor` | `String` |
| `TooltipOpen` | `Boolean` |
| `TooltipPosition` | `String` |
| `TooltipAlignment` | `String` |
| `BackgroundColor` | `String` |
| `Shape` | `String` |
| `Block` | `Boolean` |
| `Wide` | `Boolean` |
| `Dash` | `Boolean` |
| `Ghost` | `Boolean` |
| `JoinItem` | `Boolean` |
| `Activator` | `Boolean` |
| `PopOverTarget` | `String` |
| `RoundedField` | `Boolean` |
| `Link` | `Boolean` |
| `Loading` | `Boolean` |
| `Outline` | `Boolean` |
| `LeftIcon` | `String` |
| `LeftIconColor` | `String` |
| `IconSize` | `String` |
| `ResizeIconSize` | `Boolean` |
| `RightIcon` | `String` |
| `RightIconColor` | `String` |
| `Image` | `String` |
| `ImageHeight` | `String` |
| `ImageWidth` | `String` |
| `RightImage` | `String` |
| `RightImageHeight` | `String` |
| `RightImageWidth` | `String` |
| `Size` | `String` |
| `SizeLarge` | `String` |
| `SizeMedium` | `String` |
| `SizeSmall` | `String` |
| `SizeXLarge` | `String` |
| `Soft` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Shadow` | `String` |
| `IndicatorVisible` | `Boolean` |
| `IndicatorValue` | `String` |
| `IndicatorColor` | `String` |
| `IndicatorTextColor` | `String` |
| `IndicatorPosition` | `String` |
| `IndicatorSize` | `String` |
| `NoBadge` | `Boolean` |
| `NoIndicator` | `Boolean` |
| `NoLeftIcon` | `Boolean` |
| `NoLeftImage` | `Boolean` |
| `NoLoading` | `Boolean` |
| `NoRightIcon` | `Boolean` |
| `NoRightImage` | `Boolean` |
| `NoText` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `OnEvent(event As String, MethodName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `AddClass(className As String)`
- `AddAttr(k As String, v As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setTextVisible(b As Boolean)`
- `setTextSize(s As String)`
- `getTextSize As String`
- `getTextVisible As Boolean`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setNoBadge(b As Boolean)`
- `setNoIndicator(b As Boolean)`
- `setNoLeftIcon(b As Boolean)`
- `setNoLeftImage(b As Boolean)`
- `setNoLoading(b As Boolean)`
- `setNoRightIcon(b As Boolean)`
- `setNoRightImage(b As Boolean)`
- `setNoText(b As Boolean)`
- `getNoBadge As Boolean`
- `getNoIndicator As Boolean`
- `getNoLeftIcon As Boolean`
- `getNoLeftImage As Boolean`
- `getNoLoading As Boolean`
- `getNoRightIcon As Boolean`
- `getNoRightImage As Boolean`
- `getNoText As Boolean`
- `setButtonIcon(b As Boolean)`
- `getButtonIcon As Boolean`
- `RemoveIndicator`
- `RemoveBadge`
- `RemoveRightImage`
- `RemoveLeftIcon`
- `RemoveRightIcon`
- `RemoveText`
- `RemoveLeftImage`
- `setIndicatorVisible(b As Boolean)`
- `getIndicatorVisible As Boolean`
- `setIndicatorColor(s As String)`
- `setIndicatorPosition(s As String)`
- `setIndicatorSize(s As String)`
- `setIndicatorTextColor(s As String)`
- `setIndicatorValue(s As String)`
- `getIndicatorColor As String`
- `getIndicatorPosition As String`
- `getIndicatorSize As String`
- `getIndicatorTextColor As String`
- `getIndicatorValue As String`
- `setPopOverTarget(s As String)`
- `getPopOverTarget As String`
- `Focus`
- `setShadow(s As String)`
- `getShadow As String`
- `setIconSize(s As String)`
- `setResizeIconSize(b As Boolean)`
- `setLeftIcon(s As String)`
- `setLeftIconColor(s As String)`
- `setRightIcon(s As String)`
- `setRightIconColor(s As String)`
- `getIconSize As String`
- `getResizeIconSize As Boolean`
- `getLeftIcon As String`
- `getLeftIconColor As String`
- `getRightIcon As String`
- `getRightIconColor As String`
- `setTooltip(s As String)`
- `setTooltipColor(s As String)`
- `setTooltipOpen(b As Boolean)`
- `setTooltipPosition(s As String)`
- `setTooltipAlignment(s As String)`
- `getTooltip As String`
- `getTooltipColor As String`
- `getTooltipOpen As Boolean`
- `getTooltipPosition As String`
- `getTooltipAlignment As String`
- `getBadgeSize As String`
- `setBadgeSize(s As String)`
- `setActive(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setBlock(b As Boolean)`
- `setShape(s As String)`
- `getShape As String`
- `setColor(s As String)`
- `setDash(b As Boolean)`
- `setGhost(b As Boolean)`
- `setLeftImage(s As String)`
- `setLeftImageHeight(s As String)`
- `setLeftImageWidth(s As String)`
- `setImage(s As String)`
- `setImageHeight(s As String)`
- `setImageWidth(s As String)`
- `setLink(b As Boolean)`
- `setLoading(b As Boolean)`
- `setOutline(b As Boolean)`
- `setRightImage(s As String)`
- `setSize(s As String)`
- `setSizeLarge(s As String)`
- `setSizeMedium(s As String)`
- `setSizeSmall(s As String)`
- `setSizeXLarge(s As String)`
- `setSoft(b As Boolean)`
- `setTextColor(s As String)`
- `setWide(b As Boolean)`
- `getActive As Boolean`
- `getBackgroundColor As String`
- `getBlock As Boolean`
- `getColor As String`
- `getDash As Boolean`
- `getGhost As Boolean`
- `getImage As String`
- `getImageHeight As String`
- `getImageWidth As String`
- `getLink As Boolean`
- `getLoading As Boolean`
- `getOutline As Boolean`
- `getRightImage As String`
- `getSize As String`
- `getSizeLarge As String`
- `getSizeMedium As String`
- `getSizeSmall As String`
- `getSizeXLarge As String`
- `getSoft As Boolean`
- `getTextColor As String`
- `getWide As Boolean`
- `setLeftImageVisible(b As Boolean)`
- `setRightImageVisible(b As Boolean)`
- `setRightImageHeight(s As String)`
- `setRightImageWidth(s As String)`
- `getRightImageHeight As String`
- `getRightImageWidth As String`
- `setBadge(s As String)`
- `setBadgeColor(s As String)`
- `setBadgeVisible(b As Boolean)`
- `getBadge As String`
- `getBadgeColor As String`
- `getBadgeVisible As Boolean`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `getParentID As String`
- `setJoinItem(b As Boolean)`
- `getJoinItem As Boolean`
- `setDockItem(b As Boolean)`
- `getDockItem As Boolean`
- `setActivator(b As Boolean)`
- `setRoundedField(b As Boolean)`
- `getActivator As Boolean`
- `getRoundedField As Boolean`
- `setLeftIconVisible(b As Boolean)`
- `setRightIconVisible(b As Boolean)`
- `getLeftIconVisible As Boolean`
- `getRightIconVisible As Boolean`

## SDUI5Card

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Size` | `String` |
| `HoverGallery` | `Boolean` |
| `Image` | `String` |
| `ImagePosition` | `String` |
| `ImageFull` | `Boolean` |
| `ImageHeight` | `String` |
| `ImageWidth` | `String` |
| `ImageRoundedBox` | `Boolean` |
| `ImageShadow` | `String` |
| `ImageVisible` | `Boolean` |
| `ImageClasses` | `String` |
| `ImageCover` | `Boolean` |
| `ImageCenter` | `Boolean` |
| `ImageNoRepeat` | `Boolean` |
| `Side` | `Boolean` |
| `Title` | `String` |
| `TitleVisible` | `Boolean` |
| `TitleClasses` | `String` |
| `RawContent` | `String` |
| `BodyClasses` | `String` |
| `ContentClasses` | `String` |
| `Shrink` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `Dash` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `SMSide` | `Boolean` |
| `MDSide` | `Boolean` |
| `LGSide` | `Boolean` |
| `XLSide` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `ActionsVisible` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setImageCover(b As Boolean)`
- `getImageCover As Boolean`
- `setImageCenter(b As Boolean)`
- `getImageCenter As Boolean`
- `setImageNoRepeat(b As Boolean)`
- `getImageNoRepeat As Boolean`
- `setTitleClasses(s As String)`
- `getTitleClasses As String`
- `setHoverGallery(b As Boolean)`
- `getHoverGallery As Boolean`
- `setShrink(s As String)`
- `getShrink As String`
- `ContentAt As String`
- `setActionsVisible(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setContentClasses(s As String)`
- `setBodyClasses(s As String)`
- `getBodyClasses As String`
- `setImageClasses(s As String)`
- `getImageClasses As String`
- `setDash(b As Boolean)`
- `setHeight(s As String)`
- `setImage(s As String)`
- `setImageFull(b As Boolean)`
- `setImageHeight(s As String)`
- `setImagePosition(s As String)`
- `setImageRoundedBox(b As Boolean)`
- `setImageShadow(s As String)`
- `setImageVisible(b As Boolean)`
- `setImageWidth(s As String)`
- `setLGSide(b As Boolean)`
- `setMDSide(b As Boolean)`
- `setContent(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setSMSide(b As Boolean)`
- `setShadow(s As String)`
- `setSide(b As Boolean)`
- `setSize(s As String)`
- `setTextColor(s As String)`
- `setTitle(s As String)`
- `setTitleVisible(b As Boolean)`
- `setWidth(s As String)`
- `setXLSide(b As Boolean)`
- `getActionsVisible As Boolean`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getContentClasses As String`
- `getDash As Boolean`
- `getHeight As String`
- `getImage As String`
- `getImageFull As Boolean`
- `getImageHeight As String`
- `getImagePosition As String`
- `getImageRoundedBox As Boolean`
- `getImageShadow As String`
- `getImageVisible As Boolean`
- `getImageWidth As String`
- `getLGSide As Boolean`
- `getMDSide As Boolean`
- `getContent As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getSMSide As Boolean`
- `getShadow As String`
- `getSide As Boolean`
- `getSize As String`
- `getTextColor As String`
- `getTitle As String`
- `getTitleVisible As Boolean`
- `getWidth As String`
- `getXLSide As Boolean`

## SDUI5Carousel

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Direction` | `String` |
| `SnapItems` | `String` |
| `SpaceX` | `String` |
| `SpaceY` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `MinHeight` | `String` |
| `MaxHeight` | `String` |
| `Width` | `String` |
| `MinWidth` | `String` |
| `MaxWidth` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setDirection(s As String)`
- `setHeight(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setSnapItems(s As String)`
- `setSpaceX(s As String)`
- `setSpaceY(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getDirection As String`
- `getHeight As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getSnapItems As String`
- `getSpaceX As String`
- `getSpaceY As String`
- `getWidth As String`
- `setMaxHeight(s As String)`
- `setMaxWidth(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `getMaxHeight As String`
- `getMaxWidth As String`
- `getMinHeight As String`
- `getMinWidth As String`

## SDUI5CarouselItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Image` | `String` |
| `Refresh` | `Boolean` |
| `Relative` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `ImageHeight` | `String` |
| `ImageWidth` | `String` |
| `ImageRounded` | `String` |
| `ImageRoundedBox` | `Boolean` |
| `ImageShadow` | `String` |
| `NavigationButtons` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setRefresh(b As Boolean)`
- `getRefresh As Boolean`
- `setImageRounded(s As String)`
- `setImageRoundedBox(b As Boolean)`
- `setImageShadow(s As String)`
- `getImageRounded As String`
- `getImageRoundedBox As Boolean`
- `getImageShadow As String`
- `setImageHeight(s As String)`
- `setImageWidth(s As String)`
- `getImageHeight As String`
- `getImageWidth As String`
- `setHeight(s As String)`
- `setImage(s As String)`
- `setNavigationButtons(b As Boolean)`
- `setRelative(b As Boolean)`
- `setTypeOf(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getImage As String`
- `getNavigationButtons As Boolean`
- `getRelative As Boolean`
- `getTypeOf As String`
- `getWidth As String`

## SDUI5ChatBubble

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Placement` | `String` |
| `MessageFrom` | `String` |
| `MessageTime` | `String` |
| `Image` | `String` |
| `ImageSize` | `String` |
| `Message` | `String` |
| `Footer` | `String` |
| `Color` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `HeaderVisible` | `Boolean` |
| `ImageVisible` | `Boolean` |
| `FooterVisible` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setColor(s As String)`
- `setFooter(s As String)`
- `setFooterVisible(b As Boolean)`
- `setHeaderVisible(b As Boolean)`
- `setImage(s As String)`
- `setImageSize(s As String)`
- `setImageVisible(b As Boolean)`
- `setMessage(s As String)`
- `setMessageFrom(s As String)`
- `setMessageTime(s As String)`
- `setPlacement(s As String)`
- `setTextColor(s As String)`
- `getBackgroundColor As String`
- `getColor As String`
- `getFooter As String`
- `getFooterVisible As Boolean`
- `getHeaderVisible As Boolean`
- `getImage As String`
- `getImageSize As String`
- `getImageVisible As Boolean`
- `getMessage As String`
- `getMessageFrom As String`
- `getMessageTime As String`
- `getPlacement As String`
- `getTextColor As String`

## SDUI5ChatItem

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `FromAvatar` | `String` |
| `FromName` | `String` |
| `Message` | `String` |
| `DeliveryTime` | `String` |
| `TimeAgo` | `Boolean` |
| `Unread` | `String` |
| `UnreadColor` | `String` |
| `UnreadVisible` | `Boolean` |
| `HelpAvatar` | `String` |
| `HelpVisible` | `Boolean` |
| `AvatarShape` | `String` |
| `AvatarSize` | `String` |
| `BackgroundColor` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAvatarShape(s As String)`
- `setAvatarSize(s As String)`
- `setBackgroundColor(s As String)`
- `setDeliveryTime(s As String)`
- `setFromAvatar(s As String)`
- `setFromName(s As String)`
- `setHelpAvatar(s As String)`
- `setHelpVisible(b As Boolean)`
- `setMessage(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setTimeAgo(b As Boolean)`
- `setUnread(s As String)`
- `setUnreadColor(s As String)`
- `setUnreadVisible(b As Boolean)`
- `getAvatarShape As String`
- `getAvatarSize As String`
- `getBackgroundColor As String`
- `getDeliveryTime As String`
- `getFromAvatar As String`
- `getFromName As String`
- `getHelpAvatar As String`
- `getHelpVisible As Boolean`
- `getMessage As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getTimeAgo As Boolean`
- `getUnread As String`
- `getUnreadColor As String`
- `getUnreadVisible As Boolean`

## SDUI5CheckBox

### Events

- `Change(Value As Boolean)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `CheckBoxType` | `String` |
| `Legend` | `String` |
| `LegendColor` | `String` |
| `Label` | `String` |
| `LabelColor` | `String` |
| `TermsConditionsCaption` | `String` |
| `TermsConditionsUrl` | `String` |
| `PrivacyPolicyCaption` | `String` |
| `PrivacyPolicyUrl` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `Checked` | `Boolean` |
| `Value` | `String` |
| `CheckedColor` | `String` |
| `CheckedMarkColor` | `String` |
| `UncheckedColor` | `String` |
| `Hint` | `String` |
| `Indeterminate` | `Boolean` |
| `Required` | `Boolean` |
| `ThemeController` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setLabelColor(s As String)`
- `getLabelColor As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setValue(s As String)`
- `getValue As String`
- `setThemeController(b As Boolean)`
- `getThemeController As Boolean`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setCheckBoxType(s As String)`
- `getCheckBoxType As String`
- `setCheckedMarkColor(s As String)`
- `getCheckedMarkColor As String`
- `setChecked(b As Boolean)`
- `setCheckedColor(s As String)`
- `setColor(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setIndeterminate(b As Boolean)`
- `setLabel(s As String)`
- `setLegend(s As String)`
- `setRequired(b As Boolean)`
- `setSize(s As String)`
- `setUncheckedColor(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `getChecked As Boolean`
- `getCheckedColor As String`
- `getColor As String`
- `getHint As String`
- `getIndeterminate As Boolean`
- `getLabel As String`
- `getLegend As String`
- `getRequired As Boolean`
- `getSize As String`
- `getUncheckedColor As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `setPrivacyPolicyCaption(s As String)`
- `setPrivacyPolicyUrl(s As String)`
- `setTermsConditionsCaption(s As String)`
- `setTermsConditionsUrl(s As String)`
- `getPrivacyPolicyCaption As String`
- `getPrivacyPolicyUrl As String`
- `getTermsConditionsCaption As String`
- `getTermsConditionsUrl As String`

## SDUI5CheckBoxGroup

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `RawOptions` | `String` |
| `Selected` | `String` |
| `Color` | `String` |
| `CheckedColor` | `String` |
| `Size` | `String` |
| `GroupName` | `String` |
| `ColumnView` | `Boolean` |
| `LabelPosition` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Hint` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setSelected(s As String)`
- `AddOption(k As String, v As String)`
- `getSelected As String`
- `setColumnView(b As Boolean)`
- `setLabelPosition(s As String)`
- `getColumnView As Boolean`
- `getLabelPosition As String`
- `Clear`
- `setOptions(s As String)`
- `SetOptionsFromMap(m As Map)`
- `SetItemsChips(titems As Map)`
- `setHeight(s As String)`
- `getHeight As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `SetOptionsFromList(m As List)`
- `getOptions As String`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`
- `setBorder(b As Boolean)`
- `getBorder As Boolean`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setCheckedColor(s As String)`
- `setColor(s As String)`
- `setGroupName(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setSize(s As String)`
- `getSize As String`
- `getCheckedColor As String`
- `getColor As String`
- `getGroupName As String`
- `getHint As String`
- `getLabel As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `getValue As String`
- `setValue(s As String)`
- `setTypeOf(s As String)`
- `getTypeOf As String`

## SDUI5Client

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize`
- `isMobile As Boolean`
- `isMobileAndroid As Boolean`
- `isMobileIOS As Boolean`
- `getFingerprint As Object`
- `getSoftwareVersion As String`
- `getUserAgent As String`
- `getBrowser As String`
- `getBrowserVersion As String`
- `getBrowserMajorVersion As String`
- `isIE As Boolean`
- `isChrome As Boolean`
- `isFirefox As Boolean`
- `isSafari As Boolean`
- `isOpera As Boolean`
- `isMobileSafari As Boolean`
- `getEngine As String`
- `getEngineVersion As String`
- `getOS As String`
- `getOSVersion As String`
- `isWindows As Boolean`
- `isMac As Boolean`
- `isLinux As Boolean`
- `isUbuntu As Boolean`
- `isSolaris As Boolean`
- `getDevice As String`
- `getDeviceType As String`
- `getDeviceVendor As String`
- `getCPU As String`
- `isMobileMajor As Boolean`
- `isMobileOpera As Boolean`
- `isMobileWindows As Boolean`
- `isMobileBlackBerry As Boolean`
- `isIphone As Boolean`
- `isIpad As Boolean`
- `isIpod As Boolean`
- `getScreenPrint As String`
- `getColorDepth As String`
- `getCurrentResolution As String`
- `getAvailableResolution As String`
- `getDeviceXDPI As String`
- `getDeviceYDPI As String`
- `getPlugins As String`
- `isLocalStorage As Boolean`
- `isSessionStorage As Boolean`
- `isCookie As Boolean`
- `getTimeZone As String`
- `getLanguage As String`
- `SystemLanguage As String`

## SDUI5Code

### Events

- `Download(e As BANanoEvent)`
- `Refresh(e As BANanoEvent)`
- `Back(e As BANanoEvent)`
- `CustomButton(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Caption` | `String` |
| `Language` | `String` |
| `CodeType` | `String` |
| `ButtonSize` | `String` |
| `ButtonsOutlined` | `Boolean` |
| `HasDownload` | `Boolean` |
| `HasRefresh` | `Boolean` |
| `HasBack` | `Boolean` |
| `FileName` | `String` |
| `RawContent` | `String` |
| `TextSize` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setShadow(s As String)`
- `setButtonSize(s As String)`
- `getButtonSize As String`
- `setButtonsOutlined(b As Boolean)`
- `getButtonsOutlined As Boolean`
- `SetToolbarButtonBadge(btn As String, value As String)`
- `SetToolbarButtonBadgeColor(btn As String, value As String)`
- `SetToolbarButtonBadgeSize(btn As String, value As String)`
- `SetToolbarButtonBadgeRound(btn As String)`
- `SetToolbarButtonBadgeTextColor(btn As String, value As String)`
- `SetToolbarButtonTextColor(btn As String, value As String)`
- `SetToolbarButtonVisible(btn As String, value As Boolean)`
- `SetToolbarButtonColor(btn As String, value As String)`
- `SetToolbarButtonDisabled(btn As String, b As Boolean)`
- `SetToolbarButtonEnable(btn As String, b As Boolean)`
- `SetToolbarButtonLoading(btn As String, b As Boolean)`
- `setHasRefresh(b As Boolean)`
- `getHasRefresh As Boolean`
- `setHasBack(b As Boolean)`
- `getHasBack As Boolean`
- `setHasDownload(b As Boolean)`
- `MoveBackButton`
- `getHasDownload As Boolean`
- `getToolBarButtonID(btnID As String) As String`
- `AddToolbarButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `AddToolbarActionButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `SetToolbarButtonToolTip(btnID As String, tooltip As String, color As String, position As String)`
- `AddToolbarButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `SetToolbarButtonTextColorWhite(id As String)`
- `AddToolbarActionButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `AddToolbarFileUpload(btnID As String, sIcon As String, btnColor As String, bMultiple As Boolean) As SDUI5Button`
- `setCodeType(s As String)`
- `getCodeType As String`
- `setCaption(l As String)`
- `getCaption As String`
- `setLanguage(l As String)`
- `getLanguage As String`
- `setFileName(l As String)`
- `getFileName As String`
- `setTextSize(s As String)`
- `getTextSize As String`
- `setContent(s As String)`
- `getContent As String`
- `Clear`
- `AddCode(cl As String)`
- `PasteFromClipBoard`
- `CopyToClipboard(txt As String)`
- `RefreshRaw`
- `Refresh`
- `Download(FileName As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`

## SDUI5Collapse

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `GroupName` | `String` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconSize` | `String` |
| `Title` | `String` |
| `TitleBackgroundColor` | `String` |
| `TitleTextColor` | `String` |
| `TitleClass` | `String` |
| `RawContent` | `String` |
| `ContentBackgroundColor` | `String` |
| `ContentTextColor` | `String` |
| `ContentTextSize` | `String` |
| `ContentClass` | `String` |
| `Active` | `Boolean` |
| `RightIcon` | `String` |
| `JoinItem` | `Boolean` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `OpenClose` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setTitleClass(s As String)`
- `getTitleClass As String`
- `setContentClass(s As String)`
- `getContentClass As String`
- `LinkExisting`
- `ClearContent`
- `HideContent(skey As String)`
- `ShowContent(skey As String)`
- `setIcon(s As String)`
- `getIcon As String`
- `setIconColor(s As String)`
- `getIconColor As String`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setGroupName(s As String)`
- `getGroupName As String`
- `setActive(b As Boolean)`
- `getActive As Boolean`
- `setBackgroundColor(s As String)`
- `setBorderColor(s As String)`
- `setContentBackgroundColor(s As String)`
- `setContentTextColor(s As String)`
- `setContentTextSize(s As String)`
- `setJoinItem(b As Boolean)`
- `setOpenClose(s As String)`
- `setContent(s As String)`
- `setRightIcon(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `setTextColor(s As String)`
- `setTitle(s As String)`
- `setTitleBackgroundColor(s As String)`
- `setTitleTextColor(s As String)`
- `getBackgroundColor As String`
- `getBorderColor As String`
- `getContentBackgroundColor As String`
- `getContentTextColor As String`
- `getContentTextSize As String`
- `getJoinItem As Boolean`
- `getOpenClose As String`
- `getContent As String`
- `getRightIcon As String`
- `getRounded As String`
- `getShadow As String`
- `getTextColor As String`
- `getTitle As String`
- `getTitleBackgroundColor As String`
- `getTitleTextColor As String`
- `setBorder(b As Boolean)`
- `getBorder As Boolean`

## SDUI5Column

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Size` | `String` |
| `SizeSm` | `String` |
| `SizeMd` | `String` |
| `SizeLg` | `String` |
| `SizeXl` | `String` |
| `SizeXxl` | `String` |
| `OffsetSm` | `String` |
| `OffsetMd` | `String` |
| `OffsetLg` | `String` |
| `OffsetXl` | `String` |
| `OffsetXxl` | `String` |
| `Order` | `String` |
| `Text` | `String` |
| `TextAlign` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `CenterChildren` | `Boolean` |
| `AlignContent` | `String` |
| `AlignItems` | `String` |
| `AlignSelf` | `String` |
| `JustifyContent` | `String` |
| `JustifyItems` | `String` |
| `JustifySelf` | `String` |
| `PlaceContent` | `String` |
| `PlaceItems` | `String` |
| `PlaceSelf` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `RawBorderColor` | `String` |
| `RawBorderStyle` | `String` |
| `RawBorderWidth` | `String` |
| `RawBorderRadius` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAlignContent(s As String)`
- `setAlignItems(s As String)`
- `setAlignSelf(s As String)`
- `setJustifyContent(s As String)`
- `setJustifyItems(s As String)`
- `setJustifySelf(s As String)`
- `setPlaceContent(s As String)`
- `setPlaceItems(s As String)`
- `setPlaceSelf(s As String)`
- `getAlignContent As String`
- `getAlignItems As String`
- `getAlignSelf As String`
- `getJustifyContent As String`
- `getJustifyItems As String`
- `getJustifySelf As String`
- `getPlaceContent As String`
- `getPlaceItems As String`
- `getPlaceSelf As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setBackgroundColor(s As String)`
- `setHeight(s As String)`
- `setOffsetLg(s As String)`
- `setOffsetMd(s As String)`
- `setOffsetSm(s As String)`
- `setOffsetXl(s As String)`
- `setOffsetXxl(s As String)`
- `getOffsetXxl As String`
- `setOrder(s As String)`
- `setSize(s As String)`
- `setSizeLg(s As String)`
- `setSizeMd(s As String)`
- `setSizeSm(s As String)`
- `setSizeXl(s As String)`
- `setSizeXxl(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHeight As String`
- `getOffsetLg As String`
- `getOffsetMd As String`
- `getOffsetSm As String`
- `getOffsetXl As String`
- `getOrder As String`
- `getSize As String`
- `getSizeLg As String`
- `getSizeMd As String`
- `getSizeSm As String`
- `getSizeXl As String`
- `getSizeXxl As String`
- `getTextColor As String`
- `getWidth As String`
- `GetComputedWidth As String`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setBorderStyle(s As String)`
- `getBorderStyle As String`
- `setBorderWidth(s As String)`
- `getBorderWidth As String`
- `setBorderRadius(s As String)`
- `getBorderRadius As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`
- `setTextAlign(s As String)`
- `getTextAlign As String`
- `Clear`
- `Append(s As String)`
- `RemoveClass(s As String)`
- `AddClass(s As String)`
- `AddStyle(k As String, v As String)`
- `AddAttribute(k As String, v As String)`

## SDUI5Component

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TagName` | `String` |
| `Text` | `String` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `BackgroundColor` | `String` |
| `BackgroundImage` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `Clear`
- `Append(tmp As String)`
- `SetHTML(sHTML As String)`
- `LinkExisting`
- `getHere As String`
- `AddAttr(attr As String, text As String)`
- `AddDataAttr(attr As String, text As String)`
- `GetDataAttr(attr As String) As String`
- `GetAttr(attr As String) As String`
- `AddClass(text As String)`
- `RemoveClass(text As String)`
- `AddAttrMap(ms As Map)`
- `RemoveAttr(attr As String)`
- `AddStyleMap(ms As Map)`
- `AddStyle(k As String, v As String)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `ResponsiveClass(className As String, xs As Boolean, sm As Boolean, md As Boolean, lg As Boolean)`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundImage(s As String)`
- `getBackgroundImage As String`
- `setTagName(s As String)`
- `getTagName As String`
- `setTextSize(s As String)`
- `getTextSize As String`
- `setBackgroundColor(s As String)`
- `setHeight(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHeight As String`
- `getTextColor As String`
- `getWidth As String`
- `getParentID As String`
- `setText(s As String)`
- `getText As String`

## SDUI5Container

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `BackgroundImage` | `String` |
| `Container` | `Boolean` |
| `PageView` | `Boolean` |
| `ContainerFluid` | `Boolean` |
| `ContainerSm` | `Boolean` |
| `ContainerMd` | `Boolean` |
| `ContainerLg` | `Boolean` |
| `ContainerXl` | `Boolean` |
| `ContainerXxl` | `Boolean` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `CenterChildren` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `MaxHeight` | `String` |
| `MaxWidth` | `String` |
| `MinHeight` | `String` |
| `MinWidth` | `String` |
| `TextAlign` | `String` |
| `Visible` | `Boolean` |
| `GradientActive` | `Boolean` |
| `Gradient` | `String` |
| `GradientColor1` | `Color` |
| `GradientColor2` | `Color` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `RawBorderColor` | `String` |
| `RawBorderStyle` | `String` |
| `RawBorderWidth` | `String` |
| `RawBorderRadius` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setPageView(b As Boolean)`
- `getPageView As Boolean`
- `setBackgroundImage(s As String)`
- `getBackgroundImage As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setBackgroundColor(s As String)`
- `setContainerFluid(b As Boolean)`
- `setContainerLg(b As Boolean)`
- `setContainerMd(b As Boolean)`
- `setContainerSm(b As Boolean)`
- `setContainerXl(b As Boolean)`
- `setContainerXxl(b As Boolean)`
- `setHeight(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getContainerFluid As Boolean`
- `getContainerLg As Boolean`
- `getContainerMd As Boolean`
- `getContainerSm As Boolean`
- `getContainerXl As Boolean`
- `getContainerXxl As Boolean`
- `getHeight As String`
- `getTextColor As String`
- `getWidth As String`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setBorderStyle(s As String)`
- `getBorderStyle As String`
- `setBorderWidth(s As String)`
- `getBorderWidth As String`
- `setBorderRadius(s As String)`
- `getBorderRadius As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`
- `setTextAlign(s As String)`
- `getTextAlign As String`
- `SetRowStyles(r As Int, styleNames As Map)`
- `SetRowClasses(r As Int, classNames As List)`
- `SetRCClasses(r As Int, c As Int, classNames As List)`
- `SetRCStyles(r As Int, c As Int, styleNames As Map)`
- `SetRCSizes(r As Int, c As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int)`
- `SetRCMargin(r As Int, c As Int, gma As String, gmt As String, gmb As String, gml As String, gmr As String, gmx As String, gmy As String)`
- `SetRCPadding(r As Int, c As Int, gpa As String, gpt As String, gpb As String, gpl As String, gpr As String, gpx As String, gpy As String)`
- `BuildGrid`
- `NextRow As Int`
- `ThisRow As Int`
- `Row(r As Int) As SDUI5Container`
- `LinkExisting`
- `RowID(r As Int) As String`
- `CellID(r As Int, c As Int) As String`
- `Cell(r As Int, c As Int) As SDUI5Container`
- `AddRows1 As SDUI5Container`
- `AddRows2 As SDUI5Container`
- `AddRows3 As SDUI5Container`
- `AddRows4 As SDUI5Container`
- `AddRows5 As SDUI5Container`
- `AddRows6 As SDUI5Container`
- `AddRows7 As SDUI5Container`
- `AddRows8 As SDUI5Container`
- `AddRows9 As SDUI5Container`
- `AddRows10 As SDUI5Container`
- `AddRows11 As SDUI5Container`
- `AddRows12 As SDUI5Container`
- `AddRows(iRows As Int) As SDUI5Container`
- `AddColumns(iColumns As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int) As SDUI5Container`
- `AddColumnsOS(iColumns As Int, osxs As Int, osm As Int, omd As Int, olg As Int, oxl As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int) As SDUI5Container`
- `AddColumns3x4 As SDUI5Container`
- `AddColumns4x3 As SDUI5Container`
- `AddColumns2x6 As SDUI5Container`
- `AddColumns6x2 As SDUI5Container`
- `AddColumns5x2 As SDUI5Container`
- `AddColumns3x2 As SDUI5Container`
- `AddColumns11x1 As SDUI5Container`
- `AddColumns10x1 As SDUI5Container`
- `AddColumns9x1 As SDUI5Container`
- `AddColumns8x1 As SDUI5Container`
- `AddColumns7x1 As SDUI5Container`
- `AddColumns12x1 As SDUI5Container`
- `AddColumns8p4 As SDUI5Container`
- `AddColumns4p8 As SDUI5Container`
- `AddColumns1p11 As SDUI5Container`
- `AddColumns11p1 As SDUI5Container`
- `AddColumns2p10 As SDUI5Container`
- `AddColumns10p2 As SDUI5Container`
- `AddColumns3p9 As SDUI5Container`
- `AddColumns9p3 As SDUI5Container`
- `AddColumns3p6p3 As SDUI5Container`
- `AddColumns6p3p3 As SDUI5Container`
- `AddColumns7p5 As SDUI5Container`
- `AddColumns5p7 As SDUI5Container`
- `AddColumns12 As SDUI5Container`
- `AddColumns6 As SDUI5Container`
- `AddColumns2 As SDUI5Container`
- `AddColumns1 As SDUI5Container`
- `AddColumns3 As SDUI5Container`
- `AddColumns4 As SDUI5Container`
- `AddColumns5 As SDUI5Container`
- `AddColumns7 As SDUI5Container`
- `AddColumns8 As SDUI5Container`
- `AddColumns9 As SDUI5Container`
- `AddColumns10 As SDUI5Container`
- `AddColumns11 As SDUI5Container`
- `setMaxHeight(s As String)`
- `setMaxWidth(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `getMaxHeight As String`
- `getMaxWidth As String`
- `getMinHeight As String`
- `getMinWidth As String`
- `setContainer(b As Boolean)`
- `getContainer As Boolean`
- `CellHere(r As Int, c As Int) As String`
- `Clear`
- `Append(s As String)`
- `RemoveClass(s As String)`
- `AddClass(s As String)`
- `AddStyle(k As String, v As String)`
- `AddAttribute(k As String, v As String)`
- `setGradientActive(b As Boolean)`
- `getGradientActive As Boolean`
- `setGradient(s As String)`
- `getGradient As String`

## SDUI5ContextMenu

### Events

- `ItemClick(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Target` | `String` |
| `Size` | `String` |
| `Width` | `String` |
| `BackgroundColor` | `String` |
| `Horizontal` | `Boolean` |
| `IconHeight` | `String` |
| `IconWidth` | `String` |
| `ItemActiveColor` | `String` |
| `ItemColor` | `String` |
| `ItemFocusColor` | `String` |
| `ItemHoverColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `UpdateSettings`
- `AddItem(parentId As String, nodeId As String, iconUrl As String, label As String)`
- `Refresh`
- `Clear`
- `setBackgroundColor(s As String)`
- `setHorizontal(b As Boolean)`
- `setIconHeight(s As String)`
- `setIconWidth(s As String)`
- `setItemActiveColor(s As String)`
- `setItemColor(s As String)`
- `setItemFocusColor(s As String)`
- `setItemHoverColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setSize(s As String)`
- `setTarget(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHorizontal As Boolean`
- `getIconHeight As String`
- `getIconWidth As String`
- `getItemActiveColor As String`
- `getItemColor As String`
- `getItemFocusColor As String`
- `getItemHoverColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getSize As String`
- `getTarget As String`
- `getWidth As String`

## SDUI5Conversation

### Events

- `Reply(MessageID as string)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ChatId` | `String` |
| `ConversationType` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `FontSize` | `String` |
| `Incoming` | `Boolean` |
| `SenderImage` | `String` |
| `ImageShape` | `String` |
| `ImageSize` | `String` |
| `SenderName` | `String` |
| `SenderTime` | `String` |
| `Footer` | `String` |
| `Message` | `String` |
| `ReAction` | `String` |
| `ReplyId` | `String` |
| `ReplyMessage` | `String` |
| `FileMimeType` | `String` |
| `FileName` | `String` |
| `FilePreview` | `String` |
| `FileSize` | `String` |
| `FileUrl` | `String` |
| `Visible` | `Boolean` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `OnEvent(event As String, methodName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAvatarVisible(b As Boolean)`
- `setHeaderVisible(b As Boolean)`
- `setImageVisible(b As Boolean)`
- `setMessageVisible(b As Boolean)`
- `setPdfVisible(b As Boolean)`
- `setReactionVisible(b As Boolean)`
- `setVideoVisible(b As Boolean)`
- `getAvatarVisible As Boolean`
- `getHeaderVisible As Boolean`
- `getImageVisible As Boolean`
- `getMessageVisible As Boolean`
- `getPdfVisible As Boolean`
- `getReactionVisible As Boolean`
- `getVideoVisible As Boolean`
- `setImageSize(s As String)`
- `getImageSize As String`
- `setImageShape(s As String)`
- `getImageShape As String`
- `setBackgroundColor(s As String)`
- `setConversationType(s As String)`
- `setFileMimeType(s As String)`
- `setFileName(s As String)`
- `setFilePreview(s As String)`
- `setFileSize(s As String)`
- `setFileUrl(s As String)`
- `setFontSize(s As String)`
- `setFooter(s As String)`
- `setIncoming(b As Boolean)`
- `setMessage(s As String)`
- `setReplyId(s As String)`
- `setReplyMessage(s As String)`
- `setSenderImage(s As String)`
- `setSenderName(s As String)`
- `setSenderTime(s As String)`
- `setTextColor(s As String)`
- `getBackgroundColor As String`
- `getConversationType As String`
- `getFileMimeType As String`
- `getFileName As String`
- `getFilePreview As String`
- `getFileSize As String`
- `getFileUrl As String`
- `getFontSize As String`
- `getFooter As String`
- `getIncoming As Boolean`
- `getMessage As String`
- `getReplyId As String`
- `getReplyMessage As String`
- `getSenderImage As String`
- `getSenderName As String`
- `getSenderTime As String`
- `getTextColor As String`
- `setReAction(s As String)`
- `getReAction As String`
- `setChatId(s As String)`
- `getChatId As String`
- `setFooterVisible(b As Boolean)`
- `getFooterVisible As Boolean`

## SDUI5CountDown

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Value` | `String` |
| `Font` | `String` |
| `TextSize` | `String` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setValue(text As String)`
- `getValue As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `StartCountDown`
- `EndCountDown`
- `setFont(s As String)`
- `setTextSize(s As String)`
- `getFont As String`
- `getTextSize As String`

## SDUI5DatePickerTimeLine

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InitialSelectedDate` | `String` |
| `DaysCount` | `String` |
| `ItemWidth` | `String` |
| `ItemHeight` | `String` |
| `MonthColor` | `String` |
| `MonthFontSize` | `String` |
| `MonthFontWeight` | `String` |
| `DateColor` | `String` |
| `DateFontSize` | `String` |
| `DateFontWeight` | `String` |
| `DayColor` | `String` |
| `DayFontSize` | `String` |
| `DayFontWeight` | `String` |
| `SelectionColor` | `String` |
| `SelectedTextColor` | `String` |
| `ActiveDates` | `String` |
| `InActiveDates` | `String` |
| `DeActivatedColor` | `String` |
| `Direction` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `setActiveDates(s As String)`
- `setDateColor(s As String)`
- `setDateFontSize(s As String)`
- `setDateFontWeight(s As String)`
- `setDayColor(s As String)`
- `setDayFontSize(s As String)`
- `setDayFontWeight(s As String)`
- `setDaysCount(s As String)`
- `setDeActivatedColor(s As String)`
- `setDirection(s As String)`
- `setHeight(s As String)`
- `setInActiveDates(s As String)`
- `setInitialSelectedDate(s As String)`
- `setItemWidth(s As String)`
- `setItemHeight(s As String)`
- `setMonthColor(s As String)`
- `setMonthFontSize(s As String)`
- `setMonthFontWeight(s As String)`
- `setSelectedTextColor(s As String)`
- `setSelectionColor(s As String)`
- `setWidth(s As String)`
- `getActiveDates As String`
- `getDateColor As String`
- `getDateFontSize As String`
- `getDateFontWeight As String`
- `getDayColor As String`
- `getDayFontSize As String`
- `getDayFontWeight As String`
- `getDaysCount As String`
- `getDeActivatedColor As String`
- `getDirection As String`
- `getHeight As String`
- `getInActiveDates As String`
- `getInitialSelectedDate As String`
- `getItemWidth As String`
- `getItemHeight As String`
- `getMonthColor As String`
- `getMonthFontSize As String`
- `getMonthFontWeight As String`
- `getSelectedTextColor As String`
- `getSelectionColor As String`
- `getWidth As String`

## SDUI5Device

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DeviceType` | `String` |
| `Text` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(s As String)`
- `Clear`
- `getContentID As String`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setDeviceType(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getDeviceType As String`
- `getHeight As String`
- `getWidth As String`

## SDUI5Diff

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DiffType` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Image1` | `String` |
| `Image2` | `String` |
| `Text1` | `String` |
| `TextSize` | `String` |
| `Text1TextColor` | `String` |
| `Text1BackgroundColor` | `String` |
| `Text2` | `String` |
| `Text2TextColor` | `String` |
| `Text2BackgroundColor` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setDiffType(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `setImage1(s As String)`
- `setImage2(s As String)`
- `setTextSize(s As String)`
- `setText1(s As String)`
- `setText1BackgroundColor(s As String)`
- `setText1TextColor(s As String)`
- `setText2(s As String)`
- `setText2BackgroundColor(s As String)`
- `setText2TextColor(s As String)`
- `getDiffType As String`
- `getHeight As String`
- `getImage1 As String`
- `getImage2 As String`
- `getTextSize As String`
- `getText1 As String`
- `getText1BackgroundColor As String`
- `getText1TextColor As String`
- `getText2 As String`
- `getText2BackgroundColor As String`
- `getText2TextColor As String`
- `getWidth As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `setShadow(s As String)`
- `getShadow As String`

## SDUI5Divider

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `TextPlacement` | `String` |
| `Color` | `String` |
| `Direction` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setColor(s As String)`
- `setDirection(s As String)`
- `getColor As String`
- `getDirection As String`
- `setTextPlacement(s As String)`
- `getTextPlacement As String`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `getParentID As String`

## SDUI5Dock

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Size` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `setBackgroundColor(s As String)`
- `setSize(s As String)`
- `setTextColor(s As String)`
- `getBackgroundColor As String`
- `getSize As String`
- `getTextColor As String`

## SDUI5Drawer

### Events

- `Opened(Status As Boolean)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Open` | `Boolean` |
| `SmOpen` | `Boolean` |
| `MdOpen` | `Boolean` |
| `LgOpen` | `Boolean` |
| `XlOpen` | `Boolean` |
| `Overlay` | `Boolean` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `MinHeight` | `String` |
| `Width` | `String` |
| `MinWidth` | `String` |
| `RightSide` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `Rounded` | `String` |
| `RoundedTopLeft` | `String` |
| `RoundedTopRight` | `String` |
| `RoundedBottomLeft` | `String` |
| `RoundedBottomRight` | `String` |
| `Shadow` | `String` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setRounded(s As String)`
- `setRoundedBottomLeft(s As String)`
- `setRoundedBottomRight(s As String)`
- `setRoundedTopLeft(s As String)`
- `setRoundedTopRight(s As String)`
- `getRounded As String`
- `getRoundedBottomLeft As String`
- `getRoundedBottomRight As String`
- `getRoundedTopLeft As String`
- `getRoundedTopRight As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `getMinHeight As String`
- `getMinWidth As String`
- `ClearMainContent`
- `ClearSideContent`
- `ClearActions`
- `ForceClose`
- `setBackgroundColor(s As String)`
- `setWidth(s As String)`
- `setHeight(s As String)`
- `getWidth As String`
- `getHeight As String`
- `getBackgroundColor As String`
- `setLgOpen(b As Boolean)`
- `setMdOpen(b As Boolean)`
- `setOpen(b As Boolean)`
- `setOverlay(b As Boolean)`
- `setRightSide(b As Boolean)`
- `setSmOpen(b As Boolean)`
- `setXlOpen(b As Boolean)`
- `getLgOpen As Boolean`
- `getMdOpen As Boolean`
- `getOpen As Boolean`
- `getOverlay As Boolean`
- `getRightSide As Boolean`
- `getSmOpen As Boolean`
- `getXlOpen As Boolean`
- `OpenDrawer(b As Boolean)`
- `ToggleDrawer`

## SDUI5DrawerUser

### Events

- `Exit(event As BANanoEvent)`
- `Click(event As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `UserName` | `String` |
| `EmailAddress` | `String` |
| `Avatar` | `String` |
| `AvatarShape` | `String` |
| `AvatarSize` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAvatar(s As String)`
- `setAvatarShape(s As String)`
- `setAvatarSize(s As String)`
- `setEmailAddress(s As String)`
- `setUserName(s As String)`
- `getAvatar As String`
- `getAvatarShape As String`
- `getAvatarSize As String`
- `getEmailAddress As String`
- `getUserName As String`

## SDUI5DropDown

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Hover` | `Boolean` |
| `Open` | `Boolean` |
| `Placement` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHover(b As Boolean)`
- `setOpen(b As Boolean)`
- `setPlacement(s As String)`
- `getHover As Boolean`
- `getOpen As Boolean`
- `getPlacement As String`

## SDUI5DropZone

### Events

- `Complete(fileObj As Object)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Url` | `String` |
| `ParamName` | `String` |
| `AutoProcessQueue` | `Boolean` |
| `UploadMultiple` | `Boolean` |
| `AcceptedFiles` | `String` |
| `AddRemoveLinks` | `Boolean` |
| `Capture` | `String` |
| `DisablePreviews` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `MaxFilesize` | `Int` |
| `ParallelUploads` | `Int` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `ProcessQueue`
- `RemoveFile(fileObj As Object)`
- `RemoveAllFiles`
- `CancelUploads`
- `GetFiles As List`
- `Refresh`
- `setAutoProcessQueue(b As Boolean)`
- `getAutoProcessQueue As Boolean`
- `setAcceptedFiles(s As String)`
- `setAddRemoveLinks(b As Boolean)`
- `setCapture(s As String)`
- `setDisablePreviews(b As Boolean)`
- `setHeight(s As String)`
- `setMaxFilesize(i As Int)`
- `setParallelUploads(i As Int)`
- `setParamName(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setUploadMultiple(b As Boolean)`
- `setUrl(s As String)`
- `setWidth(s As String)`
- `getAcceptedFiles As String`
- `getAddRemoveLinks As Boolean`
- `getCapture As String`
- `getDisablePreviews As Boolean`
- `getHeight As String`
- `getMaxFilesize As Int`
- `getParallelUploads As Int`
- `getParamName As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getUploadMultiple As Boolean`
- `getUrl As String`
- `getWidth As String`

## SDUI5EasyMDE

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `getValue As String`
- `setValue(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`

## SDUI5EmojiMart

### Events

- `EmojiSelect(emoji As Map)`
- `ClickOutside(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `AutoFocus` | `Boolean` |
| `DynamicWidth` | `Boolean` |
| `EmojiButtonSize` | `Int` |
| `EmojiButtonsRadius` | `String` |
| `EmojiSize` | `Int` |
| `EmojiVersion` | `String` |
| `Icons` | `String` |
| `Locale` | `String` |
| `MaxFrequentRows` | `Int` |
| `NavPosition` | `String` |
| `NoCountryFlags` | `Boolean` |
| `NoResultsEmoji` | `String` |
| `PerLine` | `Int` |
| `PreviewEmoji` | `String` |
| `PreviewPosition` | `String` |
| `SearchPosition` | `String` |
| `SetOf` | `String` |
| `Skin` | `Int` |
| `SkinTonePosition` | `String` |
| `Theme` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `OnEvent(event As String, methodName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Refresh(Module As Object, SelectMethod As String, ClickOutSideMethod As String)`
- `LinkExisting`
- `setAutoFocus(b As Boolean)`
- `setDynamicWidth(b As Boolean)`
- `setEmojiButtonSize(i As Int)`
- `setEmojiButtonsRadius(s As String)`
- `setEmojiSize(i As Int)`
- `setEmojiVersion(s As String)`
- `setIcons(s As String)`
- `setLocale(s As String)`
- `setMaxFrequentRows(i As Int)`
- `setNavPosition(s As String)`
- `setNoCountryFlags(b As Boolean)`
- `setNoResultsEmoji(s As String)`
- `setPerLine(i As Int)`
- `setPreviewEmoji(s As String)`
- `setPreviewPosition(s As String)`
- `setSearchPosition(s As String)`
- `setSetOf(s As String)`
- `setSkin(i As Int)`
- `setSkinTonePosition(s As String)`
- `setTheme(s As String)`
- `getAutoFocus As Boolean`
- `getDynamicWidth As Boolean`
- `getEmojiButtonSize As Int`
- `getEmojiButtonsRadius As String`
- `getEmojiSize As Int`
- `getEmojiVersion As String`
- `getIcons As String`
- `getLocale As String`
- `getMaxFrequentRows As Int`
- `getNavPosition As String`
- `getNoCountryFlags As Boolean`
- `getNoResultsEmoji As String`
- `getPerLine As Int`
- `getPreviewEmoji As String`
- `getPreviewPosition As String`
- `getSearchPosition As String`
- `getSetOf As String`
- `getSkin As Int`
- `getSkinTonePosition As String`
- `getTheme As String`

## SDUI5EnjoyHint

### Events

- `EnjoyStarted(e As BANanoEvent)`
- `EnjoyEnded(e As BANanoEvent)`
- `EnjoySkip(e As BANanoEvent)`
- `EnjoyNext(e As BANanoEvent)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, EventName As String, bUnique As Boolean)`
- `SetDirection(dir As String)`
- `AddIntroStep(sDescription As String) As String`
- `JoinDescription(items As List) As String`
- `AddStep(eID As String,eDescription As String) As String`
- `AddStepAsIs(eID As String,eDescription As String) As String`
- `AddClick(eID As String,eDescription As String) As String`
- `AddClickAsIs(eID As String,eDescription As String) As String`
- `AddKeyPress(eID As String,eDescription As String) As String`
- `AddKeyPressAsIs(eID As String,eDescription As String) As String`
- `EndsOn(eID As String, Description As String)`
- `EndsOnAsIs(eID As String, Description As String)`
- `HideSkip(eID As String)`
- `HideSkipAsIs(eID As String)`
- `HideNext(eID As String)`
- `HideNextAsIs(eID As String)`
- `SetOnBeforeStart(eID As String, Module As Object, MethodName As String)`
- `SetNextButton(eID As String, Text As String)`
- `SetNextButtonAsIs(eID As String, Text As String)`
- `SetSkipButton(eID As String, Text As String)`
- `SetSkipButtonAsIs(eID As String, Text As String)`
- `SetCircle(eID As String, radius As Int)`
- `SetCircleAsIs(eID As String, radius As Int)`
- `Run(Module As Object)`
- `ResumeTour`
- `NextStep`
- `PreviousStep`
- `StopTour`
- `Destroy`
- `getCurrentStep As Int`
- `Trigger(eventName As String)`
- `getInstance As BANanoObject`

## SDUI5EvoCalendar

### Events

- `selectDate(event As Map, newDate As Object)`
- `selectEvent(event As Map, newEvent As Object)`
- `selectMonth(activeMonth As Object, monthIndex As Int)`
- `selectYear(activeYear As Int)`
- `destroy(event As Map)`
- `toggleSidebar(isOpen As Boolean)`
- `toggleEventList(isOpen As Boolean)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Theme` | `String` |
| `Language` | `String` |
| `Format` | `String` |
| `TitleFormat` | `String` |
| `EventHeaderFormat` | `String` |
| `CanAddEvent` | `Boolean` |
| `FirstDayOfWeek` | `String` |
| `EventDisplayDefault` | `Boolean` |
| `EventListToggler` | `Boolean` |
| `SidebarDisplayDefault` | `Boolean` |
| `SidebarToggler` | `Boolean` |
| `TodayHighlight` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `AddComponent`
- `Remove`
- `getID As String`
- `getHere As String`
- `setParentID(s As String)`
- `getParentID As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `Refresh`
- `selectYear(y As Object)`
- `selectDate(d As String)`
- `selectMonth(d As Object)`
- `getActiveDate As String`
- `getActiveEvents As List`
- `Clear`
- `AddEvent(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eType As String, eColor As String, bEveryYear As Boolean)`
- `AddHoliday(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eColor As String, bEveryYear As Boolean)`
- `AddBirthday(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eColor As String, bEveryYear As Boolean)`
- `AddEvent1(eventm As Map)`
- `setTheme(s As String)`
- `getTheme As String`
- `setLanguage(s As String)`
- `getLanguage As String`
- `setFormat(s As String)`
- `getFormat As String`
- `setTitleFormat(s As String)`
- `getTitleFormat As String`
- `setEventHeaderFormat(s As String)`
- `getEventHeaderFormat As String`
- `setFirstDayOfWeek(s As String)`
- `getFirstDayOfWeek As String`
- `setEventDisplayDefault(b As Boolean)`
- `getEventDisplayDefault As Boolean`
- `setEventListToggler(b As Boolean)`
- `getEventListToggler As Boolean`
- `setSidebarDisplayDefault(b As Boolean)`
- `getSidebarDisplayDefault As Boolean`
- `setSidebarToggler(b As Boolean)`
- `getSidebarToggler As Boolean`
- `setTodayHighlight(b As Boolean)`
- `getTodayHighlight As Boolean`
- `Destroy`
- `AddEventWithData(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eType As String, eColor As String, bEveryYear As Boolean, CustomData As Map)`
- `AddCalendarEvent(eventMap As Map)`
- `RemoveCalendarEvent(eventId As String)`
- `ToggleSidebar(bOpen As Boolean)`
- `ToggleEventList(bOpen As Boolean)`
- `setCanAddEvent(b As Boolean)`
- `getCanAddEvent As Boolean`

## SDUI5ExcelReport

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize`
- `InStr(sText As String, sFind As String) As Int`
- `AlphaNumeric(value As String) As String`
- `GetListFromMapKeys(m As Map, keys As List) As List`
- `AddColumn(colPosition As String, colName As String)`
- `SetColumn(ColName As String,fldValue As String)`
- `ClearColumns`
- `ClearRows`
- `SetRows(r As List)`
- `setStartRow(i As Int)`
- `getStartRow As Int`
- `setTemplateFile(s As String)`
- `getTemplateFile As String`
- `setSheetName(s As String)`
- `getSheetName As String`
- `setReportFileName(s As String)`
- `getReportFileName As String`
- `Execute`

## SDUI5FAIconPicker

### Events

- `Change(IconName As String)`
- `SelectionChange(Items As List)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DataUrl` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `BackgroundColor` | `String` |
| `IconsPerPage` | `String` |
| `Multiple` | `Boolean` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `getID As String`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `getIconClassName As String`
- `clearInput`
- `getIconSVG As String`
- `getSelectedIcons As List`
- `setMultiple(b As Boolean)`
- `getMultiple As Boolean`
- `setDataUrl(s As String)`
- `setHeight(s As String)`
- `setIconsPerPage(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `setWidth(s As String)`
- `getDataUrl As String`
- `getHeight As String`
- `getIconsPerPage As String`
- `getRounded As String`
- `getShadow As String`
- `getWidth As String`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`

## SDUI5Fab

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Color` | `String` |
| `OnIcon` | `String` |
| `OnTextColor` | `String` |
| `OffIcon` | `String` |
| `OffTextColor` | `String` |
| `ToastPlacement` | `String` |
| `DropdownPlacement` | `String` |
| `IconSize` | `String` |
| `Size` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `setColor(s As String)`
- `setDropdownPlacement(s As String)`
- `setIconSize(s As String)`
- `setOffIcon(s As String)`
- `setOffTextColor(s As String)`
- `setOnIcon(s As String)`
- `setOnTextColor(s As String)`
- `setSize(s As String)`
- `setToastPlacement(s As String)`
- `getColor As String`
- `getDropdownPlacement As String`
- `getIconSize As String`
- `getOffIcon As String`
- `getOffTextColor As String`
- `getOnIcon As String`
- `getOnTextColor As String`
- `getSize As String`
- `getToastPlacement As String`

## SDUI5FieldSet

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Legend` | `String` |
| `LegendVisible` | `Boolean` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `LabelVisible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `Height` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setHeight(s As String)`
- `setLabel(s As String)`
- `setLabelVisible(b As Boolean)`
- `setLegend(s As String)`
- `setLegendVisible(b As Boolean)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getHeight As String`
- `getLabel As String`
- `getLabelVisible As Boolean`
- `getLegend As String`
- `getLegendVisible As Boolean`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getWidth As String`

## SDUI5FileInput

### Events

- `Change(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Color` | `String` |
| `Ghost` | `Boolean` |
| `HideSelectorButton` | `Boolean` |
| `Hint` | `String` |
| `Required` | `Boolean` |
| `Size` | `String` |
| `Width` | `String` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Accept` | `String` |
| `Capture` | `String` |
| `Multiple` | `Boolean` |
| `ButtonSize` | `String` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconSize` | `String` |
| `ProgressValue` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `TriggerClick`
- `setCapture(s As String)`
- `getCapture As String`
- `setAccept(s As String)`
- `setButtonSize(s As String)`
- `setIcon(s As String)`
- `setIconColor(s As String)`
- `setIconSize(s As String)`
- `setMultiple(b As Boolean)`
- `setProgressValue(s As String)`
- `getAccept As String`
- `getButtonSize As String`
- `getIcon As String`
- `getIconColor As String`
- `getIconSize As String`
- `getMultiple As Boolean`
- `getProgressValue As String`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setHideSelectorButton(b As Boolean)`
- `getHideSelectorButton As Boolean`
- `setWidth(s As String)`
- `getWidth As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setColor(s As String)`
- `setGhost(b As Boolean)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setRequired(b As Boolean)`
- `setSize(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `getColor As String`
- `getGhost As Boolean`
- `getHint As String`
- `getLabel As String`
- `getRequired As Boolean`
- `getSize As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `ChangeSingle`
- `ChangeMultiple`
- `GetFiles As List`
- `GetFile As Map`
- `GetFileDataURL As String`
- `setValue(v As Object)`
- `getValue As Object`
- `Nullify`
- `IsBlank As Boolean`
- `ResetValidation`
- `CamCorder`
- `Microphone`
- `BackCamera`
- `FrontCamera`
- `AcceptVideosOnly`
- `AcceptImagesOnly`
- `AcceptJSON`
- `AcceptExcel`
- `AcceptPDF`
- `AccectWord`

## SDUI5Filter

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `RawOptions` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `ActiveColor` | `String` |
| `Shape` | `String` |
| `Size` | `String` |
| `Required` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setLabel(s As String)`
- `getLabel As String`
- `setRequired(b As Boolean)`
- `getRequired As Boolean`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setValue(s As String)`
- `getValue As String`
- `ResetValidation`
- `IsBlank As Boolean`
- `Clear`
- `AddOption(sKey As String, xValue As String)`
- `setOptions(s As String)`
- `SetOptionsFromMap(m As Map)`
- `getOptions As String`
- `setActiveColor(s As String)`
- `setColor(s As String)`
- `setShape(s As String)`
- `getActiveColor As String`
- `getColor As String`
- `getShape As String`
- `setSize(s As String)`
- `getSize As String`
- `setTypeOf(s As String)`
- `getTypeOf As String`

## SDUI5Footer

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Center` | `Boolean` |
| `Direction` | `String` |
| `DirectionOnSmall` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `ResponsiveClass(className As String, xs As Boolean, sm As Boolean, md As Boolean, lg As Boolean)`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setCenter(b As Boolean)`
- `setDirection(s As String)`
- `setDirectionOnSmall(s As String)`
- `setHeight(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getCenter As Boolean`
- `getDirection As String`
- `getDirectionOnSmall As String`
- `getHeight As String`
- `getTextColor As String`
- `getWidth As String`
- `getParentID As String`

## SDUI5FooterTitle

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `ResponsiveClass(className As String, xs As Boolean, sm As Boolean, md As Boolean, lg As Boolean)`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setTextColor(s As String)`
- `setTextSize(s As String)`
- `getTextColor As String`
- `getTextSize As String`
- `getParentID As String`

## SDUI5Form

### Events

- `Submit(e As BaNanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Name` | `String` |
| `AcceptCharset` | `String` |
| `Action` | `String` |
| `Autocomplete` | `String` |
| `Enctype` | `String` |
| `Method` | `String` |
| `Novalidate` | `Boolean` |
| `Rel` | `String` |
| `Target` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `Clear`
- `AddRC(r As Int, c As Int)`
- `CenterRC(r As Int, c As Int)`
- `PrepareRC`
- `SetRowStyles(r As Int, styleNames As Map)`
- `SetRowClasses(r As Int, classNames As List)`
- `SetRCClasses(r As Int, c As Int, classNames As List)`
- `SetRCStyles(r As Int, c As Int, styleNames As Map)`
- `SetRCSizes(r As Int, c As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int)`
- `SetRCMargin(r As Int, c As Int, gma As String, gmt As String, gmb As String, gml As String, gmr As String, gmx As String, gmy As String)`
- `SetRCPadding(r As Int, c As Int, gpa As String, gpt As String, gpb As String, gpl As String, gpr As String, gpx As String, gpy As String)`
- `BuildGridFromRC`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAcceptCharset(s As String)`
- `setAction(s As String)`
- `setAutocomplete(s As String)`
- `setEnctype(s As String)`
- `setMethod(s As String)`
- `setName(s As String)`
- `setNovalidate(b As Boolean)`
- `setRel(s As String)`
- `setTarget(s As String)`
- `getAcceptCharset As String`
- `getAction As String`
- `getAutocomplete As String`
- `getEnctype As String`
- `getMethod As String`
- `getName As String`
- `getNovalidate As Boolean`
- `getRel As String`
- `getTarget As String`
- `RowID(r As Int) As String`
- `CellID(r As Int, c As Int) As String`
- `CellHere(r As Int, c As Int) As String`
- `CellCenter(r As Int, c As Int)`
- `LinkExisting`
- `Cell(r As Int, c As Int) As SDUI5Form`
- `AddRows1 As SDUI5Form`
- `AddRows2 As SDUI5Form`
- `AddRows3 As SDUI5Form`
- `AddRows4 As SDUI5Form`
- `AddRows5 As SDUI5Form`
- `AddRows6 As SDUI5Form`
- `AddRows7 As SDUI5Form`
- `AddRows8 As SDUI5Form`
- `AddRows9 As SDUI5Form`
- `AddRows10 As SDUI5Form`
- `AddRows11 As SDUI5Form`
- `AddRows12 As SDUI5Form`
- `AddRows(iRows As Int) As SDUI5Form`
- `AddColumns(iColumns As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int) As SDUI5Form`
- `AddColumnsOS(iColumns As Int, osxs As Int, osm As Int, omd As Int, olg As Int, oxl As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int) As SDUI5Form`
- `AddColumns3x4 As SDUI5Form`
- `AddColumns4x3 As SDUI5Form`
- `AddColumns2x6 As SDUI5Form`
- `AddColumns6x2 As SDUI5Form`
- `AddColumns5x2 As SDUI5Form`
- `AddColumns3x2 As SDUI5Form`
- `AddColumns11x1 As SDUI5Form`
- `AddColumns10x1 As SDUI5Form`
- `AddColumns9x1 As SDUI5Form`
- `AddColumns8x1 As SDUI5Form`
- `AddColumns7x1 As SDUI5Form`
- `AddColumns12x1 As SDUI5Form`
- `AddColumns8p4 As SDUI5Form`
- `AddColumns4p8 As SDUI5Form`
- `AddColumns1p11 As SDUI5Form`
- `AddColumns11p1 As SDUI5Form`
- `AddColumns2p10 As SDUI5Form`
- `AddColumns10p2 As SDUI5Form`
- `AddColumns3p9 As SDUI5Form`
- `AddColumns9p3 As SDUI5Form`
- `AddColumns3p6p3 As SDUI5Form`
- `AddColumns6p3p3 As SDUI5Form`
- `AddColumns7p5 As SDUI5Form`
- `AddColumns5p7 As SDUI5Form`
- `AddColumns12 As SDUI5Form`
- `AddColumns6 As SDUI5Form`
- `AddColumns2 As SDUI5Form`
- `AddColumns1 As SDUI5Form`
- `AddColumns3 As SDUI5Form`
- `AddColumns4 As SDUI5Form`
- `AddColumns5 As SDUI5Form`
- `AddColumns7 As SDUI5Form`
- `AddColumns8 As SDUI5Form`
- `AddColumns9 As SDUI5Form`
- `AddColumns10 As SDUI5Form`
- `AddColumns11 As SDUI5Form`
- `SubmitForm`
- `DontSubmitForm`
- `ResetValidation`
- `ValidateEach`
- `ValidateAll`
- `Validate(response As Boolean)`
- `IsValid As Boolean`
- `BuildGrid`
- `NextRow As Int`
- `ThisRow As Int`
- `Row(r As Int) As SDUI5Form`
- `RemoveClass(s As String)`
- `AddClass(s As String)`
- `AddStyle(k As String, v As String)`
- `AddAttribute(k As String, v As String)`

## SDUI5FrappeGantt

### Events

- `Click(task As Map)`
- `DoubleClick(task As Map)`
- `DateChange(task As Map, startDate As Object, endDate As Object)`
- `ProgressChange(task As Map, progress As Object)`
- `ViewChange(mode As Object)`
- `Hover(task As Map, screenX As Int, screenY As Int, event As Object)`
- `DateClick(dateString As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ViewMode` | `String` |
| `ViewModes` | `String` |
| `DateFormat` | `String` |
| `Language` | `String` |
| `BarHeight` | `Int` |
| `BarCornerRadius` | `Int` |
| `ArrowCurve` | `Int` |
| `Padding` | `Int` |
| `UpperHeaderHeight` | `Int` |
| `LowerHeaderHeight` | `Int` |
| `ColumnWidth` | `Int` |
| `Lines` | `String` |
| `Popup` | `Boolean` |
| `PopupOn` | `String` |
| `ScrollTo` | `String` |
| `TodayButton` | `Boolean` |
| `ViewModeSelect` | `Boolean` |
| `AutoMoveLabel` | `Boolean` |
| `MoveDependencies` | `Boolean` |
| `ShowExpectedProgress` | `Boolean` |
| `IgnoreWeekends` | `Boolean` |
| `Readonly` | `Boolean` |
| `ReadonlyDates` | `Boolean` |
| `ReadonlyProgress` | `Boolean` |
| `FixedDuration` | `Boolean` |
| `HoverOnDate` | `Boolean` |
| `SnapAt` | `String` |
| `InfinitePadding` | `Boolean` |
| `ContainerHeight` | `String` |
| `BarColor` | `String` |
| `BarLabelColor` | `String` |
| `BarProgressColor` | `String` |
| `ArrowColor` | `String` |
| `ArrowWidth` | `String` |
| `TickColor` | `String` |
| `ExpectedProgressColor` | `String` |
| `TodayHighlightColor` | `String` |
| `WeekendHighlightColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Refresh`
- `RefreshTasks(tasksList As List)`
- `UpdateTask(taskID As String, newDetails As Map)`
- `AddComponent`
- `AddToParent(targetID As String, props As Map)`
- `AddFrappeGantt(Callback As Object, ParentID As String, ID As String)`
- `Remove`
- `getID As String`
- `getHere As String`
- `getName As String`
- `setParentID(s As String)`
- `getParentID As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `Show`
- `Hide`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `Enable`
- `Disable`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `getAttributes As String`
- `setStyles(s As String)`
- `getStyles As String`
- `setClasses(s As String)`
- `getClasses As String`
- `setPaddingAXYTBLR(s As String)`
- `getPaddingAXYTBLR As String`
- `setMarginAXYTBLR(s As String)`
- `getMarginAXYTBLR As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `shadow(s As String)`
- `RoundedBox`
- `ApplyStyles`
- `setBarColor(s As String)`
- `getBarColor As String`
- `setBarLabelColor(s As String)`
- `getBarLabelColor As String`
- `setBarProgressColor(s As String)`
- `getBarProgressColor As String`
- `SetArrowColorWidth(c As String, w As String)`
- `setTickColor(s As String)`
- `getTickColor As String`
- `AddCustomClass(className As String, barColor As String, barProgressColor As String, barLabelColor As String)`
- `ClearTasks As SDUI5FrappeGantt`
- `Clear As SDUI5FrappeGantt`
- `AddTaskObject(obj As Map) As SDUI5FrappeGantt`
- `AddTask(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int) As SDUI5FrappeGantt`
- `AddTask1(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String) As SDUI5FrappeGantt`
- `AddTask2(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String, tDependencies As List) As SDUI5FrappeGantt`
- `AddTask3(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `AddTask4(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tExpectedProgress As Double, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `AddTaskDuration(tID As String, tName As String, tStart As String, tDuration As String, tProgress As Int) As SDUI5FrappeGantt`
- `AddTaskWithDuration(tID As String, tName As String, tStart As String, tDuration As String, tProgress As Int, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `SetTasks(taskList As List) As SDUI5FrappeGantt`
- `GetTasks As List`
- `GetTask(tID As String) As Map`
- `HasTask(tID As String) As Boolean`
- `DeleteTask(tID As String) As SDUI5FrappeGantt`
- `GetTaskCount As Int`
- `GetTaskIds As List`
- `SetTaskClass(tID As String, tCustomClass As String) As SDUI5FrappeGantt`
- `SetTaskDependencies(tID As String, tDependencies As List) As SDUI5FrappeGantt`
- `SetTaskExpectedProgress(tID As String, ExpectedProgress As Double) As SDUI5FrappeGantt`
- `SetTaskColor(tID As String, color As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskColor1(tID As String, color As String) As SDUI5FrappeGantt`
- `SetTaskColorByID(tID As String, barColor As String, progressColor As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskColors(colorsMap As Map) As SDUI5FrappeGantt`
- `SetTaskElementColor(tID As String, barColor As String) As SDUI5FrappeGantt`
- `SetTaskElementProgressColor(tID As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskElementLabelColor(tID As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskDescription(tID As String, description As String) As SDUI5FrappeGantt`
- `SetTaskThumbnail(tID As String, thumbnailURL As String) As SDUI5FrappeGantt`
- `SetTaskDates(tID As String, startDate As String, endDate As String) As SDUI5FrappeGantt`
- `SetTaskProgress(tID As String, progress As Int) As SDUI5FrappeGantt`
- `ChangeViewMode(mode As String)`
- `ChangeViewMode1(mode As String, maintainPos As Boolean)`
- `DayMode`
- `HalfDayMode`
- `QuarterDayMode`
- `HourMode`
- `WeekMode`
- `MonthMode`
- `YearMode`
- `ScrollCurrent`
- `ScrollToToday`
- `ScrollTo(pos As String)`
- `UnselectAll`
- `HidePopup`
- `UpdateOptions(newOptions As Map)`
- `GetGantt As BANanoObject`
- `GetTaskBar(tID As String) As BANanoObject`
- `GetTaskFromGantt(tID As String) As BANanoObject`
- `SetThemeVariable(varName As String, varValue As String) As SDUI5FrappeGantt`
- `SetHeaderBackground(color As String) As SDUI5FrappeGantt`
- `SetRowColor(color As String) As SDUI5FrappeGantt`
- `SetRowBorderColor(color As String) As SDUI5FrappeGantt`
- `setTodayHighlightColor(color As String)`
- `getTodayHighlightColor As String`
- `setWeekendHighlightColor(color As String)`
- `getWeekendHighlightColor As String`
- `setExpectedProgressColor(color As String)`
- `getExpectedProgressColor As String`
- `AddDaisyUIThemeClasses As SDUI5FrappeGantt`
- `AddHoliday(dateStr As String, holidayName As String, highlightColor As String) As SDUI5FrappeGantt`
- `AddHolidays(highlightColor As String, dateList As List) As SDUI5FrappeGantt`
- `ClearHolidays As SDUI5FrappeGantt`
- `AddIgnoredDate(dateStr As String) As SDUI5FrappeGantt`
- `SetIgnoredDates(dateList As List) As SDUI5FrappeGantt`
- `setIgnoreWeekends(b As Boolean)`
- `getIgnoreWeekends As Boolean`
- `ClearIgnoredDates As SDUI5FrappeGantt`
- `setViewMode(s As String)`
- `getViewMode As String`
- `setViewModes(s As String)`
- `getViewModes As String`
- `setDateFormat(s As String)`
- `getDateFormat As String`
- `setLanguage(s As String)`
- `getLanguage As String`
- `setBarHeight(i As Int)`
- `getBarHeight As Int`
- `setBarCornerRadius(i As Int)`
- `getBarCornerRadius As Int`
- `setArrowCurve(i As Int)`
- `getArrowCurve As Int`
- `setPadding(i As Int)`
- `getPadding As Int`
- `setUpperHeaderHeight(i As Int)`
- `getUpperHeaderHeight As Int`
- `setLowerHeaderHeight(i As Int)`
- `getLowerHeaderHeight As Int`
- `setHeaderHeight(i As Int)`
- `setColumnWidth(i As Int)`
- `getColumnWidth As Int`
- `setStepValue(i As Int)`
- `setLines(s As String)`
- `getLines As String`
- `setPopup(b As Boolean)`
- `getPopup As Boolean`
- `setPopupOn(s As String)`
- `getPopupOn As String`
- `setScrollTo(s As String)`
- `getScrollTo As String`
- `setTodayButton(b As Boolean)`
- `getTodayButton As Boolean`
- `setViewModeSelect(b As Boolean)`
- `getViewModeSelect As Boolean`
- `setAutoMoveLabel(b As Boolean)`
- `getAutoMoveLabel As Boolean`
- `setMoveDependencies(b As Boolean)`
- `getMoveDependencies As Boolean`
- `setShowExpectedProgress(b As Boolean)`
- `getShowExpectedProgress As Boolean`
- `setReadonly(b As Boolean)`
- `getReadonly As Boolean`
- `setReadonlyDates(b As Boolean)`
- `getReadonlyDates As Boolean`
- `setReadonlyProgress(b As Boolean)`
- `getReadonlyProgress As Boolean`
- `setFixedDuration(b As Boolean)`
- `getFixedDuration As Boolean`
- `setHoverOnDate(b As Boolean)`
- `getHoverOnDate As Boolean`
- `setSnapAt(s As String)`
- `getSnapAt As String`
- `setContainerHeight(s As String)`
- `getContainerHeight As String`
- `setInfinitePadding(b As Boolean)`
- `getInfinitePadding As Boolean`
- `setCustomPopupHtml(s As Object)`
- `getCustomPopupHtml As Object`
- `setHolidays(h As Object)`
- `getHolidays As Object`
- `setIgnore(ig As Object)`
- `getIgnore As Object`

## SDUI5FullCalendar

### Events

- `EventClick(args As Map)`
- `EventDrop(args As Map)`
- `EventResize(args As Map)`
- `Drop(args As Map)`
- `DateClick(args As Map)`
- `Select(args As Map)`
- `NextMonth(e As BANanoEvent)`
- `PrevMonth(e As BANanoEvent)`
- `NextYear(e As BANanoEvent)`
- `PrevYear(e As BANanoEvent)`
- `DateRangeChange(startDate As String, endDate As String, lastView As string)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ThemeName` | `String` |
| `Palette` | `String` |
| `DaisyUITheming` | `Boolean` |
| `ColorScheme` | `String` |
| `InitialDate` | `String` |
| `InitialView` | `String` |
| `Height` | `String` |
| `MonthText` | `String` |
| `DayText` | `String` |
| `ToDayText` | `String` |
| `WeekText` | `String` |
| `AspectRatio` | `String` |
| `BusinessHours` | `Boolean` |
| `ButtonIcons` | `Boolean` |
| `ContentHeight` | `String` |
| `DayMaxEvents` | `Boolean` |
| `Droppable` | `Boolean` |
| `Editable` | `Boolean` |
| `ExpandRows` | `Boolean` |
| `HeaderToolbarCenter` | `String` |
| `HeaderToolbarLeft` | `String` |
| `HeaderToolbarRight` | `String` |
| `HeaderToolbarVisible` | `Boolean` |
| `ListText` | `String` |
| `Locale` | `String` |
| `NavLinks` | `Boolean` |
| `NextClickOn` | `Boolean` |
| `NowIndicator` | `Boolean` |
| `PrevClickOn` | `Boolean` |
| `ScrollTime` | `String` |
| `ScrollTimeReset` | `Boolean` |
| `SelectMirror` | `Boolean` |
| `Selectable` | `Boolean` |
| `SlotDuration` | `String` |
| `SlotMaxTime` | `String` |
| `SlotMinTime` | `String` |
| `WeekNumbers` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Refresh`
- `setThemeName(s As String)`
- `getThemeName As String`
- `setTheme(s As String)`
- `getTheme As String`
- `ChangeTheme(sTheme As String)`
- `setPalette(s As String)`
- `getPalette As String`
- `ChangePalette(sPal As String)`
- `setDaisyUITheming(b As Boolean)`
- `getDaisyUITheming As Boolean`
- `setColorScheme(s As String)`
- `getColorScheme As String`
- `setAspectRatio(s As String)`
- `setBusinessHours(b As Boolean)`
- `setButtonIcons(b As Boolean)`
- `setContentHeight(s As String)`
- `setDayMaxEvents(b As Boolean)`
- `setDayText(s As String)`
- `UpdateLocale(s As String)`
- `setDroppable(b As Boolean)`
- `setEditable(b As Boolean)`
- `setExpandRows(b As Boolean)`
- `setHeaderToolbarCenter(s As String)`
- `setHeaderToolbarLeft(s As String)`
- `setHeaderToolbarRight(s As String)`
- `setHeaderToolbarVisible(b As Boolean)`
- `setHeight(s As String)`
- `setInitialDate(s As String)`
- `setNow(s As String)`
- `setInitialView(s As String)`
- `setListText(s As String)`
- `setLocale(s As String)`
- `setMonthText(s As String)`
- `setNavLinks(b As Boolean)`
- `setNextClickOn(b As Boolean)`
- `setNowIndicator(b As Boolean)`
- `setPrevClickOn(b As Boolean)`
- `setScrollTime(s As String)`
- `setScrollTimeReset(b As Boolean)`
- `setSelectMirror(b As Boolean)`
- `setSelectable(b As Boolean)`
- `setSlotDuration(s As String)`
- `setSlotMaxTime(s As String)`
- `setSlotMinTime(s As String)`
- `setToDayText(s As String)`
- `setWeekNumbers(b As Boolean)`
- `setWeekText(s As String)`
- `gotoDate(s As String)`
- `gotoToday`
- `gotoPrevMonth`
- `gotoNextMonth`
- `getAspectRatio As String`
- `getBusinessHours As Boolean`
- `getButtonIcons As Boolean`
- `getContentHeight As String`
- `getDayMaxEvents As Boolean`
- `getDayText As String`
- `getDroppable As Boolean`
- `getEditable As Boolean`
- `getExpandRows As Boolean`
- `getHeaderToolbarCenter As String`
- `getHeaderToolbarLeft As String`
- `getHeaderToolbarRight As String`
- `getHeaderToolbarVisible As Boolean`
- `getHeight As String`
- `getInitialDate As String`
- `getInitialView As String`
- `getListText As String`
- `getLocale As String`
- `getMonthText As String`
- `getNavLinks As Boolean`
- `getNextClickOn As Boolean`
- `getNowIndicator As Boolean`
- `getPrevClickOn As Boolean`
- `getScrollTime As String`
- `getScrollTimeReset As Boolean`
- `getSelectMirror As Boolean`
- `getSelectable As Boolean`
- `getSlotDuration As String`
- `getSlotMaxTime As String`
- `getSlotMinTime As String`
- `getToDayText As String`
- `getWeekNumbers As Boolean`
- `getWeekText As String`
- `changeView(vName As String)`
- `ChangeViewDayGridMonth`
- `ChangeViewDayGridWeek`
- `ChangeViewListMonth`
- `ChangeViewListWeek`
- `ChangeViewTimeGridDay(day As String)`
- `ChangeViewTimeGridWeek`
- `gotoPrevYear`
- `gotoNextYear`
- `getCurrentDate As String`
- `getCurrentStartDate As String`
- `getCurrentEndDate As String`
- `Clear`
- `AddEvent(eID As String, egroupId As String, eTitle As String, eStart As String, eEnd As String, eAllDay As Boolean, eurl As String, eColor As String, eConstraint As String, eBackground As Boolean, eOverlap As Boolean)`
- `UnSelect`

## SDUI5GenderChart

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DataType` | `String` |
| `FemaleLabel` | `String` |
| `FemaleValue` | `String` |
| `FemaleTarget` | `String` |
| `FemaleColor` | `Color` |
| `MaleLabel` | `String` |
| `MaleValue` | `String` |
| `MaleTarget` | `String` |
| `MaleColor` | `Color` |
| `Width` | `String` |
| `Height` | `String` |
| `Duration` | `String` |
| `Waves` | `Boolean` |
| `WaveSpeed` | `String` |
| `Autoplay` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `OnEvent(event As String, MethodName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `AddClass(className As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setDataType(s As String)`
- `getDataType As String`
- `setFemaleLabel(s As String)`
- `getFemaleLabel As String`
- `setMaleLabel(s As String)`
- `getMaleLabel As String`
- `setFemaleValue(s As String)`
- `getFemaleValue As String`
- `setMaleValue(s As String)`
- `getMaleValue As String`
- `setFemaleTarget(s As String)`
- `getFemaleTarget As String`
- `setMaleTarget(s As String)`
- `getMaleTarget As String`
- `setFemaleColor(s As String)`
- `getFemaleColor As String`
- `setMaleColor(s As String)`
- `getMaleColor As String`
- `setFemaleSvg(s As String)`
- `getFemaleSvg As String`
- `setMaleSvg(s As String)`
- `getMaleSvg As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setDuration(s As String)`
- `getDuration As String`
- `setWaves(b As Boolean)`
- `getWaves As Boolean`
- `setWaveSpeed(s As String)`
- `getWaveSpeed As String`
- `setAutoplay(b As Boolean)`
- `getAutoplay As Boolean`
- `Start`
- `Stop`

## SDUI5GoogleAdSense

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `AdClient` | `String` |
| `AdSlot` | `String` |
| `AdFormat` | `String` |
| `AdLayout` | `String` |
| `AdLayoutKey` | `String` |
| `FullWidthResponsive` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `ActivateAd`
- `setAdClient(s As String)`
- `getAdClient As String`
- `setAdSlot(s As String)`
- `getAdSlot As String`
- `setAdFormat(s As String)`
- `getAdFormat As String`
- `setAdLayout(s As String)`
- `getAdLayout As String`
- `setAdLayoutKey(s As String)`
- `getAdLayoutKey As String`
- `setFullWidthResponsive(b As Boolean)`
- `getFullWidthResponsive As Boolean`
- `setHeight(s As String)`
- `getHeight As String`
- `setWidth(s As String)`
- `getWidth As String`

## SDUI5GroupSelect

### Events

- `Change(Selected As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `GroupName` | `String` |
| `RawOptions` | `String` |
| `Selected` | `String` |
| `SingleSelect` | `Boolean` |
| `ChipColor` | `String` |
| `ActiveColor` | `String` |
| `TextColor` | `String` |
| `ThemeController` | `Boolean` |
| `Size` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setThemeController(b As Boolean)`
- `getThemeController As Boolean`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setTextColor(s As String)`
- `getTextColor As String`
- `Clear`
- `setActiveColor(s As String)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setGroupName(s As String)`
- `setHeight(s As String)`
- `setLabel(s As String)`
- `SetItemsChips(titems As Map)`
- `setOptions(s As String)`
- `SetOptionsFromMap(mItems As Map)`
- `AddOption(k As String, v As String)`
- `setRoundedBox(b As Boolean)`
- `setSelected(s As String)`
- `setShadow(s As String)`
- `setSingleSelect(b As Boolean)`
- `setSize(s As String)`
- `setWidth(s As String)`
- `getActiveColor As String`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getGroupName As String`
- `getHeight As String`
- `getLabel As String`
- `getOptions As String`
- `getRoundedBox As Boolean`
- `getSelected As String`
- `getShadow As String`
- `getSingleSelect As Boolean`
- `getSize As String`
- `getWidth As String`
- `setChipColor(s As String)`
- `getChipColor As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `getValue As String`
- `setValue(s As String)`
- `SetLanguages`
- `SetCountries`
- `SetYears(yearsIntoPast As Int, yearsIntoFuture As Int)`
- `SetMonths`
- `SetDays`
- `SetThemes`

## SDUI5Hero

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `BackgroundColor` | `String` |
| `TextColor` | `String` |
| `BackgroundImage` | `String` |
| `Overlay` | `Boolean` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `ContentTextAlign` | `String` |
| `ContentFlexDirection` | `String` |
| `SmContentFlexDirection` | `String` |
| `MdContentFlexDirection` | `String` |
| `LgContentFlexDirection` | `String` |
| `XlContentFlexDirection` | `String` |
| `XxlContentFlexDirection` | `String` |
| `MinHeight` | `String` |
| `Height` | `String` |
| `MinWidth` | `String` |
| `Width` | `String` |
| `RawContentAttributes` | `String` |
| `RawContentClass` | `String` |
| `RawContentStyle` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setBackgroundImage(s As String)`
- `setContentFlexDirection(s As String)`
- `setContentTextAlign(s As String)`
- `setHeight(s As String)`
- `setLgContentFlexDirection(s As String)`
- `setMdContentFlexDirection(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `setOverlay(b As Boolean)`
- `setContentAttributes(s As String)`
- `setContentClass(s As String)`
- `setContentStyle(s As String)`
- `setSmContentFlexDirection(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `setXlContentFlexDirection(s As String)`
- `setXxlContentFlexDirection(s As String)`
- `getBackgroundColor As String`
- `getBackgroundImage As String`
- `getContentFlexDirection As String`
- `getContentTextAlign As String`
- `getHeight As String`
- `getLgContentFlexDirection As String`
- `getMdContentFlexDirection As String`
- `getMinHeight As String`
- `getMinWidth As String`
- `getOverlay As Boolean`
- `getContentAttributes As String`
- `getContentClass As String`
- `getContentStyle As String`
- `getSmContentFlexDirection As String`
- `getTextColor As String`
- `getWidth As String`
- `getXlContentFlexDirection As String`
- `getXxlContentFlexDirection As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`

## SDUI5Hover3D

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Image` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setImage(s As String)`
- `getImage As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setShadow(s As String)`
- `getShadow As String`

## SDUI5HoverGallery

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `setTypeOf(s As String)`
- `getHeight As String`
- `getWidth As String`
- `getRounded As String`
- `getShadow As String`
- `getTypeOf As String`
- `Clear`
- `AddImage(imgID As String, imgURL As String) As SDUI5Image`

## SDUI5Image

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `Src` | `String` |
| `Alt` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `CenterFieldSet` | `Boolean` |
| `Lazy` | `Boolean` |
| `Gif` | `Boolean` |
| `GifPoster` | `String` |
| `Cover` | `Boolean` |
| `Center` | `Boolean` |
| `NoRepeat` | `Boolean` |
| `MinHeight` | `String` |
| `MaxHeight` | `String` |
| `MinWidth` | `String` |
| `MaxWidth` | `String` |
| `Mask` | `String` |
| `Shadow` | `String` |
| `RoundedBox` | `Boolean` |
| `PopOverTarget` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setCenterFieldSet(b As Boolean)`
- `getCenterFieldSet As Boolean`
- `setLabel(s As String)`
- `getLabel As String`
- `setTypeOf(s As String)`
- `getTypeOf As String`
- `setGifPoster(s As String)`
- `getGifPoster As String`
- `setGif(b As Boolean)`
- `getGif As Boolean`
- `setLazy(b As Boolean)`
- `getLazy As Boolean`
- `setCover(b As Boolean)`
- `getCover As Boolean`
- `setCenter(b As Boolean)`
- `getCenter As Boolean`
- `setNoRepeat(b As Boolean)`
- `getNoRepeat As Boolean`
- `setPopOverTarget(s As String)`
- `getPopOverTarget As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `setAlt(s As String)`
- `setHeight(s As String)`
- `setMask(s As String)`
- `setShadow(s As String)`
- `setSrc(s As String)`
- `setWidth(s As String)`
- `getAlt As String`
- `getHeight As String`
- `getMask As String`
- `getShadow As String`
- `getSrc As String`
- `getWidth As String`
- `setMaxHeight(s As String)`
- `setMaxWidth(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `getMaxHeight As String`
- `getMaxWidth As String`
- `getMinHeight As String`
- `getMinWidth As String`
- `AddClass(className As String)`
- `RemoveClass(className As String)`
- `AddAttr(k As String, v As String)`

## SDUI5Indicator

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Text` | `String` |
| `BackgroundColor` | `String` |
| `Color` | `String` |
| `Position` | `String` |
| `Size` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setPosition(s As String)`
- `getPosition As String`
- `setBackgroundColor(s As String)`
- `setColor(s As String)`
- `setIndicatorSize(s As String)`
- `setTypeOf(s As String)`
- `getBackgroundColor As String`
- `getColor As String`
- `getIndicatorSize As String`
- `getTypeOf As String`
- `setSize(s As String)`
- `getSize As String`

## SDUI5InfoCard

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InforType` | `String` |
| `Effect` | `String` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconTextColor` | `String` |
| `Title` | `String` |
| `Notes` | `String` |
| `StartFrom` | `String` |
| `Value` | `String` |
| `Prefix` | `String` |
| `Separator` | `String` |
| `Suffix` | `String` |
| `BackgroundColor` | `String` |
| `TextColor` | `String` |
| `AnimateCounter` | `Boolean` |
| `Decimal` | `String` |
| `Duration` | `String` |
| `DecimalPlaces` | `String` |
| `UseGrouping` | `Boolean` |
| `Enabled` | `Boolean` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getElement As BANanoElement`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setValue(text As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setIconTextColor(s As String)`
- `getIconTextColor As String`
- `setNotes(s As String)`
- `getNotes As String`
- `Refresh`
- `setDecimalPlaces(s As String)`
- `setEffect(s As String)`
- `setUseGrouping(b As Boolean)`
- `getDecimalPlaces As String`
- `getEffect As String`
- `getUseGrouping As Boolean`
- `setAnimateCounter(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setDecimal(s As String)`
- `setDuration(s As String)`
- `setIcon(s As String)`
- `setIconColor(s As String)`
- `setInforType(s As String)`
- `setPrefix(s As String)`
- `setSeparator(s As String)`
- `setStartFrom(s As String)`
- `setSuffix(s As String)`
- `setTextColor(s As String)`
- `setTitle(s As String)`
- `getAnimateCounter As Boolean`
- `getBackgroundColor As String`
- `getDecimal As String`
- `getDuration As String`
- `getIcon As String`
- `getIconColor As String`
- `getInforType As String`
- `getPrefix As String`
- `getSeparator As String`
- `getStartFrom As String`
- `getSuffix As String`
- `getTextColor As String`
- `getTitle As String`
- `getParentID As String`
- `getValue As String`

## SDUI5Join

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Grid` | `Boolean` |
| `GridCols` | `String` |
| `Direction` | `String` |
| `DirectionOnSm` | `String` |
| `DirectionOnLg` | `String` |
| `DirectionOnMd` | `String` |
| `DirectionOnXl` | `String` |
| `DirectionOnXxl` | `String` |
| `PositionStyle` | `String` |
| `Position` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setDirection(s As String)`
- `setDirectionOnLg(s As String)`
- `setDirectionOnMd(s As String)`
- `setDirectionOnSm(s As String)`
- `setDirectionOnXl(s As String)`
- `setDirectionOnXxl(s As String)`
- `getDirection As String`
- `getDirectionOnLg As String`
- `getDirectionOnMd As String`
- `getDirectionOnSm As String`
- `getDirectionOnXl As String`
- `getDirectionOnXxl As String`
- `setGrid(b As Boolean)`
- `setGridCols(s As String)`
- `getGrid As Boolean`
- `getGridCols As String`

## SDUI5JsonEditor

### Events

- `OnError(err As Object)`
- `OnChange(err As Object)`
- `Save(e As BANanoEvent)`
- `Download(e As BANanoEvent)`
- `Refresh(e As BANanoEvent)`
- `Back(e As BANanoEvent)`
- `CustomButton(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Title` | `String` |
| `Mode` | `String` |
| `Path` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `ButtonSize` | `String` |
| `ButtonsOutlined` | `Boolean` |
| `HasUpload` | `Boolean` |
| `HasSave` | `Boolean` |
| `HasDownload` | `Boolean` |
| `HasRefresh` | `Boolean` |
| `HasBack` | `Boolean` |
| `Shadow` | `String` |
| `Rounded` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `getShadow As String`
- `getRounded As String`
- `setShadow(s As String)`
- `setRounded(s As String)`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `HideActions`
- `ShowActions`
- `setValue(s As String)`
- `getValue As String`
- `setPath(s As String)`
- `getPath As String`
- `setTitle(s As String)`
- `getTitle As String`
- `Refresh`
- `setJsonString(s As String)`
- `getJsonString As String`
- `setJson(s As Object)`
- `getJson As Object`
- `ToJson As Object`
- `ToString As String`
- `ExpandAll`
- `CollapseAll`
- `Focus`
- `setHeight(s As String)`
- `setMode(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getMode As String`
- `getWidth As String`
- `SetToolbarButtonBadge(btn As String, value As String)`
- `SetToolbarButtonBadgeColor(btn As String, value As String)`
- `SetToolbarButtonBadgeSize(btn As String, value As String)`
- `SetToolbarButtonBadgeRound(btn As String)`
- `SetToolbarButtonBadgeTextColor(btn As String, value As String)`
- `SetToolbarButtonTextColor(btn As String, value As String)`
- `SetToolbarButtonVisible(btn As String, value As Boolean)`
- `SetToolbarButtonColor(btn As String, value As String)`
- `SetToolbarButtonDisabled(btn As String, b As Boolean)`
- `SetToolbarButtonEnable(btn As String, b As Boolean)`
- `SetToolbarButtonLoading(btn As String, b As Boolean)`
- `setHasRefresh(b As Boolean)`
- `getHasRefresh As Boolean`
- `setHasBack(b As Boolean)`
- `getHasBack As Boolean`
- `setHasDownload(b As Boolean)`
- `FileNullify`
- `setHasSave(b As Boolean)`
- `getHasSave As Boolean`
- `setHasUpload(b As Boolean)`
- `getHasUpload As Boolean`
- `MoveBackButton`
- `getHasDownload As Boolean`
- `getToolBarButtonID(btnID As String) As String`
- `AddToolbarButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `AddToolbarActionButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `SetToolbarButtonToolTip(btnID As String, tooltip As String, color As String, position As String)`
- `AddToolbarButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `SetToolbarButtonTextColorWhite(id As String)`
- `AddToolbarActionButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `AddToolbarFileUpload(btnID As String, sIcon As String, btnColor As String, bMultiple As Boolean) As SDUI5Button`
- `setButtonSize(s As String)`
- `getButtonSize As String`
- `setButtonsOutlined(b As Boolean)`
- `getButtonsOutlined As Boolean`

## SDUI5JsonTree

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ArrowColor` | `String` |
| `FontSize` | `Int` |
| `Height` | `String` |
| `KeyColor` | `String` |
| `LineHeight` | `Int` |
| `NodeBackgroundColor` | `String` |
| `NodeBorderColor` | `String` |
| `Padding` | `Int` |
| `ValueColor` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `setJsonString(s As String)`
- `getJsonString As String`
- `setJSON(m As Map)`
- `getJSON As Map`
- `Refresh`
- `setArrowColor(s As String)`
- `setFontSize(i As Int)`
- `setHeight(s As String)`
- `setKeyColor(s As String)`
- `setLineHeight(i As Int)`
- `setNodeBackgroundColor(s As String)`
- `setNodeBorderColor(s As String)`
- `setPadding(i As Int)`
- `setValueColor(s As String)`
- `setWidth(s As String)`
- `getArrowColor As String`
- `getFontSize As Int`
- `getHeight As String`
- `getKeyColor As String`
- `getLineHeight As Int`
- `getNodeBackgroundColor As String`
- `getNodeBorderColor As String`
- `getPadding As Int`
- `getValueColor As String`
- `getWidth As String`

## SDUI5KanBan

### Events

- `ButtonClick(el As Map, boardId As String)`
- `Click(el As Map)`
- `Context(el As Map, event As BANAnoEvent)`
- `DragBoard(el As Map, source As Map)`
- `DragEl(el As Map, source As Map)`
- `DragEndBoard(el As Map)`
- `DragEndEl(el As Map)`
- `DropEl(el As Map, target As Map, source As Map, sibling As Map)`
- `DragItem(el As Map, source As Map)`
- `DragItemEnd(el As Map)`
- `DropItem(el As Map)`
- `ClickItem(el As Map)`
- `ContextItem(el As Map, event As BANAnoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `DragBoards` | `Boolean` |
| `DragItems` | `Boolean` |
| `Gutter` | `String` |
| `WidthBoard` | `String` |
| `ResponsivePercentage` | `Boolean` |
| `ItemAddOptionsEnabled` | `Boolean` |
| `ItemAddOptionsClass` | `String` |
| `ItemAddOptionsContent` | `String` |
| `ItemAddOptionsFooter` | `Boolean` |
| `ItemHandleOptionsEnabled` | `Boolean` |
| `ItemHandleOptionsCustomCssIconHandler` | `String` |
| `ItemHandleOptionsCustomHandler` | `String` |
| `ItemHandleOptionsCustomCssHandler` | `String` |
| `ItemHandleOptionsHandleClass` | `String` |
| `Visible` | `Boolean` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(CallBack As Object, cName As String, EventName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setItemAddOptionsClass(s As String)`
- `setItemAddOptionsContent(s As String)`
- `setItemAddOptionsFooter(b As Boolean)`
- `setItemHandleOptionsCustomCssIconHandler(s As String)`
- `setItemHandleOptionsCustomHandler(s As String)`
- `setItemHandleOptionsCustomCssHandler(s As String)`
- `setItemHandleOptionsHandleClass(s As String)`
- `setResponsivePercentage(b As Boolean)`
- `Clear`
- `AddBoard(id As String, title As String, className As String, props As Map)`
- `AddBoardItem(boardid As String, id As String, title As String, className As String, props As Map)`
- `Refresh`
- `setDragBoards(b As Boolean)`
- `setDragItems(b As Boolean)`
- `setGutter(s As String)`
- `setItemAddOptionsEnabled(b As Boolean)`
- `setItemHandleOptionsEnabled(b As Boolean)`
- `setWidthBoard(s As String)`
- `getID As String`
- `getHere As String`
- `LoadComponentJson(designName As String)`
- `AddComponent`
- `setParentID(s As String)`
- `getParentID As String`
- `getDragBoards As Boolean`
- `getDragItems As Boolean`
- `getGutter As String`
- `getWidthBoard As String`
- `getResponsivePercentage As Boolean`
- `getItemAddOptionsEnabled As Boolean`
- `getItemAddOptionsClass As String`
- `getItemAddOptionsContent As String`
- `getItemAddOptionsFooter As Boolean`
- `getItemHandleOptionsEnabled As Boolean`
- `getItemHandleOptionsCustomCssIconHandler As String`
- `getItemHandleOptionsCustomHandler As String`
- `getItemHandleOptionsCustomCssHandler As String`
- `getItemHandleOptionsHandleClass As String`

## SDUI5Kbd

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `Size` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setSize(s As String)`
- `getSize As String`

## SDUI5Label

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `Suffix` | `String` |
| `FloatingLabel` | `Boolean` |
| `LabelWidth` | `String` |
| `Placeholder` | `String` |
| `RawOptions` | `String` |
| `Value` | `String` |
| `Width` | `String` |
| `MinLength` | `String` |
| `MaxLength` | `String` |
| `MinValue` | `String` |
| `StepValue` | `String` |
| `MaxValue` | `String` |
| `Required` | `Boolean` |
| `Color` | `String` |
| `Size` | `String` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setWidth(s As String)`
- `getWidth As String`
- `setLabelWidth(s As String)`
- `setMaxLength(s As String)`
- `setMaxValue(s As String)`
- `setMinLength(s As String)`
- `setMinValue(s As String)`
- `setRequired(b As Boolean)`
- `setStepValue(s As String)`
- `getLabelWidth As String`
- `getMaxLength As String`
- `getMaxValue As String`
- `getMinLength As String`
- `getMinValue As String`
- `getRequired As Boolean`
- `getStepValue As String`
- `setLabel(s As String)`
- `setColor(s As String)`
- `setFloatingLabel(b As Boolean)`
- `setInputType(s As String)`
- `setPlaceholder(s As String)`
- `setOptions(s As String)`
- `SetOptionsFromMap(m As Map)`
- `SetOptionsFromList(m As List)`
- `getOptions As String`
- `Clear`
- `AddOption(iKey As String, iValue As String)`
- `setSize(s As String)`
- `setSuffix(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `getLabel As String`
- `getColor As String`
- `getFloatingLabel As Boolean`
- `getInputType As String`
- `getPlaceholder As String`
- `getSize As String`
- `getSuffix As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `setValue(s As String)`
- `getValue As String`

## SDUI5Leaflet

### Events

- `BaseLayerChange(e As Map)`
- `OverlayAdd(e As Map)`
- `OverlayRemove(e As Map)`
- `LayerAdd(e As Map)`
- `LayerRemove(e As Map)`
- `ZoomLevelsChange(e As Map)`
- `Resize(e As Map)`
- `Unload(e As Map)`
- `ViewReset(e As Map)`
- `Load(e As Map)`
- `ZoomStart(e As Map)`
- `MoveStart(e As Map)`
- `Zoom(e As Map)`
- `Move(e As Map)`
- `ZoomEnd(e As Map)`
- `MoveEnd(e As Map)`
- `PopupOpen(e As Map)`
- `PopupClose(e As Map)`
- `AutopanStart(e As Map)`
- `TooltipOpen(e As Map)`
- `TooltipClose(e As Map)`
- `LocationError(e As Map)`
- `LocationFound(e As Map)`
- `Click(e As Map)`
- `DblClick(e As Map)`
- `MouseDown(e As Map)`
- `MouseUp(e As Map)`
- `MouseOver(e As Map)`
- `MouseOut(e As Map)`
- `MouseMove(e As Map)`
- `ContextMenu(e As Map)`
- `Keypress(e As Map)`
- `PreClick(e As Map)`
- `ZoomAnim(e As Map)`
- `MarkerDragStart(e As Map)`
- `MarkerDrag(e As Map)`
- `MarkerDragEnd(e As Map)`
- `MarkerClick(e As Map)`
- `MarkerDblclick(e As Map)`
- `MarkerMouseDown(e As Map)`
- `MarkerMouseUp(e As Map)`
- `MarkerMouseOver(e As Map)`
- `MarkerMouseOut(e As Map)`
- `MarkerContextMenu(e As Map)`
- `MarkerAdd(e As Map)`
- `MarkerRemove(e As Map)`
- `MarkerPopupOpen(e As Map)`
- `MarkerPopupClose(e As Map)`
- `MarkerTooltipOpen(e As Map)`
- `MarkerTooltipClose(e As Map)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `LayerType` | `String` |
| `Geonames` | `Boolean` |
| `ClusterMarkers` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Lat` | `String` |
| `Lng` | `String` |
| `MaxZoom` | `Int` |
| `Zoom` | `Int` |
| `CenterFieldSet` | `Boolean` |
| `CurrentCaption` | `String` |
| `CurrentColor` | `String` |
| `CurrentTextColor` | `String` |
| `StartTrackingCaption` | `String` |
| `StartTrackingColor` | `String` |
| `StartTrackingTextColor` | `String` |
| `StopTrackingCaption` | `String` |
| `StopTrackingColor` | `String` |
| `StopTrackingTextColor` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `ShowCoordinates` | `Boolean` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setCurrentCaption(s As String)`
- `getCurrentCaption As String`
- `setStartTrackingCaption(s As String)`
- `getStartTrackingCaption As String`
- `setStopTrackingCaption(s As String)`
- `getStopTrackingCaption As String`
- `setShowCoordinates(b As Boolean)`
- `getShowCoordinates As Boolean`
- `setCurrentColor(s As String)`
- `setCurrentTextColor(s As String)`
- `setStartTrackingColor(s As String)`
- `setStartTrackingTextColor(s As String)`
- `setStopTrackingColor(s As String)`
- `setStopTrackingTextColor(s As String)`
- `getCurrentColor As String`
- `getCurrentTextColor As String`
- `getStartTrackingColor As String`
- `getStartTrackingTextColor As String`
- `getStopTrackingColor As String`
- `getStopTrackingTextColor As String`
- `setCenterFieldSet(b As Boolean)`
- `getCenterFieldSet As Boolean`
- `setLabel(s As String)`
- `getLabel As String`
- `setTypeOf(s As String)`
- `getTypeOf As String`
- `InvalidateSize`
- `Refresh`
- `SetStyle(m As Map)`
- `getContainer As BANanoElement`
- `SetMarkerStyle(markerID As String, m As Map)`
- `SetCircleStyle(markerID As String, m As Map)`
- `PanTo(Lat As Double, Lng As Double)`
- `setLayerType(s As String)`
- `SetView(Lat As Double, Lng As Double, Zoom As Int)`
- `GetDistance(lat1 As Double, lng1 As Double, lat2 As Double, lng2 As Double) As Object`
- `FlyTo(Lat As Double, Lng As Double, Zoom As Int)`
- `getLayerType As String`
- `Destroy`
- `Clear`
- `AddShapeFile(shpID As String, shpPath As String)`
- `RemoveMarkers`
- `RemoveShapeFiles`
- `RemoveShapeFile(shpID As String)`
- `RemoveCircles`
- `RemovePolyLines`
- `RemovePolyGons`
- `RemovePopUps`
- `RemovePopUp(markerID As String)`
- `setGeonames(b As Boolean)`
- `setHeight(s As String)`
- `setMaxZoom(i As Int)`
- `setWidth(s As String)`
- `setZoom(i As Int)`
- `getGeonames As Boolean`
- `getHeight As String`
- `getMaxZoom As Int`
- `getWidth As String`
- `getZoom As Int`
- `AddRectangle(markerID As String, lat1 As Double, lng1 As Double, lat2 As Double, lng2 As Double) As BANanoObject`
- `AddCircle(markerID As String, markerLat As Double, markerLng As Double, Color As String, fillColor As String, fillOpacity As Double, Radius As Int) As BANanoObject`
- `AddIcon(iconID As String, iconURL As String, widthPx As Int, heightPx As Int, anchorX As Int, anchorY As Int, popupAnchorX As Int, popupAnchorY As Int) As BANanoObject`
- `AddImage(imgID As String, imgURL As String, southWestLat As Double, southWestLon As Double, northEastLat As Double, northEastLon As Double) As BANanoObject`
- `SetMarkerIcon(markerID As String, iconID As String)`
- `AddMarker(markerID As String, markerLat As Double, markerLng As Double) As BANanoObject`
- `AddPolygon(polygonID As String, color As String, fillColor As String, fillOpacity As Double) As BANanoObject`
- `AddPolyline(polyID As String, color As String, weight As Int, opacity As Double) As BANanoObject`
- `AddPolylineMarker(polyID As String, Lat As Double, Lng As Double) As SDUI5Leaflet`
- `RefreshPolyline(polyID As String) As BANanoObject`
- `ClearPolygon(polygonID As String)`
- `ClearPolygonObj(poly As BANanoObject)`
- `ClearPolylineObj(poly As BANanoObject)`
- `ClearPolyline(ID As String)`
- `AddPolygonMarker(polygonID As String, Lat As Double, Lng As Double) As SDUI5Leaflet`
- `AddPolygonMarkerObj(poly As BANanoObject, Lat As Double, Lng As Double) As SDUI5Leaflet`
- `AddPolylineMarkerObj(poly As BANanoObject, Lat As Double, Lng As Double) As SDUI5Leaflet`
- `RefreshPolygonObj(poly As BANanoObject)`
- `RefreshPolylineObj(poly As BANanoObject)`
- `RefreshPolygon(polygonID As String) As BANanoObject`
- `RemoveMarker(markerID As String)`
- `RemoveImage(imgID As String)`
- `RemoveCircle(markerID As String)`
- `RemoveRectangle(markerID As String)`
- `RemovePolygon(markerID As String)`
- `RemovePolyline(markerID As String)`
- `RemoveMarkerObj(MarkerObject As BANanoObject) As SDUI5Leaflet`
- `RemoveCircleObj(MarkerObject As BANanoObject) As SDUI5Leaflet`
- `RemovePolygonObj(MarkerObject As BANanoObject) As SDUI5Leaflet`
- `PolylineFitToBounds(polyID As String)`
- `CircleFitToBounds(polyID As String)`
- `PolygonFitToBounds(polyID As String)`
- `GetPolylineBounds(polyID As String) As Object`
- `GetCircleBounds(id As String) As Object`
- `GetMarkerBounds(id As String) As Object`
- `SetMarkerRotationOrigin(id As String, rotationOrigin As Float)`
- `SetMarkerRotationAngle(id As String, rotationAngle As Float)`
- `GetCircleRadius(id As String) As Int`
- `FitBounds(target As Object)`
- `RemovePolylineObj(MarkerObject As BANanoObject) As SDUI5Leaflet`
- `SetMarkerDraggable(markerID As String, Draggable As Boolean) As SDUI5Leaflet`
- `SetDraggableObj(MarkerObject As BANanoObject, Draggable As Boolean) As SDUI5Leaflet`
- `SetMarkerAutoPan(markerID As String, AutoPan As Boolean) As SDUI5Leaflet`
- `SetAutoPanObj(MarkerObject As BANanoObject, AutoPan As Boolean) As SDUI5Leaflet`
- `SetMarkerTooltip(markerID As String, Tooltip As String) As SDUI5Leaflet`
- `SetPolygonTooltip(markerID As String, Tooltip As String) As SDUI5Leaflet`
- `SetCircleTooltip(markerID As String, Tooltip As String) As SDUI5Leaflet`
- `SetTooltipObj(MarkerObject As BANanoObject, Tooltip As String) As SDUI5Leaflet`
- `SetMarkerPopup(markerID As String, Popup As String) As SDUI5Leaflet`
- `SetPopupObj(MarkerObject As BANanoObject, Popup As String) As SDUI5Leaflet`
- `SetCirclePopup(markerID As String, Popup As String) As SDUI5Leaflet`
- `SetPolygonPopup(markerID As String, Popup As String) As SDUI5Leaflet`
- `BindMarkerEvent(MarkerObject As BANanoObject, Event As String, EventHandler As Object, Callback As String)`
- `UnbindMarkerEvent(MarkerObject As BANanoObject, Event As String, EventHandler As Object, Callback As String)`
- `Locate(bWatch As Boolean, bSetView As Boolean, bEnableHighAccuracy As Boolean)`
- `StopLocate`
- `setLat(s As String)`
- `getLat As String`
- `setLng(s As String)`
- `getLng As String`
- `setClusterMarkers(b As Boolean)`
- `getClusterMarkers As Boolean`
- `EnableClustering(b As Boolean)`
- `GetClusterGroup(clusterID As String) As BANanoObject`
- `CreateClusterGroup(clusterID As String, options As Map) As BANanoObject`
- `AddCircleMarker(markerID As String, markerLat As Double, markerLng As Double, Radius As Int, Color As String, fillColor As String, fillOpacity As Double, Weight As Int) As BANanoObject`
- `AddMarkerToCluster(clusterID As String, markerID As String, markerLat As Double, markerLng As Double) As BANanoObject`
- `AddCircleMarkerToCluster(clusterID As String, markerID As String, markerLat As Double, markerLng As Double, Radius As Int, Color As String, fillColor As String, fillOpacity As Double, Weight As Int) As BANanoObject`
- `ClearCluster(clusterID As String)`
- `RemoveCluster(clusterID As String)`

## SDUI5Link

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `Color` | `String` |
| `TextColor` | `String` |
| `Hover` | `Boolean` |
| `NormalLink` | `Boolean` |
| `Href` | `String` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconSize` | `String` |
| `IconPosition` | `String` |
| `ListItem` | `Boolean` |
| `Target` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `setTextColor(s As String)`
- `getTextColor As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `ResponsiveClass(className As String, xs As Boolean, sm As Boolean, md As Boolean, lg As Boolean)`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setNormalLink(b As Boolean)`
- `getNormalLink As Boolean`
- `setIconPosition(s As String)`
- `getIconPosition As String`
- `setColor(s As String)`
- `setHover(b As Boolean)`
- `setHref(s As String)`
- `setIcon(s As String)`
- `setIconColor(s As String)`
- `setIconSize(s As String)`
- `setTarget(s As String)`
- `getColor As String`
- `getHover As Boolean`
- `getHref As String`
- `getIcon As String`
- `getIconColor As String`
- `getIconSize As String`
- `getTarget As String`
- `getParentID As String`
- `OnEvent(event As String, methodName As String)`
- `AddClass(className As String)`
- `AddAttr(k As String, v As String)`
- `RemoveClass(s As String)`
- `AddStyle(k As String, v As String)`
- `setListItem(b As Boolean)`
- `getListItem As Boolean`

## SDUI5List

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `BackgroundColor` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `setBackgroundColor(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`

## SDUI5ListItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `BackgroundColor` | `String` |
| `CursorPointer` | `Boolean` |
| `ListRow` | `Boolean` |
| `Opacity` | `Int` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `Tracking` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `OnEvent(event As String, MethodName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(s As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setCursorPointer(b As Boolean)`
- `setListRow(b As Boolean)`
- `setOpacity(i As Int)`
- `setTextColor(s As String)`
- `setTextSize(s As String)`
- `setTracking(s As String)`
- `getBackgroundColor As String`
- `getCursorPointer As Boolean`
- `getListRow As Boolean`
- `getOpacity As Int`
- `getTextColor As String`
- `getTextSize As String`
- `getTracking As String`

## SDUI5Loading

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Size` | `String` |
| `Color` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setColor(s As String)`
- `setSize(s As String)`
- `setTypeOf(s As String)`
- `getColor As String`
- `getSize As String`
- `getTypeOf As String`
- `getParentID As String`

## SDUI5LottiePlayer

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Src` | `String` |
| `AutoPlay` | `Boolean` |
| `Background` | `String` |
| `Controls` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Hover` | `Boolean` |
| `Intermission` | `String` |
| `Mode` | `String` |
| `ShouldLoop` | `Boolean` |
| `Speed` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAutoPlay(b As Boolean)`
- `setBackground(s As String)`
- `setControls(b As Boolean)`
- `setHeight(s As String)`
- `setHover(b As Boolean)`
- `setIntermission(s As String)`
- `setMode(s As String)`
- `setShouldLoop(b As Boolean)`
- `setSpeed(s As String)`
- `setSrc(s As String)`
- `setWidth(s As String)`
- `getAutoPlay As Boolean`
- `getBackground As String`
- `getControls As Boolean`
- `getHeight As String`
- `getHover As Boolean`
- `getIntermission As String`
- `getMode As String`
- `getShouldLoop As Boolean`
- `getSpeed As String`
- `getSrc As String`
- `getWidth As String`

## SDUI5MDToast

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `Show`
- `setDuration(i As Int)`
- `setPosition(s As String)`
- `setText(s As String)`
- `setTitle(s As String)`
- `setTypeOf(s As String)`
- `getTitle As String`
- `getDuration As Int`
- `getPosition As String`
- `getText As String`
- `getTypeOf As String`
- `ShowInfo(smessage As String)`
- `ShowError(smessage As String)`
- `ShowSuccess(smessage As String)`
- `ShowWarning(smessage As String)`

## SDUI5MegaMenu

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `Variant` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setText(text As String)`
- `getText As String`
- `setColor(s As String)`
- `getColor As String`
- `setSize(s As String)`
- `getSize As String`
- `setVariant(s As String)`
- `getVariant As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setRounded(s As String)`
- `getRounded As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`

## SDUI5Menu

### Events

- `ItemClick(item As String)`
- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TextColor` | `String` |
| `Size` | `String` |
| `BackgroundColor` | `String` |
| `Direction` | `String` |
| `HasCheckBox` | `Boolean` |
| `HasIcon` | `Boolean` |
| `HasAvatar` | `Boolean` |
| `HasBadge` | `Boolean` |
| `NoWrap` | `Boolean` |
| `OverflowYAuto` | `Boolean` |
| `CheckedColor` | `String` |
| `ItemColor` | `String` |
| `ItemActiveColor` | `String` |
| `ItemActiveTextColor` | `String` |
| `ItemFocusColor` | `String` |
| `ItemHoverColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `RoundedItems` | `Boolean` |
| `Shadow` | `String` |
| `MaxHeight` | `String` |
| `MaxWidth` | `String` |
| `MinHeight` | `String` |
| `MinWidth` | `String` |
| `SmDirection` | `String` |
| `MdDirection` | `String` |
| `LgDirection` | `String` |
| `XlDirection` | `String` |
| `PopOver` | `Boolean` |
| `ClosePopupOnClick` | `Boolean` |
| `Card` | `Boolean` |
| `Dropdown` | `Boolean` |
| `DropdownOpen` | `Boolean` |
| `DropDownHover` | `Boolean` |
| `DropdownPlacement` | `String` |
| `DropdownContent` | `Boolean` |
| `DropDownId` | `String` |
| `CloseDropdownOnClick` | `Boolean` |
| `RawItemClasses` | `String` |
| `RawItemStyles` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `setNoWrap(b As Boolean)`
- `getNoWrap As Boolean`
- `LinkExisting`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasIcon(b As Boolean)`
- `getHasIcon As Boolean`
- `setHasAvatar(b As Boolean)`
- `getHasAvatar As Boolean`
- `setHasBadge(b As Boolean)`
- `getHasBadge As Boolean`
- `setCloseDropdownOnClick(b As Boolean)`
- `setDropDownId(s As String)`
- `getCloseDropdownOnClick As Boolean`
- `getDropDownId As String`
- `setOverflowYAuto(b As Boolean)`
- `getOverflowYAuto As Boolean`
- `setItemActiveTextColor(s As String)`
- `getItemActiveTextColor As String`
- `setItemActiveColor(s As String)`
- `setItemColor(s As String)`
- `setItemFocusColor(s As String)`
- `setItemHoverColor(s As String)`
- `getItemActiveColor As String`
- `getItemColor As String`
- `getItemFocusColor As String`
- `getItemHoverColor As String`
- `setItemClasses(s As String)`
- `setItemStyles(s As String)`
- `getItemClasses As String`
- `getItemStyles As String`
- `setClosePopupOnClick(b As Boolean)`
- `getClosePopupOnClick As Boolean`
- `setCheckedColor(s As String)`
- `setHasCheckBox(b As Boolean)`
- `getCheckedColor As String`
- `getHasCheckBox As Boolean`
- `setCard(b As Boolean)`
- `setDropdownOpen(b As Boolean)`
- `setDropdownPlacement(s As String)`
- `setPopOver(b As Boolean)`
- `setDropDownHover(b As Boolean)`
- `getDropDownHover As Boolean`
- `getCard As Boolean`
- `getDropdownOpen As Boolean`
- `getDropdownPlacement As String`
- `getPopOver As Boolean`
- `getAnchorName As String`
- `setAnchorName(s As String)`
- `setBackgroundColor(s As String)`
- `setDirection(s As String)`
- `setHeight(s As String)`
- `setLgDirection(s As String)`
- `setMaxHeight(s As String)`
- `setMaxWidth(s As String)`
- `setMdDirection(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setSize(s As String)`
- `setSmDirection(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `setXlDirection(s As String)`
- `getBackgroundColor As String`
- `getDirection As String`
- `getHeight As String`
- `getLgDirection As String`
- `getMaxHeight As String`
- `getMaxWidth As String`
- `getMdDirection As String`
- `getMinHeight As String`
- `getMinWidth As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getSize As String`
- `getSmDirection As String`
- `getTextColor As String`
- `getWidth As String`
- `getXlDirection As String`
- `setRoundedItems(b As Boolean)`
- `getRoundedItems As Boolean`
- `AddMenuItemTitle(itemKey As String, itemText As String) As SDUI5MenuItem`
- `AddMenuItem(itemKey As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemIcon(itemKey As String, itemIcon As String, iconSize As String) As SDUI5MenuItem`
- `AddMenuItemIconColor(itemKey As String, itemIcon As String, iconSize As String, iconColor As String) As SDUI5MenuItem`
- `AddMenuItemIconText(itemKey As String, itemIcon As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemAvatarText(parentID As String, itemKey As String, itemAvatar As String, itemAvatarShape As String, itemAvatarSize As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemChild(itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `AddItemParent(parentID As String, itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `AddItemChild(parentID As String, itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `AddMenuItemParent(itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `CloseParents`
- `SetItemOpen(item As String, b As Boolean)`
- `SetItemBadge(item As String, sText As String, sColor As String)`
- `SetItemChecked(item As String, b As Boolean)`
- `SetItemBadgeVisible(item As String, b As Boolean)`
- `SetItemVisible(item As String, b As Boolean)`
- `Clear`
- `SetItemActive(itemKey As String)`
- `SetItemHref(itemKey As String, shref As String, starget As String)`
- `setDropdown(b As Boolean)`
- `setDropdownContent(b As Boolean)`
- `getDropdown As Boolean`
- `getDropdownContent As Boolean`
- `SetIconFillByID(item As String, s As String)`
- `ShowPopOver`
- `ClosePopover`
- `HidePopover`
- `TogglePopover`
- `SetSelected(s As String)`
- `GetSelected As String`

## SDUI5MenuItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `MenuName` | `String` |
| `ItemType` | `String` |
| `Text` | `String` |
| `HasCheckBox` | `Boolean` |
| `HasIcon` | `Boolean` |
| `HasAvatar` | `Boolean` |
| `HasBadge` | `Boolean` |
| `Checked` | `Boolean` |
| `CheckedColor` | `String` |
| `ItemColor` | `String` |
| `ItemActiveColor` | `String` |
| `ItemFocusColor` | `String` |
| `ItemHoverColor` | `String` |
| `Open` | `Boolean` |
| `Avatar` | `String` |
| `AvatarSize` | `String` |
| `AvatarShape` | `String` |
| `Icon` | `String` |
| `IconSize` | `String` |
| `IconColor` | `String` |
| `Parent` | `Boolean` |
| `Active` | `Boolean` |
| `Badge` | `String` |
| `BadgeColor` | `String` |
| `BadgeSize` | `String` |
| `BadgeVisible` | `Boolean` |
| `Focus` | `Boolean` |
| `Href` | `String` |
| `Target` | `String` |
| `Tooltip` | `String` |
| `TooltipPosition` | `String` |
| `PopOverTarget` | `String` |
| `ClosePopupOnClick` | `Boolean` |
| `RawItemClasses` | `String` |
| `RawItemStyles` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `setCloseDropdownOnClick(b As Boolean)`
- `setDropDownId(s As String)`
- `getCloseDropdownOnClick As Boolean`
- `getDropDownId As String`
- `LinkExisting`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `setItemActiveColor(s As String)`
- `setItemColor(s As String)`
- `setItemFocusColor(s As String)`
- `setItemHoverColor(s As String)`
- `getItemActiveColor As String`
- `getItemColor As String`
- `getItemFocusColor As String`
- `getItemHoverColor As String`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasIcon(b As Boolean)`
- `getHasIcon As Boolean`
- `setHasAvatar(b As Boolean)`
- `getHasAvatar As Boolean`
- `setHasBadge(b As Boolean)`
- `getHasBadge As Boolean`
- `setItemClasses(s As String)`
- `setItemStyles(s As String)`
- `getItemClasses As String`
- `getItemStyles As String`
- `setClosePopupOnClick(b As Boolean)`
- `getClosePopupOnClick As Boolean`
- `setChecked(b As Boolean)`
- `getChecked As Boolean`
- `setCheckedColor(s As String)`
- `setHasCheckBox(b As Boolean)`
- `getCheckedColor As String`
- `getHasCheckBox As Boolean`
- `setAvatar(s As String)`
- `setAvatarShape(s As String)`
- `setAvatarSize(s As String)`
- `getAvatar As String`
- `getAvatarShape As String`
- `getAvatarSize As String`
- `setPopOverTarget(s As String)`
- `getPopOverTarget As String`
- `setMenuName(s As String)`
- `getMenuName As String`
- `setActive(b As Boolean)`
- `setBadge(s As String)`
- `setBadgeColor(s As String)`
- `setBadgeSize(s As String)`
- `setFocus(b As Boolean)`
- `setHref(s As String)`
- `setIcon(s As String)`
- `setIconColor(s As String)`
- `setItemType(s As String)`
- `setParent(b As Boolean)`
- `setTarget(s As String)`
- `getActive As Boolean`
- `getBadge As String`
- `getBadgeColor As String`
- `getBadgeSize As String`
- `getFocus As Boolean`
- `getHref As String`
- `getIcon As String`
- `getIconColor As String`
- `getItemType As String`
- `getParent As Boolean`
- `getTarget As String`
- `getTooltip As String`
- `getTooltipPosition As String`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setBadgeVisible(b As Boolean)`
- `getBadgeVisible As Boolean`
- `setOpen(b As Boolean)`
- `getOpen As Boolean`
- `AddMenuItemTitle(itemKey As String, itemText As String) As SDUI5MenuItem`
- `AddMenuItem(itemKey As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemIcon(itemKey As String, itemIcon As String, iconSize As String) As SDUI5MenuItem`
- `AddMenuItemIconColor(itemKey As String, itemIcon As String, iconSize As String, iconColor As String) As SDUI5MenuItem`
- `AddMenuItemIconText(itemKey As String, itemIcon As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemAvatarText(itemKey As String, itemAvatar As String, itemAvatarShape As String, itemAvatarSize As String, itemText As String, itemParent As Boolean) As SDUI5MenuItem`
- `AddMenuItemChild(itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `AddMenuItemParent(itemKey As String, itemIcon As String, itemText As String) As SDUI5MenuItem`
- `Clear`
- `SetItemActive(itemKey As String)`
- `setTooltip(s As String)`
- `setTooltipPosition(s As String)`

## SDUI5Modal

### Events

- `Yes_Click(e As BANanoEvent)`
- `No_Click(e As BANanoEvent)`
- `Cancel_Click(e As BANanoEvent)`
- `Ok_Click(e As BANanoEvent)`
- `Retry_Click(e As BANanoEvent)`
- `Abort_Click(e As BANanoEvent)`
- `Ignore_Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `IsCard` | `Boolean` |
| `Size` | `String` |
| `Title` | `String` |
| `TitleTextColor` | `String` |
| `TitleVisible` | `Boolean` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconSize` | `String` |
| `IconVisible` | `Boolean` |
| `RawHtml` | `String` |
| `Open` | `Boolean` |
| `Closable` | `Boolean` |
| `Backdrop` | `Boolean` |
| `Glass` | `Boolean` |
| `ActionsVisible` | `Boolean` |
| `ActionType` | `String` |
| `BottonsWidth` | `String` |
| `ButtonsShadow` | `String` |
| `ButtonsRounded` | `String` |
| `YesCaption` | `String` |
| `YesTextColor` | `String` |
| `YesColor` | `String` |
| `YesLoading` | `Boolean` |
| `YesVisible` | `Boolean` |
| `NoCaption` | `String` |
| `NoTextColor` | `String` |
| `NoColor` | `String` |
| `NoLoading` | `Boolean` |
| `NoVisible` | `Boolean` |
| `CancelCaption` | `String` |
| `CancelTextColor` | `String` |
| `CancelColor` | `String` |
| `CancelLoading` | `Boolean` |
| `CancelVisible` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `FullScreen` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `Dash` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `MoveFrom` | `String` |
| `SMMoveFrom` | `String` |
| `MDMoveFrom` | `String` |
| `LGMoveFrom` | `String` |
| `XLMoveFrom` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `setTitleVisible(b As Boolean)`
- `getTitleVisible As Boolean`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `setIsCard(b As Boolean)`
- `getIsCard As Boolean`
- `setSize(s As String)`
- `getSize As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `RemoveBodyPadding`
- `RemoveFormPadding`
- `setShadow(s As String)`
- `getShadow As String`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setDash(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getDash As Boolean`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setIconVisible(b As Boolean)`
- `getIconVisible As Boolean`
- `setIcon(s As String)`
- `getIcon As String`
- `setIconColor(s As String)`
- `getIconColor As String`
- `setTitleTextColor(s As String)`
- `getTitleTextColor As String`
- `setButtonsRounded(s As String)`
- `getButtonsRounded As String`
- `setBottonsWidth(s As String)`
- `setButtonsShadow(s As String)`
- `getBottonsWidth As String`
- `getButtonsShadow As String`
- `setFullScreen(b As Boolean)`
- `getFullScreen As Boolean`
- `setHTML(s As String)`
- `getHTML As String`
- `setActionType(s As String)`
- `setActionsVisible(b As Boolean)`
- `setBackdrop(b As Boolean)`
- `setClosable(b As Boolean)`
- `setGlass(b As Boolean)`
- `setHeight(s As String)`
- `setLGMoveFrom(s As String)`
- `setMDMoveFrom(s As String)`
- `setMoveFrom(s As String)`
- `setOpen(b As Boolean)`
- `setSMMoveFrom(s As String)`
- `setTitle(s As String)`
- `setWidth(s As String)`
- `setXLMoveFrom(s As String)`
- `getActionsVisible As Boolean`
- `getBackdrop As Boolean`
- `getClosable As Boolean`
- `getGlass As Boolean`
- `getHeight As String`
- `getLGMoveFrom As String`
- `getMDMoveFrom As String`
- `getMoveFrom As String`
- `getOpen As Boolean`
- `getSMMoveFrom As String`
- `getTitle As String`
- `getWidth As String`
- `getXLMoveFrom As String`
- `getActionType As String`
- `Show`
- `Close`
- `setCancelCaption(s As String)`
- `setCancelColor(s As String)`
- `setCancelLoading(b As Boolean)`
- `setCancelTextColor(s As String)`
- `setCancelVisible(b As Boolean)`
- `setNoCaption(s As String)`
- `setNoColor(s As String)`
- `setNoLoading(b As Boolean)`
- `setNoTextColor(s As String)`
- `setNoVisible(b As Boolean)`
- `setYesCaption(s As String)`
- `setYesColor(s As String)`
- `setYesLoading(b As Boolean)`
- `setYesTextColor(s As String)`
- `setYesVisible(b As Boolean)`
- `getCancelCaption As String`
- `getCancelColor As String`
- `getCancelLoading As Boolean`
- `getCancelTextColor As String`
- `getCancelVisible As Boolean`
- `getNoCaption As String`
- `getNoColor As String`
- `getNoLoading As Boolean`
- `getNoTextColor As String`
- `getNoVisible As Boolean`
- `getYesCaption As String`
- `getYesColor As String`
- `getYesLoading As Boolean`
- `getYesTextColor As String`
- `getYesVisible As Boolean`
- `ResetValidation`
- `Validate(response As Boolean)`
- `IsValid As Boolean`

## SDUI5MultiSelect

### Events

- `Change(Value As String)`
- `Prepend(e As BANanoEvent)`
- `Append(e As BANanoEvent)`
- `Renderer(Item As Map)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Placeholder` | `String` |
| `RawOptions` | `String` |
| `Value` | `String` |
| `ValuesAsIs` | `Boolean` |
| `InputColor` | `String` |
| `Size` | `String` |
| `Width` | `String` |
| `Ghost` | `Boolean` |
| `Grow` | `Boolean` |
| `CheckedColor` | `String` |
| `ChipTextColor` | `String` |
| `Delimiter` | `String` |
| `ValueField` | `String` |
| `TextField` | `String` |
| `SelectedField` | `String` |
| `DisabledField` | `String` |
| `ExtraDataFields` | `String` |
| `Highlight` | `Boolean` |
| `MaxSelections` | `Int` |
| `Searchable` | `Boolean` |
| `ShowSelectAll` | `Boolean` |
| `SingleSelect` | `Boolean` |
| `VirtualScroll` | `Boolean` |
| `VirtualScrollThreshold` | `String` |
| `Hint` | `String` |
| `Required` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `PrependColor` | `String` |
| `PrependImage` | `String` |
| `PrependIcon` | `String` |
| `PrependIconColor` | `String` |
| `PrependVisible` | `Boolean` |
| `AppendColor` | `String` |
| `AppendImage` | `String` |
| `AppendIcon` | `String` |
| `AppendIconColor` | `String` |
| `AppendVisible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `RefreshConfiguration`
- `setDisabledField(s As String)`
- `setSelectedField(s As String)`
- `setTextField(s As String)`
- `setValueField(s As String)`
- `getDisabledField As String`
- `getSelectedField As String`
- `getTextField As String`
- `getValueField As String`
- `SelectAll`
- `GetSelectedValues As List`
- `GetSelectedTexts As List`
- `setAppendColor(s As String)`
- `setAppendIconColor(s As String)`
- `setPrependColor(s As String)`
- `setPrependIconColor(s As String)`
- `getAppendColor As String`
- `getAppendIconColor As String`
- `getPrependColor As String`
- `getPrependIconColor As String`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setPrependVisible(b As Boolean)`
- `setAppendVisible(b As Boolean)`
- `getAppendIcon As String`
- `getAppendVisible As Boolean`
- `getPrependIcon As String`
- `getPrependVisible As Boolean`
- `setOptions(s As String)`
- `SetOptionsFromMap(m As Map)`
- `SetOptionsFromList(m As List)`
- `getOptions As String`
- `setValuesAsIs(b As Boolean)`
- `getValuesAsIs As Boolean`
- `Clear`
- `AddOption(iKey As String, iValue As String)`
- `AddOptions(lst As List)`
- `HasOption(iKey As String) As Boolean`
- `SelectByIndex(idx As Int)`
- `DeselectByIndex(idx As Int)`
- `SelectByValue(iKey As String)`
- `EnableItem(iKey As Boolean, bValue As Boolean)`
- `DeselectByValue(iKey As String)`
- `RemoveOption(iKey As String)`
- `ClearSelected`
- `setInputColor(s As String)`
- `setGhost(b As Boolean)`
- `setGrow(b As Boolean)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setPlaceholder(s As String)`
- `setRequired(b As Boolean)`
- `setAppendImage(s As String)`
- `setAppendIcon(s As String)`
- `getAppendImage As String`
- `setPrependImage(s As String)`
- `getPrependImage As String`
- `setPrependIcon(s As String)`
- `setSize(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `setValue(s As String)`
- `getInputColor As String`
- `getGhost As Boolean`
- `getGrow As Boolean`
- `getHint As String`
- `getLabel As String`
- `getPlaceholder As String`
- `getRequired As Boolean`
- `getSize As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `SetLanguages`
- `SetCountries`
- `SetYears(yearsIntoPast As Int, yearsIntoFuture As Int)`
- `SetMonths`
- `SetDays`
- `setCheckedColor(s As String)`
- `setChipTextColor(s As String)`
- `setDelimiter(s As String)`
- `setExtraDataFields(s As String)`
- `setHighlight(b As Boolean)`
- `setMaxSelections(i As Int)`
- `setSearchable(b As Boolean)`
- `setShowSelectAll(b As Boolean)`
- `setSingleSelect(b As Boolean)`
- `setVirtualScroll(b As Boolean)`
- `setVirtualScrollThreshold(s As String)`
- `getCheckedColor As String`
- `getChipTextColor As String`
- `getDelimiter As String`
- `getExtraDataFields As String`
- `getHighlight As Boolean`
- `getMaxSelections As Int`
- `getSearchable As Boolean`
- `getShowSelectAll As Boolean`
- `getSingleSelect As Boolean`
- `getVirtualScroll As Boolean`
- `getVirtualScrollThreshold As String`

## SDUI5NavBar

### Events

- `TitleClick(e As BANanoEvent)`
- `BurgerClick(value As Boolean)`
- `Back(e As BANanoEvent)`
- `FileChange(e As BANanoEvent)`
- `SearchClick(Value As String)`
- `SearchKeyUp(Value As String)`
- `SearchClear(e As BANanoEvent)`
- `CustomButton(e As BANanoEvent)`
- `Custom_FileChange(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `HasBackButton` | `Boolean` |
| `BackLabel` | `String` |
| `BackLabelVisible` | `Boolean` |
| `Sticky` | `Boolean` |
| `Top` | `String` |
| `ZIndex` | `String` |
| `HasBurger` | `Boolean` |
| `DrawerID` | `String` |
| `HideHamburger` | `Boolean` |
| `HideHamburgerOnLargeScreen` | `Boolean` |
| `HasLogo` | `Boolean` |
| `HideLogo` | `Boolean` |
| `HideLogoOnLargeScreen` | `Boolean` |
| `LogoImage` | `String` |
| `LogoMask` | `String` |
| `LogoWidth` | `String` |
| `LogoHeight` | `String` |
| `Title` | `String` |
| `HideTitle` | `Boolean` |
| `HideTitleOnLargeScreen` | `Boolean` |
| `TitlePosition` | `String` |
| `HideCenterOnSmallScreen` | `Boolean` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `HasFile` | `Boolean` |
| `HasSearch` | `Boolean` |
| `SearchSize` | `String` |
| `SearchWidth` | `String` |
| `ButtonSize` | `String` |
| `ButtonsOutlined` | `Boolean` |
| `Glass` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `GradientActive` | `Boolean` |
| `Gradient` | `String` |
| `GradientColor1` | `Color` |
| `GradientColor2` | `Color` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHideCenterOnSmallScreen(b As Boolean)`
- `getHideCenterOnSmallScreen As Boolean`
- `setDrawerID(s As String)`
- `getDrawerID As String`
- `setHasFile(b As Boolean)`
- `getHasFile As Boolean`
- `setSearchSize(s As String)`
- `getSearchSize As String`
- `GetFiles As List`
- `GetFile As Map`
- `GetFileDataURL As String`
- `Nullify`
- `setSearchWidth(s As String)`
- `getSearchWidth As String`
- `RemoveSearch`
- `setHasSearch(b As Boolean)`
- `getHasSearch As Boolean`
- `getSearchValue As String`
- `setSearchValue(s As String)`
- `SetSearchPlaceholder(s As String)`
- `getSearchID As String`
- `getToolBarButtonID(btnID As String) As String`
- `AddToolbarButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `AddToolbarActionButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `SetToolbarButtonToolTip(btnID As String, tooltip As String, color As String, position As String)`
- `AddToolbarButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `SetToolbarButtonDisabled(btn As String, b As Boolean)`
- `SetToolbarButtonEnable(btn As String, b As Boolean)`
- `SetToolbarButtonLoading(btn As String, b As Boolean)`
- `SetToolbarButtonBadge(btn As String, value As String)`
- `SetToolbarButtonBadgeColor(btn As String, value As String)`
- `SetToolbarButtonBadgeSize(btn As String, value As String)`
- `SetToolbarButtonBadgeRound(btn As String)`
- `SetToolbarButtonBadgeTextColor(btn As String, value As String)`
- `SetToolbarButtonTextColor(btn As String, value As String)`
- `SetToolbarButtonVisible(btn As String, value As Boolean)`
- `SetToolbarButtonColor(btn As String, value As String)`
- `SetToolbarButtonTextColorWhite(id As String)`
- `AddToolbarActionButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `AddToolbarFileUpload(btnID As String, sIcon As String, btnColor As String, bMultiple As Boolean) As SDUI5Button`
- `setHideLogo(b As Boolean)`
- `setHideTitle(b As Boolean)`
- `getHideLogo As Boolean`
- `getHideTitle As Boolean`
- `setHideHamburger(b As Boolean)`
- `setHideHamburgerOnLargeScreen(b As Boolean)`
- `setHideLogoOnLargeScreen(b As Boolean)`
- `setHideTitleOnLargeScreen(b As Boolean)`
- `getHideHamburger As Boolean`
- `getHideHamburgerOnLargeScreen As Boolean`
- `getHideLogoOnLargeScreen As Boolean`
- `getHideTitleOnLargeScreen As Boolean`
- `setSticky(b As Boolean)`
- `setTop(s As String)`
- `setZIndex(s As String)`
- `getSticky As Boolean`
- `getTop As String`
- `getZIndex As String`
- `setHasBurger(b As Boolean)`
- `setHasBackButton(b As Boolean)`
- `setBackLabel(s As String)`
- `setBackLabelVisible(b As Boolean)`
- `getHasBackButton As Boolean`
- `getBackLabel As String`
- `getBackLabelVisible As Boolean`
- `setHasLogo(b As Boolean)`
- `setLogoHeight(s As String)`
- `setLogoImage(s As String)`
- `setLogoMask(s As String)`
- `setLogoWidth(s As String)`
- `getLogoHeight As String`
- `getLogoImage As String`
- `getLogoMask As String`
- `getLogoWidth As String`
- `getHasLogo As Boolean`
- `getHasBurger As Boolean`
- `setTitle(s As String)`
- `setTitlePosition(s As String)`
- `getTitle As String`
- `getTitlePosition As String`
- `setBackgroundColor(s As String)`
- `setGlass(b As Boolean)`
- `setHeight(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getGlass As Boolean`
- `getHeight As String`
- `getTextColor As String`
- `getWidth As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`
- `getParentID As String`
- `HideOnSmall`
- `HideOnMedium`
- `HideOnLarge`
- `FileChangeSingle`
- `FileChangeMultiple`
- `setButtonsOutlined(b As Boolean)`
- `getButtonsOutlined As Boolean`
- `setButtonSize(s As String)`
- `getButtonSize As String`
- `setGradientActive(b As Boolean)`
- `getGradientActive As Boolean`
- `setGradient(s As String)`
- `getGradient As String`

## SDUI5NoUISlider

### Events

- `Change(Values As String)`
- `Slide(Values As String, Handle As Int)`
- `Update(Values As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `SliderType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Hint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `StartValues` | `String` |
| `RangeMin` | `String` |
| `RangeMax` | `String` |
| `StepValue` | `String` |
| `Connect` | `String` |
| `Margin` | `String` |
| `Limit` | `String` |
| `Padding` | `String` |
| `Tooltips` | `Boolean` |
| `PipsMode` | `String` |
| `PipsValues` | `String` |
| `PipsDensity` | `String` |
| `PipsStepped` | `Boolean` |
| `ClickablePips` | `Boolean` |
| `Snap` | `Boolean` |
| `FormatterPrefix` | `String` |
| `FormatterSuffix` | `String` |
| `FormatterDecimals` | `Int` |
| `FormatterThousand` | `String` |
| `FormatterMark` | `String` |
| `FormatterNegative` | `String` |
| `FormatterNegativeBefore` | `String` |
| `FormatterEncoder` | `String` |
| `FormatterDecoder` | `String` |
| `FormatterEdit` | `String` |
| `FormatterUndo` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `TooltipColor` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setStartValues(s As String)`
- `getStartValues As String`
- `setRangeMin(s As String)`
- `getRangeMin As String`
- `setRangeMax(s As String)`
- `getRangeMax As String`
- `setStepValue(s As String)`
- `getStepValue As String`
- `setConnect(s As String)`
- `getConnect As String`
- `setMargin(s As String)`
- `getMargin As String`
- `setLimit(s As String)`
- `getLimit As String`
- `setPadding(s As String)`
- `getPadding As String`
- `setTooltips(b As Boolean)`
- `getTooltips As Boolean`
- `setPipsMode(s As String)`
- `getPipsMode As String`
- `setPipsValues(s As String)`
- `getPipsValues As String`
- `setPipsDensity(s As String)`
- `getPipsDensity As String`
- `setPipsStepped(b As Boolean)`
- `getPipsStepped As Boolean`
- `setClickablePips(b As Boolean)`
- `getClickablePips As Boolean`
- `setSnap(b As Boolean)`
- `getSnap As Boolean`
- `setFormatterPrefix(s As String)`
- `getFormatterPrefix As String`
- `setFormatterSuffix(s As String)`
- `getFormatterSuffix As String`
- `setFormatterDecimals(i As Int)`
- `getFormatterDecimals As Int`
- `setFormatterThousand(s As String)`
- `getFormatterThousand As String`
- `setFormatterMark(s As String)`
- `getFormatterMark As String`
- `setFormatterNegative(s As String)`
- `getFormatterNegative As String`
- `setFormatterNegativeBefore(s As String)`
- `getFormatterNegativeBefore As String`
- `setFormatterEncoder(s As String)`
- `getFormatterEncoder As String`
- `setFormatterDecoder(s As String)`
- `getFormatterDecoder As String`
- `setFormatterEdit(s As String)`
- `getFormatterEdit As String`
- `setFormatterUndo(s As String)`
- `getFormatterUndo As String`
- `setColor(s As String)`
- `getColor As String`
- `setSize(s As String)`
- `getSize As String`
- `setTooltipColor(s As String)`
- `getTooltipColor As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setSliderType(s As String)`
- `getSliderType As String`
- `setLabel(s As String)`
- `getLabel As String`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setHint(s As String)`
- `getHint As String`
- `HintError(s As String)`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`
- `setBorder(b As Boolean)`
- `getBorder As Boolean`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `setShadow(s As String)`
- `getShadow As String`
- `GetValues As String`
- `GetRawValues As String`
- `SetValues(sValues As String)`
- `SetHandle(iHandle As Int, dValue As Double)`
- `Reset`
- `DisableSlider`
- `EnableSlider`
- `StepUp(iSteps As Int)`
- `StepDown(iSteps As Int)`
- `UpdateOptions(sOptions As String)`
- `Rebuild`
- `GetPositions As String`
- `Destroy`

## SDUI5OTP

### Events

- `Complete(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Value` | `String` |
| `MaxLen` | `Int` |
| `TypeOf` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `Compare(txt As String) As Boolean`
- `setValue(txt As String)`
- `getValue As String`
- `setMaxLen(i As Int)`
- `setTypeOf(s As String)`
- `getMaxLen As Int`
- `getTypeOf As String`

## SDUI5OfficeRibbon

### Events

- `ColorChange(value As String)`
- `ComboChange(id As String, value As String, text as string)`
- `CheckBoxChange(id As String, checked As Boolean)`
- `ButtonID(args As Map)`
- `TabSelected(args As Map)`
- `LauncherIconClick(args As Map)`
- `FileMenu(args As Map)`
- `Button(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `LicenseKey` | `String` |
| `FileMenuText` | `String` |
| `FileMenuVisible` | `Boolean` |
| `ShowItemOnClick` | `Boolean` |
| `ActiveLayout` | `String` |
| `CssClass` | `String` |
| `EnableKeyTips` | `Boolean` |
| `EnablePersistence` | `Boolean` |
| `EnableRtl` | `Boolean` |
| `HideLayoutSwitcher` | `Boolean` |
| `IsMinimized` | `Boolean` |
| `LauncherIconCss` | `String` |
| `LayoutSwitcherKeyTip` | `String` |
| `Locale` | `String` |
| `SelectedTab` | `Int` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setShowItemOnClick(b As Boolean)`
- `getShowItemOnClick As Boolean`
- `setFileMenuVisible(b As Boolean)`
- `getFileMenuVisible As Boolean`
- `Clear`
- `ClearFileItems`
- `AddFileMenuItem(id As String, text As String, iconCss As String) As SDUI5OfficeRibbon`
- `AddFileMenuSeparator As SDUI5OfficeRibbon`
- `AddTab(tabID As String, tabCaption As String, cssClass As String, keyTip As String) As SDUI5OfficeRibbon`
- `AddGroup(tabGroup As String, groupHeader As String, groupIconCss As String, showLauncherIcon As Boolean, rowOrientation As Boolean) As SDUI5OfficeRibbon`
- `AddCollection(tabGroupCol As String, cssClass As String) As SDUI5OfficeRibbon`
- `AddSplitButton(tabGroupColItem As String, iconCss As String, itemText As String, childItems As Map) As SDUI5OfficeRibbon`
- `AddSplitButtonItem(tabGroupColItem As String, itemText As String) As SDUI5OfficeRibbon`
- `AddButton(tabGroupColItem As String, iconCss As String, itemText As String) As SDUI5OfficeRibbon`
- `AddButtonMedium(tabGroupColItem As String, iconCss As String, itemText As String) As SDUI5OfficeRibbon`
- `AddButtonSmall(tabGroupColItem As String, iconCss As String, itemText As String) As SDUI5OfficeRibbon`
- `AddButtonLarge(tabGroupColItem As String, iconCss As String, itemText As String) As SDUI5OfficeRibbon`
- `AddButtonGroup(tabGroupColItem As String, selection As Int) As SDUI5OfficeRibbon`
- `AddButtonGroupItem(tabGroupColItemChild As String, iconCss As String, bSelected As Boolean) As SDUI5OfficeRibbon`
- `AddColorPicker(tabGroupColItem As String, itemValue As String) As SDUI5OfficeRibbon`
- `GetActionID(args As Map) As String`
- `GetColor(args As Map) As String`
- `GetChecked(args As Map) As Boolean`
- `SetButtonIsToggle(tabGroupColItem As String, isToggle As Boolean) As SDUI5OfficeRibbon`
- `SetItemToolTip(tabGroupColItem As String, title As String, cssClass As String, iconCss As String, content As String) As SDUI5OfficeRibbon`
- `SetItemSizeLarge(tabGroupColItem As String) As SDUI5OfficeRibbon`
- `SetItemCssClass(tabGroupColItem As String, cssClass As String) As SDUI5OfficeRibbon`
- `SetItemSizeSmall(tabGroupColItem As String) As SDUI5OfficeRibbon`
- `SetItemSizeMedium(tabGroupColItem As String) As SDUI5OfficeRibbon`
- `SetItemEnabled(tabGroupColItem As String, itemEnabled As Boolean) As SDUI5OfficeRibbon`
- `AddCheckBox(tabGroupColItem As String, itemLabel As String, checked As Boolean) As SDUI5OfficeRibbon`
- `AddButtonIcon(tabGroupColItem As String, iconCss As String, itemText As String) As SDUI5OfficeRibbon`
- `AddComboBox(tabGroupColItem As String, dataSource As Object, selectedIndex As Int, allowFiltering As Boolean, width As String) As SDUI5OfficeRibbon`
- `SetGroupKeyTip(groupName As String, keyTip As String, launcherIconKeyTip As String) As SDUI5OfficeRibbon`
- `SetGroupOverflowHeader(groupName As String, overflowHeader As Boolean) As SDUI5OfficeRibbon`
- `SetGroupShowLauncherIcon(groupName As String, showLauncherIcon As Boolean) As SDUI5OfficeRibbon`
- `SetGroupCssClass(groupName As String, cssClass As String) As SDUI5OfficeRibbon`
- `SetGroupOrientationRow(groupName As String) As SDUI5OfficeRibbon`
- `SetGroupOrientationColumn(groupName As String) As SDUI5OfficeRibbon`
- `SetGroupOrientation(groupName As String, orientation As String) As SDUI5OfficeRibbon`
- `SetGroupEnableGroupOverflow(groupName As String, enableGroupOverflow As Boolean) As SDUI5OfficeRibbon`
- `SetGroupCollapsed(groupName As String, isCollapsed As Boolean) As SDUI5OfficeRibbon`
- `SetGroupCollapsible(groupName As String, isCollapsible As Boolean) As SDUI5OfficeRibbon`
- `setFileMenuText(s As String)`
- `getFileMenuText As String`
- `Refresh`
- `setActiveLayout(s As String)`
- `setCssClass(s As String)`
- `setEnableKeyTips(b As Boolean)`
- `setEnablePersistence(b As Boolean)`
- `setEnableRtl(b As Boolean)`
- `setHideLayoutSwitcher(b As Boolean)`
- `setIsMinimized(b As Boolean)`
- `setLauncherIconCss(s As String)`
- `setLayoutSwitcherKeyTip(s As String)`
- `setLocale(s As String)`
- `setSelectedTab(i As Int)`
- `setWidth(s As String)`
- `getActiveLayout As String`
- `getCssClass As String`
- `getEnableKeyTips As Boolean`
- `getEnablePersistence As Boolean`
- `getEnableRtl As Boolean`
- `getHideLayoutSwitcher As Boolean`
- `getIsMinimized As Boolean`
- `getLauncherIconCss As String`
- `getLayoutSwitcherKeyTip As String`
- `getLocale As String`
- `getSelectedTab As Int`
- `getWidth As String`
- `setLicenseKey(s As String)`
- `getLicenseKey As String`

## SDUI5PDFViewer

### Events

- `Load(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `FileName` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setFileName(s As String)`
- `setHeight(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setWidth(s As String)`
- `getFileName As String`
- `getHeight As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getWidth As String`

## SDUI5Page

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ClearParent` | `Boolean` |
| `Active` | `Boolean` |
| `Title` | `String` |
| `Icon` | `String` |
| `Color` | `String` |
| `RawDescription` | `String` |
| `RawKeywords` | `String` |
| `BackgroundImage` | `String` |
| `BackgroundColor` | `String` |
| `FullPage` | `Boolean` |
| `FullScreen` | `Boolean` |
| `ResizePageView` | `Boolean` |
| `Container` | `Boolean` |
| `CenterChildren` | `Boolean` |
| `MxAuto` | `Boolean` |
| `Flex` | `Boolean` |
| `FlexCol` | `Boolean` |
| `Columns` | `String` |
| `FlexWrap` | `Boolean` |
| `Gap` | `String` |
| `Grid` | `Boolean` |
| `GridCols` | `String` |
| `DeviceGridCols` | `String` |
| `Glass` | `Boolean` |
| `TextColor` | `String` |
| `Width` | `String` |
| `MinW` | `String` |
| `MaxW` | `String` |
| `WFull` | `Boolean` |
| `Height` | `String` |
| `MinH` | `String` |
| `MaxH` | `String` |
| `HFull` | `Boolean` |
| `AsForm` | `Boolean` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `GradientActive` | `Boolean` |
| `Gradient` | `String` |
| `GradientColor1` | `Color` |
| `GradientColor2` | `Color` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(CallBack As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `Clear`
- `setActive(b As Boolean)`
- `getActive As Boolean`
- `setIcon(s As String)`
- `getIcon As String`
- `setColor(s As String)`
- `getColor As String`
- `ClearPageView`
- `setGlass(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getRounded As String`
- `getShadow As String`
- `setTextColor(s As String)`
- `setColumns(s As String)`
- `getColumns As String`
- `setGridCols(s As String)`
- `getGridCols As String`
- `setDeviceGridCols(s As String)`
- `getDeviceGridCols As String`
- `setFullPage(b As Boolean)`
- `getFullPage As Boolean`
- `setResizePageView(b As Boolean)`
- `getResizePageView As Boolean`
- `setFullScreen(b As Boolean)`
- `getFullScreen As Boolean`
- `setDescription(v As String)`
- `getDescription As String`
- `setKeywords(v As String)`
- `getKeywords As String`
- `setTitle(v As String)`
- `getTitle As String`
- `CellID(r As Int, c As Int) As String`
- `CellHere(r As Int, c As Int) As String`
- `Cell(r As Int, c As Int) As SDUI5Container`
- `Row(r As Int) As SDUI5Container`
- `setBackGroundImage(url As String)`
- `getBackGroundImage As String`
- `SetRowStyles(r As Int, styleNames As Map)`
- `SetRowClasses(r As Int, classNames As List)`
- `SetRCClasses(r As Int, c As Int, classNames As List)`
- `SetRCStyles(r As Int, c As Int, styleNames As Map)`
- `SetRCSizes(r As Int, c As Int, gxs As Int, gsm As Int, gmd As Int, glg As Int, gxl As Int)`
- `SetRCMargin(r As Int, c As Int, gma As String, gmt As String, gmb As String, gml As String, gmr As String, gmx As String, gmy As String)`
- `SetRCPadding(r As Int, c As Int, gpa As String, gpt As String, gpb As String, gpl As String, gpr As String, gpx As String, gpy As String)`
- `BuildGrid`
- `On(event As String, CallBack As Object, MethodName As String)`
- `ScrollToTop`
- `LoadComponentJson(designName As String)`
- `ResetValidation`
- `YesClickValidateEach`
- `YesClickValidateForm`
- `Validate(response As Boolean)`
- `IsValid As Boolean`
- `LinkExisting(xPage As String)`
- `setContainer(b As Boolean)`
- `setMxAuto(b As Boolean)`
- `setFlex(b As Boolean)`
- `setFlexCol(b As Boolean)`
- `setFlexWrap(b As Boolean)`
- `setGap(s As String)`
- `setGrid(b As Boolean)`
- `setWidth(s As String)`
- `setMinW(s As String)`
- `setMaxW(s As String)`
- `setWFull(b As Boolean)`
- `setHeight(s As String)`
- `setMinH(s As String)`
- `setMaxH(s As String)`
- `setHFull(b As Boolean)`
- `setAsForm(b As Boolean)`
- `getContainer As Boolean`
- `getMxAuto As Boolean`
- `getFlex As Boolean`
- `getFlexCol As Boolean`
- `getFlexWrap As Boolean`
- `getGap As String`
- `getGrid As Boolean`
- `getGlass As Boolean`
- `getTextColor As String`
- `getWidth As String`
- `getMinW As String`
- `getMaxW As String`
- `getWFull As Boolean`
- `getHeight As String`
- `getMinH As String`
- `getMaxH As String`
- `getHFull As Boolean`
- `getAsForm As Boolean`
- `setClearParent(b As Boolean)`
- `getClearParent As Boolean`
- `setGradientActive(b As Boolean)`
- `getGradientActive As Boolean`
- `setGradient(s As String)`
- `getGradient As String`

## SDUI5Panel

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Flexbox` | `Boolean` |
| `Flex` | `String` |
| `FlexBasis` | `String` |
| `FlexDirection` | `String` |
| `FlexGrow` | `String` |
| `FlexShrink` | `String` |
| `FlexWrap` | `String` |
| `Text` | `String` |
| `TextAlign` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `BackgroundImage` | `String` |
| `CenterChildren` | `Boolean` |
| `Grid` | `Boolean` |
| `Gap` | `String` |
| `GapX` | `String` |
| `GapY` | `String` |
| `SMGap` | `String` |
| `MDGap` | `String` |
| `LGGap` | `String` |
| `XLGap` | `String` |
| `GridCols` | `String` |
| `GridFlow` | `String` |
| `GridRows` | `String` |
| `ColSpan` | `String` |
| `ColSpanXs` | `String` |
| `ColSpanSm` | `String` |
| `ColSpanMd` | `String` |
| `ColSpanLg` | `String` |
| `ColSpanXl` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `RowSpan` | `String` |
| `Shadow` | `String` |
| `AlignContent` | `String` |
| `AlignItems` | `String` |
| `AlignSelf` | `String` |
| `JustifyContent` | `String` |
| `JustifyItems` | `String` |
| `JustifySelf` | `String` |
| `PlaceContent` | `String` |
| `PlaceItems` | `String` |
| `PlaceSelf` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `RawBorderColor` | `String` |
| `RawBorderStyle` | `String` |
| `RawBorderWidth` | `String` |
| `RawBorderRadius` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setBorderStyle(s As String)`
- `getBorderStyle As String`
- `setBorderWidth(s As String)`
- `getBorderWidth As String`
- `setBorderRadius(s As String)`
- `getBorderRadius As String`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundImage(s As String)`
- `getBackgroundImage As String`
- `setLGGap(s As String)`
- `setMDGap(s As String)`
- `setSMGap(s As String)`
- `setXLGap(s As String)`
- `getLGGap As String`
- `getMDGap As String`
- `getSMGap As String`
- `getXLGap As String`
- `setGapX(s As String)`
- `getGapX As String`
- `setGapY(s As String)`
- `getGapY As String`
- `setAlignContent(s As String)`
- `setAlignItems(s As String)`
- `setAlignSelf(s As String)`
- `setJustifyContent(s As String)`
- `setJustifyItems(s As String)`
- `setJustifySelf(s As String)`
- `setPlaceContent(s As String)`
- `setPlaceItems(s As String)`
- `setPlaceSelf(s As String)`
- `getAlignContent As String`
- `getAlignItems As String`
- `getAlignSelf As String`
- `getJustifyContent As String`
- `getJustifyItems As String`
- `getJustifySelf As String`
- `getPlaceContent As String`
- `getPlaceItems As String`
- `getPlaceSelf As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setBackgroundColor(s As String)`
- `setColSpan(s As String)`
- `setColSpanLg(s As String)`
- `setColSpanMd(s As String)`
- `setColSpanSm(s As String)`
- `setColSpanXl(s As String)`
- `setColSpanXs(s As String)`
- `setFlex(s As String)`
- `setFlexBasis(s As String)`
- `setFlexDirection(s As String)`
- `setFlexGrow(s As String)`
- `setFlexShrink(s As String)`
- `setFlexWrap(s As String)`
- `setFlexbox(b As Boolean)`
- `setGap(s As String)`
- `setGrid(b As Boolean)`
- `setGridCols(s As String)`
- `setGridFlow(s As String)`
- `setGridRows(s As String)`
- `setHeight(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setRowSpan(s As String)`
- `setShadow(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getColSpan As String`
- `getColSpanLg As String`
- `getColSpanMd As String`
- `getColSpanSm As String`
- `getColSpanXl As String`
- `getColSpanXs As String`
- `getFlex As String`
- `getFlexBasis As String`
- `getFlexDirection As String`
- `getFlexGrow As String`
- `getFlexShrink As String`
- `getFlexWrap As String`
- `getFlexbox As Boolean`
- `getGap As String`
- `getGrid As Boolean`
- `getGridCols As String`
- `getGridFlow As String`
- `getGridRows As String`
- `getHeight As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getRowSpan As String`
- `getShadow As String`
- `getTextColor As String`
- `getWidth As String`
- `GetAttr(attr As String) As String`
- `SetAttr(k As String, v As String)`
- `setTextAlign(s As String)`
- `getTextAlign As String`
- `Clear`
- `Append(s As String)`

## SDUI5Phone

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Artboard` | `Int` |
| `BorderColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Horizontal` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setArtboard(i As Int)`
- `setBorderColor(s As String)`
- `setHeight(s As String)`
- `setHorizontal(b As Boolean)`
- `setShadow(s As String)`
- `setWidth(s As String)`
- `getArtboard As Int`
- `getBorderColor As String`
- `getHeight As String`
- `getHorizontal As Boolean`
- `getShadow As String`
- `getWidth As String`

## SDUI5Pivot

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Toolbar` | `Boolean` |
| `DataSourceData` | `String` |
| `DataSourceFileName` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setDataSourceData(s As String)`
- `setDataSourceFileName(s As String)`
- `setHeight(s As String)`
- `setToolbar(b As Boolean)`
- `setWidth(s As String)`
- `getDataSourceData As String`
- `getDataSourceFileName As String`
- `getHeight As String`
- `getToolbar As Boolean`
- `getWidth As String`
- `getPivot As BANanoObject`
- `SetFileName(fileName As String)`
- `SetData(records As List)`
- `SetJSON(jsonString As String)`
- `SetReport(report As Object)`
- `SetReportJSON(jsonString As String)`
- `SetOptions(xOptions As Map)`
- `SetGridType(gridType As String)`
- `LoadReport(url As String)`
- `GetReport As Map`
- `ExpandAllData`
- `CollapseAllData`
- `Refresh`
- `Clear`
- `ExportTo(exportType As String, fileName As String)`

## SDUI5Preferences

### Events

- `PropertyChange(ID As String, Item As Map)`
- `Change(item As Map)`
- `SearchClick(e As BANanoEvent)`
- `SearchKeyUp(e As BANanoEvent)`
- `SearchClear(e As BANanoEvent)`
- `Property_Toggle(Status As Boolean)`
- `Property_AppendClick(e As BANanoEvent)`
- `Property_PrependClick(e As BANanoEvent)`
- `Property_FileChange(e As BANanoEvent)`
- `Property_Click(e As BANanoEvent)`
- `Button_Click(e As BANanoEvent)`
- `Button_FileChange(e As BANanoEvent)`
- `Yes_Click(e As BANanoEvent)`
- `No_Click(e As BANanoEvent)`
- `Cancel_Click(e As BANanoEvent)`
- `Download_Click(e As BANanoEvent)`
- `Add_Click(e As BANanoEvent)`
- `Save_Click(e As BANanoEvent)`
- `Delete_Click(e As BANanoEvent)`
- `Refresh_Click(e As BANanoEvent)`
- `Back_Click(e As BANanoEvent)`
- `FileChange(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Title` | `String` |
| `Card` | `Boolean` |
| `CardBorder` | `Boolean` |
| `HasSearch` | `Boolean` |
| `HasActions` | `Boolean` |
| `SearchVisible` | `Boolean` |
| `SearchSize` | `String` |
| `SearchWidth` | `String` |
| `ButtonSize` | `String` |
| `ButtonsOutlined` | `Boolean` |
| `HasAddNew` | `Boolean` |
| `AddNewTooltip` | `String` |
| `HasSave` | `Boolean` |
| `SaveTooltip` | `String` |
| `HasDelete` | `Boolean` |
| `DeleteTooltip` | `String` |
| `HasRefresh` | `Boolean` |
| `RefreshTooltip` | `String` |
| `HasUpload` | `Boolean` |
| `UploadTooltip` | `String` |
| `HasDownload` | `Boolean` |
| `DownloadTooltip` | `String` |
| `HasBack` | `Boolean` |
| `BackTooltip` | `String` |
| `ComponentSize` | `String` |
| `IsZebra` | `Boolean` |
| `PropertyPadding` | `String` |
| `TooltipColor` | `String` |
| `TooltipPosition` | `String` |
| `TooltipAlignment` | `String` |
| `TopActionsVisible` | `Boolean` |
| `WrapActions` | `Boolean` |
| `ActionsVisible` | `Boolean` |
| `Shadow` | `String` |
| `ActionType` | `String` |
| `YesVisible` | `Boolean` |
| `NoVisible` | `Boolean` |
| `CancelVisible` | `Boolean` |
| `BottonsWidth` | `String` |
| `ButtonsShadow` | `String` |
| `ButtonsRounded` | `String` |
| `YesCaption` | `String` |
| `YesColor` | `String` |
| `YesTextColor` | `String` |
| `YesLoading` | `Boolean` |
| `NoCaption` | `String` |
| `NoColor` | `String` |
| `NoTextColor` | `String` |
| `NoLoading` | `Boolean` |
| `CancelCaption` | `String` |
| `CancelColor` | `String` |
| `CancelTextColor` | `String` |
| `CancelLoading` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(CallBack As Object, Name As String, EventName As String)`
- `ClearDesigns`
- `LoadDesign(designName As String) As Boolean`
- `GetDesign(designName As String) As Map`
- `GetDesignComplete(designName As String) As List`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `SetPropertyAlwaysVisible(lst As List)`
- `ShowAlwaysVisible`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasSearch(b As Boolean)`
- `getHasSearch As Boolean`
- `setHasActions(b As Boolean)`
- `getHasActions As Boolean`
- `setHasDownload(b As Boolean)`
- `getHasDownload As Boolean`
- `setHasUpload(b As Boolean)`
- `getHasUpload As Boolean`
- `getUploadTooltip As String`
- `getDownloadTooltip As String`
- `setUploadTooltip(s As String)`
- `Nullify`
- `GetFiles As List`
- `GetFile As Map`
- `GetFileDataURL As String`
- `setHasRefresh(b As Boolean)`
- `getHasRefresh As Boolean`
- `setHasBack(b As Boolean)`
- `getHasBack As Boolean`
- `MoveBackButton`
- `setHasDelete(b As Boolean)`
- `getHasDelete As Boolean`
- `setHasSave(b As Boolean)`
- `getHasSave As Boolean`
- `setHasAddNew(b As Boolean)`
- `getHasAddNew As Boolean`
- `getAddNewTooltip As String`
- `getBackTooltip As String`
- `getDeleteTooltip As String`
- `getSaveTooltip As String`
- `getRefreshTooltip As String`
- `setAddNewTooltip(s As String)`
- `setBackTooltip(s As String)`
- `setDeleteTooltip(s As String)`
- `setRefreshTooltip(s As String)`
- `setSaveTooltip(s As String)`
- `setCard(b As Boolean)`
- `getCard As Boolean`
- `setCardBorder(b As Boolean)`
- `getCardBorder As Boolean`
- `ShowSearch(b As Boolean)`
- `ShowActions(b As Boolean)`
- `setButtonsRounded(s As String)`
- `getButtonsRounded As String`
- `setBottonsWidth(s As String)`
- `setButtonsShadow(s As String)`
- `getBottonsWidth As String`
- `getButtonsShadow As String`
- `getTopActionsVisible As Boolean`
- `getActionsVisible As Boolean`
- `setCancelCaption(s As String)`
- `setCancelColor(s As String)`
- `setCancelLoading(b As Boolean)`
- `setCancelTextColor(s As String)`
- `setCancelVisible(b As Boolean)`
- `setNoCaption(s As String)`
- `setNoColor(s As String)`
- `setNoLoading(b As Boolean)`
- `setNoTextColor(s As String)`
- `setNoVisible(b As Boolean)`
- `setYesCaption(s As String)`
- `setYesColor(s As String)`
- `setYesLoading(b As Boolean)`
- `setYesTextColor(s As String)`
- `setYesVisible(b As Boolean)`
- `getCancelCaption As String`
- `getCancelColor As String`
- `getCancelLoading As Boolean`
- `getCancelTextColor As String`
- `getCancelVisible As Boolean`
- `getNoCaption As String`
- `getNoColor As String`
- `getNoLoading As Boolean`
- `getNoTextColor As String`
- `getNoVisible As Boolean`
- `getYesCaption As String`
- `getYesColor As String`
- `getYesLoading As Boolean`
- `getYesTextColor As String`
- `getYesVisible As Boolean`
- `setTopActionsVisible(b As Boolean)`
- `setActionsVisible(b As Boolean)`
- `setShadow(s As String)`
- `getShadow As String`
- `setButtonSize(s As String)`
- `setButtonsOutlined(b As Boolean)`
- `setComponentSize(s As String)`
- `setIsZebra(b As Boolean)`
- `setPropertyPadding(s As String)`
- `setSearchSize(s As String)`
- `setSearchVisible(b As Boolean)`
- `setSearchWidth(s As String)`
- `setTitle(s As String)`
- `setTooltipColor(s As String)`
- `setTooltipAlignment(s As String)`
- `getTooltipAlignment As String`
- `setWrapActions(b As Boolean)`
- `getButtonSize As String`
- `getButtonsOutlined As Boolean`
- `getComponentSize As String`
- `getIsZebra As Boolean`
- `getPropertyPadding As String`
- `getSearchSize As String`
- `getSearchVisible As Boolean`
- `getSearchWidth As String`
- `getTitle As String`
- `getTooltipColor As String`
- `getWrapActions As Boolean`
- `PropertyConfig`
- `LoadFromJSONString(fContents As String)`
- `Refresh`
- `ToString As String`
- `PropertyBagFromList(fContents As List)`
- `HideAllProperties`
- `UpdatePropertyPadding(pClass As String)`
- `PropertyBuilderMap(sb As StringBuilder, spropName As String, m As Map)`
- `SetPropertyRequired(Key As String, status As Boolean)`
- `ShowPropOnCondition`
- `AddProperty(options As Map)`
- `getHeadingID As String`
- `getBodyID As String`
- `getFooterID As String`
- `getSearchValue As String`
- `setSearchValue(s As String)`
- `SetSearchPlaceholder(s As String)`
- `getSearchID As String`
- `getToolBarButtonID(btnID As String) As String`
- `Clear`
- `ClearOverwrites`
- `getName As String`
- `AddPropertyDialer(Key As String, Title As String, DefaultValue As String, Required As Boolean, iMinValue As Int, iStepValue As Int, iMaxValue As Int)`
- `OnEventByID(sID As String, event As String, CallBack As Object, MethodName As String)`
- `OnEvent(xElement As BANanoElement, event As String, CallBack As Object, MethodName As String)`
- `SetPropertyDialerIncrement(Key As String)`
- `SetPropertyDialerDecrement(Key As String)`
- `ClearAllGuides`
- `SetGuides(propKeys As List)`
- `AddPropertyTextBox(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `AddPropertyPlusMinus(Key As String, Title As String, DefaultValue As String, Required As Boolean, MinValue As String, StepValue As String, MaxValue As String)`
- `AddPropertyTextBoxGroup(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `AddPropertySelectGroup(Key As String, Title As String, DefaultValue As String, Required As Boolean, Options As Map)`
- `AddPropertyPasswordGroup(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `SetPropertyPrependIcon(Key As String, picon As String)`
- `SetPropertyTopLeftRadius(Key As String, v As String)`
- `SetPropertyTopRightRadius(Key As String, v As String)`
- `SetPropertyBottomLeftRadius(Key As String, v As String)`
- `SetPropertyBottomRightRadius(Key As String, v As String)`
- `SetPropertyPrependIconLoading(Key As String, bLoading As Boolean)`
- `SetPropertyAppendIconLoading(Key As String, bLoading As Boolean)`
- `SetPropertyAppendIconColor(Key As String, iColor As String)`
- `SetPropertyPrependIconColor(Key As String, iColor As String)`
- `SetPropertyAppendIcon(Key As String, picon As String)`
- `SetPropertyPrefix(Key As String,l As String)`
- `SetPropertySuffix(Key As String,l As String)`
- `SetPropertyShowEyes(Key As String, b As Boolean)`
- `SetPropertyToggleEyes(Key As String)`
- `AddPropertyDatePicker(Key As String, Title As String, DefaultValue As String, Required As Boolean, DateFormat As String, DisplayDateFormat As String, locale As String)`
- `AddPropertyColorWheel(Key As String, Title As String, DefaultValue As String, Required As Boolean, iHandleDiameter As Int, iWheelDiameter As Int, iWheelThickness As Int, sWheelPlacement As String)`
- `AddPropertyDateTimePicker(Key As String, Title As String, DefaultValue As String, Required As Boolean, DateFormat As String, DisplayDateFormat As String, Time24Hours As Boolean, locale As String)`
- `AddPropertyTimePicker(Key As String, Title As String, DefaultValue As String, Required As Boolean, TimeFormat As String, DisplayFormat As String, Time24Hours As Boolean, locale As String)`
- `AddPropertyPassword(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `AddPropertyNumber(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `AddPropertyTelephone(Key As String, Title As String, DefaultValue As String, Required As Boolean)`
- `AddPropertyEmail(Key As String, Title As String, DefaultValue As String, Color As String)`
- `AddPropertyLabel(Key As String, Title As String, DefaultValue As String, Color As String)`
- `AddPropertyLink(Key As String, Title As String, DefaultValue As String, Color As String)`
- `AddPropertyPlaceHolder(Key As String, Title As String, DefaultValue As String)`
- `SetPropertyHTML(Key As String, value As String)`
- `SetPropertyTypePassword(Key As String, b As Boolean)`
- `SetPropertyType(Key As String, typeOf As String)`
- `SetPropertyNoArrows(Key As String)`
- `SetPropertyEnabled(Key As String, xEnabled As Boolean)`
- `SetPropertyAutoFocus(Key As String, p As Boolean)`
- `SetPropertyFocus(Key As String)`
- `SetPropertyEnsureVisible(Key As String)`
- `PropertiesAreValid(props As List) As Boolean`
- `PropertyIsMatch(fld1 As String, fld2 As String) As Boolean`
- `AddPropertyTextArea(Key As String, Title As String, DefaultValue As String, Required As Boolean, sRows As String)`
- `SetPropertyRangeText(Key As String, value As String)`
- `SetPropertyProgressText(Key As String, value As String)`
- `SetPropertyCaption(Key As String, value As String)`
- `SetPropertyPlaceHolder(Key As String, value As String)`
- `SetPropertyToolTip(Key As String, value As String)`
- `SetPropertyAlignment(Key As String, value As String)`
- `SetPropertyValue(Key As String, value As String)`
- `GetPropertyHintID(Key As String) As String`
- `GetPropertyValue(Key As String) As String`
- `GetPropertyFile(Key As String) As Object`
- `GetPropertyImage(Key As String) As String`
- `SetPropertyBadge(Key As String, value As Object)`
- `AddPropertySelect(Key As String, Title As String, DefaultValue As String, Required As Boolean, Options As Map)`
- `SetPropertySelectMap(Key As String, Options As Map)`
- `SetPropertySelectClear(Key As String)`
- `SetPropertySelectAddItem(Key As String, itemValue As String, itemText As String)`
- `SetPropertySelectItemsList(Key As String, Options As List)`
- `SetPropertyAvatarGroupItems(Key As String, Images As List)`
- `SetPropertySelectItemsListSort(Key As String, Options As List)`
- `SetPropertySelectItemsOptions(Key As String, delim As String, bSort As Boolean, bAddNothingSelected As Boolean, sOptions As String)`
- `SetPropertySelectItemsList1(Key As String, bAddNothingSelected As Boolean, Options As List)`
- `AddPropertyFileInput(Key As String, Title As String, Required As Boolean, sAccept As String, bMultiple As Boolean)`
- `AddPropertyFileInputProgress(Key As String, Title As String, xSize As String, xIcon As String, xIconSize As String, xColor As String, xTextColor As String)`
- `AddPropertyCamCorder(Key As String, Title As String, xSize As String, xIconSize As String, xColor As String, xTextColor As String)`
- `AddPropertyCamera(Key As String, Title As String, xSize As String, xIconSize As String, xColor As String, xTextColor As String)`
- `AddPropertyMicrophone(Key As String, Title As String, xSize As String, xIconSize As String, xColor As String, xTextColor As String)`
- `SetPropertyFileInputAccept(key As String, saccept As String)`
- `SetPropertyFileInputProgressMicrophone(key As String)`
- `SetPropertyFileInputMultiple(key As String, b As Boolean)`
- `SetPropertyFileInputProgressLoading(key As String, Value As Int, Status As Boolean)`
- `AddPropertyAvatar(Key As String, Title As String, sSize As String, Shape As String, Url As String)`
- `SetPropertyAvatarRing(Key As String, bHasRing As Boolean, ringColor As String, ringOffset As String, ringOffsetColor As String)`
- `AddPropertyAvatarPlaceholder(Key As String, Title As String, DefaultValue As String, sSize As String, Shape As String, Color As String, textColor As String, textSize As String)`
- `AddPropertyAvatarGroup(Key As String, Title As String, sSize As String, Shape As String, Images As List)`
- `SetPropertyAvatarOnline(Key As String, bOnlineStatus As Boolean, bStatus As Boolean)`
- `SetPropertyAvatarMask(Key As String, Shape As String)`
- `SetPropertyImageMask(Key As String, Shape As String)`
- `AddPropertyImage(Key As String, Title As String, Width As String, Height As String, Shape As String, Url As String)`
- `SetPropertyImage(Key As String, imgUrl As String)`
- `AddPropertyProgress(Key As String, Title As String, DefaultValue As String, Color As String, StartValue As String, StepValue As String, MaxValue As String)`
- `AddPropertyRange(Key As String, Title As String, DefaultValue As String, Color As String, StartValue As String, StepValue As String, MaxValue As String)`
- `AddPropertyCheckBox(Key As String, Title As String, DefaultValue As Boolean, Color As String)`
- `IsPropertyBlank(Key As String) As Boolean`
- `PropertyOneIfBlankElseZero(Key As String) As Int`
- `SetPropertyColor(Key As String, s As String)`
- `SetPropertyChecked(Key As String, b As Boolean)`
- `SetPropertyReadOnly(Key As String, b As Boolean)`
- `SetPropertyAddClass(Key As String, className As String)`
- `SetPropertyRemoveClass(Key As String, className As String)`
- `SetPropertyStepValue(Key As String, v As Object)`
- `SetPropertyMinValue(Key As String, v As Object)`
- `SetPropertyMaxValue(Key As String, v As Object)`
- `SetPropertyMaxLength(Key As String, v As String)`
- `SetPropertyRows(Key As String, v As String)`
- `AddPropertyToggle(Key As String, Title As String, DefaultValue As Boolean, Color As String)`
- `AddPropertyRadialProgress(Key As String, Title As String, DefaultValue As Boolean, Color As String, sSize As String, sThickNess As String)`
- `SetPropertyRadialProgress(Key As String, Value As Object)`
- `AddPropertyRating(Key As String, Title As String, DefaultValue As String, Color As String, mask As String)`
- `SetPropertyRating(Key As String, Value As Object)`
- `SetPropertyRadioGroup(Key As String, Value As Object)`
- `SetPropertyOneColumn(Key As String)`
- `SetPropertyTwoColumn(Key As String)`
- `HideProperty(Keys As List)`
- `ShowProperty(Keys As List)`
- `SetPropertyVisible(Key As String, bStatus As Boolean)`
- `SetPropertyVisibleMultiple(bStatus As Boolean, props As List)`
- `RequireProperty(status As Boolean, keys As List)`
- `AddPropertyGroupSelect(Key As String, Title As String, DefaultValue As String, Color As String, bSingleSelect As Boolean, ActiveColor As String, Options As Map)`
- `AddPropertyCheckBoxGroup(Key As String, Title As String, DefaultValue As String, Color As String, ActiveColor As String, Options As Map)`
- `AddPropertyToggleGroup(Key As String, Title As String, DefaultValue As String, Color As String, ActiveColor As String, Options As Map)`
- `AddPropertyRadioGroup(Key As String, Title As String, DefaultValue As String, Color As String, ActiveColor As String, Options As Map)`
- `SetPropertyRadioGroupItems(Key As String, sColor As String, sActiveColor As String, items As Map)`
- `SetPropertyToggleGroupItems(Key As String, sColor As String, sActiveColor As String, items As Map)`
- `SetPropertyCheckBoxGroupItems(Key As String, sColor As String, sActiveColor As String, items As Map)`
- `AddPropertyFilter(Key As String, Title As String, DefaultValue As String, Color As String, ActiveColor As String, Options As Map)`
- `SetPropertyFilterItems(Key As String, sColor As String, sActiveColor As String, items As Map)`
- `SetPropertyGroupSelectItems(Key As String, sColor As String, sActiveColor As String, bSingleSelect As Boolean, items As Map)`
- `GetPropertyFileInput(e As BANanoEvent) As Map`
- `GetPropertyFilesInput(e As BANanoEvent) As List`
- `GetFileFromEvent(e As BANanoEvent) As Map`
- `GetFilesFromEvent(e As BANanoEvent) As List`
- `SetPropertyBagDefaults`
- `SetPropetyBag(item As Map)`
- `ResetPropetyBag`
- `setPropertyBag(values As Map)`
- `getPropertyBag As Map`
- `LoadFromJSON(fileURL As String)`
- `SetPropertyOverwrite(Key As String, NewType As String)`
- `LoadComponentFromJson(designName As String)`
- `IsPropertyBagValid As Boolean`
- `setBodyFontSize(s As String)`
- `setHeaderFontSize(s As String)`
- `setFooterFontSize(s As String)`
- `setBodyFontFamily(s As String)`
- `setHeaderFontFamily(s As String)`
- `setFooterFontFamily(s As String)`
- `SetPropertiesDefaultValues(props As List)`
- `ExtractProperties(props As List) As Map`
- `ExtractEvents(props As List) As Map`
- `ExtractPropertyBag(props As List) As Map`
- `SetPropertyComponentName(value As String)`
- `SetPropertyComponentType(value As String)`
- `SetPropertyComponentID(value As String)`
- `SetPropertyParentComponent(value As String)`
- `SetPropertyParentDevice(value As Boolean)`
- `SetPropertyComponentActive(b As Boolean)`
- `SetPropertyComponentIndex(b As Boolean)`
- `SetPropertyComponentTemplate(b As Boolean)`
- `SetPropertyCreateB4xLayout(b As Boolean)`
- `HideComponentProperties`
- `ShowComponentProperties`
- `ShowDesign(compType As String)`
- `AddToolbarActionButtonIcon(btnID As String, sIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `SetToolbarButtonBadge(btn As String, value As String)`
- `SetToolbarButtonBadgeColor(btn As String, value As String)`
- `SetToolbarButtonBadgeSize(btn As String, value As String)`
- `SetToolbarButtonBadgeRound(btn As String)`
- `SetToolbarButtonBadgeTextColor(btn As String, value As String)`
- `AddToolbarActionButton(btnID As String, btnCaption As String, btnColor As String, textColor As String) As SDUI5Button`
- `SetToolbarButtonToolTip(btnID As String, tooltip As String, color As String, position As String)`
- `AddToolbarFileUpload(btnID As String, sIcon As String, btnColor As String, bMultiple As Boolean) As SDUI5Button`
- `SetToolbarButtonColor(btn As String, value As String)`
- `SetToolbarButtonTextColor(btn As String, value As String)`
- `SetToolbarButtonIconColor(btn As String, value As String)`
- `SetToolbarButtonVisible(btn As String, value As Boolean)`
- `SetToolbarButtonEnable(btn As String, b As Boolean)`
- `SetToolbarButtonLoading(btn As String, b As Boolean)`
- `SetPropertyValues(m As Map)`
- `FileChangeSingle`
- `FileChangeMultiple`
- `FileChange`
- `PropertyBagFromAsset(fileURL As String)`
- `PropertyBagFromJSON(fContents As String)`
- `setDownloadTooltip(s As String)`
- `setTooltipPosition(s As String)`
- `getTooltipPosition As String`
- `setActionType(s As String)`
- `getActionType As String`

## SDUI5Progress

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ProgressType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Color` | `String` |
| `ProgressBackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Value` | `Int` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `TextVisible` | `Boolean` |
| `Size` | `String` |
| `Indeterminate` | `Boolean` |
| `LeftIcon` | `String` |
| `LeftIconColor` | `String` |
| `MinValue` | `Int` |
| `StepValue` | `Int` |
| `MaxValue` | `Int` |
| `RightIcon` | `String` |
| `RightIconColor` | `String` |
| `Ticks` | `String` |
| `Hint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setValue(i As Int)`
- `getValue As Int`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setWidth(s As String)`
- `setTextColor(s As String)`
- `setTextSize(s As String)`
- `setTextVisible(b As Boolean)`
- `getTextColor As String`
- `getTextSize As String`
- `getTextVisible As Boolean`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setSize(s As String)`
- `getSize As String`
- `getWidth As String`
- `setHint(s As String)`
- `HintError(s As String)`
- `getHint As String`
- `setLabel(s As String)`
- `getLabel As String`
- `setProgressType(s As String)`
- `getProgressType As String`
- `SetEndValue(s As String)`
- `SetShowStartEnd(b As Boolean)`
- `SetStartValue(s As String)`
- `SetTooltip(s As String)`
- `SetTooltipVisible(b As Boolean)`
- `setProgressBackgroundColor(s As String)`
- `setColor(s As String)`
- `setHeight(s As String)`
- `setIndeterminate(b As Boolean)`
- `setLeftIcon(s As String)`
- `setLeftIconColor(s As String)`
- `setMaxValue(i As Int)`
- `setMinValue(i As Int)`
- `setRightIcon(s As String)`
- `setRightIconColor(s As String)`
- `setStepValue(i As Int)`
- `setTicks(s As String)`
- `getProgressBackgroundColor As String`
- `getColor As String`
- `getHeight As String`
- `getIndeterminate As Boolean`
- `getLeftIcon As String`
- `getLeftIconColor As String`
- `getMaxValue As Int`
- `getMinValue As Int`
- `getRightIcon As String`
- `getRightIconColor As String`
- `getStepValue As Int`
- `getTicks As String`
- `getParentID As String`

## SDUI5QRCode

### Events

- `CodeSuccess(dataURL As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `Text` | `String` |
| `ColorDark` | `String` |
| `ColorLight` | `String` |
| `CorrectLevel` | `String` |
| `Size` | `String` |
| `CenterFieldSet` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(s As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setCenterFieldSet(b As Boolean)`
- `getCenterFieldSet As Boolean`
- `setLabel(s As String)`
- `getLabel As String`
- `setTypeOf(s As String)`
- `getTypeOf As String`
- `Refresh`
- `MakeCode(s As String)`
- `Download(fileName As String)`
- `toBlob As Object`
- `toDataURL As String`
- `Clear`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setColorDark(s As String)`
- `setColorLight(s As String)`
- `setCorrectLevel(s As String)`
- `setSize(s As String)`
- `getColorDark As String`
- `getColorLight As String`
- `getCorrectLevel As String`
- `getSize As String`

## SDUI5QuillEditor

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `MaxStack` | `Int` |
| `Placeholder` | `String` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `getID As String`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `GetHTML As String`
- `SetHTML(str As String)`
- `setHeight(s As String)`
- `setMaxStack(i As Int)`
- `setPlaceholder(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getMaxStack As Int`
- `getPlaceholder As String`
- `getWidth As String`

## SDUI5RadialProgress

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `TextColor` | `String` |
| `BorderColor` | `String` |
| `BorderWidth` | `String` |
| `ProgressSize` | `String` |
| `ProgressThickness` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setValue(text As String)`
- `getValue As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBorderColor(s As String)`
- `setBorderWidth(s As String)`
- `setColor(s As String)`
- `setProgressSize(s As String)`
- `setProgressThickness(s As String)`
- `setTextColor(s As String)`
- `getBorderColor As String`
- `getBorderWidth As String`
- `getColor As String`
- `getProgressSize As String`
- `getProgressThickness As String`
- `getTextColor As String`
- `getParentID As String`

## SDUI5Radio

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `RadioType` | `String` |
| `Legend` | `String` |
| `LegendColor` | `String` |
| `Label` | `String` |
| `LabelColor` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `AriaLabel` | `String` |
| `GroupName` | `String` |
| `BackgroundColor` | `String` |
| `Checked` | `Boolean` |
| `CheckedColor` | `String` |
| `ThemeController` | `Boolean` |
| `Hint` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setThemeController(b As Boolean)`
- `getThemeController As Boolean`
- `setLabelColor(s As String)`
- `getLabelColor As String`
- `Focus`
- `setRadioType(s As String)`
- `getRadioType As String`
- `setLegend(s As String)`
- `getLegend As String`
- `setAriaLabel(s As String)`
- `setBackgroundColor(s As String)`
- `setChecked(b As Boolean)`
- `setCheckedColor(s As String)`
- `setColor(s As String)`
- `setGroupName(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setSize(s As String)`
- `getSize As String`
- `setValue(s As String)`
- `getAriaLabel As String`
- `getBackgroundColor As String`
- `getChecked As Boolean`
- `getCheckedColor As String`
- `getColor As String`
- `getGroupName As String`
- `getHint As String`
- `getLabel As String`
- `getValue As String`

## SDUI5RadioGroup

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `RawOptions` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `GroupName` | `String` |
| `ColumnView` | `Boolean` |
| `LabelPosition` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `CheckedColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Hint` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setColumnView(b As Boolean)`
- `setLabelPosition(s As String)`
- `getColumnView As Boolean`
- `getLabelPosition As String`
- `Clear`
- `setOptions(s As String)`
- `AddOption(k As String, v As String)`
- `SetOptionsFromMap(m As Map)`
- `setHeight(s As String)`
- `getHeight As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `SetOptionsFromList(m As List)`
- `getOptions As String`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`
- `setBorder(b As Boolean)`
- `getBorder As Boolean`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setCheckedColor(s As String)`
- `setColor(s As String)`
- `setGroupName(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setSize(s As String)`
- `getSize As String`
- `setValue(s As String)`
- `getCheckedColor As String`
- `getColor As String`
- `getGroupName As String`
- `getHint As String`
- `getLabel As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`

## SDUI5Range

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `RangeType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Value` | `String` |
| `MinValue` | `String` |
| `StepValue` | `String` |
| `MaxValue` | `String` |
| `Measure` | `Boolean` |
| `Color` | `String` |
| `TextColor` | `String` |
| `ThumbColor` | `String` |
| `RangeBackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Size` | `String` |
| `Hint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setRangeType(s As String)`
- `getRangeType As String`
- `SetEndValue(s As String)`
- `SetShowStartEnd(b As Boolean)`
- `SetStartValue(s As String)`
- `SetTooltip(s As String)`
- `SetTooltipVisible(b As Boolean)`
- `setRangeBackgroundColor(s As String)`
- `setColor(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setMaxValue(s As String)`
- `setMeasure(b As Boolean)`
- `setMinValue(s As String)`
- `setSize(s As String)`
- `setStepValue(s As String)`
- `setTextColor(s As String)`
- `setThumbColor(s As String)`
- `setValue(s As String)`
- `getRangeBackgroundColor As String`
- `getColor As String`
- `getHint As String`
- `getLabel As String`
- `getMaxValue As String`
- `getMeasure As Boolean`
- `getMinValue As String`
- `getSize As String`
- `getStepValue As String`
- `getTextColor As String`
- `getThumbColor As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`

## SDUI5Rating

### Events

- `Change(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Mask` | `String` |
| `Color` | `String` |
| `RatingBackgroundColor` | `String` |
| `Size` | `String` |
| `Count` | `Int` |
| `Value` | `String` |
| `FirstHidden` | `Boolean` |
| `Gap` | `String` |
| `Half` | `Boolean` |
| `Hint` | `String` |
| `Required` | `Boolean` |
| `ReadOnly` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setRequired(b As Boolean)`
- `getRequired As Boolean`
- `Clear`
- `setColor(s As String)`
- `setCount(s As Int)`
- `Refresh`
- `Focus`
- `setRangeBackgroundColor(s As String)`
- `getRatingBackgroundColor As String`
- `setFirstHidden(b As Boolean)`
- `setGap(s As String)`
- `setHalf(b As Boolean)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setMask(s As String)`
- `setReadOnly(b As Boolean)`
- `setSize(s As String)`
- `setValue(s As String)`
- `getColor As String`
- `getCount As Int`
- `getFirstHidden As Boolean`
- `getGap As String`
- `getHalf As Boolean`
- `getHint As String`
- `getLabel As String`
- `getMask As String`
- `getReadOnly As Boolean`
- `getSize As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `setRatingBackgroundColor(s As String)`

## SDUI5Row

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `GridCols` | `String` |
| `GridColsSm` | `String` |
| `GridColsMd` | `String` |
| `GridColsLg` | `String` |
| `GridColsXl` | `String` |
| `GridColsXxl` | `String` |
| `Gap` | `String` |
| `AlignContent` | `String` |
| `AlignItems` | `String` |
| `AlignSelf` | `String` |
| `JustifyContent` | `String` |
| `JustifyItems` | `String` |
| `JustifySelf` | `String` |
| `PlaceContent` | `String` |
| `PlaceItems` | `String` |
| `PlaceSelf` | `String` |
| `TextAlign` | `String` |
| `TextColor` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `CenterChildren` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `RawBorderColor` | `String` |
| `RawBorderStyle` | `String` |
| `RawBorderWidth` | `String` |
| `RawBorderRadius` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAlignContent(s As String)`
- `setAlignItems(s As String)`
- `setAlignSelf(s As String)`
- `setJustifyContent(s As String)`
- `setJustifyItems(s As String)`
- `setJustifySelf(s As String)`
- `setPlaceContent(s As String)`
- `setPlaceItems(s As String)`
- `setPlaceSelf(s As String)`
- `getAlignContent As String`
- `getAlignItems As String`
- `getAlignSelf As String`
- `getJustifyContent As String`
- `getJustifyItems As String`
- `getJustifySelf As String`
- `getPlaceContent As String`
- `getPlaceItems As String`
- `getPlaceSelf As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setBackgroundColor(s As String)`
- `setGap(s As String)`
- `setHeight(s As String)`
- `setGridCols(s As String)`
- `setGridColsLg(s As String)`
- `setGridColsMd(s As String)`
- `setGridColsSm(s As String)`
- `setGridColsXl(s As String)`
- `setGridColsXxl(s As String)`
- `setTextColor(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getGap As String`
- `getHeight As String`
- `getGridCols As String`
- `getGridColsLg As String`
- `getGridColsMd As String`
- `getGridColsSm As String`
- `getGridColsXl As String`
- `getGridColsXxl As String`
- `getTextColor As String`
- `getWidth As String`
- `setBorderColor(s As String)`
- `getBorderColor As String`
- `setBorderStyle(s As String)`
- `getBorderStyle As String`
- `setBorderWidth(s As String)`
- `getBorderWidth As String`
- `setBorderRadius(s As String)`
- `getBorderRadius As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`
- `setTextAlign(s As String)`
- `getTextAlign As String`
- `Clear`
- `Append(s As String)`
- `RemoveClass(s As String)`
- `AddClass(s As String)`
- `AddStyle(k As String, v As String)`
- `AddAttribute(k As String, v As String)`

## SDUI5Segment

### Events

- `Change(item As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Size` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `RawOptions` | `String` |
| `IconSize` | `String` |
| `BadgeColor` | `String` |
| `BadgeSize` | `String` |
| `ActiveColor` | `String` |
| `ActiveTextColor` | `String` |
| `OptionWidth` | `String` |
| `Active` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setBadgeColor(s As String)`
- `setBadgeSize(s As String)`
- `getBadgeColor As String`
- `getBadgeSize As String`
- `setActiveColor(s As String)`
- `setActiveTextColor(s As String)`
- `setOptionWidth(s As String)`
- `getActiveColor As String`
- `getActiveTextColor As String`
- `getOptionWidth As String`
- `getWidth As String`
- `setWidth(s As String)`
- `getHeight As String`
- `setHeight(s As String)`
- `Clear`
- `setOptions(s As String)`
- `AddButton(sKey As String, sText As String)`
- `AddTabItem(sKey As String, sText As String, sIcon As String, sBadge As String) As SDUI5TabsItem`
- `TabItem(skey As String) As SDUI5TabsItem`
- `getOptions As String`
- `setSize(s As String)`
- `getSize As String`
- `setActive(item As String)`
- `setDisabled(sitems As String)`
- `getActive As String`
- `getDisabled As String`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`

## SDUI5Select

### Events

- `Change(Value As String)`
- `Prepend(e As BANanoEvent)`
- `Append(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Placeholder` | `String` |
| `RawOptions` | `String` |
| `Value` | `String` |
| `AllowBlank` | `Boolean` |
| `ValuesAsIs` | `Boolean` |
| `Color` | `String` |
| `Size` | `String` |
| `Width` | `String` |
| `Ghost` | `Boolean` |
| `Grow` | `Boolean` |
| `Hint` | `String` |
| `Required` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `PrependColor` | `String` |
| `PrependImage` | `String` |
| `PrependIcon` | `String` |
| `PrependIconColor` | `String` |
| `PrependVisible` | `Boolean` |
| `AppendColor` | `String` |
| `AppendImage` | `String` |
| `AppendIcon` | `String` |
| `AppendIconColor` | `String` |
| `AppendVisible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setAllowBlank(b As Boolean)`
- `getAllowBlank As Boolean`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAppendColor(s As String)`
- `setAppendIconColor(s As String)`
- `setPrependColor(s As String)`
- `setPrependIconColor(s As String)`
- `getAppendColor As String`
- `getAppendIconColor As String`
- `getPrependColor As String`
- `getPrependIconColor As String`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setPrependVisible(b As Boolean)`
- `setAppendVisible(b As Boolean)`
- `getAppendIcon As String`
- `getAppendVisible As Boolean`
- `getPrependIcon As String`
- `getPrependVisible As Boolean`
- `setOptions(s As String)`
- `SetOptionsFromMap(m As Map)`
- `SetOptionsFromList(m As List)`
- `getOptions As String`
- `setValuesAsIs(b As Boolean)`
- `getValuesAsIs As Boolean`
- `Clear`
- `AddOption(iKey As String, iValue As String)`
- `AddOptionSelected(iKey As String, iValue As String)`
- `setColor(s As String)`
- `setGhost(b As Boolean)`
- `setGrow(b As Boolean)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setPlaceholder(s As String)`
- `setRequired(b As Boolean)`
- `setAppendImage(s As String)`
- `setAppendIcon(s As String)`
- `getAppendImage As String`
- `setPrependImage(s As String)`
- `getPrependImage As String`
- `setPrependIcon(s As String)`
- `setSize(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `setValue(s As String)`
- `getColor As String`
- `getGhost As Boolean`
- `getGrow As Boolean`
- `getHint As String`
- `getLabel As String`
- `getPlaceholder As String`
- `getRequired As Boolean`
- `getSize As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`
- `SetLanguages`
- `SetCountries`
- `SetYears(yearsIntoPast As Int, yearsIntoFuture As Int)`
- `SetMonths`
- `SetDays`
- `SetThemes`
- `SetValueByText(stext As String)`
- `findValueByText(text As String) As String`
- `getText As String`
- `MoveNext`
- `MovePrevious`
- `getSelectedIndex As Int`
- `setSelectedIndex(i As Int)`
- `removeSelected`
- `removeByIndex(idx As Int)`
- `getItemCount As Int`
- `findIndexByValue(value As String) As Int`
- `removeByValue(value As String)`

## SDUI5SignaturePad

### Events

- `Save(Data As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Caption` | `String` |
| `CaptionColor` | `String` |
| `ButtonCaption` | `String` |
| `ButtonColor` | `String` |
| `ButtonDisabled` | `Boolean` |
| `ButtonTextColor` | `String` |
| `SaveCaption` | `String` |
| `SaveColor` | `String` |
| `SaveTextColor` | `String` |
| `ErrorMessage` | `String` |
| `Hint` | `String` |
| `DotSize` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `ImageType` | `String` |
| `BackgroundColor` | `String` |
| `MaxWidth` | `String` |
| `MinDistance` | `String` |
| `MinWidth` | `String` |
| `PenColor` | `String` |
| `Throttle` | `String` |
| `VelocityFilterWeight` | `String` |
| `Visible` | `Boolean` |
| `CenterFieldSet` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setSaveCaption(s As String)`
- `getSaveCaption As String`
- `setButtonCaption(s As String)`
- `getButtonCaption As String`
- `Refresh`
- `setCenterFieldSet(b As Boolean)`
- `getCenterFieldSet As Boolean`
- `setSaveColor(s As String)`
- `setSaveTextColor(s As String)`
- `getSaveColor As String`
- `getSaveTextColor As String`
- `Clear`
- `IsBlank As Boolean`
- `ResetValidation`
- `setButtonColor(s As String)`
- `setButtonDisabled(b As Boolean)`
- `setButtonTextColor(s As String)`
- `setCaption(s As String)`
- `setCaptionColor(s As String)`
- `setDotSize(s As Double)`
- `setErrorMessage(s As String)`
- `setHeight(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setImageType(s As String)`
- `setMaxWidth(s As Double)`
- `setMinDistance(s As Int)`
- `setMinWidth(s As Double)`
- `setPenColor(s As String)`
- `setThrottle(s As Int)`
- `setVelocityFilterWeight(s As Double)`
- `setWidth(s As String)`
- `getButtonColor As String`
- `getButtonDisabled As Boolean`
- `getButtonTextColor As String`
- `getCaption As String`
- `getCaptionColor As String`
- `getDotSize As Double`
- `getErrorMessage As String`
- `getHeight As String`
- `getHint As String`
- `getImageType As String`
- `getMaxWidth As Double`
- `getMinDistance As Int`
- `getMinWidth As Double`
- `getPenColor As String`
- `getThrottle As Int`
- `getVelocityFilterWeight As Double`
- `getWidth As String`
- `download`
- `fromData(data As Object)`
- `fromDataURL(dataURL As String)`
- `setValue(dataURL As String)`
- `draw`
- `erase`
- `toData As Object`
- `undo`
- `toBlob As Object`
- `toFile(mFileName As String) As BANanoObject`
- `toDataURL As String`
- `getValue As String`
- `isEmpty As Boolean`
- `off`
- `on`
- `ClearEnabled(b As Boolean)`
- `SaveEnabled(b As Boolean)`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`

## SDUI5Skeleton

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Shrink` | `String` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHeight(s As String)`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `setShrink(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getRounded As String`
- `getShadow As String`
- `getShrink As String`
- `getWidth As String`

## SDUI5Slider

### Events

- `PageChanged(index As Int)`
- `ItemClicked(id As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Orientation` | `String` |
| `ShowButtons` | `Boolean` |
| `ShowIndicators` | `Boolean` |
| `Loop` | `Boolean` |
| `Autoplay` | `Boolean` |
| `AutoplayInterval` | `Int` |
| `AllowNext` | `Boolean` |
| `AllowBack` | `Boolean` |
| `LazyLoading` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Shadow` | `String` |
| `Rounded` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setOrientation(s As String)`
- `setShowButtons(b As Boolean)`
- `setShowIndicators(b As Boolean)`
- `setLoop(b As Boolean)`
- `setAutoplay(b As Boolean)`
- `setAutoplayInterval(i As Int)`
- `setAllowNext(b As Boolean)`
- `setAllowBack(b As Boolean)`
- `setLazyLoading(b As Boolean)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `setShadow(value As String)`
- `setRounded(value As String)`
- `getOrientation As String`
- `getShowButtons As Boolean`
- `getShowIndicators As Boolean`
- `getLoop As Boolean`
- `getAutoplay As Boolean`
- `getAutoplayInterval As Int`
- `getAllowNext As Boolean`
- `getAllowBack As Boolean`
- `getLazyLoading As Boolean`
- `getHeight As String`
- `getWidth As String`
- `getShadow As String`
- `getRounded As String`
- `AddItem(ItemID As String, Src As String)`
- `AddPage(PageElement As BANanoElement, Value As String)`
- `AddPageAt(PageElement As BANanoElement, Index As Int, Value As String)`
- `GetPanel(Index As Int) As BANanoObject`
- `GetValue(Index As Int) As String`
- `RemovePageAt(Index As Int)`
- `SetLazyLoadingExtraSize(Size As Int)`
- `SetLazyLoadingAddContent(Handler As Object)`
- `GetIndex As Int`
- `SetIndex(index As Int)`
- `NextPage`
- `PreviousPage`
- `GetSize As Int`
- `Clear`
- `StartAutoplay`
- `StopAutoplay`

## SDUI5SliderItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Image` | `String` |
| `ImageHeight` | `String` |
| `ImageWidth` | `String` |
| `ImageRounded` | `String` |
| `ImageRoundedBox` | `Boolean` |
| `ImageShadow` | `String` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setImageRounded(s As String)`
- `setImageRoundedBox(b As Boolean)`
- `setImageShadow(s As String)`
- `getImageRounded As String`
- `getImageRoundedBox As Boolean`
- `getImageShadow As String`
- `setImageHeight(s As String)`
- `setImageWidth(s As String)`
- `getImageHeight As String`
- `getImageWidth As String`
- `setImage(s As String)`
- `setTypeOf(s As String)`
- `getImage As String`
- `getTypeOf As String`

## SDUI5SpeedDial

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `MainButtonType` | `String` |
| `Color` | `String` |
| `TextColor` | `String` |
| `Size` | `String` |
| `Flower` | `Boolean` |
| `Icon` | `String` |
| `IconSize` | `String` |
| `Text` | `String` |
| `MainButtonIcon` | `String` |
| `MainButtonColor` | `String` |
| `MainButtonText` | `String` |
| `MainButtonTextColor` | `String` |
| `ChildSize` | `String` |
| `RawChildKeys` | `String` |
| `RawChildColors` | `String` |
| `RawChildIcons` | `String` |
| `RawChildText` | `String` |
| `RawChildTextColor` | `String` |
| `CenterChildren` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setMainButtonType(s As String)`
- `getMainButtonType As String`
- `setText(s As String)`
- `setColor(s As String)`
- `setSize(s As String)`
- `setTextColor(s As String)`
- `getText As String`
- `setChildSize(s As String)`
- `setFlower(b As Boolean)`
- `setIcon(s As String)`
- `setIconSize(s As String)`
- `setMainButtonColor(s As String)`
- `setMainButtonIcon(s As String)`
- `setMainButtonText(s As String)`
- `setMainButtonTextColor(s As String)`
- `setChildColors(s As String)`
- `setChildIcons(s As String)`
- `setChildKeys(s As String)`
- `setChildText(s As String)`
- `setChildTextColor(s As String)`
- `setTypeOf(s As String)`
- `getChildSize As String`
- `getColor As String`
- `getFlower As Boolean`
- `getIcon As String`
- `getIconSize As String`
- `getMainButtonColor As String`
- `getMainButtonIcon As String`
- `getMainButtonText As String`
- `getMainButtonTextColor As String`
- `getChildColors As String`
- `getChildIcons As String`
- `getChildKeys As String`
- `getChildText As String`
- `getChildTextColor As String`
- `getSize As String`
- `getTextColor As String`
- `getTypeOf As String`

## SDUI5Stack

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Alignment` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setAlignment(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getAlignment As String`
- `getHeight As String`
- `getWidth As String`

## SDUI5Stat

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `BackgroundColor` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Direction` | `String` |
| `SMDirection` | `String` |
| `MDDirection` | `String` |
| `LGDirection` | `String` |
| `XLDirection` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setDirection(s As String)`
- `setLGDirection(s As String)`
- `setMDDirection(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setSMDirection(s As String)`
- `setShadow(s As String)`
- `setXLDirection(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getDirection As String`
- `getLGDirection As String`
- `getMDDirection As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getSMDirection As String`
- `getShadow As String`
- `getXLDirection As String`

## SDUI5StatItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `FigureType` | `String` |
| `AvatarShape` | `String` |
| `PlaceItemsCenter` | `Boolean` |
| `Title` | `String` |
| `TitleTextColor` | `String` |
| `Value` | `String` |
| `ValueTextColor` | `String` |
| `Desc` | `String` |
| `DescTextColor` | `String` |
| `FigureColor` | `String` |
| `Icon` | `String` |
| `IconHeight` | `String` |
| `IconWidth` | `String` |
| `RadialValue` | `String` |
| `RadialSize` | `String` |
| `RadialThickness` | `String` |
| `Shadow` | `String` |
| `ActionsVisible` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setRadialSize(s As String)`
- `setRadialThickness(s As String)`
- `setRadialValue(s As String)`
- `getRadialSize As String`
- `getRadialThickness As String`
- `getRadialValue As String`
- `setAvatarShape(s As String)`
- `setFigureType(s As String)`
- `setFigureColor(s As String)`
- `getAvatarShape As String`
- `getFigureType As String`
- `getFigureColor As String`
- `setValue(text As String)`
- `setValueTextColor(s As String)`
- `getValueTextColor As String`
- `getValue As String`
- `setActionsVisible(b As Boolean)`
- `setDesc(s As String)`
- `setDescTextColor(s As String)`
- `setIcon(s As String)`
- `setIconHeight(s As String)`
- `setIconWidth(s As String)`
- `setPlaceItemsCenter(b As Boolean)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setTitle(s As String)`
- `setTitleTextColor(s As String)`
- `getActionsVisible As Boolean`
- `getDesc As String`
- `getDescTextColor As String`
- `getIcon As String`
- `getIconHeight As String`
- `getIconVisible As Boolean`
- `getIconWidth As String`
- `getPlaceItemsCenter As Boolean`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getTitle As String`
- `getTitleTextColor As String`

## SDUI5Status

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `IndicatorItem` | `Boolean` |
| `IndicatorPosition` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setColor(s As String)`
- `setHeight(s As String)`
- `setIndicatorPosition(s As String)`
- `setIndicatorItem(b As Boolean)`
- `setSize(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getColor As String`
- `getHeight As String`
- `getIndicatorPosition As String`
- `getIndicatorItem As Boolean`
- `getSize As String`
- `getWidth As String`
- `getParentID As String`

## SDUI5Steps

### Events

- `Change(Value as String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Direction` | `String` |
| `TextSize` | `String` |
| `RawSteps` | `String` |
| `ActiveStep` | `String` |
| `StepsColor` | `String` |
| `SMDirection` | `String` |
| `MDDirection` | `String` |
| `LGDirection` | `String` |
| `XLDirection` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `OverflowXAuto` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `Clear`
- `setSteps(s As String)`
- `AddStep(stepName As String)`
- `getSteps As String`
- `setActiveStep(s As String)`
- `getActiveStep As String`
- `setTextSize(s As String)`
- `getTextSize As String`
- `setDirection(s As String)`
- `setLGDirection(s As String)`
- `setMDDirection(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setSMDirection(s As String)`
- `setShadow(s As String)`
- `setXLDirection(s As String)`
- `getDirection As String`
- `getLGDirection As String`
- `getMDDirection As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getSMDirection As String`
- `getShadow As String`
- `getXLDirection As String`
- `setStepsColor(s As String)`
- `getStepsColor As String`
- `setOverflowXAuto(b As Boolean)`
- `getOverflowXAuto As Boolean`

## SDUI5StepsItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `Color` | `String` |
| `DataContent` | `String` |
| `Icon` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `getText As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setColor(s As String)`
- `setDataContent(s As String)`
- `setIcon(s As String)`
- `getColor As String`
- `getDataContent As String`
- `getIcon As String`

## SDUI5Svg

### Events

- `Click(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Replace` | `Boolean` |
| `Fit` | `Boolean` |
| `Src` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Color` | `String` |
| `FillColor` | `String` |
| `StrokeColor` | `String` |
| `StrokeWidth` | `String` |
| `Cache` | `String` |
| `CacheDisabled` | `Boolean` |
| `DisableCssScoping` | `Boolean` |
| `DisableUniqueId` | `Boolean` |
| `JSEnabled` | `Boolean` |
| `LazyLoading` | `Boolean` |
| `Visible` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `setPositionStyle(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setFit(b As Boolean)`
- `getFit As Boolean`
- `setReplace(b As Boolean)`
- `getReplace As Boolean`
- `setCache(s As String)`
- `setCacheDisabled(b As Boolean)`
- `setColor(s As String)`
- `setDisableCssScoping(b As Boolean)`
- `setDisableUniqueId(b As Boolean)`
- `setFillColor(s As String)`
- `setHeight(s As String)`
- `setJSEnabled(b As Boolean)`
- `setLazyLoading(b As Boolean)`
- `setSrc(s As String)`
- `setStrokeColor(s As String)`
- `setStrokeWidth(s As String)`
- `setWidth(s As String)`
- `getCache As String`
- `getCacheDisabled As Boolean`
- `getColor As String`
- `getDisableCssScoping As Boolean`
- `getDisableUniqueId As Boolean`
- `getFillColor As String`
- `getHeight As String`
- `getJSEnabled As Boolean`
- `getLazyLoading As Boolean`
- `getSrc As String`
- `getStrokeColor As String`
- `getStrokeWidth As String`
- `getWidth As String`

## SDUI5Swal

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize As SDUI5Swal`
- `buttonsStyling(b As Boolean) As SDUI5Swal`
- `confirmButtonClass(s As String) As SDUI5Swal`
- `cancelButtonClass(s As String) As SDUI5Swal`
- `fire As Map`
- `title(s As String) As SDUI5Swal`
- `position(s As String) As SDUI5Swal`
- `icon(s As String) As SDUI5Swal`
- `text(s As String) As SDUI5Swal`
- `html(s As String) As SDUI5Swal`
- `footer(s As String) As SDUI5Swal`
- `imageUrl(s As String) As SDUI5Swal`
- `imageHeight(s As String) As SDUI5Swal`
- `imageAlt(s As String) As SDUI5Swal`
- `showCloseButton(b As Boolean) As SDUI5Swal`
- `showCancelButton(b As Boolean) As SDUI5Swal`
- `focusConfirm(b As Boolean) As SDUI5Swal`
- `iconHtml(s As String) As SDUI5Swal`
- `confirmButtonText(s As String) As SDUI5Swal`
- `confirmButtonColor(s As String) As SDUI5Swal`
- `showDenyButton(b As Boolean) As SDUI5Swal`
- `denyButtonText(s As String) As SDUI5Swal`
- `showConfirmButton(b As Boolean) As SDUI5Swal`
- `timer(t As Int) As SDUI5Swal`
- `cancelButtonColor(s As String) As SDUI5Swal`
- `imageWidth(s As String) As SDUI5Swal`
- `width(s As String) As SDUI5Swal`
- `padding(s As String) As SDUI5Swal`
- `rows(s As String) As SDUI5Swal`
- `timerProgressBar(b As Boolean) As SDUI5Swal`
- `cancelButtonText(s As String) As SDUI5Swal`
- `input(s As String) As SDUI5Swal`
- `allowOutsideClick(b As Boolean) As SDUI5Swal`
- `allowEscapeKey(b As Boolean) As SDUI5Swal`
- `allowEnterKey(b As Boolean) As SDUI5Swal`
- `closeButtonHtml(s As String) As SDUI5Swal`
- `inputLabel(s As String) As SDUI5Swal`
- `inputPlaceholder(s As String) As SDUI5Swal`
- `inputValue(s As String) As SDUI5Swal`
- `toast(b As Boolean) As SDUI5Swal`

## SDUI5Swap

### Events

- `Change(value As Boolean)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `SwapType` | `String` |
| `TypeOf` | `String` |
| `OnIcon` | `String` |
| `OffIcon` | `String` |
| `IndeterminateIcon` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `OnText` | `String` |
| `OnTextColor` | `String` |
| `OffText` | `String` |
| `OffTextColor` | `String` |
| `IndeterminateText` | `String` |
| `IndeterminateTextColor` | `String` |
| `TextSize` | `String` |
| `Active` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setActive(b As Boolean)`
- `setHeight(s As String)`
- `setIndeterminateIcon(s As String)`
- `setIndeterminateText(s As String)`
- `setIndeterminateTextColor(s As String)`
- `setOffIcon(s As String)`
- `setOffText(s As String)`
- `setOffTextColor(s As String)`
- `setOnIcon(s As String)`
- `setOnText(s As String)`
- `setOnTextColor(s As String)`
- `setSwapType(s As String)`
- `setTextSize(s As String)`
- `setTypeOf(s As String)`
- `setWidth(s As String)`
- `getActive As Boolean`
- `getHeight As String`
- `getIndeterminateIcon As String`
- `getIndeterminateText As String`
- `getIndeterminateTextColor As String`
- `getOffIcon As String`
- `getOffText As String`
- `getOffTextColor As String`
- `getOnIcon As String`
- `getOnText As String`
- `getOnTextColor As String`
- `getSwapType As String`
- `getTextSize As String`
- `getTypeOf As String`
- `getWidth As String`
- `getParentID As String`

## SDUI5Swiper

### Events

- `ImageClick(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Parallax` | `Boolean` |
| `PaginationType` | `String` |
| `SlidesPerView` | `String` |
| `SpaceBetween` | `String` |
| `CenteredSlides` | `Boolean` |
| `Direction` | `String` |
| `Effect` | `String` |
| `CssMode` | `Boolean` |
| `KeyboardEnabled` | `Boolean` |
| `MouseWheel` | `Boolean` |
| `HasNavigation` | `Boolean` |
| `OwnNavigation` | `Boolean` |
| `NextNavigation` | `String` |
| `PrevNavigation` | `String` |
| `HasPagination` | `Boolean` |
| `HasScrollbar` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `Speed` | `String` |
| `Init` | `Boolean` |
| `InitialSlide` | `String` |
| `TotalSlides` | `String` |
| `Loops` | `Boolean` |
| `DynamicBullets` | `Boolean` |
| `UpdateOnWindowResize` | `Boolean` |
| `AutoPlay` | `Boolean` |
| `AutoPlayDelay` | `Int` |
| `AutoPlayDisableOnInteraction` | `Boolean` |
| `AutoPlayPauseOnMouseEnter` | `Boolean` |
| `AutoPlayReverseDirection` | `Boolean` |
| `AutoPlayStopOnLastSlide` | `Boolean` |
| `AutoPlayWaitForTransition` | `Boolean` |
| `Grid` | `Boolean` |
| `GridFill` | `String` |
| `GridRows` | `Int` |
| `CardEffectPerSlideOffset` | `Int` |
| `CardEffectPerSlideRotate` | `Int` |
| `CardEffectRotate` | `Boolean` |
| `CardEffectSlideShadows` | `Boolean` |
| `CoverFlowDepth` | `Int` |
| `CoverFlowModifier` | `Int` |
| `CoverFlowRotate` | `Int` |
| `CoverFlowScale` | `Int` |
| `CoverFlowSlideShadows` | `Boolean` |
| `CoverFlowStretch` | `Int` |
| `CubeEffectShadow` | `Boolean` |
| `CubeEffectShadowOffset` | `Int` |
| `CubeEffectShadowScale` | `String` |
| `CubeEffectSlideShadows` | `Boolean` |
| `RawSlideImageStyle` | `String` |
| `RawSlideStyle` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `PaddingAXYTBLR` | `String` |
| `MarginAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `setMouseWheel(b As Boolean)`
- `getMouseWheel As Boolean`
- `setCssMode(b As Boolean)`
- `getCssMode As Boolean`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setRounded(s As String)`
- `setShadow(s As String)`
- `getRounded As String`
- `getShadow As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `AddComponent`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `getElement As BANanoElement`
- `getID As String`
- `LoadComponentJson(designName As String)`
- `Remove`
- `setElement(e As BANanoElement)`
- `Clear`
- `getHere As String`
- `getSlidesHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setNextNavigation(s As String)`
- `setOwnNavigation(b As Boolean)`
- `setPrevNavigation(s As String)`
- `getNextNavigation As String`
- `getOwnNavigation As Boolean`
- `getPrevNavigation As String`
- `setKeyboardEnabled(b As Boolean)`
- `getKeyboardEnabled As Boolean`
- `setCardsEffectPerSlideOffset(i As Int)`
- `setCardsEffectPerSlideRotate(i As Int)`
- `setCardsEffectRotate(b As Boolean)`
- `setCardsEffectSlideShadows(b As Boolean)`
- `setCoverFlowEffectDepth(i As Int)`
- `setCoverFlowEffectModifier(i As Int)`
- `setCoverFlowEffectRotate(i As Int)`
- `setCoverFlowEffectScale(i As Int)`
- `setCoverFlowEffectSlideShadows(b As Boolean)`
- `setCoverFlowEffectStretch(i As Int)`
- `setCubeEffectShadow(b As Boolean)`
- `setCubeEffectShadowOffset(i As Int)`
- `setCubeEffectShadowScale(d As Double)`
- `setCubeEffectSlideShadows(b As Boolean)`
- `setSlideImageStyle(s As String)`
- `setSlideStyle(s As String)`
- `getCardEffectPerSlideOffset As Int`
- `getCardEffectPerSlideRotate As Int`
- `getCardEffectRotate As Boolean`
- `getCardEffectSlideShadows As Boolean`
- `getCoverFlowDepth As Int`
- `getCoverFlowModifier As Int`
- `getCoverFlowRotate As Int`
- `getCoverFlowScale As Int`
- `getCoverFlowSlideShadows As Boolean`
- `getCoverFlowStretch As Int`
- `getCubeEffectShadow As Boolean`
- `getCubeEffectShadowOffset As Int`
- `getCubeEffectShadowScale As Double`
- `getCubeEffectSlideShadows As Boolean`
- `getSlideStyle As String`
- `setAutoPlay(b As Boolean)`
- `setAutoPlayDelay(i As Int)`
- `setAutoPlayDisableOnInteraction(b As Boolean)`
- `setAutoPlayPauseOnMouseEnter(b As Boolean)`
- `setAutoPlayReverseDirection(b As Boolean)`
- `setAutoPlayStopOnLastSlide(b As Boolean)`
- `setAutoPlayWaitForTransition(b As Boolean)`
- `setGrid(b As Boolean)`
- `setGridFill(s As String)`
- `setGridRows(i As Int)`
- `getAutoPlay As Boolean`
- `getAutoPlayDelay As Int`
- `getAutoPlayDisableOnInteraction As Boolean`
- `getAutoPlayPauseOnMouseEnter As Boolean`
- `getAutoPlayReverseDirection As Boolean`
- `getAutoPlayStopOnLastSlide As Boolean`
- `getAutoPlayWaitForTransition As Boolean`
- `getGrid As Boolean`
- `getGridFill As String`
- `getGridRows As Int`
- `setParentID(xParentID As String)`
- `AddSlides(numOf As Int)`
- `AddSlide`
- `Slide(pos As Int) As SDUI5SwiperSlide`
- `setCenteredSlides(b As Boolean)`
- `setDirection(s As String)`
- `setEffect(s As String)`
- `setHasNavigation(b As Boolean)`
- `setHasPagination(b As Boolean)`
- `setHasScrollbar(b As Boolean)`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setInit(b As Boolean)`
- `setInitialSlide(s As String)`
- `setLoops(b As Boolean)`
- `setSlidesPerView(s As String)`
- `setSpaceBetween(s As String)`
- `setSpeed(s As String)`
- `setUpdateOnWindowResize(b As Boolean)`
- `AddBreakPoint(bp As Int, slidesPerView As Double, spaceBetween As Int)`
- `Refresh`
- `slideNext`
- `slidePrev`
- `getSlideName(pos As Int) As String`
- `setParallax(b As Boolean)`
- `setPaginationType(s As String)`
- `setTotalSlides(s As String)`
- `setDynamicBullets(b As Boolean)`
- `getParentID As String`
- `getParallax As Boolean`
- `getPaginationType As String`
- `getSlidesPerView As String`
- `getSpaceBetween As String`
- `getCenteredSlides As Boolean`
- `getDirection As String`
- `getEffect As String`
- `getHasNavigation As Boolean`
- `getHasPagination As Boolean`
- `getHasScrollbar As Boolean`
- `getSpeed As String`
- `getInit As Boolean`
- `getInitialSlide As String`
- `getTotalSlides As String`
- `getLoop As Boolean`
- `getDynamicBullets As Boolean`
- `getUpdateOnWindowResize As Boolean`
- `AddSlideStyle(m As Map)`
- `AddSlideImageStyle(m As Map)`
- `setCardEffectPerSlideOffset(i As Int)`
- `setCardEffectPerSlideRotate(i As Int)`
- `setCardEffectRotate(b As Boolean)`
- `setCardEffectSlideShadows(b As Boolean)`
- `setCoverFlowDepth(i As Int)`
- `setCoverFlowModifier(i As Int)`
- `setCoverFlowRotate(i As Int)`
- `setCoverFlowScale(i As Int)`
- `setCoverFlowSlideShadows(b As Boolean)`
- `setCoverFlowStretch(i As Int)`
- `getLoops As Boolean`
- `getSlideImageStyle As String`

## SDUI5SwiperSlide

### Events

- `Click(e As BANanoEvent)`
- `ImageClick(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `SwiperId` | `String` |
| `RefreshSwiper` | `Boolean` |
| `Image` | `String` |
| `ImageAlt` | `String` |
| `ImageCenter` | `Boolean` |
| `ImageCover` | `Boolean` |
| `ImageLazyLoad` | `Boolean` |
| `ImageNoRepeat` | `Boolean` |
| `RawImageAttributes` | `String` |
| `RawImageClasses` | `String` |
| `RawImageStyles` | `String` |
| `TextAlign` | `String` |
| `Visible` | `Boolean` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `getElement As BANanoElement`
- `getID As String`
- `LoadComponentJson(designName As String)`
- `AddComponent`
- `Remove`
- `setElement(e As BANanoElement)`
- `Clear`
- `LinkExisting`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `getImageID As String`
- `getImageAlt As String`
- `getImageCenter As Boolean`
- `getImageCover As Boolean`
- `getImageLazyLoad As Boolean`
- `getImageNoRepeat As Boolean`
- `getImageAttributes As String`
- `getImageClasses As String`
- `getImageStyles As String`
- `RemoveImageClasses(s As String)`
- `setImageClasses(s As String)`
- `setImageStyles(s As String)`
- `setImageAttributes(s As String)`
- `setImageNoRepeat(b As Boolean)`
- `setImageLazyLoad(b As Boolean)`
- `setImageAlt(s As String)`
- `setImageCenter(b As Boolean)`
- `setImageCover(b As Boolean)`
- `setImage(s As String)`
- `getImage As String`
- `setTextAlign(s As String)`
- `getTextAlign As String`
- `setRefreshSwiper(b As Boolean)`
- `setSwiperId(s As String)`
- `getRefreshSwiper As Boolean`
- `getSwiperId As String`
- `setParentID(xParentID As String)`
- `getParentID As String`

## SDUI5Table

### Events

- `AlphaClick(item As String)`
- `RowClick(Row As Int, item As Map)`
- `HeaderClick(HeaderName As String, Status As Boolean)`
- `ExportToCsv(e As BANanoEvent)`
- `ExportToPdf(e As BANanoEvent)`
- `ExportToXls(e As BANanoEvent)`
- `FileChange(e As BANanoEvent)`
- `Download(e As BANanoEvent)`
- `Custom_FileChange(e As BANanoEvent)`
- `CustomColumn(item As Map)`
- `CustomColumnRow(Row As Int, item As Map)`
- `CustomButton(e As BANanoEvent)`
- `SelectAll(Checked As Boolean)`
- `EditRow(Row As Int, item As Map)`
- `ExpandRow(Row As Int, item As Map, Hidden As Boolean)`
- `CloneRow(Row As Int, item As Map)`
- `MenuRow(Row As Int, item As Map)`
- `DownloadRow(Row As Int, item As Map)`
- `UploadRow(Row As Int, item As Map)`
- `DeleteRow(Row As Int, item As Map)`
- `ChangeRow(Row As Int, Value As Object, Column As String, item As Map)`
- `SelectRow(Status as boolean, Row As Int, item As Map)`
- `MenuItemRow(Row As Int, Action As String, item As Map)`
- `Help(e As BANanoEvent)`
- `Add(e As BANanoEvent)`
- `SaveSingle(e As BANanoEvent)`
- `DeleteSingle(e As BANanoEvent)`
- `Refresh(e As BANanoEvent)`
- `Back(e As BANanoEvent)`
- `DeleteAll(e As BANanoEvent)`
- `PrevPage(e As BANanoEvent)`
- `NextPage(e As BANanoEvent)`
- `GridView(e As BANanoEvent)`
- `Filter(e As BANanoEvent)`
- `Custom_Prepend_Click(event As BANanoEvent)`
- `Custom_Append_Click(event As BANanoEvent)`
- `Custom_Toggle(b As Boolean)`
- `PrependClick(Row As Int, Column As String, item As Map)`
- `AppendClick(Row As Int, Column As String, item As Map)`
- `Decrement(Row As Int, Column As String, item As Map)`
- `Increment(Row As Int, Column As String, item As Map)`
- `PasswordPrependClick(Row As Int, Column As String, item As Map)`
- `PasswordAppendClick(Row As Int, Column As String, item As Map)`
- `Select_Change(item As String)`
- `Select_Prepend_Click(event As BANanoEvent)`
- `Select_Append_Click(event As BANanoEvent)`
- `DDown_Click(item As String)`
- `SearchClick(e As BANanoEvent)`
- `SearchKeyUp(e As BANanoEvent)`
- `SearchClear(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Title` | `String` |
| `TitleVisible` | `Boolean` |
| `Icon` | `String` |
| `IconColor` | `String` |
| `IconSize` | `String` |
| `IconVisible` | `Boolean` |
| `ExcelTitle` | `String` |
| `PageSize` | `String` |
| `FontSize` | `String` |
| `Unit` | `String` |
| `Orientation` | `String` |
| `PageBreakRepeat` | `String` |
| `PdfTheme` | `String` |
| `ItemsPerPage` | `String` |
| `ListViewMode` | `Boolean` |
| `TrapRowClick` | `Boolean` |
| `HasFilter` | `Boolean` |
| `HasExpand` | `Boolean` |
| `TableSize` | `String` |
| `NormalCase` | `Boolean` |
| `WrapHeadings` | `Boolean` |
| `LowerCase` | `Boolean` |
| `IsNormal` | `Boolean` |
| `IsZebra` | `Boolean` |
| `Pagination` | `Boolean` |
| `BadgesOutlined` | `Boolean` |
| `BadgesSize` | `String` |
| `ButtonSize` | `String` |
| `ComponentSize` | `String` |
| `ButtonsOutlined` | `Boolean` |
| `TooltipColor` | `String` |
| `TooltipAlignment` | `String` |
| `Hover` | `Boolean` |
| `SelectAll` | `Boolean` |
| `HasSearch` | `Boolean` |
| `SearchSize` | `String` |
| `SearchWidth` | `String` |
| `HasAddnew` | `Boolean` |
| `AddNewTooltip` | `String` |
| `HasSaveSingle` | `Boolean` |
| `SaveSingleTooltip` | `String` |
| `HasDeleteSingle` | `Boolean` |
| `DeleteSingleTooltip` | `String` |
| `HasRefresh` | `Boolean` |
| `RefreshTooltip` | `String` |
| `HasDeleteAll` | `Boolean` |
| `DeleteAllTooltip` | `String` |
| `HasToolbarUpload` | `Boolean` |
| `UploadToolbarTooltip` | `String` |
| `HasToolbarDownload` | `Boolean` |
| `DownloadToolbarTooltip` | `String` |
| `MultipleFiles` | `Boolean` |
| `HasExportMenu` | `Boolean` |
| `ExportToCsv` | `Boolean` |
| `ExportToCsvTooltip` | `String` |
| `ExportToPdf` | `Boolean` |
| `ExportToPdfTooltip` | `String` |
| `ExportToXls` | `Boolean` |
| `ExportToXlsTooltip` | `String` |
| `HasHelp` | `Boolean` |
| `HelpTooltip` | `String` |
| `HasBack` | `Boolean` |
| `BackTooltip` | `String` |
| `HasGrid` | `Boolean` |
| `GridTooltip` | `String` |
| `HasAlphaChooser` | `Boolean` |
| `AlphaChooserTextColor` | `String` |
| `AlphaChooserColumn` | `String` |
| `AlphaChooserHeight` | `String` |
| `HasColumnChooser` | `Boolean` |
| `ColumnChooserTextColor` | `String` |
| `ColumnChooserHeight` | `String` |
| `ColumnChooserColor` | `String` |
| `ShowTotalRecords` | `Boolean` |
| `HasEdit` | `Boolean` |
| `EditTooltip` | `String` |
| `HasClone` | `Boolean` |
| `CloneTooltip` | `String` |
| `HasDelete` | `Boolean` |
| `DeleteTooltip` | `String` |
| `HasUpload` | `Boolean` |
| `UploadTooltip` | `String` |
| `HasDownload` | `Boolean` |
| `DownloadTooltip` | `String` |
| `HasMenu` | `Boolean` |
| `MenuTooltip` | `String` |
| `FlexWrapActions` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `Initialize(CallBack As Object, Name As String, EventName As String)`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setTableSize(s As String)`
- `getTableSize As String`
- `setListViewMode(b As Boolean)`
- `getListViewMode As Boolean`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setIconVisible(b As Boolean)`
- `getIconVisible As Boolean`
- `setIcon(s As String)`
- `getIcon As String`
- `setIconColor(s As String)`
- `getIconColor As String`
- `setHasExpand(b As Boolean)`
- `getHasExpand As Boolean`
- `setAlphaChooserTextColor(s As String)`
- `setColumnChooserTextColor(s As String)`
- `getAlphaChooserTextColor As String`
- `getColumnChooserTextColor As String`
- `setShowTotalRecords(b As Boolean)`
- `getShowTotalRecords As Boolean`
- `setColumnChooserColor(s As String)`
- `setColumnChooserHeight(s As String)`
- `setHasColumnChooser(b As Boolean)`
- `getColumnChooserColor As String`
- `getColumnChooserHeight As String`
- `getHasColumnChooser As Boolean`
- `setShadow(s As String)`
- `getShadow As String`
- `GetFiles As List`
- `GetFile As Map`
- `GetFileDataURL As String`
- `Nullify`
- `setSearchWidth(s As String)`
- `getSearchWidth As String`
- `setAddNewTooltip(s As String)`
- `setBackTooltip(s As String)`
- `setCloneTooltip(s As String)`
- `setDeleteAllTooltip(s As String)`
- `setDeleteSingleTooltip(s As String)`
- `setDeleteTooltip(s As String)`
- `setDownloadTooltip(s As String)`
- `setEditTooltip(s As String)`
- `setExportToCsvTooltip(s As String)`
- `setExportToPdfTooltip(s As String)`
- `setExportToXlsTooltip(s As String)`
- `setMenuTooltip(s As String)`
- `setRefreshTooltip(s As String)`
- `setSaveSingleTooltip(s As String)`
- `setTooltipColor(s As String)`
- `setTooltipAlignment(s As String)`
- `getTooltipAlignment As String`
- `setUploadToolbarTooltip(s As String)`
- `setUploadTooltip(s As String)`
- `getAddNewTooltip As String`
- `getBackTooltip As String`
- `getCloneTooltip As String`
- `getDeleteAllTooltip As String`
- `getDeleteSingleTooltip As String`
- `getDeleteTooltip As String`
- `getDownloadTooltip As String`
- `getEditTooltip As String`
- `getExportToCsvTooltip As String`
- `getExportToPdfTooltip As String`
- `getExportToXlsTooltip As String`
- `getMenuTooltip As String`
- `getRefreshTooltip As String`
- `getSaveSingleTooltip As String`
- `getTooltipColor As String`
- `getUploadToolbarTooltip As String`
- `getUploadTooltip As String`
- `getPageBreakRepeat As String`
- `getExcelTitle As String`
- `getPdfTheme As String`
- `getFontSize As String`
- `getUnit As String`
- `getPageSize As String`
- `getOrientation As String`
- `setWrapHeadings(b As Boolean)`
- `getWrapHeadings As Boolean`
- `setExcelTitle(s As String)`
- `setButtonsOutlined(b As Boolean)`
- `getButtonsOutlined As Boolean`
- `setBadgesOutlined(b As Boolean)`
- `getBadgesOutlined As Boolean`
- `setTitleVisible(b As Boolean)`
- `SetMenuItemColor(c As String)`
- `SetMenuItemHoverColor(c As String)`
- `SetMenuItemFocusColor(c As String)`
- `SetMenuItemActiveColor(c As String)`
- `setNormalCase(b As Boolean)`
- `AddDesignerColums`
- `getHeadingID As String`
- `getBodyID As String`
- `getFooterID As String`
- `AddHeaderRow(rowNumber As String)`
- `AddHeaderRowTitle(rowNumber As String, name As String, title As String)`
- `ClearFilters`
- `ClearFilter(name As String)`
- `setRoundedBox(Status As Boolean)`
- `setBorder(Status As Boolean)`
- `setBottomBorder(Status As Boolean)`
- `getColumnChooserID As String`
- `getAlphabetsID As String`
- `SetColumnVisibleOnColumnChooser(colName As String, colVisible As Boolean)`
- `RemoveSearch`
- `RemoveToolBar`
- `RemoveColumnChooser`
- `RemoveHeadings`
- `RemoveFooter`
- `RemoveFooterPagination`
- `setBodyVisible(Status As Boolean)`
- `setHeaderVisible(Status As Boolean)`
- `setFooterVisible(Status As Boolean)`
- `setHasSearch(b As Boolean)`
- `getHasSearch As Boolean`
- `getSearchValue As String`
- `setSearchValue(s As String)`
- `setActionsVisible(b As Boolean)`
- `setToolbarVisible(b As Boolean)`
- `SetSearchPlaceholder(s As String)`
- `getSearchID As String`
- `getToolBarButtonID(btnID As String) As String`
- `AddToolbarButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `AddToolbarActionButton(btnID As String, btnCaption As String, btnColor As String) As SDUI5Button`
- `SetToolbarButtonToolTip(btnID As String, tooltip As String, color As String, position As String)`
- `AddToolbarButtonIcon(btnID As String, xIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `AddToolbarFileUpload(btnID As String, xIcon As String, btnColor As String, bMultiple As Boolean) As SDUI5Button`
- `SetToolbarButtonTextColorWhite(id As String)`
- `AddToolbarActionButtonIcon(btnID As String, xIcon As String, btnColor As String, iconColor As String) As SDUI5Button`
- `SetExportToCSVTooltip1(tooltip As String, color As String, position As String)`
- `setHasExportToCsv(b As Boolean)`
- `SetExportToPDFTooltip1(tooltip As String, color As String, position As String)`
- `setHasExportToPdf(b As Boolean)`
- `SetExportToXLSTooltip1(tooltip As String, color As String, position As String)`
- `setHasExportToXls(b As Boolean)`
- `SetAddNewTooltip1(tooltip As String, color As String, position As String)`
- `setHasAddNew(b As Boolean)`
- `SetToolbarButtonIconColor(btn As String, value As String)`
- `setGridTooltip(s As String)`
- `setHasGrid(b As Boolean)`
- `getGridTooltip As String`
- `getHasGrid As Boolean`
- `SetSaveSingleTooltip1(tooltip As String, color As String, position As String)`
- `setHasSaveSingle(b As Boolean)`
- `SetDeleteSingleTooltip1(tooltip As String, color As String, position As String)`
- `setHasDeleteSingle(b As Boolean)`
- `SetDeleteAllTooltip1(tooltip As String, color As String, position As String)`
- `setHasDeleteAll(b As Boolean)`
- `SetUploadToolBarTooltip1(tooltip As String, color As String, position As String)`
- `SetDeleteAllEnable(b As Boolean)`
- `SetDeleteAllVisible(b As Boolean)`
- `setHasToolbarDownload(b As Boolean)`
- `getHasToolbarDownload As Boolean`
- `setHasToolbarUpload(b As Boolean)`
- `ToolBarFileNullify`
- `SetBackTooltip1(tooltip As String, color As String, position As String)`
- `setHasHelp(b As Boolean)`
- `getHasHelp As Boolean`
- `setHelpTooltip(s As String)`
- `getHelpTooltip As String`
- `setHasBack(b As Boolean)`
- `MoveBackButton`
- `MoveHelpButton`
- `SetRefreshTooltip1(tooltip As String, color As String, position As String)`
- `setHasRefresh(b As Boolean)`
- `setExportToCsvLoading(b As Boolean)`
- `setExportToPdfLoading(b As Boolean)`
- `setExportToXlsLoading(b As Boolean)`
- `setRefreshLoading(b As Boolean)`
- `setRefreshDisabled(b As Boolean)`
- `setExportToCsvDisabled(b As Boolean)`
- `setExportToPdfDisabled(b As Boolean)`
- `setExportToXlsDisabled(b As Boolean)`
- `setPrevPageVisible(b As Boolean)`
- `setNextPageVisible(b As Boolean)`
- `setPrevPageEnabled(b As Boolean)`
- `setNextPageEnabled(b As Boolean)`
- `setPrevPageDisabled(b As Boolean)`
- `setNextPageDisabled(b As Boolean)`
- `SetToolbarButtonDisabled(btn As String, b As Boolean)`
- `SetToolbarButtonEnable(btn As String, b As Boolean)`
- `SetToolbarButtonLoading(btn As String, b As Boolean)`
- `ToolbarButtonLoading(btn As String, b As Boolean)`
- `SetToolbarSelectAllChecked(value As Boolean)`
- `SetRowSelectChecked(rowPos As Int, value As Boolean)`
- `SetToolbarButtonBadge(btn As String, value As String)`
- `SetToolbarButtonBadgeColor(btn As String, value As String)`
- `SetToolbarButtonBadgeSize(btn As String, value As String)`
- `SetToolbarButtonBadgeRound(btn As String)`
- `SetToolbarButtonBadgeTextColor(btn As String, value As String)`
- `SetToolbarButtonTextColor(btn As String, value As String)`
- `SetToolbarButtonVisible(btn As String, value As Boolean)`
- `SetToolbarButtonColor(btn As String, value As String)`
- `setAddDisabled(b As Boolean)`
- `setAddLoading(b As Boolean)`
- `setDeleteAllLoading(b As Boolean)`
- `setSaveSingleLoading(b As Boolean)`
- `setToolbarUploadLoading(b As Boolean)`
- `setToolbarUploadDisabled(b As Boolean)`
- `setDeleteSingleLoading(b As Boolean)`
- `setDeleteAllDisabled(b As Boolean)`
- `setSaveSingleDisabled(b As Boolean)`
- `setDeleteSingleDisabled(b As Boolean)`
- `setToolbarActions(b As Boolean)`
- `ClearToolbarActions`
- `setItemsPerPage(i As String)`
- `setTitle(t As String)`
- `SetPrevPageTooltip(tooltip As String, color As String, position As String)`
- `SetNextPageTooltip(tooltip As String, color As String, position As String)`
- `setPagination(b As Boolean)`
- `getToolBarNextPageID As String`
- `getToolBarPrevPageID As String`
- `PagePause`
- `PageResume`
- `ClearHeadings`
- `ClearFooter`
- `ClearRows`
- `UpdateColumnVisibility`
- `AddColumnSelectAll`
- `getSelectAllID As String`
- `setSingleRowSelect(b As Boolean)`
- `GetAllChecked(Status As Boolean) As List`
- `GetColumnPosition(colName As String) As Int`
- `SetColumnAlignMultiple(salign As String, colNames As List)`
- `SetColumnAlign(colName As String, salign As String)`
- `SetColumnAvatarColor(colName As String, b As Boolean)`
- `SetColumnTextSize(colName As String, sSize As String)`
- `getColumnID(colName As String) As String`
- `getFooterColumnID(colName As String) As String`
- `getTitleID As String`
- `RightAlignColumns(colNames As List)`
- `CenterAlignColumns(colNames As List)`
- `AddColumn(name As String, title As String)`
- `FirstColumnName As String`
- `AddColumnPlaceHolder(name As String, title As String)`
- `SetColumnVisibleMultiple(Status As Boolean, colNames As List)`
- `SetColumnsHidden(cols As List)`
- `SetColumnHidden(colName As String)`
- `SetColumnVisible(colName As String, Status As Boolean)`
- `setHasFilter(b As Boolean)`
- `getHasFilter As Boolean`
- `SetColumnTitle(colName As String, title As String)`
- `SetColumnFileSize(colName As String)`
- `AddColumnFileSize(name As String, title As String)`
- `SetColumnMoney(colName As String)`
- `AddColumnMoney(name As String, title As String)`
- `SetColumnDate(colName As String)`
- `AddColumnDate(name As String, title As String)`
- `AddColumnDateTime(name As String, title As String)`
- `SetColumnDateTime(colName As String)`
- `SetColumnThousand(colName As String)`
- `AddColumnThousand(name As String, title As String)`
- `SetColumnAction(colName As String, iconName As String, iconColor As String)`
- `SetColumnFileAction(colName As String, iconName As String, iconColor As String)`
- `SetColumnMenu(colName As String, iconName As String, iconColor As String)`
- `AddColumnAction(name As String, title As String, icon As String, color As String, textColor As String)`
- `UpdateColumnAction(name As String, title As String, icon As String, color As String, textColor As String)`
- `AddColumnFileAction(name As String, title As String, icon As String, color As String)`
- `AddColumnDropDown(name As String, title As String, icon As String, color As String, options As Map)`
- `AddColumnDropDownIcon(name As String, title As String, icon As String, color As String, options As Map, OptionIcons As Map)`
- `SetColumnMinMaxWidth(colName As String, minwidth As String, maxwidth As String)`
- `SetColumnDelimiter(colName As String, delimiter As String)`
- `SetColumnComputeValue(colName As String, subName As String)`
- `SetColumnComputeOptions(colName As String, subName As String)`
- `SetColumnComputeRing(colName As String, subName As String)`
- `SetColumnComputeBackgroundColor(colName As String, subName As String)`
- `SetColumnComputeColor(colName As String, subName As String)`
- `SetColumnComputeTextColor(colName As String, subName As String)`
- `SetColumnComputeClass(colName As String, subName As String)`
- `SetColumnClass(colName As String, className As String)`
- `SetColumnWrap(colName As String)`
- `SetColumnWrapText(cols As List)`
- `AddColumnClass(colName As String, classes As List)`
- `SetColumnLink(colName As String, subtitle As String, color As String)`
- `AddColumnLink(name As String, title As String, subtitle As String, color As String)`
- `SetColumnClickLink(colName As String, subtitle As String, color As String)`
- `AddColumnClickLink(name As String, title As String, subtitle As String, color As String)`
- `SetColumnEmail(colName As String, subtitle As String, color As String)`
- `SetColumnWebsite(colName As String, subtitle As String, color As String)`
- `AddColumnEmail(name As String, title As String, subtitle As String, color As String)`
- `AddColumnWebsite(name As String, title As String, subtitle As String, color As String)`
- `SetColumnIcon(colName As String, ssize As String, color As String)`
- `AddColumnIcon(name As String, title As String, ssize As String, color As String)`
- `SetColumnButton(colName As String, color As String)`
- `setAlphaChooserColumn(s As String)`
- `setAlphaChooserHeight(s As String)`
- `setHasAlphaChooser(b As Boolean)`
- `getAlphaChooserColumn As String`
- `getAlphaChooserHeight As String`
- `getHasAlphaChooser As Boolean`
- `SetColumnsSumValues(b As Boolean, cols As List)`
- `SetColumnSumValues(colName As String, b As Boolean)`
- `AddColumnButton(name As String, title As String, color As String)`
- `SetColumnBadge(colName As String, color As String)`
- `SetColumnBackgroundColor(colName As String, color As String)`
- `AddColumnBadge(name As String, title As String, color As String)`
- `SetColumnRating(colName As String, ssize As Int, color As String)`
- `AddColumnRating(name As String, title As String, ssize As Int, color As String, mask As String)`
- `SetColumnRadialProgress(colName As String, ssize As String, color As String, suffix As String)`
- `AddColumnRadialProgress(name As String, title As String, ssize As String, color As String, suffix As String)`
- `SetColumnProgress(colName As String, width As Int, maxvalue As Int, color As String)`
- `AddColumnProgress(name As String, title As String, width As Int, maxvalue As Int, color As String)`
- `SetColumnRange(colName As String, maxvalue As Int, color As String)`
- `AddColumnRange(name As String, title As String, maxvalue As Int, color As String)`
- `SetColumnCheckBox(colName As String, color As String)`
- `SetColumnVisibleOnly(theseOnes As List)`
- `SetColumnSelect(colName As String)`
- `SetColumnOptions(colname As String, options As Map)`
- `SetColumnRadioGroup(colName As String)`
- `SetColumnReadOnly(colName As String)`
- `AddColumnCheckBox(name As String, title As String, color As String, readOnly As Boolean)`
- `AddColumnSelect(name As String, title As String, readOnly As Boolean, bAddNothingSelected As Boolean, options As Map)`
- `AddColumnSelectFromList(name As String, title As String, readOnly As Boolean, bAddNothingSelected As Boolean, options As List)`
- `SetColumnOptionsFromList(colname As String, options As List)`
- `SetColumnOptionsFromListSort(colname As String, options As List)`
- `AddColumnSelectFromListSort(name As String, title As String, readOnly As Boolean, bAddNothingSelected As Boolean, options As List)`
- `AddColumnRadioGroupFromList(name As String, title As String, readOnly As Boolean, color As String, options As List)`
- `AddColumnRadioGroup(name As String, title As String, readOnly As Boolean, color As String, options As Map)`
- `SetColumnTextColor(colName As String, color As String)`
- `SetColumnTextBox(colName As String)`
- `SetColumnTelephone(colName As String)`
- `AddColumnTextBox(name As String, title As String, readOnly As Boolean)`
- `AddColumnTelephone(name As String, title As String, readOnly As Boolean)`
- `SetColumnTextBoxGroup(colName As String, Prefix As String, PrependIcon As String, Suffix As String, AppendIcon As String)`
- `SetColumnSelectGroup(colName As String, Prefix As String, PrependIcon As String, Suffix As String, AppendIcon As String)`
- `SetColumnPasswordGroup(colName As String)`
- `AddColumnTextBoxGroup(name As String, title As String, readOnly As Boolean, Prefix As String, PrependIcon As String, Suffix As String, AppendIcon As String)`
- `AddColumnSelectGroup(name As String, title As String, readOnly As Boolean, bAddNothingSelected As Boolean, options As Map, Prefix As String, PrependIcon As String, Suffix As String, AppendIcon As String)`
- `AddColumnPasswordGroup(name As String, title As String, readOnly As Boolean)`
- `AddColumnDialer(name As String, title As String, readOnly As Boolean, minValue As Int, stepValue As Int, maxValue As Int)`
- `SetColumnTextDialer(colName As String, minValue As Int, stepValue As Int, maxValue As Int)`
- `AddColumnPassword(name As String, title As String, readOnly As Boolean)`
- `SetColumnPassword(colName As String)`
- `SetColumnNumber(colName As String)`
- `AddColumnNumber(name As String, title As String, readOnly As Boolean)`
- `SetColumnFileInput(colName As String)`
- `AddColumnFileInput(name As String, title As String)`
- `AddColumnFileInputProgressCamCorder(name As String, title As String, xButtonSize As String, xProgressSize As String, xColor As String)`
- `AddColumnFileInputProgressCamera(name As String, title As String, xButtonSize As String, xProgressSize As String, xColor As String)`
- `AddColumnFileInputProgressMicrophone(name As String, title As String, xButtonSize As String, xProgressSize As String, xColor As String)`
- `AddColumnFileInputProgress(name As String, title As String, xButtonSize As String, xProgressSize As String, xIcon As String, xColor As String)`
- `SetColumnDatePicker(colName As String, dateFormat As String, altFormat As String, brange As Boolean, bmultiple As Boolean, bNoCalendar As Boolean)`
- `SetColumnDateTimePicker(colName As String, dateFormat As String, altFormat As String, slocale As String)`
- `AddColumnDatePicker(name As String, title As String, readOnly As Boolean, dateFormat As String, altFormat As String, brange As Boolean, bmultiple As Boolean, bNoCalendar As Boolean, locale As String)`
- `SetColumnTimePicker(colName As String, dateFormat As String, bNoCalendar As Boolean)`
- `AddColumnDateTimePicker(name As String, title As String, readOnly As Boolean, dateFormat As String, altFormat As String, brange As Boolean, bmultiple As Boolean, bNoCalendar As Boolean, locale As String)`
- `AddColumnTimePicker(name As String, title As String, readOnly As Boolean, dateFormat As String, bNoCalendar As Boolean)`
- `SetColumnTextArea(colName As String, tRows As String)`
- `AddColumnTextArea(name As String, title As String, readOnly As Boolean, tRows As Int)`
- `AddColumnToggle(name As String, title As String, color As String, readOnly As Boolean)`
- `SetColumnToggle(colName As String, color As String)`
- `SetColumnEditTitle(s As String)`
- `SetColumnCloneTitle(s As String)`
- `SetColumnMenuTitle(s As String)`
- `SetColumnDownloadTitle(s As String)`
- `SetColumnUploadTitle(s As String)`
- `SetColumnDeleteTitle(s As String)`
- `SetRowEditEnabled(rowPos As Int, b As Boolean)`
- `SetRowCloneEnabled(rowPos As Int, b As Boolean)`
- `SetRowMenuEnabled(rowPos As Int, b As Boolean)`
- `SetRowDownloadEnabled(rowPos As Int, b As Boolean)`
- `SetRowUploadEnabled(rowPos As Int, b As Boolean)`
- `SetRowDeleteEnabled(rowPos As Int, b As Boolean)`
- `SetRowEditLoading(rowPos As Int, b As Boolean)`
- `SetRowCloneLoading(rowPos As Int, b As Boolean)`
- `SetRowMenuLoading(rowPos As Int, b As Boolean)`
- `SetRowDownloadLoading(rowPos As Int, b As Boolean)`
- `SetRowUploadLoading(rowPos As Int, b As Boolean)`
- `SetRowDeleteLoading(rowPos As Int, b As Boolean)`
- `AddColumnEdit(color As String)`
- `AddColumnExpand(color As String)`
- `AddColumnClone(color As String)`
- `AddColumnMenu(color As String)`
- `AddColumnDownload(color As String)`
- `AddColumnUpload(color As String)`
- `AddColumnDelete(color As String)`
- `SetColumnColor(colName As String, subtitle As String)`
- `SetColumnLocale(colName As String, slocale As String)`
- `SetColumnMaxLength(colName As String, smaxlen As String)`
- `AddColumnColor(name As String, title As String, subtitle As String)`
- `SetColumnAvatar(colName As String, ssize As String, mask As String)`
- `SetColumnAvatarPlaceholder(colName As String, ssize As String, mask As String, color As String)`
- `SetColumnAvatarGroup(colName As String, ssize As String, mask As String)`
- `SetColumnBadgeGroup(colName As String, sheight As String)`
- `SetColumnAvatarRing(colName As String, HasRing As Boolean, Color As String)`
- `SetColumnAvatarOnline(colName As String, OnlineField As String)`
- `SetColumnImage(colName As String, width As Int, height As Int, mask As String)`
- `SetColumnHeightMultiple(height As String, colNames As List)`
- `SetColumnHeight(colName As String, height As String)`
- `SetColumnWidthMultiple(width As String, colNames As List)`
- `SetColumnWidth(colName As String, width As String)`
- `SetColumnMaxWidth(colName As String, width As String)`
- `SetColumnMinWidth(colName As String, width As String)`
- `SetTableColumnHeight(colName As String, height As String)`
- `SetTableColumnWidth(colName As String, width As String)`
- `AddColumnAvatar(name As String, title As String, ssize As String, mask As String)`
- `AddColumnAvatarPlaceholder(name As String, title As String, ssize As String, mask As String, Color As String)`
- `AddColumnImage(name As String, title As String, width As Int, height As Int, mask As String)`
- `SetColumnAvatarTitle(colName As String, ssize As String, subtitle As String, mask As String)`
- `SetColumnIconTitle(colName As String, ssize As String, subtitle As String, color As String)`
- `SetColumnTitleIcon(colName As String, ssize As String, subtitle As String, color As String)`
- `AddColumnAvatarTitle(name As String, title As String, ssize As String, subtitle As String, mask As String)`
- `AddColumnIconTitle(name As String, title As String, ssize As String, subtitle As String, color As String)`
- `AddColumnTitleIcon(name As String, title As String, ssize As String, subtitle As String, color As String)`
- `AddColumnBadgeAvatarTitle(name As String, title As String, ssize As String, subtitle As String, color As String)`
- `SetColumnBadgeAvatarTitle(colName As String, ssize As String, subtitle As String, color As String)`
- `SetColumnAvatarTitleSubTitle(colName As String, ssize As String, subtitle As String, subtitle1 As String, mask As String)`
- `AddColumnAvatarTitleSubTitle(name As String, title As String, ssize As String, subtitle As String, subtitle1 As String, mask As String)`
- `SetColumnTitleSubTitle(colName As String, subtitle As String)`
- `AddColumnTitleSubTitle(name As String, title As String, subtitle As String)`
- `SetItemsPaginate(xItems As List)`
- `ShowTotals(DataSet As List)`
- `Find(sfind As String)`
- `getCurrentPage As Int`
- `ShowPage(pgNumber As Int)`
- `setLowerCase(b As Boolean)`
- `SetItems(xitems As List)`
- `StartsWithAlphabet(Text As String) As Boolean`
- `StartsWithNumber(Text As String) As Boolean`
- `GetColorFromField(prefix As String, bColor As String, rowData As Map) As String`
- `AddRow(rowdata As Map)`
- `SetRowColumnAppendLoading(colName As String, rowCnt As Int, b As Boolean)`
- `SetRowColumnPrependLoading(colName As String, rowCnt As Int, b As Boolean)`
- `SetRowColumnBadgeAvatarTitle(fldName As String, rowCnt As Int, avatar As String, subtitle As String, badgeSize As String, badgeColor As String)`
- `getName As String`
- `Show`
- `Hide`
- `setHover(b As Boolean)`
- `DeleteRow(rowPos As Int)`
- `SaveLastAccessedPage`
- `setComponentSize(s As String)`
- `setButtonSize(s As String)`
- `getButtonSize As String`
- `setBadgesSize(s As String)`
- `getBadgesSize As String`
- `ShowLastAccessedPage`
- `AddColumnAvatarGroup(name As String, title As String, ssize As String, mask As String)`
- `AddColumnBadgeGroup(name As String, title As String, sheight As String)`
- `AddColumnBadgeGroupColor(name As String, title As String, sheight As String, scolor As String)`
- `GetFileFromEvent(e As BANanoEvent) As Map`
- `GetFilesFromEvent(e As BANanoEvent) As List`
- `LoadJSON(jsonFile As String)`
- `Size As Int`
- `LoadComponentJson(designName As String)`
- `setSearchSize(s As String)`
- `SetSelectListItems(colName As String, options As List)`
- `SetColumnItemsFromList(colName As String, options As List)`
- `RowCount As Int`
- `RowsData As List`
- `SetDropDownMapItems(colName As String, options As Map)`
- `SetColumnOptionsRunTime(colName As String, options As Map)`
- `SetColumnItems(colName As String, options As Map)`
- `SetSelectMapItems(colName As String, options As Map)`
- `SetSelectListItemsOfRow(colName As String, rowPos As Int, options As List)`
- `SetSelectListItemsOfRowSort(colName As String, rowPos As Int, options As List)`
- `SetSelectMapItemsOfRow(colName As String, rowPos As Int, options As Map)`
- `GetRow(rowCnt As Int) As Map`
- `SetRowColumnButtonLoading(colName As String, rowCnt As Int, b As Boolean)`
- `SetRowColumnButtonEnabled(colName As String, rowCnt As Int, b As Boolean)`
- `AddRowColumnClass(colName As String, rowCnt As Int, className As String)`
- `AddRowClass(rowCnt As Int, className As String)`
- `AddHeaderClass(colName As String, className As String)`
- `SetColumnHeaderVerticalLR(cols As List)`
- `SetColumnHeaderVerticalRL(cols As List)`
- `SetColumnHeaderSideWaysLR(cols As List)`
- `SetColumnHeaderSideWaysRL(cols As List)`
- `SetHeaderSideWaysLR(colName As String)`
- `SetHeaderSideWaysRL(colName As String)`
- `SetHeaderVerticalLR(colName As String)`
- `SetHeaderVerticalRL(colName As String)`
- `SetRowColumnItems(colName As String, rowCnt As Int, options As Map)`
- `SetRowColumnItemsFromList(colName As String, rowPos As Int, options As List)`
- `SetRowColumnBy(rowKey As String, rowID As String, colName As String, fldVal As Object)`
- `SetRowBy(rowKey As String, rowID As String,rowData As Map)`
- `SetRowColumnFileInput(colName As String, rowCnt As Int, fldVal As Object)`
- `GetRowColumnFileInput(colName As String, rowCnt As Int) As Object`
- `SetRowEnsureVisible(rowPos As Int)`
- `SetRowColumn(colName As String, rowCnt As Int, fldVal As Object)`
- `GetRowColumn(colName As String, rowCnt As Int) As String`
- `FindRowByColumn(colName As String, value As String) As Int`
- `SetRow(rowCnt As Int, rowdata As Map)`
- `ExportToCSV(quotes As Boolean, delimiter As String, hasHeader As Boolean) As String`
- `GetFieldNames As List`
- `GetTitleNames As List`
- `UpdateRow(rowCnt As Int, rowdata As Map)`
- `UpdateRowOriginal(rowCnt As Int, rowdata As Map)`
- `PositionOf(prop As String, value As String) As Int`
- `SetRowBackgroundColor(rowCnt As Int, color As String)`
- `SetHeaderBackgroundColor(color As String)`
- `SetHeaderAddClass(className As String)`
- `SetHeaderStyle(styles As Map)`
- `SetHeaderTextColor(color As String)`
- `SetHeaderColumnAddClass(colName As String, className As String)`
- `SetHeaderColumnStyle(colName As String, styles As Map)`
- `SetHeaderColumnTextColor(colName As String, color As String)`
- `SetHeaderColumnBackgroundColor(colName As String, color As String)`
- `SetRowAddClass(rowCnt As Int, className As String)`
- `SetRowColumnAddClass(colName As String, rowCnt As Int, className As String)`
- `SetRowStyle(rowCnt As Int, styles As Map)`
- `SetEvenRowStyle(styles As Map)`
- `SetOddRowStyle(styles As Map)`
- `SetColumnStyle(colName As String, styles As Map)`
- `SetColumnAddClass(colName As String, className As String)`
- `SetRowColumnStyle(colName As String, rowCnt As Int, styles As Map)`
- `SetRowTextColor(rowCnt As Int, color As String)`
- `SetRowColumnTextColor(colName As String, rowCnt As Int, color As String)`
- `SetRowColumnBackgroundColor(colName As String, rowCnt As Int, color As String)`
- `SetFooterColumn(colName As String, value As Object)`
- `SetFooterColumnsMerge(cols As List)`
- `SetFooterRemoveColumns(cols As List)`
- `SetFooterTotalSumCountColumns(DataSet As List, cols As List) As Map`
- `FileChangeEvent`
- `ShowColumns(cols As List)`
- `HideColumns(cols As List)`
- `SetRowColumnsMerge(rowPos As Int, cols As List)`
- `HideOnSmall`
- `HideOnMedium`
- `HideOnLarge`
- `setGridLines(b As Boolean)`
- `setNoHeaderRadius(b As Boolean)`
- `setNoFooterRadius(b As Boolean)`
- `SetCellPadding(T As String, R As String, B As String, L As String)`
- `SetFooterBackgroundColor(color As String)`
- `SetFooterAddClass(className As String)`
- `SetFooterStyle(styles As Map)`
- `SetFooterTextColor(color As String)`
- `SetFooterColumnAddClass(colName As String, className As String)`
- `SetFooterColumnStyle(colName As String, styles As Map)`
- `SetFooterColumnTextColor(colName As String, color As String)`
- `SetFooterColumnBackgroundColor(colName As String, color As String)`
- `setBodyFontSize(s As String)`
- `setHeaderFontSize(s As String)`
- `setFooterFontSize(s As String)`
- `setBodyFontFamily(s As String)`
- `setHeaderFontFamily(s As String)`
- `setFooterFontFamily(s As String)`
- `SetComputeRowTextColor(s As String)`
- `SetComputeRowBackgroundColor(s As String)`
- `setPageSize(s As String)`
- `setFontSize(s As String)`
- `setUnit(s As String)`
- `setOrientation(s As String)`
- `setPageBreakRepeat(s As String)`
- `setPdfTheme(s As String)`
- `setIsCompact(b As Boolean)`
- `setIsNormal(b As Boolean)`
- `setIsZebra(b As Boolean)`
- `setSelectAll(b As Boolean)`
- `setMultipleFiles(b As Boolean)`
- `setHasExportMenu(b As Boolean)`
- `setExportToXls(b As Boolean)`
- `setHasEdit(b As Boolean)`
- `setHasClone(b As Boolean)`
- `setHasDelete(b As Boolean)`
- `setHasUpload(b As Boolean)`
- `setHasDownload(b As Boolean)`
- `setHasMenu(b As Boolean)`
- `getParentID As String`
- `getTitle As String`
- `getTitleVisible As Boolean`
- `getPagination As Boolean`
- `getItemsPerPage As String`
- `getIsCompact As Boolean`
- `getNormalCase As Boolean`
- `getLowerCase As Boolean`
- `getIsNormal As Boolean`
- `getIsZebra As Boolean`
- `getComponentSize As String`
- `getHover As Boolean`
- `getSelectAll As Boolean`
- `getSearchSize As String`
- `getHasAddnew As Boolean`
- `getHasSaveSingle As Boolean`
- `getHasDeleteSingle As Boolean`
- `getHasRefresh As Boolean`
- `getHasDeleteAll As Boolean`
- `getHasToolbarUpload As Boolean`
- `getMultipleFiles As Boolean`
- `getHasExportMenu As Boolean`
- `getExportToPdf As Boolean`
- `getExportToXls As Boolean`
- `getHasBack As Boolean`
- `getHasEdit As Boolean`
- `getHasClone As Boolean`
- `getHasDelete As Boolean`
- `getHasUpload As Boolean`
- `getHasDownload As Boolean`
- `getHasMenu As Boolean`
- `SearchByAlphabet(item As String, columnName As String) As List`
- `setExportToPdf(b As Boolean)`
- `setFlexWrapActions(b As Boolean)`
- `getFlexWrapActions As Boolean`
- `FileChangeSingle`
- `FileChangeMultiple`
- `GetExpandRowID(pos As Int) As String`
- `GetExpandColumnID(pos As Int) As String`
- `GetExpandColumnDataID(pos As Int) As String`
- `ClearRowExpandData(pos As Int)`
- `RefreshColumnVisibility`
- `HideColumnsExceptFirst`
- `FirstColumnVisible`
- `setTrapRowClick(b As Boolean)`
- `getTrapRowClick As Boolean`
- `setDownloadToolbarTooltip(s As String)`
- `getDownloadToolbarTooltip As String`
- `setExportToCsv(b As Boolean)`
- `getExportToCsv As Boolean`

## SDUI5Tabs

### Events

- `Change(Item As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Placement` | `String` |
| `Size` | `String` |
| `Style` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `RawOptions` | `String` |
| `Active` | `String` |
| `ClearContents` | `Boolean` |
| `IconSize` | `String` |
| `BadgeColor` | `String` |
| `BadgeSize` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setClearContents(b As Boolean)`
- `getClearContents As Boolean`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setBadgeColor(s As String)`
- `setBadgeSize(s As String)`
- `getBadgeColor As String`
- `getBadgeSize As String`
- `setOptions(s As String)`
- `ContentAt(key As String) As String`
- `getOptions As String`
- `AddOption(sKey As String, sText As String)`
- `AddTabItem(sKey As String, sText As String, sIcon As String, sBadge As String) As SDUI5TabsItem`
- `TabItem(skey As String) As SDUI5TabsItem`
- `setActive(item As String)`
- `getActive As String`
- `Clear`
- `setHeight(s As String)`
- `setPlacement(s As String)`
- `setSize(s As String)`
- `setStyle(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getPlacement As String`
- `getSize As String`
- `getStyle As String`
- `getWidth As String`
- `SetTabItemText(btnID As String, text As String)`
- `SetTabItemIcon(btnID As String, text As String)`
- `SetTabItemBadge(btnID As String, text As String)`
- `SetTabItemActive(btnID As String, b As Boolean)`

## SDUI5TabsItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Width` | `String` |
| `Icon` | `String` |
| `IconSize` | `String` |
| `Text` | `String` |
| `Badge` | `String` |
| `BadgeColor` | `String` |
| `BadgeSize` | `String` |
| `Active` | `Boolean` |
| `BackgroundColor` | `String` |
| `BorderColor` | `String` |
| `TextColor` | `String` |
| `HasIcon` | `Boolean` |
| `HasBadge` | `Boolean` |
| `Disabled` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `LinkExisting`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasBadge(b As Boolean)`
- `getHasBadge As Boolean`
- `setHasIcon(b As Boolean)`
- `getHasIcon As Boolean`
- `setWidth(s As String)`
- `getWidth As String`
- `ClearContent`
- `HideContent(skey As String)`
- `ShowContent(skey As String)`
- `setIconSize(s As String)`
- `getIconSize As String`
- `setIcon(s As String)`
- `getIcon As String`
- `setText(text As String)`
- `getText As String`
- `setActive(b As Boolean)`
- `setBackgroundColor(s As String)`
- `setBadge(s As String)`
- `setBadgeColor(s As String)`
- `setBadgeSize(s As String)`
- `setBorderColor(s As String)`
- `setEnabled(b As Boolean)`
- `setTextColor(s As String)`
- `getEnabled As Boolean`
- `getActive As Boolean`
- `getBackgroundColor As String`
- `getBadge As String`
- `getBadgeColor As String`
- `getBadgeSize As String`
- `getBorderColor As String`
- `getTextColor As String`
- `setDisabled(b As Boolean)`
- `getDisabled As Boolean`

## SDUI5Text

### Events

- `Click(e As BANanoEvent)`
- `MouseMove(e As BANanoEvent)`
- `MouseOver(e As BANanoEvent)`
- `MouseOut(e As BANanoEvent)`
- `MouseUp(e As BANanoEvent)`
- `MouseDown(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TextTag` | `String` |
| `Icon` | `String` |
| `IconSize` | `String` |
| `Text` | `String` |
| `RawHTML` | `String` |
| `NoText` | `Boolean` |
| `LoremIpsum` | `Boolean` |
| `Opacity` | `Int` |
| `ListCol` | `String` |
| `FontVariant` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `ApplyDefaults` | `Boolean` |
| `Decoration` | `String` |
| `FontWeight` | `String` |
| `Italic` | `Boolean` |
| `Overflow` | `String` |
| `TextAlign` | `String` |
| `TextColor` | `String` |
| `TextSize` | `String` |
| `Transform` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `BackgroundColor` | `String` |
| `BackgroundImage` | `String` |
| `CenterChildren` | `Boolean` |
| `AlignContent` | `String` |
| `AlignItems` | `String` |
| `AlignSelf` | `String` |
| `JustifyContent` | `String` |
| `JustifyItems` | `String` |
| `JustifySelf` | `String` |
| `PlaceContent` | `String` |
| `PlaceItems` | `String` |
| `PlaceSelf` | `String` |
| `WordBreak` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `setNoText(b As Boolean)`
- `getNoText As Boolean`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `setText(text As String)`
- `OnEvent(event As String, MethodName As String)`
- `getText As String`
- `setHTML(s As String)`
- `getHTML As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `Append(s As String)`
- `setBackgroundColor(s As String)`
- `getBackgroundColor As String`
- `setBackgroundImage(s As String)`
- `getBackgroundImage As String`
- `setAlignContent(s As String)`
- `setAlignItems(s As String)`
- `setAlignSelf(s As String)`
- `setJustifyContent(s As String)`
- `setJustifyItems(s As String)`
- `setJustifySelf(s As String)`
- `setPlaceContent(s As String)`
- `setPlaceItems(s As String)`
- `setPlaceSelf(s As String)`
- `getAlignContent As String`
- `getAlignItems As String`
- `getAlignSelf As String`
- `getJustifyContent As String`
- `getJustifyItems As String`
- `getJustifySelf As String`
- `getPlaceContent As String`
- `getPlaceItems As String`
- `getPlaceSelf As String`
- `setCenterChildren(b As Boolean)`
- `getCenterChildren As Boolean`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getHeight As String`
- `getWidth As String`
- `setFontVariant(s As String)`
- `getFontVariant As String`
- `setListCol(s As String)`
- `getListCol As String`
- `setOpacity(i As Int)`
- `getOpacity As Int`
- `setApplyDefaults(b As Boolean)`
- `setDecoration(s As String)`
- `setFontWeight(s As String)`
- `setItalic(b As Boolean)`
- `setOverflow(s As String)`
- `setTextAlign(s As String)`
- `setTextColor(s As String)`
- `setTextSize(s As String)`
- `setTextTag(s As String)`
- `setTransform(s As String)`
- `setWordBreak(s As String)`
- `getApplyDefaults As Boolean`
- `getDecoration As String`
- `getFontWeight As String`
- `getItalic As Boolean`
- `getOverflow As String`
- `getTextAlign As String`
- `getTextColor As String`
- `getTextSize As String`
- `getTextTag As String`
- `getTransform As String`
- `getWordBreak As String`
- `setIcon(s As String)`
- `setIconSize(s As String)`
- `getIcon As String`
- `getIconSize As String`
- `AddClass(className As String)`
- `RemoveClass(className As String)`
- `AddAttr(k As String, v As String)`
- `SetStyle(k As String, v As String)`
- `Empty`
- `setValue(v As Object)`
- `getValue As Object`
- `setChecked(b As Boolean)`
- `getChecked As Boolean`
- `AddStyle(k As String, v As String)`
- `setLoremIpsum(b As Boolean)`
- `getLoremIpsum As Boolean`
- `setRounded(s As String)`
- `getRounded As String`
- `setShadow(s As String)`
- `getShadow As String`

## SDUI5TextArea

### Events

- `Change(Value As String)`
- `Append(e As BANanoEvent)`
- `Prepend(e As BANanoEvent)`
- `Input(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Placeholder` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `Rows` | `String` |
| `Ghost` | `Boolean` |
| `Hint` | `String` |
| `AutoSizeToContent` | `Boolean` |
| `MinHeight` | `String` |
| `Height` | `String` |
| `MaxHeight` | `String` |
| `MinWidth` | `String` |
| `Width` | `String` |
| `MaxWidth` | `String` |
| `Required` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `PrependColor` | `String` |
| `PrependImage` | `String` |
| `PrependIcon` | `String` |
| `PrependIconColor` | `String` |
| `PrependVisible` | `Boolean` |
| `AppendColor` | `String` |
| `AppendImage` | `String` |
| `AppendIcon` | `String` |
| `AppendIconColor` | `String` |
| `AppendVisible` | `Boolean` |
| `Visible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setRows(s As String)`
- `getRows As String`
- `setAppendColor(s As String)`
- `setAppendIconColor(s As String)`
- `setPrependColor(s As String)`
- `setPrependIconColor(s As String)`
- `getAppendColor As String`
- `getAppendIconColor As String`
- `getPrependColor As String`
- `getPrependIconColor As String`
- `Focus`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setAutoSizeToContent(b As Boolean)`
- `setMaxHeight(s As String)`
- `setMaxWidth(s As String)`
- `setMinHeight(s As String)`
- `setMinWidth(s As String)`
- `getAutoSizeToContent As Boolean`
- `getMaxHeight As String`
- `getMaxWidth As String`
- `getMinHeight As String`
- `getMinWidth As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setPrependVisible(b As Boolean)`
- `setAppendVisible(b As Boolean)`
- `getAppendIcon As String`
- `getAppendVisible As Boolean`
- `getPrependIcon As String`
- `getPrependVisible As Boolean`
- `setAppendImage(s As String)`
- `setAppendIcon(s As String)`
- `getAppendImage As String`
- `setPrependImage(s As String)`
- `getPrependImage As String`
- `setPrependIcon(s As String)`
- `setColor(s As String)`
- `setGhost(b As Boolean)`
- `setHeight(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setPlaceholder(s As String)`
- `setRequired(b As Boolean)`
- `setSize(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `setValue(s As String)`
- `getColor As String`
- `getGhost As Boolean`
- `getHeight As String`
- `getHint As String`
- `getLabel As String`
- `getPlaceholder As String`
- `getRequired As Boolean`
- `getSize As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `getValue As String`
- `IsBlank As Boolean`
- `ResetValidation`

## SDUI5TextBox

### Events

- `Append(e As BANanoEvent)`
- `Prepend(e As BANanoEvent)`
- `Change(Value As String)`
- `Input(Value As String)`
- `SearchClear(e As BANanoEvent)`
- `SearchClick(Value As String)`
- `SearchKeyUp(Value As String)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `InputType` | `String` |
| `TypeOf` | `String` |
| `Label` | `String` |
| `LegendColor` | `String` |
| `Placeholder` | `String` |
| `Value` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `Width` | `String` |
| `ShowEyes` | `Boolean` |
| `Ghost` | `Boolean` |
| `Grow` | `Boolean` |
| `NoFocusBorder` | `Boolean` |
| `Hint` | `String` |
| `MinLength` | `String` |
| `MaxLength` | `String` |
| `MinValue` | `String` |
| `StepValue` | `String` |
| `MaxValue` | `String` |
| `Pattern` | `String` |
| `Required` | `Boolean` |
| `ReadOnly` | `Boolean` |
| `DPMode` | `String` |
| `DPDateFormat` | `String` |
| `DPAltFormat` | `String` |
| `DPAllowInput` | `Boolean` |
| `DPAltInput` | `Boolean` |
| `DPAltInputClass` | `String` |
| `DPCloseOnSelect` | `Boolean` |
| `DPConjunction` | `String` |
| `DPShowMonths` | `Int` |
| `DPTwentyFour` | `Boolean` |
| `DPLocale` | `String` |
| `DPPosition` | `String` |
| `HandleDiameter` | `Int` |
| `WheelDiameter` | `Int` |
| `WheelThickness` | `Int` |
| `WheelPlacement` | `String` |
| `ToggleColorPicker` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `PrependColor` | `String` |
| `PrependImage` | `String` |
| `PrependIcon` | `String` |
| `PrependIconColor` | `String` |
| `PrependVisible` | `Boolean` |
| `AppendColor` | `String` |
| `AppendImage` | `String` |
| `AppendIcon` | `String` |
| `AppendIconColor` | `String` |
| `AppendVisible` | `Boolean` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setNoFocusBorder(b As Boolean)`
- `getNoFocusBorder As Boolean`
- `setToggleColorPicker(b As Boolean)`
- `getToggleColorPicker As Boolean`
- `CloseColorPicker`
- `OpenColorPicker`
- `setWheelPlacement(s As String)`
- `getWheelPlacement As String`
- `RefreshColorWheel`
- `setHandleDiameter(i As Int)`
- `setWheelDiameter(i As Int)`
- `setWheelThickness(i As Int)`
- `getHandleDiameter As Int`
- `getWheelDiameter As Int`
- `getWheelThickness As Int`
- `setAppendColor(s As String)`
- `setAppendIconColor(s As String)`
- `setPrependColor(s As String)`
- `setPrependIconColor(s As String)`
- `getAppendColor As String`
- `getAppendIconColor As String`
- `getPrependColor As String`
- `getPrependIconColor As String`
- `Focus`
- `RefreshDatePicker`
- `setDPTwentyFour(b As Boolean)`
- `getDPTwentyFour As Boolean`
- `CloseDatePicker`
- `OpenDatePicker`
- `RedrawDatePicker`
- `ToogleDatePicker`
- `setDPPosition(s As String)`
- `getDPPosition As String`
- `setDPLocale(s As String)`
- `getDPLocale As String`
- `setDPAllowInput(b As Boolean)`
- `setDPAltFormat(s As String)`
- `setDPAltInput(b As Boolean)`
- `setDPAltInputClass(s As String)`
- `setDPCloseOnSelect(b As Boolean)`
- `setDPConjunction(s As String)`
- `setDPDateFormat(s As String)`
- `setDPMode(s As String)`
- `setDPShowMonths(i As Int)`
- `getDPAllowInput As Boolean`
- `getDPAltFormat As String`
- `getDPAltInput As Boolean`
- `getDPAltInputClass As String`
- `getDPCloseOnSelect As Boolean`
- `getDPConjunction As String`
- `getDPDateFormat As String`
- `getDPMode As String`
- `getDPShowMonths As Int`
- `setShowEyes(b As Boolean)`
- `DefaultPassword`
- `getShowEyes As Boolean`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setInputType(s As String)`
- `getInputType As String`
- `setAppendImage(s As String)`
- `getAppendImage As String`
- `setAppendIcon(s As String)`
- `setAppendVisible(b As Boolean)`
- `setPrependImage(s As String)`
- `getPrependImage As String`
- `setPrependIcon(s As String)`
- `setPrependVisible(b As Boolean)`
- `getAppendIcon As String`
- `getAppendVisible As Boolean`
- `getPrependIcon As String`
- `getPrependVisible As Boolean`
- `setValue(text As String)`
- `getValue As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setColor(s As String)`
- `setGhost(b As Boolean)`
- `setGrow(b As Boolean)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setLabel(s As String)`
- `setMaxLength(s As String)`
- `setMaxValue(s As String)`
- `setMinLength(s As String)`
- `setMinValue(s As String)`
- `setPattern(s As String)`
- `setPlaceholder(s As String)`
- `setRequired(b As Boolean)`
- `setReadOnly(b As Boolean)`
- `getReadOnly As Boolean`
- `setSize(s As String)`
- `setStepValue(s As String)`
- `setTypeOf(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `getColor As String`
- `getGhost As Boolean`
- `getGrow As Boolean`
- `getHint As String`
- `getLabel As String`
- `getMaxLength As String`
- `getMaxValue As String`
- `getMinLength As String`
- `getMinValue As String`
- `getPattern As String`
- `getPlaceholder As String`
- `getRequired As Boolean`
- `getSize As String`
- `getStepValue As String`
- `getTypeOf As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `IsMatch(otherValue As String, tErrorMessage As String) As Boolean`
- `IsMinLength(minLen As Int) As Boolean`
- `IsMaxLength(minLen As Int) As Boolean`
- `IsLength(minLen As Int) As Boolean`
- `IsBlank As Boolean`
- `IsValidEmail As Boolean`
- `IsValidUrl As Boolean`
- `IsAlphanumeric As Boolean`
- `IsNumeric As Boolean`
- `IsStrongPassword As Boolean`
- `ResetValidation`

## SDUI5TextRotate

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Text` | `String` |
| `Duration` | `String` |
| `Color` | `String` |
| `Size` | `String` |
| `Rounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `AddItem(xText As String)`
- `setText(vText As String)`
- `SetItemsClass(itemClass As String)`
- `SetItemBackgroundColor(xPos As Int, bgColor As String)`
- `SetItemTextColor(xPos As Int, txtColor As String)`
- `SetItemClass(xPos As Int, itemClass As String)`
- `setDuration(s As String)`
- `getDuration As String`
- `getText As String`
- `setColor(s As String)`
- `getColor As String`
- `setSize(s As String)`
- `getSize As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setRounded(s As String)`
- `getRounded As String`
- `setShadow(s As String)`
- `getShadow As String`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`

## SDUI5Timeline

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `Compact` | `Boolean` |
| `Direction` | `String` |
| `SMDirection` | `String` |
| `MDDirection` | `String` |
| `LGDirection` | `String` |
| `XLDirection` | `String` |
| `SnapIcon` | `Boolean` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `setCompact(b As Boolean)`
- `setDirection(s As String)`
- `setLGDirection(s As String)`
- `setMDDirection(s As String)`
- `setSMDirection(s As String)`
- `setSnapIcon(b As Boolean)`
- `setXLDirection(s As String)`
- `getCompact As Boolean`
- `getDirection As String`
- `getLGDirection As String`
- `getMDDirection As String`
- `getSMDirection As String`
- `getSnapIcon As Boolean`
- `getXLDirection As String`

## SDUI5TimelineItem

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `StartJoinPrefix` | `Boolean` |
| `StartJoinPrefixColor` | `String` |
| `Start` | `Boolean` |
| `StartText` | `String` |
| `StartBox` | `Boolean` |
| `Middle` | `Boolean` |
| `MiddleText` | `String` |
| `MiddleIcon` | `String` |
| `MiddleIconSize` | `String` |
| `MiddleBox` | `Boolean` |
| `End` | `Boolean` |
| `EndText` | `String` |
| `EndBox` | `Boolean` |
| `EndJoinSuffix` | `Boolean` |
| `EndJoinSuffixColor` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setEnd(b As Boolean)`
- `setEndBox(b As Boolean)`
- `setEndJoinSuffix(b As Boolean)`
- `setEndJoinSuffixColor(s As String)`
- `setEndText(s As String)`
- `setMiddle(b As Boolean)`
- `setMiddleBox(b As Boolean)`
- `setMiddleIcon(s As String)`
- `setMiddleIconSize(s As String)`
- `setMiddleText(s As String)`
- `setStart(b As Boolean)`
- `setStartBox(b As Boolean)`
- `setStartJoinPrefix(b As Boolean)`
- `setStartJoinPrefixColor(s As String)`
- `setStartText(s As String)`
- `getEnd As Boolean`
- `getEndBox As Boolean`
- `getEndJoinSuffix As Boolean`
- `getEndJoinSuffixColor As String`
- `getEndText As String`
- `getMiddle As Boolean`
- `getMiddleBox As Boolean`
- `getMiddleIcon As String`
- `getMiddleIconSize As String`
- `getMiddleText As String`
- `getStart As Boolean`
- `getStartBox As Boolean`
- `getStartJoinPrefix As Boolean`
- `getStartJoinPrefixColor As String`
- `getStartText As String`

## SDUI5Toast

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `HorizontalPosition` | `String` |
| `VerticalPosition` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHorizontalPosition(s As String)`
- `setVerticalPosition(s As String)`
- `getHorizontalPosition As String`
- `getVerticalPosition As String`
- `getParentID As String`

## SDUI5ToastChart

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TitleText` | `String` |
| `TitleAlign` | `String` |
| `ChartType` | `String` |
| `XAxisTitle` | `String` |
| `YAxisTitle` | `String` |
| `ExportMenuFileName` | `String` |
| `ExportMenuVisible` | `Boolean` |
| `Height` | `String` |
| `Width` | `String` |
| `LegendVisible` | `Boolean` |
| `LegendPosition` | `String` |
| `LegendShowCheckbox` | `Boolean` |
| `SeriesDataLabelsOffsetX` | `String` |
| `SeriesDataLabelsOffsetY` | `String` |
| `SeriesDataLabelsPieSeriesNameVisible` | `Boolean` |
| `SeriesDataLabelsVisible` | `Boolean` |
| `SeriesSelectable` | `Boolean` |
| `SeriesShowDot` | `Boolean` |
| `SeriesSpline` | `Boolean` |
| `SeriesStacked` | `Boolean` |
| `SeriesZoomable` | `Boolean` |
| `XAxisDateFormat` | `String` |
| `XAxisPointOnColumn` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setSeriesShift(b As Boolean)`
- `getSeriesShift As Boolean`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `getShadow As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setChartType(s As String)`
- `setExportMenuFileName(s As String)`
- `setExportMenuVisible(b As Boolean)`
- `setHeight(s As String)`
- `setLegendPosition(s As String)`
- `setLegendShowCheckbox(b As Boolean)`
- `setLegendVisible(b As Boolean)`
- `setSeriesDataLabelsOffsetX(s As String)`
- `setSeriesDataLabelsOffsetY(s As String)`
- `setSeriesDataLabelsPieSeriesNameVisible(b As Boolean)`
- `setSeriesDataLabelsPieSeriesNameAnchorOuter(b As Boolean)`
- `getSeriesDataLabelsPieSeriesNameAnchorOuter As Boolean`
- `setSeriesDataLabelsAnchor(s As String)`
- `setSeriesAngleRangeStart(i As Int)`
- `getSeriesAngleRangeStart As Int`
- `setSeriesAngleRangeEnd(i As Int)`
- `getSeriesAngleRangeEnd As Int`
- `setSeriesClockWise(b As Boolean)`
- `getSeriesClockWise As Boolean`
- `getSeriesDataLabelsAnchor As String`
- `setSeriesDataLabelsVisible(b As Boolean)`
- `setSeriesSelectable(b As Boolean)`
- `setSeriesShowDot(b As Boolean)`
- `setSeriesSpline(b As Boolean)`
- `setSeriesStacked(b As Boolean)`
- `setSeriesStackedPercent(b As Boolean)`
- `setSeriesZoomable(b As Boolean)`
- `setTitleAlign(s As String)`
- `setTitleText(s As String)`
- `setWidth(s As String)`
- `setXAxisDateFormat(s As String)`
- `setXAxisPointOnColumn(b As Boolean)`
- `setXAxisTitle(s As String)`
- `setYAxisTitle(s As String)`
- `getChartType As String`
- `getExportMenuFileName As String`
- `getExportMenuVisible As Boolean`
- `getHeight As String`
- `getLegendPosition As String`
- `getLegendShowCheckbox As Boolean`
- `getLegendVisible As Boolean`
- `getSeriesDataLabelsOffsetX As String`
- `getSeriesDataLabelsOffsetY As String`
- `getSeriesDataLabelsPieSeriesNameVisible As Boolean`
- `getSeriesDataLabelsVisible As Boolean`
- `getSeriesSelectable As Boolean`
- `getSeriesShowDot As Boolean`
- `getSeriesSpline As Boolean`
- `getSeriesStacked As Boolean`
- `getSeriesStackedPercent As Boolean`
- `getSeriesZoomable As Boolean`
- `getSeriesDiverging As Boolean`
- `setSeriesDiverging(b As Boolean)`
- `getTitleAlign As String`
- `getTitleText As String`
- `getWidth As String`
- `getXAxisDateFormat As String`
- `getXAxisPointOnColumn As Boolean`
- `getXAxisTitle As String`
- `getYAxisTitle As String`
- `getYAxisTitleAlign As String`
- `setYAxisTitleAlign(s As String)`
- `Clear`
- `AddSeriesCategoryValue(seriesName As String, catName As String, value As Object)`
- `AddCategory(catName As String)`
- `AddCategories(cats As List)`
- `AddColors(cats As List)`
- `AddSeries(SeriesName As String, values As List)`
- `AddXY(X As String, y As Object)`
- `AddSeriesValue(SeriesName As String, value As Object)`
- `Refresh`
- `setCircularAxisTitleText(s As String)`
- `getCircularAxisTitleText As String`
- `setCircularAxisScaleMin(i As Int)`
- `setCircularAxisScaleMax(i As Int)`
- `setCircularLabelMargin(i As Int)`
- `getiCircularLabelMargin As Int`
- `getCircularAxisScaleMax As Int`
- `getCircularAxisScaleMin As Int`
- `PlotBandInitialize`
- `AddPlotBandRange(iStart As Object, iEnd As String, sColor As String)`
- `setThemePlotBandsBarWidth(i As Int)`
- `getThemePlotBandsBarWidth As Int`
- `setSeriesSolidClockHand(b As Boolean)`
- `getSeriesSolidClockHand As Boolean`

## SDUI5Toggle

### Events

- `Change(Value As Boolean)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ToggleType` | `String` |
| `Legend` | `String` |
| `LegendColor` | `String` |
| `Label` | `String` |
| `LabelColor` | `String` |
| `Checked` | `Boolean` |
| `Value` | `String` |
| `Color` | `String` |
| `CheckedColor` | `String` |
| `Size` | `String` |
| `Hint` | `String` |
| `Indeterminate` | `Boolean` |
| `Required` | `Boolean` |
| `ThemeController` | `Boolean` |
| `Validator` | `Boolean` |
| `ValidatorHint` | `String` |
| `BackgroundColor` | `String` |
| `Border` | `Boolean` |
| `BorderColor` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setLegendColor(s As String)`
- `getLegendColor As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setValue(s As String)`
- `getValue As String`
- `setThemeController(b As Boolean)`
- `getThemeController As Boolean`
- `setLabelColor(s As String)`
- `getLabelColor As String`
- `getLegend As String`
- `setBackgroundColor(s As String)`
- `setBorder(b As Boolean)`
- `setBorderColor(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `getBackgroundColor As String`
- `getBorder As Boolean`
- `getBorderColor As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `Focus`
- `setToggleType(s As String)`
- `getToggleType As String`
- `setChecked(b As Boolean)`
- `setCheckedColor(s As String)`
- `setColor(s As String)`
- `setHint(s As String)`
- `HintError(s As String)`
- `setIndeterminate(b As Boolean)`
- `setLabel(s As String)`
- `setLegend(s As String)`
- `setRequired(b As Boolean)`
- `setSize(s As String)`
- `setUncheckedColor(s As String)`
- `setValidator(b As Boolean)`
- `setValidatorHint(s As String)`
- `getChecked As Boolean`
- `getCheckedColor As String`
- `getColor As String`
- `getHint As String`
- `getIndeterminate As Boolean`
- `getLabel As String`
- `getRequired As Boolean`
- `getSize As String`
- `getUncheckedColor As String`
- `getValidator As Boolean`
- `getValidatorHint As String`
- `IsBlank As Boolean`
- `ResetValidation`

## SDUI5ToolTip

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Tip` | `String` |
| `HasContent` | `Boolean` |
| `Color` | `String` |
| `Open` | `Boolean` |
| `TooltipPosition` | `String` |
| `TooltipAlignment` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getHere As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setHasContent(b As Boolean)`
- `getHasContent As Boolean`
- `setColor(s As String)`
- `setOpen(b As Boolean)`
- `setPosition(s As String)`
- `setAlignment(s As String)`
- `getAlignment As String`
- `setTip(s As String)`
- `getColor As String`
- `getOpen As Boolean`
- `getPosition As String`
- `getTip As String`
- `getParentID As String`
- `setTooltipPosition(s As String)`
- `getTooltipPosition As String`
- `setTooltipAlignment(s As String)`
- `getTooltipAlignment As String`
- `getContent As BANanoElement`
- `SetContent(html As String)`
- `setClasses(s As String)`
- `getClasses As String`
- `setStyles(s As String)`
- `getStyles As String`

## SDUI5TreeSpider

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `AnimationRotationInterval` | `Int` |
| `AnimationRotationSpeed` | `Int` |
| `AutoInitialize` | `Boolean` |
| `AutoSetChartHeadBg` | `Boolean` |
| `BackgroundPattern` | `String` |
| `ChartHeadType` | `String` |
| `ChartHeadBg` | `String` |
| `HeadImageShape` | `String` |
| `HeadLinkerThumbCircleRadius` | `Int` |
| `LinkerThumbShape` | `String` |
| `ShowChartHeadBorder` | `Boolean` |
| `ShowTools` | `Boolean` |
| `TreeType` | `String` |
| `TreeLinkType` | `String` |
| `VerticalSpace` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `ZoomInDistance` | `String` |
| `ZoomOutDistance` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `Clear`
- `AddItem(parentID As String, id As String, name As String, role As String, location As String, image As String)`
- `Refresh`
- `setAnimationRotationInterval(i As Int)`
- `setAnimationRotationSpeed(i As Int)`
- `setAutoInitialize(b As Boolean)`
- `setAutoSetChartHeadBg(b As Boolean)`
- `setBackgroundPattern(s As String)`
- `setChartHeadType(s As String)`
- `setChartHeadBg(s As String)`
- `setHeadImageShape(s As String)`
- `setHeadLinkerThumbCircleRadius(i As Int)`
- `setHeight(s As String)`
- `setLinkerThumbShape(s As String)`
- `setShowChartHeadBorder(b As Boolean)`
- `setShowTools(b As Boolean)`
- `setTreeType(s As String)`
- `setTreeLinkType(s As String)`
- `setVerticalSpace(s As String)`
- `setWidth(s As String)`
- `setZoomInDistance(d As Double)`
- `setZoomOutDistance(d As Double)`
- `getAnimationRotationInterval As Int`
- `getAnimationRotationSpeed As Int`
- `getAutoInitialize As Boolean`
- `getAutoSetChartHeadBg As Boolean`
- `getBackgroundPattern As String`
- `getChartHeadType As String`
- `getChartHeadBg As String`
- `getHeadImageShape As String`
- `getHeadLinkerThumbCircleRadius As Int`
- `getHeight As String`
- `getLinkerThumbShape As String`
- `getShowChartHeadBorder As Boolean`
- `getShowTools As Boolean`
- `getTreeType As String`
- `getTreeLinkType As String`
- `getVerticalSpace As String`
- `getWidth As String`
- `getZoomInDistance As Double`
- `getZoomOutDistance As Double`

## SDUI5TreeView

### Events

- `nodeDrop(e As BANanoEvent)`
- `nodeDragStart(e As BANanoEvent)`
- `nodeExpanded(e As BANanoEvent)`
- `nodeCollapsed(e As BANanoEvent)`
- `nodeEdited(e As BANanoEvent)`
- `nodeSelected(e As BANanoEvent)`
- `nodesSelected(e As BANanoEvent)`
- `nodesChecked(e As BANanoEvent)`
- `nodeClick(e As BANanoEvent)`
- `nodeEditCancelled(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ItemColor` | `String` |
| `ItemActiveColor` | `String` |
| `ItemFocusColor` | `String` |
| `ItemHoverColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `CollapseIconUrl` | `String` |
| `ExpandIconUrl` | `String` |
| `DragNDrop` | `Boolean` |
| `HasCheckbox` | `Boolean` |
| `IconHeight` | `String` |
| `IconWidth` | `String` |
| `InlineEdit` | `Boolean` |
| `MultipleCheck` | `Boolean` |
| `MultipleSelect` | `Boolean` |
| `Size` | `String` |
| `CheckBoxSize` | `String` |
| `TextBoxSize` | `String` |
| `CheckBoxActiveColor` | `String` |
| `CheckBoxActiveBorderColor` | `String` |
| `Replace` | `Boolean` |
| `UseLocalstorage` | `Boolean` |
| `BackgroundColor` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `GetTreeMap As Map`
- `GetTreeList As List`
- `Refresh`
- `collapseAll`
- `expandAll`
- `nodeMoveRight(nodeId As String)`
- `nodeMoveLeft(nodeId As String)`
- `nodeMoveUp(nodeId As String)`
- `nodeMoveDown(nodeId As String)`
- `enableInlineEditing(nodeId As String)`
- `nodeExists(nodeID As String) As Boolean`
- `findNode(nodeID As String) As Map`
- `addNode(parentId As String, nodeId As String, iconUrl As String, text As String, href As String)`
- `addNodeBefore(targetId As String, nodeId As String, iconUrl As String, text As String, href As String)`
- `addNodeAfter(targetId As String, nodeId As String, iconUrl As String, text As String, href As String)`
- `checkNode(nodeId As String, b As Boolean)`
- `removeNode(nodeId As String)`
- `expandNode(nodeId As String, state As Boolean)`
- `enableNode(nodeId As String, state As Boolean)`
- `Clear`
- `clearSelected`
- `clearChecked`
- `getChildren(nodeId As String) As List`
- `removeChildren(nodeId As String)`
- `showNode(nodeId As String)`
- `hideNode(nodeId As String)`
- `updateNode(nodeId As String, iconUrl As String, text As String, href As String)`
- `selectNode(nodeId As String, state As Boolean)`
- `selectNodes(nodes As List)`
- `getSelectedNode(includeChildren As Boolean) As Object`
- `getSelectedNodes As Object`
- `getCheckedNodes As Object`
- `checkNodes(nodes As List)`
- `setCheckBoxActiveBorderColor(s As String)`
- `setCheckBoxActiveColor(s As String)`
- `setCheckBoxSize(s As String)`
- `setReplace(b As Boolean)`
- `setTextBoxSize(s As String)`
- `setUseLocalstorage(b As Boolean)`
- `getCheckBoxActiveBorderColor As String`
- `getCheckBoxActiveColor As String`
- `getCheckBoxSize As String`
- `getReplace As Boolean`
- `getTextBoxSize As String`
- `getUseLocalstorage As Boolean`
- `setCollapseIconUrl(s As String)`
- `setDragNDrop(b As Boolean)`
- `setExpandIconUrl(s As String)`
- `setHasCheckbox(b As Boolean)`
- `setIconHeight(s As String)`
- `setIconWidth(s As String)`
- `setInlineEdit(b As Boolean)`
- `setMultipleCheck(b As Boolean)`
- `setMultipleSelect(b As Boolean)`
- `getCollapseIconUrl As String`
- `getDragNDrop As Boolean`
- `getExpandIconUrl As String`
- `getHasCheckbox As Boolean`
- `getIconHeight As String`
- `getIconWidth As String`
- `getInlineEdit As Boolean`
- `getMultipleCheck As Boolean`
- `getMultipleSelect As Boolean`
- `GetNodeFromEvent(e As BANanoEvent) As TreeNode`
- `setBackgroundColor(s As String)`
- `setHeight(s As String)`
- `setRounded(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setSize(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHeight As String`
- `getRounded As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getSize As String`
- `getWidth As String`
- `setItemColor(s As String)`
- `getItemColor As String`
- `setItemActiveColor(s As String)`
- `getItemActiveColor As String`
- `setItemFocusColor(s As String)`
- `getItemFocusColor As String`
- `setItemHoverColor(s As String)`
- `getItemHoverColor As String`

## SDUI5TrendChart

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ChartType` | `String` |
| `Labels` | `String` |
| `Values` | `String` |
| `MinValue` | `String` |
| `MaxValue` | `String` |
| `Gap` | `String` |
| `Horizontal` | `Boolean` |
| `Inside` | `Boolean` |
| `Point` | `String` |
| `Radius` | `String` |
| `Rotate` | `String` |
| `Static` | `Boolean` |
| `Donut` | `String` |
| `TooltipDisabled` | `Boolean` |
| `TooltipFormat` | `String` |
| `Weight` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Shadow` | `String` |
| `Rounded` | `String` |
| `ShapeColor` | `String` |
| `ShapeOpacity` | `String` |
| `ResidualColor` | `String` |
| `ResidualOpacity` | `String` |
| `TooltipFontColor` | `String` |
| `TooltipFontSize` | `String` |
| `TooltipFontWeight` | `String` |
| `TooltipRadius` | `String` |
| `TooltipPadding` | `String` |
| `TooltipBackground` | `String` |
| `TooltipShadow` | `String` |
| `AreaColor` | `String` |
| `AreaOpacity` | `String` |
| `PointInnerColor` | `String` |
| `PointBorderColor` | `String` |
| `PointOpacity` | `String` |
| `PointOpacityActive` | `String` |
| `ShapeColorX` | `String` |
| `ShapeOpacityActive` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setShadow(s As String)`
- `getShadow As String`
- `ToString As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setAreaColor(s As String)`
- `setAreaOpacity(s As String)`
- `setPointBorderColor(s As String)`
- `setPointInnerColor(s As String)`
- `setPointOpacity(s As String)`
- `setPointOpacityActive(s As String)`
- `setResidualColor(s As String)`
- `setResidualOpacity(s As String)`
- `setShapeColor(s As String)`
- `setShapeColorX(s As String)`
- `setShapeOpacity(s As String)`
- `setShapeOpacityActive(s As String)`
- `setTooltipBackground(s As String)`
- `setTooltipFontColor(s As String)`
- `setTooltipFontSize(s As String)`
- `setTooltipFontWeight(s As String)`
- `setTooltipPadding(s As String)`
- `setTooltipRadius(s As String)`
- `setTooltipShadow(s As String)`
- `setChartType(s As String)`
- `setDonut(s As String)`
- `setGap(s As String)`
- `setHorizontal(b As Boolean)`
- `setInside(b As Boolean)`
- `setLabels(s As String)`
- `setMaxValue(s As String)`
- `setMinValue(s As String)`
- `setPoint(s As String)`
- `setRadius(s As String)`
- `setRotate(s As String)`
- `setStatic(b As Boolean)`
- `setTooltipDisabled(b As Boolean)`
- `setTooltipFormat(s As String)`
- `setValues(s As String)`
- `setWeight(s As String)`
- `getAreaColor As String`
- `getAreaOpacity As String`
- `getPointBorderColor As String`
- `getPointInnerColor As String`
- `getPointOpacity As String`
- `getPointOpacityActive As String`
- `getResidualColor As String`
- `getResidualOpacity As String`
- `getShapeColor As String`
- `getShapeColorX As String`
- `getShapeOpacity As String`
- `getShapeOpacityActive As String`
- `getTooltipBackground As String`
- `getTooltipFontColor As String`
- `getTooltipFontSize As String`
- `getTooltipFontWeight As String`
- `getTooltipPadding As String`
- `getTooltipRadius As String`
- `getTooltipShadow As String`
- `getChartType As String`
- `getDonut As String`
- `getGap As String`
- `getHorizontal As Boolean`
- `getInside As Boolean`
- `getLabels As String`
- `getMaxValue As String`
- `getMinValue As String`
- `getPoint As String`
- `getRadius As String`
- `getRotate As String`
- `getStatic As Boolean`
- `getTooltipDisabled As Boolean`
- `getTooltipFormat As String`
- `getValues As String`
- `getWeight As String`
- `setHeight(s As String)`
- `getHeight As String`
- `setWidth(s As String)`
- `getWidth As String`

## SDUI5VideoPlayer

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `TypeOf` | `String` |
| `Provider` | `String` |
| `Embed` | `Boolean` |
| `EmbedId` | `String` |
| `Mp4Url` | `String` |
| `Mp3Url` | `String` |
| `Poster` | `String` |
| `Title` | `String` |
| `Width` | `String` |
| `Height` | `String` |
| `Autoplay` | `Boolean` |
| `Controls` | `Boolean` |
| `Crossorigin` | `Boolean` |
| `IconUrl` | `String` |
| `Playsinline` | `Boolean` |
| `Captions` | `Boolean` |
| `Keyboard` | `Boolean` |
| `Tooltips` | `Boolean` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setMp3Url(s As String)`
- `setTypeOf(s As String)`
- `getMp3Url As String`
- `getTypeOf As String`
- `setCaptions(b As Boolean)`
- `setKeyboard(b As Boolean)`
- `setRounded(s As String)`
- `setTooltips(b As Boolean)`
- `getCaptions As Boolean`
- `getKeyboard As Boolean`
- `getRounded As String`
- `getTooltips As Boolean`
- `setEmbed(b As Boolean)`
- `getEmbed As Boolean`
- `setMp4Url(s As String)`
- `getMp4Url As String`
- `Refresh`
- `setAutoplay(b As Boolean)`
- `setControls(b As Boolean)`
- `setCrossOrigin(b As Boolean)`
- `setEmbedId(s As String)`
- `setHeight(s As String)`
- `setIconUrl(s As String)`
- `setPlaysInline(b As Boolean)`
- `setPoster(s As String)`
- `setProvider(s As String)`
- `setRoundedBox(b As Boolean)`
- `setShadow(s As String)`
- `setTitle(s As String)`
- `setWidth(s As String)`
- `getAutoplay As Boolean`
- `getControls As Boolean`
- `getCrossorigin As Boolean`
- `getEmbedId As String`
- `getHeight As String`
- `getIconUrl As String`
- `getPlaysinline As Boolean`
- `getPoster As String`
- `getProvider As String`
- `getRoundedBox As Boolean`
- `getShadow As String`
- `getTitle As String`
- `getWidth As String`

## SDUI5WebChart

### Events

- `ValueSelected(SeriesIndex As Int, EntryIndex As Int, Value As Float)`
- `ValueSelectedEx(SeriesIndex As Int, EntryIndex As Int, Value As Float, StackIndex As Int, Axis As Int)`
- `NothingSelected`
- `ChartClicked(X As Float, Y As Float)`
- `ChartLongClicked(X As Float, Y As Float)`
- `ChartDoubleTapped(X As Float, Y As Float)`
- `ChartScaled(ScaleX As Float, ScaleY As Float)`
- `ChartTranslated(Dx As Float, Dy As Float)`
- `ChartFlung(VelocityX As Float, VelocityY As Float)`
- `GestureStart(Gesture As Int)`
- `GestureEnd(Gesture As Int)`

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `ChartType` | `String` |
| `Theme` | `String` |
| `Title` | `String` |
| `ShowTitle` | `Boolean` |
| `TitleColor` | `String` |
| `TitleSize` | `Int` |
| `TitleBold` | `Boolean` |
| `TitleGravity` | `String` |
| `Subtitle` | `String` |
| `ShowSubtitle` | `Boolean` |
| `SubtitleColor` | `String` |
| `SubtitleSize` | `Int` |
| `SubtitleBold` | `Boolean` |
| `SubtitleGravity` | `String` |
| `BadgeText` | `String` |
| `BadgeTextColor` | `String` |
| `BadgeBackgroundColor` | `String` |
| `BackgroundColor` | `String` |
| `CornerRadius` | `Int` |
| `Elevation` | `Int` |
| `Palette` | `String` |
| `NoDataText` | `String` |
| `Loading` | `Boolean` |
| `LoadingText` | `String` |
| `SampleLabels` | `String` |
| `SampleValues` | `String` |
| `LegendEnabled` | `String` |
| `LegendPosition` | `String` |
| `LegendTextColor` | `String` |
| `LegendFontSize` | `Int` |
| `LegendForm` | `String` |
| `LegendFormSize` | `Float` |
| `LegendDrawInside` | `Boolean` |
| `LegendOrientation` | `String` |
| `LegendDirection` | `String` |
| `XTitle` | `String` |
| `YTitle` | `String` |
| `XTitleColor` | `String` |
| `YTitleColor` | `String` |
| `XTitleSize` | `Int` |
| `YTitleSize` | `Int` |
| `YTitlePosition` | `String` |
| `AxisPrefix` | `String` |
| `AxisSuffix` | `String` |
| `Decimals` | `Int` |
| `ThousandSeparator` | `Boolean` |
| `LabelCount` | `Int` |
| `AxisMinimum` | `Float` |
| `AxisMaximum` | `Float` |
| `ShowRightAxis` | `Boolean` |
| `XAxisPosition` | `String` |
| `XLabelAngle` | `Float` |
| `InvertedY` | `Boolean` |
| `DrawGrid` | `Boolean` |
| `DrawXGrid` | `Boolean` |
| `DrawYGrid` | `Boolean` |
| `DrawDashedGrid` | `Boolean` |
| `GridColor` | `String` |
| `DrawAxisLine` | `Boolean` |
| `DrawAxisValues` | `Boolean` |
| `DrawZeroLine` | `Boolean` |
| `DrawBorders` | `Boolean` |
| `BorderColor` | `String` |
| `DrawValues` | `Boolean` |
| `ValueTextColor` | `String` |
| `ValueFontSize` | `Float` |
| `ValueAngle` | `Float` |
| `ValueAlign` | `String` |
| `LineWidth` | `Float` |
| `LineMode` | `String` |
| `CircleRadius` | `Float` |
| `DrawCirclesEnabled` | `Boolean` |
| `DrawFilledEnabled` | `Boolean` |
| `FillColor` | `String` |
| `FillAlpha` | `Int` |
| `FillGradient` | `Boolean` |
| `Stacked` | `Boolean` |
| `StackLabels` | `String` |
| `BarWidth` | `Float` |
| `BarCornerRadius` | `Float` |
| `BarCornerStyle` | `String` |
| `BarGradient` | `Boolean` |
| `PillShape` | `Boolean` |
| `DrawValueAboveBar` | `Boolean` |
| `DrawBarShadow` | `Boolean` |
| `BarShadowColor` | `String` |
| `StackGap` | `Float` |
| `StackSectionsRounded` | `Boolean` |
| `IsDonut` | `Boolean` |
| `HoleRadius` | `Float` |
| `HoleColor` | `String` |
| `SliceSpace` | `Float` |
| `SliceCornerRadius` | `Float` |
| `PadAngle` | `Float` |
| `SliceGradient` | `Boolean` |
| `DrawEntryLabels` | `Boolean` |
| `EntryLabelColor` | `String` |
| `CenterText` | `String` |
| `CenterSubtext` | `String` |
| `UsePercentValues` | `Boolean` |
| `MaxAngle` | `Float` |
| `RotationAngle` | `Float` |
| `RingWidth` | `Int` |
| `RingGap` | `Int` |
| `RingGradient` | `Boolean` |
| `RingEndLabels` | `Boolean` |
| `ScatterShape` | `String` |
| `ScatterShapeSize` | `Float` |
| `NormalizeBubbleSize` | `Boolean` |
| `DrawWebEnabled` | `Boolean` |
| `WebColor` | `String` |
| `WebLineWidth` | `Float` |
| `CandleIncreasingColor` | `String` |
| `CandleDecreasingColor` | `String` |
| `CandleIncreasingFill` | `Boolean` |
| `TouchEnabled` | `Boolean` |
| `AllowZoom` | `Boolean` |
| `PinchZoom` | `Boolean` |
| `DoubleTapZoom` | `Boolean` |
| `DragEnabled` | `Boolean` |
| `HighlightPerDrag` | `Boolean` |
| `Animate` | `Boolean` |
| `AnimateXYEnabled` | `Boolean` |
| `AnimationDuration` | `Int` |
| `AnimationEasing` | `Int` |
| `Width` | `String` |
| `Height` | `String` |
| `Rounded` | `String` |
| `RoundedBox` | `Boolean` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `OnEvent(event As String, methodName As String)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `getAttributes As String`
- `setStyles(s As String)`
- `getStyles As String`
- `setClasses(s As String)`
- `getClasses As String`
- `setPaddingAXYTBLR(s As String)`
- `getPaddingAXYTBLR As String`
- `setMarginAXYTBLR(s As String)`
- `getMarginAXYTBLR As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `setShadow(s As String)`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setChartType(v As Object)`
- `getChartType As Object`
- `setTheme(v As Object)`
- `getTheme As Object`
- `setTitle(s As String)`
- `getTitle As String`
- `setShowTitle(b As Boolean)`
- `getShowTitle As Boolean`
- `setTitleColor(c As Object)`
- `getTitleColor As Object`
- `setTitleSize(i As Int)`
- `getTitleSize As Int`
- `setTitleBold(b As Boolean)`
- `getTitleBold As Boolean`
- `setTitleGravity(v As Object)`
- `getTitleGravity As Object`
- `setSubtitle(s As String)`
- `getSubtitle As String`
- `setShowSubtitle(b As Boolean)`
- `getShowSubtitle As Boolean`
- `setSubtitleColor(c As Object)`
- `getSubtitleColor As Object`
- `setSubtitleSize(i As Int)`
- `getSubtitleSize As Int`
- `setSubtitleBold(b As Boolean)`
- `getSubtitleBold As Boolean`
- `setSubtitleGravity(v As Object)`
- `getSubtitleGravity As Object`
- `setBadgeText(s As String)`
- `getBadgeText As String`
- `setBadgeTextColor(c As Object)`
- `getBadgeTextColor As Object`
- `setBadgeBackgroundColor(c As Object)`
- `getBadgeBackgroundColor As Object`
- `setBackgroundColor(c As Object)`
- `getBackgroundColor As Object`
- `setCornerRadius(i As Int)`
- `getCornerRadius As Int`
- `setElevation(i As Int)`
- `getElevation As Int`
- `setPalette(v As Object)`
- `getPalette As Object`
- `setNoDataText(s As String)`
- `getNoDataText As String`
- `setLoading(b As Boolean)`
- `getLoading As Boolean`
- `setLoadingText(s As String)`
- `getLoadingText As String`
- `setSampleLabels(s As String)`
- `getSampleLabels As String`
- `setSampleValues(s As String)`
- `getSampleValues As String`
- `setHeaderPaddingHorizontal(i As Int)`
- `getHeaderPaddingHorizontal As Int`
- `setHeaderPaddingTop(i As Int)`
- `getHeaderPaddingTop As Int`
- `setHeaderPaddingBottom(i As Int)`
- `getHeaderPaddingBottom As Int`
- `setLegendEnabled(v As Object)`
- `getLegendEnabled As Object`
- `setLegendPosition(v As Object)`
- `getLegendPosition As Object`
- `setLegendTextColor(c As Object)`
- `getLegendTextColor As Object`
- `setLegendFontSize(i As Int)`
- `getLegendFontSize As Int`
- `setLegendForm(v As Object)`
- `getLegendForm As Object`
- `setLegendFormSize(d As Double)`
- `getLegendFormSize As Double`
- `setLegendDrawInside(b As Boolean)`
- `getLegendDrawInside As Boolean`
- `setLegendOrientation(v As Object)`
- `getLegendOrientation As Object`
- `setLegendDirection(v As Object)`
- `getLegendDirection As Object`
- `setLegendXEntrySpace(d As Double)`
- `getLegendXEntrySpace As Double`
- `setLegendYEntrySpace(d As Double)`
- `getLegendYEntrySpace As Double`
- `setLegendFormToTextSpace(d As Double)`
- `getLegendFormToTextSpace As Double`
- `setLegendStackSpace(d As Double)`
- `getLegendStackSpace As Double`
- `setXTitle(s As String)`
- `getXTitle As String`
- `setYTitle(s As String)`
- `getYTitle As String`
- `setXTitleColor(c As Object)`
- `getXTitleColor As Object`
- `setYTitleColor(c As Object)`
- `getYTitleColor As Object`
- `setXTitleSize(i As Int)`
- `getXTitleSize As Int`
- `setYTitleSize(i As Int)`
- `getYTitleSize As Int`
- `setYTitlePosition(v As Object)`
- `getYTitlePosition As Object`
- `setAxisPrefix(s As String)`
- `getAxisPrefix As String`
- `setAxisSuffix(s As String)`
- `getAxisSuffix As String`
- `setDecimals(i As Int)`
- `getDecimals As Int`
- `setThousandSeparator(b As Boolean)`
- `getThousandSeparator As Boolean`
- `setLabelCount(i As Int)`
- `getLabelCount As Int`
- `setAxisMinimum(d As Double)`
- `getAxisMinimum As Double`
- `setAxisMaximum(d As Double)`
- `getAxisMaximum As Double`
- `setAxisMinLabels(i As Int)`
- `getAxisMinLabels As Int`
- `setAxisMaxLabels(i As Int)`
- `getAxisMaxLabels As Int`
- `setAxisGranularity(d As Double)`
- `getAxisGranularity As Double`
- `setGranularityEnabled(b As Boolean)`
- `getGranularityEnabled As Boolean`
- `setForceLabels(b As Boolean)`
- `getForceLabels As Boolean`
- `setShowRightAxis(b As Boolean)`
- `getShowRightAxis As Boolean`
- `setXAxisPosition(v As Object)`
- `getXAxisPosition As Object`
- `setXLabelAngle(d As Double)`
- `getXLabelAngle As Double`
- `setYLabelAngle(d As Double)`
- `getYLabelAngle As Double`
- `setYLabelPosition(i As Int)`
- `getYLabelPosition As Int`
- `setInvertedY(b As Boolean)`
- `getInvertedY As Boolean`
- `setDrawGrid(b As Boolean)`
- `getDrawGrid As Boolean`
- `setDrawXGrid(b As Boolean)`
- `getDrawXGrid As Boolean`
- `setDrawYGrid(b As Boolean)`
- `getDrawYGrid As Boolean`
- `setDrawDashedGrid(b As Boolean)`
- `getDrawDashedGrid As Boolean`
- `setGridDashLength(d As Double)`
- `getGridDashLength As Double`
- `setGridDashSpace(d As Double)`
- `getGridDashSpace As Double`
- `setGridColor(c As Object)`
- `getGridColor As Object`
- `setGridLineWidth(d As Double)`
- `getGridLineWidth As Double`
- `setGridBackgroundColor(c As Object)`
- `getGridBackgroundColor As Object`
- `setDrawGridBackground(b As Boolean)`
- `getDrawGridBackground As Boolean`
- `setDrawGridLinesBehindData(b As Boolean)`
- `getDrawGridLinesBehindData As Boolean`
- `setDrawLimitLinesBehindData(b As Boolean)`
- `getDrawLimitLinesBehindData As Boolean`
- `setLimitLinePosition(i As Int)`
- `getLimitLinePosition As Int`
- `setDrawAxisLine(b As Boolean)`
- `getDrawAxisLine As Boolean`
- `setAxisLineColor(c As Object)`
- `getAxisLineColor As Object`
- `setAxisLineWidth(d As Double)`
- `getAxisLineWidth As Double`
- `setDrawAxisValues(b As Boolean)`
- `getDrawAxisValues As Boolean`
- `setDrawZeroLine(b As Boolean)`
- `getDrawZeroLine As Boolean`
- `setZeroLineColor(c As Object)`
- `getZeroLineColor As Object`
- `setZeroLineWidth(d As Double)`
- `getZeroLineWidth As Double`
- `setDrawBorders(b As Boolean)`
- `getDrawBorders As Boolean`
- `setBorderColor(c As Object)`
- `getBorderColor As Object`
- `setBorderWidth(d As Double)`
- `getBorderWidth As Double`
- `setBorderRadius(d As Double)`
- `getBorderRadius As Double`
- `setSpaceTop(d As Double)`
- `getSpaceTop As Double`
- `setSpaceBottom(d As Double)`
- `getSpaceBottom As Double`
- `setSpaceMin(d As Double)`
- `getSpaceMin As Double`
- `setSpaceMax(d As Double)`
- `getSpaceMax As Double`
- `setAvoidFirstLastClipping(b As Boolean)`
- `getAvoidFirstLastClipping As Boolean`
- `setExtraLeftOffset(d As Double)`
- `getExtraLeftOffset As Double`
- `setExtraTopOffset(d As Double)`
- `getExtraTopOffset As Double`
- `setExtraRightOffset(d As Double)`
- `getExtraRightOffset As Double`
- `setExtraBottomOffset(d As Double)`
- `getExtraBottomOffset As Double`
- `setMinOffset(d As Double)`
- `getMinOffset As Double`
- `setDrawValues(b As Boolean)`
- `getDrawValues As Boolean`
- `setValueTextColor(c As Object)`
- `getValueTextColor As Object`
- `setValueFontSize(d As Double)`
- `getValueFontSize As Double`
- `setValueAngle(d As Double)`
- `getValueAngle As Double`
- `setValueAlign(v As Object)`
- `getValueAlign As Object`
- `setClipValuesToContent(b As Boolean)`
- `getClipValuesToContent As Boolean`
- `setClipDataToContent(b As Boolean)`
- `getClipDataToContent As Boolean`
- `setLineWidth(d As Double)`
- `getLineWidth As Double`
- `setLineMode(v As Object)`
- `getLineMode As Object`
- `setCubicIntensity(d As Double)`
- `getCubicIntensity As Double`
- `setCircleRadius(d As Double)`
- `getCircleRadius As Double`
- `setCircleHoleRadius(d As Double)`
- `getCircleHoleRadius As Double`
- `setCircleHoleColor(c As Object)`
- `getCircleHoleColor As Object`
- `setDrawCirclesEnabled(b As Boolean)`
- `getDrawCirclesEnabled As Boolean`
- `setDrawFilledEnabled(b As Boolean)`
- `getDrawFilledEnabled As Boolean`
- `setFillColor(c As Object)`
- `getFillColor As Object`
- `setFillAlpha(i As Int)`
- `getFillAlpha As Int`
- `setFillGradient(b As Boolean)`
- `getFillGradient As Boolean`
- `setFillBaseline(d As Double)`
- `getFillBaseline As Double`
- `setFillBaselineEnabled(b As Boolean)`
- `getFillBaselineEnabled As Boolean`
- `setStacked(b As Boolean)`
- `getStacked As Boolean`
- `setStackLabels(v As Object)`
- `getStackLabels As Object`
- `setBarWidth(d As Double)`
- `getBarWidth As Double`
- `setBarCornerRadius(d As Double)`
- `getBarCornerRadius As Double`
- `setBarCornerStyle(v As Object)`
- `getBarCornerStyle As Object`
- `setBarGradient(b As Boolean)`
- `getBarGradient As Boolean`
- `setBarBorderWidth(d As Double)`
- `getBarBorderWidth As Double`
- `setBarBorderColor(c As Object)`
- `getBarBorderColor As Object`
- `setPillShape(b As Boolean)`
- `getPillShape As Boolean`
- `setFitBars(b As Boolean)`
- `getFitBars As Boolean`
- `setDrawValueAboveBar(b As Boolean)`
- `getDrawValueAboveBar As Boolean`
- `setDrawWholeStack(b As Boolean)`
- `getDrawWholeStack As Boolean`
- `setDrawBarShadow(b As Boolean)`
- `getDrawBarShadow As Boolean`
- `setBarShadowColor(c As Object)`
- `getBarShadowColor As Object`
- `setStackGap(d As Double)`
- `getStackGap As Double`
- `setStackSectionsRounded(b As Boolean)`
- `getStackSectionsRounded As Boolean`
- `setGroupSpace(d As Double)`
- `getGroupSpace As Double`
- `setBarSpace(d As Double)`
- `getBarSpace As Double`
- `setDrawOrder(s As String)`
- `getDrawOrder As String`
- `setIsDonut(b As Boolean)`
- `getIsDonut As Boolean`
- `setDrawHoleEnabled(b As Boolean)`
- `getDrawHoleEnabled As Boolean`
- `setHoleRadius(d As Double)`
- `getHoleRadius As Double`
- `setHoleColor(c As Object)`
- `getHoleColor As Object`
- `setTransparentCircleRadius(d As Double)`
- `getTransparentCircleRadius As Double`
- `setTransparentCircleAlpha(i As Int)`
- `getTransparentCircleAlpha As Int`
- `setTransparentCircleColor(c As Object)`
- `getTransparentCircleColor As Object`
- `setTransparentCircleClippedToSlices(b As Boolean)`
- `getTransparentCircleClippedToSlices As Boolean`
- `setSliceSpace(d As Double)`
- `getSliceSpace As Double`
- `setAutomaticallyDisableSliceSpacing(b As Boolean)`
- `getAutomaticallyDisableSliceSpacing As Boolean`
- `setSliceCornerRadius(d As Double)`
- `getSliceCornerRadius As Double`
- `setPadAngle(d As Double)`
- `getPadAngle As Double`
- `setSliceGradient(b As Boolean)`
- `getSliceGradient As Boolean`
- `setDrawRoundedSlices(b As Boolean)`
- `getDrawRoundedSlices As Boolean`
- `setRoundedSlicesReversed(b As Boolean)`
- `getRoundedSlicesReversed As Boolean`
- `setDrawSlicesUnderHole(b As Boolean)`
- `getDrawSlicesUnderHole As Boolean`
- `setDrawEntryLabels(b As Boolean)`
- `getDrawEntryLabels As Boolean`
- `setEntryLabelColor(c As Object)`
- `getEntryLabelColor As Object`
- `setCenterText(s As String)`
- `getCenterText As String`
- `setCenterSubtext(s As String)`
- `getCenterSubtext As String`
- `setDrawCenterText(b As Boolean)`
- `getDrawCenterText As Boolean`
- `setCenterOffsetY(i As Int)`
- `getCenterOffsetY As Int`
- `setUsePercentValues(b As Boolean)`
- `getUsePercentValues As Boolean`
- `setMaxAngle(d As Double)`
- `getMaxAngle As Double`
- `setMinAngleForSlices(d As Double)`
- `getMinAngleForSlices As Double`
- `setRotationAngle(d As Double)`
- `getRotationAngle As Double`
- `setRotationEnabled(b As Boolean)`
- `getRotationEnabled As Boolean`
- `setKeepPositionOnRotation(b As Boolean)`
- `getKeepPositionOnRotation As Boolean`
- `setPieMaxVisibleCount(i As Int)`
- `getPieMaxVisibleCount As Int`
- `setSelectionShift(d As Double)`
- `getSelectionShift As Double`
- `setPieHighlightColor(c As Object)`
- `getPieHighlightColor As Object`
- `setXValuePosition(i As Int)`
- `getXValuePosition As Int`
- `setYValuePosition(i As Int)`
- `getYValuePosition As Int`
- `setValueLineColor(c As Object)`
- `getValueLineColor As Object`
- `setValueLineWidth(d As Double)`
- `getValueLineWidth As Double`
- `setValueLinePart1Length(d As Double)`
- `getValueLinePart1Length As Double`
- `setValueLinePart2Length(d As Double)`
- `getValueLinePart2Length As Double`
- `setValueLinePart1OffsetPercentage(d As Double)`
- `getValueLinePart1OffsetPercentage As Double`
- `setUseValueColorForLine(b As Boolean)`
- `getUseValueColorForLine As Boolean`
- `setValueLineVariableLength(b As Boolean)`
- `getValueLineVariableLength As Boolean`
- `setIgnoreZero(b As Boolean)`
- `getIgnoreZero As Boolean`
- `setRingWidth(i As Int)`
- `getRingWidth As Int`
- `setRingGap(i As Int)`
- `getRingGap As Int`
- `setRadialDashed(b As Boolean)`
- `getRadialDashed As Boolean`
- `setRingDashLength(i As Int)`
- `getRingDashLength As Int`
- `setRingDashSpace(i As Int)`
- `getRingDashSpace As Int`
- `setRingGradient(b As Boolean)`
- `getRingGradient As Boolean`
- `setRingLineCap(i As Int)`
- `getRingLineCap As Int`
- `setRingEndLabels(b As Boolean)`
- `getRingEndLabels As Boolean`
- `setRingCenterImage(s As String)`
- `getRingCenterImage As String`
- `setRingCenterImageSize(i As Int)`
- `getRingCenterImageSize As Int`
- `setScatterShape(v As Object)`
- `getScatterShape As Object`
- `setScatterShapeSize(d As Double)`
- `getScatterShapeSize As Double`
- `setScatterHoleRadius(d As Double)`
- `getScatterHoleRadius As Double`
- `setScatterHoleColor(c As Object)`
- `getScatterHoleColor As Object`
- `setNormalizeBubbleSize(b As Boolean)`
- `getNormalizeBubbleSize As Boolean`
- `setDrawWebEnabled(b As Boolean)`
- `getDrawWebEnabled As Boolean`
- `setWebColor(c As Object)`
- `getWebColor As Object`
- `setWebLineWidth(d As Double)`
- `getWebLineWidth As Double`
- `setWebColorInner(c As Object)`
- `getWebColorInner As Object`
- `setWebLineWidthInner(d As Double)`
- `getWebLineWidthInner As Double`
- `setWebAlpha(i As Int)`
- `getWebAlpha As Int`
- `setSkipWebLineCount(i As Int)`
- `getSkipWebLineCount As Int`
- `setRadarCornerRadius(d As Double)`
- `getRadarCornerRadius As Double`
- `setRadarHaloFillColor(c As Object)`
- `getRadarHaloFillColor As Object`
- `setRadarHaloStrokeColor(c As Object)`
- `getRadarHaloStrokeColor As Object`
- `setRadarHaloAlpha(i As Int)`
- `getRadarHaloAlpha As Int`
- `setRadarHaloInnerRadius(d As Double)`
- `getRadarHaloInnerRadius As Double`
- `setRadarHaloOuterRadius(d As Double)`
- `getRadarHaloOuterRadius As Double`
- `setRadarHaloStrokeWidth(d As Double)`
- `getRadarHaloStrokeWidth As Double`
- `setCandleIncreasingColor(c As Object)`
- `getCandleIncreasingColor As Object`
- `setCandleDecreasingColor(c As Object)`
- `getCandleDecreasingColor As Object`
- `setCandleIncreasingFill(b As Boolean)`
- `getCandleIncreasingFill As Boolean`
- `setCandleShadowWidth(d As Double)`
- `getCandleShadowWidth As Double`
- `setCandleBarSpace(d As Double)`
- `getCandleBarSpace As Double`
- `setCandleShadowColor(c As Object)`
- `getCandleShadowColor As Object`
- `setCandleShadowColorSameAsCandle(b As Boolean)`
- `getCandleShadowColorSameAsCandle As Boolean`
- `setCandleNeutralColor(c As Object)`
- `getCandleNeutralColor As Object`
- `setShowCandleBar(b As Boolean)`
- `getShowCandleBar As Boolean`
- `setHighlightIndex(i As Int)`
- `getHighlightIndex As Int`
- `setHighlightDataSetIndex(i As Int)`
- `getHighlightDataSetIndex As Int`
- `setHighlightFullBar(b As Boolean)`
- `getHighlightFullBar As Boolean`
- `setHighlightAlpha(i As Int)`
- `getHighlightAlpha As Int`
- `setHighlightColor(c As Object)`
- `getHighlightColor As Object`
- `setHighlightLineWidth(d As Double)`
- `getHighlightLineWidth As Double`
- `setDrawHighlightCircle(b As Boolean)`
- `getDrawHighlightCircle As Boolean`
- `setHighlightCircleRadius(d As Double)`
- `getHighlightCircleRadius As Double`
- `setDrawHorizontalHighlightIndicator(b As Boolean)`
- `getDrawHorizontalHighlightIndicator As Boolean`
- `setDrawVerticalHighlightIndicator(b As Boolean)`
- `getDrawVerticalHighlightIndicator As Boolean`
- `setHorizontalHighlightSpan(i As Int)`
- `getHorizontalHighlightSpan As Int`
- `setVerticalHighlightSpan(i As Int)`
- `getVerticalHighlightSpan As Int`
- `setPillMarkerEnabled(b As Boolean)`
- `getPillMarkerEnabled As Boolean`
- `setDashedHighlightLine(b As Boolean)`
- `getDashedHighlightLine As Boolean`
- `setDrawMarkers(b As Boolean)`
- `getDrawMarkers As Boolean`
- `setMaxHighlightDistance(d As Double)`
- `getMaxHighlightDistance As Double`
- `setTouchEnabled(b As Boolean)`
- `getTouchEnabled As Boolean`
- `setAllowZoom(b As Boolean)`
- `getAllowZoom As Boolean`
- `setPinchZoom(b As Boolean)`
- `getPinchZoom As Boolean`
- `setDoubleTapZoom(b As Boolean)`
- `getDoubleTapZoom As Boolean`
- `setDragEnabled(b As Boolean)`
- `getDragEnabled As Boolean`
- `setDragXEnabled(b As Boolean)`
- `getDragXEnabled As Boolean`
- `setDragYEnabled(b As Boolean)`
- `getDragYEnabled As Boolean`
- `setScaleXEnabled(b As Boolean)`
- `getScaleXEnabled As Boolean`
- `setScaleYEnabled(b As Boolean)`
- `getScaleYEnabled As Boolean`
- `setScaleMinimaX(d As Double)`
- `getScaleMinimaX As Double`
- `setScaleMinimaY(d As Double)`
- `getScaleMinimaY As Double`
- `setScrollEnabled(b As Boolean)`
- `getScrollEnabled As Boolean`
- `setHighlightPerDrag(b As Boolean)`
- `getHighlightPerDrag As Boolean`
- `setDragDecelerationEnabled(b As Boolean)`
- `getDragDecelerationEnabled As Boolean`
- `setDragDecelerationFriction(d As Double)`
- `getDragDecelerationFriction As Double`
- `setDragOffsetX(d As Double)`
- `getDragOffsetX As Double`
- `setDragOffsetY(d As Double)`
- `getDragOffsetY As Double`
- `setAutoScaleMinMax(b As Boolean)`
- `getAutoScaleMinMax As Boolean`
- `setDecimationEnabled(b As Boolean)`
- `getDecimationEnabled As Boolean`
- `setHardwareAcceleration(b As Boolean)`
- `getHardwareAcceleration As Boolean`
- `setVisibleYRangeMin(d As Double)`
- `getVisibleYRangeMin As Double`
- `setVisibleYRangeMax(d As Double)`
- `getVisibleYRangeMax As Double`
- `setAnimate(b As Boolean)`
- `getAnimate As Boolean`
- `setAnimateXYEnabled(b As Boolean)`
- `getAnimateXYEnabled As Boolean`
- `setAnimationDuration(i As Int)`
- `getAnimationDuration As Int`
- `setAnimationEasing(i As Int)`
- `getAnimationEasing As Int`
- `Refresh`
- `BeginUpdate`
- `EndUpdate`
- `ResetProperties`
- `ResetToDefaults`
- `ApplyProps(PropsMap As Map)`
- `ApplyCardStyle(ElevationPx As Int, RadiusPx As Int, BgColor As Object)`
- `ApplyNightfallTheme`
- `ApplyNightfallDarkTheme`
- `ApplyMaterialTheme`
- `ApplyPastelTheme`
- `ApplyCyberpunkTheme`
- `ApplyLibertyTheme`
- `ClearData`
- `ClearValues`
- `AddLabel(Label As String)`
- `AddLabels(Labels As List)`
- `AddLabelsMV(Labels As String)`
- `GetLabels As List`
- `AddDataSet(Name As String, Color As Object) As Int`
- `AddBarDataSet(Name As String, Color As Object) As Int`
- `AddLineDataSet(Name As String, Color As Object) As Int`
- `AddScatterDataSet(Name As String, Color As Object) As Int`
- `AddCandleDataSet(Name As String, Color As Object) As Int`
- `AddBubbleDataSet(Name As String, Color As Object) As Int`
- `AddEntry(X As Object, Y As Double, SeriesIndex As Int)`
- `AddDataSetEntry(DataSetIndex As Int, X As Object, Y As Double)`
- `AddValues(DataSetIndex As Int, Values As List)`
- `AddMapEntries(DataSetIndex As Int, Entries As Map)`
- `AddBubble(DataSetIndex As Int, X As Object, Y As Double, Size As Double)`
- `AddDataSetBubble(DataSetIndex As Int, X As Object, Y As Double, Size As Double)`
- `AddCandle(DataSetIndex As Int, High As Double, Low As Double, Open As Double, Close As Double)`
- `AddDataSetCandle(DataSetIndex As Int, High As Double, Low As Double, Open As Double, Close As Double)`
- `AddDataSetStack(DataSetIndex As Int, StackValues As List)`
- `AddRealtimeEntry(X As Object, Y As Double, SeriesIndex As Int, MaxVisiblePoints As Int)`
- `AddRealtimeValue(Value As Double, SeriesIndex As Int, MaxVisiblePoints As Int)`
- `UpdateEntry(DataSetIndex As Int, EntryIndex As Int, X As Object, Y As Double)`
- `RemoveEntry(DataSetIndex As Int, EntryIndex As Int)`
- `RemoveDataSet(DataSetIndex As Int)`
- `RemoveSeries(DataSetIndex As Int)`
- `GetSeriesData(DataSetIndex As Int) As List`
- `GetSeriesName(DataSetIndex As Int) As String`
- `GetSeriesCount As Int`
- `GetDataSetCount As Int`
- `GetEntryCount(DataSetIndex As Int) As Int`
- `GetEntry(DataSetIndex As Int, EntryIndex As Int) As Object`
- `SetDataSetType(DataSetIndex As Int, SeriesType As Object)`
- `GetDataSetType(DataSetIndex As Int) As String`
- `SetDataSetColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetColors(DataSetIndex As Int, Colors As List)`
- `SetDataSetName(DataSetIndex As Int, Name As String)`
- `GetDataSetName(DataSetIndex As Int) As String`
- `SetDataSetVisible(DataSetIndex As Int, Visible As Boolean)`
- `GetDataSetVisible(DataSetIndex As Int) As Boolean`
- `ToggleDataSetVisible(DataSetIndex As Int)`
- `SetDataSetAxis(DataSetIndex As Int, Axis As String)`
- `SetDataSetYAxis(DataSetIndex As Int, Axis As String)`
- `GetDataSetYAxis(DataSetIndex As Int) As String`
- `SetDataSetLineWidth(DataSetIndex As Int, Width As Double)`
- `SetDataSetPointRadius(DataSetIndex As Int, Radius As Double)`
- `SetDataSetShowPoints(DataSetIndex As Int, Show As Boolean)`
- `SetDataSetShowValues(DataSetIndex As Int, Show As Boolean)`
- `GetDataSetShowValues(DataSetIndex As Int) As Boolean`
- `SetDataSetFillVisible(DataSetIndex As Int, Visible As Boolean)`
- `SetDataSetFillColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetFillAlpha(DataSetIndex As Int, Alpha As Int)`
- `SetDataSetFillGradient(DataSetIndex As Int, Gradient As Boolean)`
- `SetDataSetFillBaseline(DataSetIndex As Int, Baseline As Object)`
- `GetDataSetFillBaseline(DataSetIndex As Int) As Object`
- `SetDataSetValueLabelColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetValueLabelSize(DataSetIndex As Int, Size As Double)`
- `SetDataSetCandleColors(DataSetIndex As Int, IncreasingColor As Object, DecreasingColor As Object)`
- `SetDataSetLineMode(DataSetIndex As Int, Mode As Object)`
- `GetDataSetLineMode(DataSetIndex As Int) As Object`
- `SetDataSetCubicIntensity(DataSetIndex As Int, Intensity As Double)`
- `GetDataSetCubicIntensity(DataSetIndex As Int) As Double`
- `SetDataSetLineStyle(DataSetIndex As Int, Style As String)`
- `GetDataSetLineStyle(DataSetIndex As Int) As String`
- `SetDataSetDashPattern(DataSetIndex As Int, DashLength As Double, GapLength As Double)`
- `GetDataSetDashPattern(DataSetIndex As Int) As Map`
- `SetDataSetShape(DataSetIndex As Int, Shape As Object)`
- `SetDataSetMarkerShape(DataSetIndex As Int, Shape As Object)`
- `GetDataSetMarkerShape(DataSetIndex As Int) As Object`
- `SetDataSetMarkerFilled(DataSetIndex As Int, Filled As Boolean)`
- `GetDataSetMarkerFilled(DataSetIndex As Int) As Boolean`
- `SetDataSetDashed(DataSetIndex As Int, Dashed As Boolean)`
- `SetDataSetStack(DataSetIndex As Int, Values As List)`
- `SetDataSetHighlightEnabled(DataSetIndex As Int, Enabled As Boolean)`
- `GetDataSetHighlightEnabled(DataSetIndex As Int) As Boolean`
- `SetDataSetHighlightColor(DataSetIndex As Int, Color As Object)`
- `SetEntryColor(DataSetIndex As Int, EntryIndex As Int, Color As Object)`
- `AddLimitLine(Label As String, Value As Double, Color As Object, LineWidth As Object, Dashed As Boolean)`
- `AddLimitLinePosition(Label As String, Value As Double, Color As Object, LineWidth As Object, Dashed As Boolean, Position As Int)`
- `ClearLimitLines`
- `RemoveLimitLine(Label As String)`
- `AddLimitArea(MinVal As Double, MaxVal As Double, Color As Object)`
- `ClearLimitAreas`
- `SetCustomLegend(Labels As List, Colors As List)`
- `ClearCustomLegend`
- `SetChartTitle(Text As String)`
- `SetXAxisTitle(Text As String)`
- `SetYAxisTitle(Text As String)`
- `SetTitleAlignment(Align As Int)`
- `SetChartTitleAlignment(Align As Object)`
- `SetLegendVisible(Visible As Boolean)`
- `SetGridVisible(Visible As Boolean)`
- `SetXAxisLabelRotation(Deg As Double)`
- `SetZoomEnabled(Enabled As Boolean)`
- `SetPanEnabled(Enabled As Boolean)`
- `SetDonutMode(IsDonutMode As Boolean, HolePercent As Double)`
- `SetRingDash(Dash As Int, Space As Int)`
- `SetRingGradientEnabled(Enabled As Boolean)`
- `SetCenterTextEx(MainText As String, SubText As String)`
- `SetCenterImage(Url As String, Size As Int)`
- `SetShowPercentages(Enabled As Boolean)`
- `SetShowValues(Enabled As Boolean)`
- `SetYRange(MinVal As Double, MaxVal As Double)`
- `SetXRange(MinVal As Double, MaxVal As Double)`
- `ResetAxisRanges`
- `SetExtraOffsets(LeftPx As Double, TopPx As Double, RightPx As Double, BottomPx As Double)`
- `SetHeaderPadding(HorizontalPx As Int, TopPx As Int, BottomPx As Int)`
- `SetBadge(Text As String, TextColor As Object, BgColor As Object)`
- `SetCandleColors(UpColor As Object, DownColor As Object)`
- `SetRadialRingWidth(Width As Int)`
- `SetRadialRingSpacing(Spacing As Int)`
- `SetRadialInnerRadius(Radius As Double)`
- `SetRadialMaxValue(MaxVal As Double)`
- `SetBarMode(Mode As String)`
- `SetValueLabelRotation(Angle As Double)`
- `SetChartValueTextColor(Color As Object)`
- `SetChartValueFontSize(Size As Double)`
- `SetAxisTitleSize(Size As Int)`
- `SetAxisLabelSize(Size As Double)`
- `AnimateX(DurationMs As Int)`
- `AnimateY(DurationMs As Int)`
- `AnimateXY(DurationXMs As Int, DurationYMs As Int)`
- `AnimateXWithEasing(DurationMs As Int, Easing As Int)`
- `AnimateYWithEasing(DurationMs As Int, Easing As Int)`
- `AnimateXYWithEasing(DurationXMs As Int, DurationYMs As Int, Easing As Int)`
- `AnimateXYWithEasings(DurationXMs As Int, DurationYMs As Int, EasingX As Int, EasingY As Int)`
- `AnimateDataChange(DurationMs As Int)`
- `AnimateValue(DataSetIndex As Int, EntryIndex As Int, ToY As Double, DurationMs As Int)`
- `StopAnimations`
- `ZoomIn`
- `ZoomOut`
- `ResetZoom`
- `FitScreen`
- `Zoom(ScaleX As Double, ScaleY As Double, XValue As Double, YValue As Double)`
- `ZoomToCenter(ScaleX As Double, ScaleY As Double)`
- `ZoomAnimated(ScaleX As Double, ScaleY As Double, XValue As Double, YValue As Double, DurationMs As Int)`
- `MoveViewToX(XValue As Double)`
- `MoveViewTo(XValue As Double, YValue As Double)`
- `MoveViewToAnimated(XValue As Double, YValue As Double, Axis As Int, DurationMs As Int)`
- `CenterViewTo(XValue As Double, YValue As Double, Axis As Int)`
- `CenterViewToY(YValue As Double, Axis As Int)`
- `CenterViewToAnimated(XValue As Double, YValue As Double, Axis As Int, DurationMs As Int)`
- `SetVisibleXRange(MinVal As Double, MaxVal As Double)`
- `SetVisibleXRangeMaximum(MaxVal As Double)`
- `SetVisibleXRangeMinimum(MinVal As Double)`
- `SetVisibleYRange(MinVal As Double, MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMaximum(MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMinimum(MinVal As Double, Axis As Int)`
- `SetScaleMinima(ScaleX As Double, ScaleY As Double)`
- `SetViewPortOffsets(LeftPx As Double, TopPx As Double, RightPx As Double, BottomPx As Double)`
- `ResetViewPortOffsets`
- `DisableScroll`
- `EnableScroll`
- `Spin(DurationMs As Int, FromAngle As Double, ToAngle As Double, Easing As Int)`
- `SpinDefault(DurationMs As Int, FromAngle As Double, ToAngle As Double)`
- `ClearHighlight`
- `SelectEntry(DataSetIndex As Int, EntryIndex As Int)`
- `ClearSelection`
- `ClearSelectedPoint`
- `GetSelectedEntry As Map`
- `SetSelectionHitRadius(Radius As Double)`
- `GetSelectedStackIndex As Int`
- `GetSelectedAxis As Int`
- `GetLowestVisibleX As Double`
- `GetHighestVisibleX As Double`
- `GetVisibleXRange As Double`
- `GetZoomX As Double`
- `GetZoomY As Double`
- `IsFullyZoomedOut As Boolean`
- `IsHighlightActive As Boolean`
- `GetValuesByTouchPoint(X As Double, Y As Double, Axis As Int) As Map`
- `GetPixelForValues(X As Double, Y As Double, Axis As Int) As Map`
- `GetEntryByTouchPoint(X As Double, Y As Double) As Map`
- `GetDataSetByTouchPoint(X As Double, Y As Double) As Int`
- `GetEntryPosition(SeriesIndex As Int, EntryIndex As Int, Axis As Int) As Map`
- `GetBarBounds(SeriesIndex As Int, EntryIndex As Int) As Map`
- `GetIndexForAngle(Angle As Double) As Int`
- `GetAngleForPoint(X As Double, Y As Double) As Double`
- `DistanceToCenter(X As Double, Y As Double) As Double`
- `GetSliceAngle As Double`
- `GetRadarFactor As Double`
- `GetRadarYRange As Double`
- `GetOffsetForDrawingAtPoint(PosX As Double, PosY As Double) As Map`
- `GetFormattedValue(Value As Double, Axis As Int) As String`
- `GetVersion As String`
- `GetNativeChart As BANanoObject`
- `IsAnimating As Boolean`
- `ToDataURL(MimeType As String, Quality As Double) As String`
- `GetBitmap As String`
- `GetBitmapWH(WidthPx As Int, HeightPx As Int) As String`
- `ExportToPng As String`
- `SaveToDownloads(FileName As String) As String`
- `SaveToDownloadsEx(FileName As String, Format As String, Quality As Int) As String`
- `SaveToGallery(TitleText As String, Description As String) As Boolean`
- `SaveToGalleryEx(TitleText As String, Description As String, Format As String, Quality As Int) As Boolean`
- `SaveToPath(TitleText As String, PathOnStorage As String) As Boolean`
- `ViewImage(FilePath As String) As Boolean`

## SDUI5WhatsApp

### Events

- `Back(e As BANanoEvent)`
- `ChatClick(chatID As String)`
- `Attachments_ItemClick(item As String)`
- `EmojiSelect(emoji As Map)`
- `EmojiClickOutside(e As BANanoEvent)`
- `CancelReply(e As BANanoEvent)`
- `Reply(MessageID as string)`
- `Search(e As BANanoEvent)`
- `ClearSearch(e As BANanoEvent)`
- `Send(e As BANanoEvent)`
- `FileChange(e As BANanoEvent)`
- `RefreshChats(e As BANanoEvent)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `ButtonSize` | `String` |
| `SideVisible` | `Boolean` |
| `SideHeaderVisible` | `Boolean` |
| `SideBackVisible` | `Boolean` |
| `SideAvatarVisible` | `Boolean` |
| `SideAvatar` | `String` |
| `SideSearchVisible` | `Boolean` |
| `RightHeaderVisible` | `Boolean` |
| `RightAvatarVisible` | `Boolean` |
| `RightAvatar` | `String` |
| `RightName` | `String` |
| `RightStatus` | `String` |
| `AllowAttachments` | `Boolean` |
| `Camera` | `Boolean` |
| `Emojis` | `Boolean` |
| `Voice` | `Boolean` |
| `FontSize` | `String` |
| `ImageShape` | `String` |
| `ImageSize` | `String` |
| `IncomingTextColor` | `String` |
| `IncomingBackgroundColor` | `String` |
| `OutgoingTextColor` | `String` |
| `OutgoingBackgroundColor` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `OnEvent(event As String, methodName As String)`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `TriggerAttach`
- `setOnlineVisible(b As Boolean)`
- `getOnlineVisible As Boolean`
- `setOnlineColor(sColor As String)`
- `getOnlineColor As String`
- `SetOnline`
- `SetOffline`
- `SetTextPlaceholder(s As String)`
- `EnableEmoji(b As Boolean)`
- `EnableAttach(b As Boolean)`
- `EnableSend(b As Boolean)`
- `EnableVoice(b As Boolean)`
- `GetFile As Map`
- `GetFileDataURL As String`
- `GetSearchValue As String`
- `SetSearchPlaceholder(s As String)`
- `SetSearchValue(s As String)`
- `setSideBackVisible(b As Boolean)`
- `getSideBackVisible As Boolean`
- `MessageFocus`
- `setAllowAttachments(b As Boolean)`
- `setCamera(b As Boolean)`
- `setEmojis(b As Boolean)`
- `setVoice(b As Boolean)`
- `getAllowAttachments As Boolean`
- `getCamera As Boolean`
- `getEmojis As Boolean`
- `getVoice As Boolean`
- `PrepareEmojis`
- `setButtonSize(s As String)`
- `ShowSend`
- `HideSend`
- `ShowCancelReply`
- `HideCancelReply`
- `getButtonSize As String`
- `AppendEmoji(emoji As Map)`
- `setMessage(s As String)`
- `getMessage As String`
- `setRightAvatar(s As String)`
- `setRightAvatarVisible(b As Boolean)`
- `setRightHeaderVisible(b As Boolean)`
- `setRightName(s As String)`
- `setRightStatus(s As String)`
- `setSideAvatar(s As String)`
- `setSideAvatarVisible(b As Boolean)`
- `setSideHeaderVisible(b As Boolean)`
- `setSideSearchVisible(b As Boolean)`
- `setSideVisible(b As Boolean)`
- `getRightAvatar As String`
- `getRightAvatarVisible As Boolean`
- `getRightHeaderVisible As Boolean`
- `getRightName As String`
- `getRightStatus As String`
- `getSideAvatar As String`
- `getSideAvatarVisible As Boolean`
- `getSideHeaderVisible As Boolean`
- `getSideSearchVisible As Boolean`
- `getSideVisible As Boolean`
- `ClearChats`
- `ClearConversations`
- `IsMessageBlank As Boolean`
- `AddChatList(lst As List)`
- `AddChat(chatID As String, chatAvatar As String, chatName As String, chatDelivery As String, cMessage As String, chatUnread As String, chatUser As String)`
- `AddEditChat(chatID As String, chatAvatar As String, chatName As String, chatDelivery As String, cMessage As String, chatUnread As String, chatUser As String, bMoveUp As Boolean)`
- `SetUnread(chatID As String, chatUnread As String)`
- `SetLastMessage(chatID As String, chatMessage As String, chatDelivery As String)`
- `RemoveChat(chatID As String)`
- `MoveDown(chatID As String)`
- `MoveUp(chatID As String)`
- `AddMessage(cID As String, cIncoming As Boolean, cType As String, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cFileName As String, cFileURL As String, cFileMimeType As String, cFilePreview As String, cFileSize As String, cQuotedMessage As String, cQuotedID As String, cFooter As String, cReAction As String)`
- `AddTextMessage(cID As String, cIncoming As Boolean, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cQuotedMessage As String, cQuotedID As String, cFooter As String, cReaction As String)`
- `AddVideoMessage(cID As String, cIncoming As Boolean, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cFileName As String, cFileURL As String, cFileMimeType As String, cFilePreview As String, cFileSize As String, cQuotedMessage As String, cQuotedID As String, cFooter As String, cReaction As String)`
- `AddPDFMessage(cID As String, cIncoming As Boolean, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cFileName As String, cFileURL As String, cFileMimeType As String, cFilePreview As String, cFileSize As String, cQuotedMessage As String, cQuotedID As String, cFooter As String, cReaction As String)`
- `AddImageMessage(cID As String, cIncoming As Boolean, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cFileName As String, cFileURL As String, cFileSize As String, cQuotedMessage As String, cQuotedID As String, cFooter As String, cReaction As String)`
- `RefreshConversations`
- `AddEditTextMessage(cID As String, cIncoming As Boolean, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cReplyMessage As String, cReplyID As String, cReAction As String)`
- `AddEditConversation(cID As String, cIncoming As Boolean, cType As String, cSenderImage As String, cSenderName As String, cSenderTime As String, cMessage As String, cFileName As String, cFileURL As String, cFileMimeType As String, cFilePreview As String, cFileSize As String, cReplyMessage As String, cReplyID As String, cFooter As String, cReAction As String)`
- `getLastMsgID As String`
- `setLastMsgID(s As String)`
- `RefreshChats`
- `setLastUser(s As String)`
- `getLastUser As String`
- `setActiveImage(s As String)`
- `getActiveImage As String`
- `ClearRightHeader`
- `SetRightHelpAvatar(s As String)`
- `SetRightHelpAvatarVisible(b As Boolean)`
- `setActiveChatID(s As String)`
- `getActiveChatID As String`
- `setActiveChatName(s As String)`
- `getActiveChatName As String`
- `setFontSize(s As String)`
- `setImageShape(s As String)`
- `setImageSize(s As String)`
- `setIncomingBackgroundColor(s As String)`
- `setIncomingTextColor(s As String)`
- `setOutgoingBackgroundColor(s As String)`
- `setOutgoingTextColor(s As String)`
- `getFontSize As String`
- `getImageShape As String`
- `getImageSize As String`
- `getIncomingBackgroundColor As String`
- `getIncomingTextColor As String`
- `getOutgoingBackgroundColor As String`
- `getOutgoingTextColor As String`
- `ScrollToLastMessage`
- `ScrollMessageIntoView(cID As String)`
- `MessageSent`
- `FileChooserAudio`
- `PrepareForEmoji`
- `PrepareForURL`
- `FileChooserPDF`
- `FileChooserImage`
- `FileChooserVideo`

## SDUI5Window

### Events

_None declared._

### Designer Properties

| Property | Type |
|---|---|
| `ParentID` | `String` |
| `BackgroundColor` | `String` |
| `Height` | `String` |
| `Width` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `setBackgroundColor(s As String)`
- `setHeight(s As String)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getHeight As String`
- `getWidth As String`

## SDUI5Wizard

### Events

- `Change(Value as String)`

### Designer Properties

| Property | Type |
|---|---|
| `ReadMe` | `String` |
| `ParentID` | `String` |
| `Title` | `String` |
| `TitleVisible` | `Boolean` |
| `Width` | `String` |
| `Height` | `String` |
| `RawSteps` | `String` |
| `ActiveStep` | `String` |
| `StepsColor` | `String` |
| `StepsTextSize` | `String` |
| `BackgroundColor` | `String` |
| `PreviousText` | `String` |
| `PreviousColor` | `String` |
| `PreviousTextColor` | `String` |
| `NextColor` | `String` |
| `NextText` | `String` |
| `NextTextColor` | `String` |
| `ButtonsShadow` | `String` |
| `ButtonsWidth` | `String` |
| `ButtonsRounded` | `String` |
| `Shadow` | `String` |
| `Visible` | `Boolean` |
| `Enabled` | `Boolean` |
| `PositionStyle` | `String` |
| `Position` | `String` |
| `MarginAXYTBLR` | `String` |
| `PaddingAXYTBLR` | `String` |
| `RawClasses` | `String` |
| `RawStyles` | `String` |
| `RawAttributes` | `String` |

### Public Methods & Properties

- `Initialize(Callback As Object, Name As String, EventName As String)`
- `getID As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere As String`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `getAttributes As String`
- `getStyles As String`
- `getClasses As String`
- `getPaddingAXYTBLR As String`
- `getMarginAXYTBLR As String`
- `DesignerCreateView(Target As BANanoElement, Props As Map)`
- `ContentHere As String`
- `ContentAt(stepNumber As String) As String`
- `Clear`
- `setActiveStep(s As String)`
- `getActiveStep As String`
- `setBackgroundColor(s As String)`
- `setButtonsRounded(s As String)`
- `getButtonsRounded As String`
- `setButtonsShadow(s As String)`
- `setButtonsWidth(s As String)`
- `setHeight(s As String)`
- `setNextColor(s As String)`
- `setNextText(s As String)`
- `setNextTextColor(s As String)`
- `setPreviousColor(s As String)`
- `setPreviousText(s As String)`
- `setPreviousTextColor(s As String)`
- `getSteps As String`
- `setSteps(s As String)`
- `AddStep(stepName As String)`
- `setShadow(s As String)`
- `setStepsColor(s As String)`
- `setStepsTextSize(s As String)`
- `setTitle(s As String)`
- `setTitleVisible(b As Boolean)`
- `setWidth(s As String)`
- `getBackgroundColor As String`
- `getButtonsShadow As String`
- `getButtonsWidth As String`
- `getHeight As String`
- `getNextColor As String`
- `getNextText As String`
- `getNextTextColor As String`
- `getPreviousColor As String`
- `getPreviousText As String`
- `getPreviousTextColor As String`
- `getShadow As String`
- `getStepsColor As String`
- `getStepsTextSize As String`
- `getTitle As String`
- `getTitleVisible As Boolean`
- `getWidth As String`

## SDUIDocxTemplator

### Events

- `Finished`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(mcb As Object, event As String, tmpFile As String, fileName As String)`
- `DocumentComponent(m As Map, compType As String, compName As String)`
- `Clear`
- `SetField(key As String, value As Object)`
- `BuildWait`

## SDUIExcel

### Events

- `ExcelDownload(e As BANanoEvent)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `InStr(sText As String, sFind As String) As Int`
- `AlphaNumeric(value As String) As String`
- `GetListFromMapKeys(m As Map, keys As List) As List`
- `Initialize(Module As Object, Event As String, fileName As String)`
- `AddColumn(colName As String, colHeading As String)`
- `AddColumns(ws As BANanoObject, m As Map)`
- `ClearColumns`
- `ClearRows`
- `SetHeaderFields(flds As List)`
- `SetHeaderTitles(flds As List)`
- `SetColumns(sheet As BANanoObject, rowPos As Int)`
- `SetRowsFromDataTable(recs As List)`
- `SetColumnsFromDataTable(xcolumns As Map)`
- `CStr(o As Object) As String`
- `ReadFromArrayBuffer(data As Object)`
- `ReadSheetContentsByPos(pos As Int) As List`
- `GetExcelHeadings(lst As List) As List`
- `GetSingleCode(lst As List) As String`
- `ReadFile(data As String) As List`
- `ReadFileWorkSheet(data As String, ws As Int) As List`
- `CreateStyle As OXMLStyle`
- `SetStyleBorder(rc As BANanoObject, borderColor As String, borderThickNess As String) As SDUIExcel`
- `SetStyleNumberFormat(rc As BANanoObject, nf As String) As SDUIExcel`
- `SetStyleBold(rc As BANanoObject, b As Boolean) As SDUIExcel`
- `SetStyleItalic(rc As BANanoObject, b As Boolean) As SDUIExcel`
- `SetStyleUnderline(rc As BANanoObject, b As Boolean) As SDUIExcel`
- `SetStyleFontSize(rc As BANanoObject, fs As Int) As SDUIExcel`
- `SetStyleVAlignment(rc As BANanoObject, va As String) As SDUIExcel`
- `SetStyleHAlignment(rc As BANanoObject, ha As String) As SDUIExcel`
- `SetStyle(rc As BANanoObject, Style As OXMLStyle)`
- `Merge(sheet As BANanoObject, range As String) As SDUIExcel`
- `GetRow(sheet As BANanoObject, rowPos As Int, colPos As Int) As BANanoObject`
- `GetColumn(sheet As BANanoObject, rowPos As Int, colPos As Int) As BANanoObject`
- `GetCell(sheet As BANanoObject, rowPos As Int, colPos As Int) As BANanoObject`
- `CreateRow(rowPos As Int, colPos As Int) As OXMLRow`
- `WorkSheet(sheetName As String) As BANanoObject`
- `AddWorkSheet(sheetName As String) As BANanoObject`
- `SetRow(sheet As BANanoObject, rowPos As Int, colPos As Int, values As List)`
- `SetColumn(sheet As BANanoObject, rowPos As Int, colPos As Int, values As List)`
- `SetRowBO(row As BANanoObject, values As List)`
- `SetColBO(col As BANanoObject, values As List)`
- `SetRow1(sheet As BANanoObject, row As OXMLRow)`
- `Download(module As Object, methodName As String)`
- `AddRowText(row As OXMLRow, value As String) As SDUIExcel`
- `AddRowNumber(row As OXMLRow, value As String) As SDUIExcel`
- `AddRowSharedText(row As OXMLRow, value As String) As SDUIExcel`
- `AddRowFormula(row As OXMLRow, formula As String) As SDUIExcel`
- `AddRowFormula1(row As OXMLRow, formula As String, value As String) As SDUIExcel`
- `SetText(sheet As BANanoObject, rowPos As Int, colPos As Int, value As String)`
- `SetCellText(cellBO As BANanoObject,  value As String)`
- `SetCellNumber(cellBO As BANanoObject, value As String)`
- `SetNumber(sheet As BANanoObject, rowPos As Int, colPos As Int, value As String)`
- `SetCellSharedText(cellBO As BANanoObject, value As String)`
- `SetSharedText(sheet As BANanoObject, rowPos As Int, colPos As Int, value As String)`
- `SetCellFormula(cellBO As BANanoObject, formula As String)`
- `SetFormula(sheet As BANanoObject, rowPos As Int, colPos As Int, formula As String)`
- `SetCellFormula1(cellBO As BANanoObject, formula As String, value As String)`
- `SetFormula1(sheet As BANanoObject, rowPos As Int, colPos As Int, formula As String, value As String)`
- `ExportTable(mExcelTitle As String, border As Boolean, fieldNames As List, fieldTitles As List, Content As List)`

## SDUIFetch

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(url As String)`
- `SchemaClear`
- `SchemaAddDouble(bools As List)`
- `SchemaAddBoolean(bools As List)`
- `SchemaAddIntegers(bools As List)`
- `SchemaAddString(bools As List)`
- `setRedirect(s As String)`
- `getRedirect As String`
- `setReferrerPolicy(s As String)`
- `setNoCors(b As Boolean)`
- `setBaseURL(s As String)`
- `SetBasicAuthorization(username As String, password As String)`
- `AddHeader(prop As String, value As String)`
- `AddHeaders(hdrs As Map)`
- `AddParameters(mapOf As Map)`
- `SetData(m As Map)`
- `AddParameter(k As String, v As String)`
- `NewFormData`
- `AddFormData(fldName As String, fldValue As Object)`
- `AddFormDataAppend(fldName As String, fldValue As Object)`
- `AddData(k As String, v As String)`
- `AddDataList(k As String, v As List)`
- `AddDataMap(k As String, v As Map)`
- `PostWait`
- `SetURL(url As String)`
- `ToList As List`
- `ResponseList As List`
- `ErrorMessage As String`
- `SetContentType(value As String)`
- `SetContentTypeApplicationJSON`
- `SetContentTypeApplication_X_WWW_Form_URLEncoded`
- `SetContentTypeApplication_X_WWW_Form_URLEncodedUTF8`
- `GetWait`
- `PutWait`
- `PatchWait`
- `DeleteWait`
- `SetAccessControlAllowOrigin(value As String)`
- `SetAccessControlAllowCredentials(value As Boolean)`
- `SetAccessControlAllowMethods(value As String)`
- `SetAccessControlAllowHeaders(value As String)`
- `SetOrigin(value As String)`
- `SetAuthorizationBearerToken(sToken As String)`
- `PutRecursive(xdata As Map, path As String, value As Object)`
- `GetRecursive(xdata As Map, path As String) As Object`
- `URLQueryStringFromMap(params As Map) As String`
- `setNoCache(b As Boolean)`
- `RedirectFollow`

## SDUIGoogleSheetsAPI

### Events

- `Custom_Ready(e As BANanoEvent)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(sSheetName As String, bCreateIfNeeded As Boolean, iUserCount As Int)`
- `Connect(sSheetID As String, sClientID As String, sClientSecret As String, sRefreshToken As String)`
- `NewList As List`
- `SetLimit(s As String)`
- `SchemaClear As SDUIGoogleSheetsAPI`
- `SchemaAddBoolean(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddBoolean1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddDouble1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddDouble(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddFloat1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddFloat(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddText1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddText(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddLongText1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddLongText(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddInt1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddInt(bools As List) As SDUIGoogleSheetsAPI`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SetSchemaFromDataModel(models As Map)`
- `SchemaAddBlob(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddFile(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddFile1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddBlob1(b As String) As SDUIGoogleSheetsAPI`
- `SchemaAddNumber(bools As List) As SDUIGoogleSheetsAPI`
- `SchemaAddNumber1(b As String) As SDUIGoogleSheetsAPI`
- `SELECT_ALL As List`
- `CREATE As String`
- `DELETE(id As String) As Boolean`
- `DELETE_MULTIPLE(items As List) As Boolean`
- `UPDATE As String`
- `GetAffectedID`
- `READ(id As String) As Map`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING(fldName As String, fldValue As Object) As Map`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `ContainsKey(id As String) As Boolean`
- `DELETE_ALL As Boolean`
- `GetKeyValuesFromList(source As List, bHasNothing As Boolean, k As String, v As String) As Map`
- `READ_ID_BY(fldName As String, fldValue As String) As String`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `SetField(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `RemoveField(fldName As String)`
- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `FirstRecord As Map`
- `RecordFromMap(sm As Map)`
- `CLEAR_WHERE As SDUIGoogleSheetsAPI`
- `Reset As SDUIGoogleSheetsAPI`
- `ADD_FIELD(fld As String) As SDUIGoogleSheetsAPI`
- `ADD_FIELDS(fields As List) As SDUIGoogleSheetsAPI`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUIGoogleSheetsAPI`
- `ADD_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIGoogleSheetsAPI`
- `WHERE_OR(pos As Int) As SDUIGoogleSheetsAPI`
- `WHERE_AND(pos As Int) As SDUIGoogleSheetsAPI`
- `ADD_ORDER_BY(fld As String) As SDUIGoogleSheetsAPI`
- `ADD_ORDER_BY_DESC(fld As String) As SDUIGoogleSheetsAPI`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `DELETE_BY(fldName As String, fldValue As String) As Boolean`
- `DELETE_BY_STRING(fldName As String, fldValue As String) As Boolean`
- `DELETE_WHERE As Boolean`
- `SELECT_WHERE As List`
- `SELECT_WHERE1 As List`
- `NextID As String`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetImage(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveStart`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `SetRecordAsIs(rec As Map)`
- `ADD_ORDER_BY_UPDATED_AT As SDUIGoogleSheetsAPI`
- `ADD_ORDER_BY_CREATED_AT As SDUIGoogleSheetsAPI`
- `COUNT_ALL As Int`
- `GetRecordsCount As Int`
- `SetRecords(lst As List)`
- `whereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `whereLessThan(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `whereBetween(fldName As String, fldStart As Object, fldEnd As Object) As SDUIGoogleSheetsAPI`
- `whereNotEqual(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `orderBy(fldNames As List) As SDUIGoogleSheetsAPI`
- `orderByDesc(fldNames As List) As SDUIGoogleSheetsAPI`
- `selectFields(fldNames As List) As SDUIGoogleSheetsAPI`
- `whereEqual(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `whereGreaterThan(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `whereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `whereLike(fldName As String, fldValue As Object) As SDUIGoogleSheetsAPI`
- `SetNextID`

## SDUIJSONQuery

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(jsonObject As Object) As SDUIJSONQuery`
- `selectFields(flds As List) As SDUIJSONQuery`
- `groupBy(fld As String) As SDUIJSONQuery`
- `whereOr(fld As String, operator As String, val As String) As SDUIJSONQuery`
- `whereEqual(fld As String, val As Object) As SDUIJSONQuery`
- `whereNotEqual(fld As String, val As Object) As SDUIJSONQuery`
- `whereLike(fld As String, val As Object) As SDUIJSONQuery`
- `whereBetween(fld As String, val1 As Object, val2 As Object) As SDUIJSONQuery`
- `whereGreaterThan(fld As String, val As Object) As SDUIJSONQuery`
- `whereGreaterThanOrEqual(fld As String, val As Object) As SDUIJSONQuery`
- `whereLessThan(fld As String, val As Object) As SDUIJSONQuery`
- `whereLessThanOrEqual(fld As String, val As Object) As SDUIJSONQuery`
- `whereIn(fld As String, values As List) As SDUIJSONQuery`
- `whereNotIn(fld As String, values As List) As SDUIJSONQuery`
- `Unique(fld As String) As SDUIJSONQuery`
- `Pluck(fld As String) As SDUIJSONQuery`
- `OrderAsc(fld As String) As SDUIJSONQuery`
- `OrderDesc(fld As String) As SDUIJSONQuery`
- `Find(fld As String, val As Object) As SDUIJSONQuery`
- `Limit(i As Int) As SDUIJSONQuery`
- `Offset(i As Int) As SDUIJSONQuery`
- `Exec As List`

## SDUILocalStorage

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(dbName As String, pk As String)`
- `SchemaClear As SDUILocalStorage`
- `SchemaAddBoolean(bools As List) As SDUILocalStorage`
- `SchemaAddBoolean1(b As String) As SDUILocalStorage`
- `SchemaAddDouble1(b As String) As SDUILocalStorage`
- `SchemaAddDouble(bools As List) As SDUILocalStorage`
- `SchemaAddFloat1(b As String) As SDUILocalStorage`
- `SchemaAddFloat(bools As List) As SDUILocalStorage`
- `SchemaAddText1(b As String) As SDUILocalStorage`
- `SchemaAddText(bools As List) As SDUILocalStorage`
- `SchemaAddInt1(b As String) As SDUILocalStorage`
- `SchemaAddInt(bools As List) As SDUILocalStorage`
- `CLEAR_WHERE As SDUILocalStorage`
- `ADD_FIELD(fld As String) As SDUILocalStorage`
- `ADD_FIELDS(fields As List) As SDUILocalStorage`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUILocalStorage`
- `ADD_ORDER_BY(fld As String) As SDUILocalStorage`
- `RemoveField(fldName As String)`
- `SetField(fldName As String, fldValue As Object)`
- `MoveStart`
- `RecordFromMap(sm As Map)`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `Delete(pv As String)`
- `Read(pv As String) As Map`
- `NextID As String`
- `getRecords As List`
- `setRecords(lst As List)`
- `Clear`
- `Update`
- `Create`

## SDUIMap

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize`
- `Put(Key As Object, Value As Object)`
- `Remove(Key As Object)`
- `Clear`
- `getKeys As List`
- `Get(Key As Object) As Object`
- `GetDefault(Key As Object, DefaultValue As Object) As Object`
- `ContainsKey(Key As Object) As Boolean`
- `getSize As Int`
- `getValues As List`
- `GetDataForSerializator As Object`
- `SetDataFromSerializator(Data As Object)`
- `GetKeyAt(idx As Int) As Object`
- `GetValueAt(idx As Int) As Object`
- `getFirst As Object`
- `getNth(n As Int) As Object`
- `getLast As Object`

## SDUIMySQLREST

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `whereNotEqual(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `NewList As List`
- `Initialize(Module As Object, eventName As String, url As String, sTableName As String) As SDUIMySQLREST`
- `InitializeApiKey(Module As Object, eventName As String, url As String, sTableName As String, xApiKey As String) As SDUIMySQLREST`
- `InitializeOnConnection(Module As Object, connection As Object, eventName As String, url As String, sTableName As String) As SDUIMySQLREST`
- `SetMySQLConnection(xHost As String, xUser As String, xPassword As String, xDbName As String, xPort As String)`
- `SetMySQLConnectionApiKey(xHost As String, xUser As String, xPassword As String, xDbName As String, xPort As String, xApiKey As String)`
- `SetSQLiteConnection(sPath As String)`
- `SetSQLiteConnectionApiKey(sPath As String, xApiKey As String)`
- `SchemaAddIndex(idxName As String, bUnique As Boolean) As SDUIMySQLREST`
- `SchemaAddIndexes(idxNames1 As List) As SDUIMySQLREST`
- `SchemaAddUniqueIndexes(idxNames1 As List) As SDUIMySQLREST`
- `EscapeField(f As String) As String`
- `CREATE_TABLE`
- `CreateTable As String`
- `SetLimit(s As String)`
- `setApiKey(s As String)`
- `SchemaClear As SDUIMySQLREST`
- `SchemaAddBoolean(bools As List) As SDUIMySQLREST`
- `SchemaAddBoolean1(b As String) As SDUIMySQLREST`
- `SchemaAddDouble1(b As String) As SDUIMySQLREST`
- `SchemaAddDouble(bools As List) As SDUIMySQLREST`
- `SchemaAddFloat1(b As String) As SDUIMySQLREST`
- `SchemaAddFloat(bools As List) As SDUIMySQLREST`
- `SchemaAddText1(b As String) As SDUIMySQLREST`
- `SchemaAddText(bools As List) As SDUIMySQLREST`
- `SchemaAddLongText1(b As String) As SDUIMySQLREST`
- `SchemaAddLongText(bools As List) As SDUIMySQLREST`
- `SchemaAddInt1(b As String) As SDUIMySQLREST`
- `SchemaAddInt(bools As List) As SDUIMySQLREST`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SetSchemaFromDataModel(models As Map)`
- `SchemaAddBlob(bools As List) As SDUIMySQLREST`
- `SchemaAddFile(bools As List) As SDUIMySQLREST`
- `SchemaAddFile1(b As String) As SDUIMySQLREST`
- `SchemaAddBlob1(b As String) As SDUIMySQLREST`
- `SchemaAddNumber(bools As List) As SDUIMySQLREST`
- `SchemaAddNumber1(b As String) As SDUIMySQLREST`
- `ShowDatabases As List`
- `DATABASE_EXISTS As Boolean`
- `DELETE_TABLE(stableName As String) As Boolean`
- `TABLE_EXISTS(tblName As String) As Boolean`
- `ShowTableNames(Dbase As String) As List`
- `ShowIndexes(Dbase As String) As List`
- `ShowForeignKeys(Dbase As String) As List`
- `SelectDistinctWhere(tblfields As List, tblWhere As Map, operators As List, orderByList As List) As List`
- `GetDataModels As Map`
- `SELECT_RAW(query As String) As List`
- `SELECT_ALL As List`
- `CREATE As String`
- `USER_CREATE(username As String, password As String) As Boolean`
- `USER_CHANGE_PASSWORD(username As String, password As String, newPassword As String) As Boolean`
- `USER_LOGIN(username As String, password As String) As Boolean`
- `USER_LOGOUT As Boolean`
- `DELETE(id As String) As Boolean`
- `DELETE_MULTIPLE(items As List) As Boolean`
- `UPDATE As String`
- `UPDATE_PER_FIELD As String`
- `GetAffectedID As SDUIMySQLREST`
- `READ(id As String) As Map`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING(fldName As String, fldValue As Object) As Map`
- `READ_ID_WHERE(whereIs As Map) As String`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `ContainsKey(id As String) As Boolean`
- `ContainsField(fldName As String, id As String) As Boolean`
- `ListKeys As List`
- `DELETE_ALL`
- `GetKeyValues(bHasNothing As Boolean, k As String, v As String) As Map`
- `GetKeyValuesFromList(source As List, bHasNothing As Boolean, k As String, v As String) As Map`
- `CREATE_OR_UPDATE As String`
- `CREATE_OR_UPDATE_BY_FIELD(fldName As String) As String`
- `CREATE_IF_NOT_EXISTING_BY_FIELD(fldName As String) As String`
- `READ_ID_BY(fldName As String, fldValue As String) As String`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `SetField(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `RemoveField(fldName As String)`
- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `FirstRecord As Map`
- `RecordFromMap(sm As Map)`
- `CLEAR_WHERE As SDUIMySQLREST`
- `Reset As SDUIMySQLREST`
- `ADD_FIELD(fld As String) As SDUIMySQLREST`
- `ADD_JOIN(fld As String) As SDUIMySQLREST`
- `ADD_FIELDS(fields As List) As SDUIMySQLREST`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUIMySQLREST`
- `ADD_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIMySQLREST`
- `WHERE_OR(pos As Int) As SDUIMySQLREST`
- `WHERE_AND(pos As Int) As SDUIMySQLREST`
- `ADD_ORDER_BY(fld As String) As SDUIMySQLREST`
- `ADD_ORDER_BY_DESC(fld As String) As SDUIMySQLREST`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `DELETE_BY(fldName As String, fldValue As String) As Boolean`
- `DELETE_BY_STRING(fldName As String, fldValue As String) As Boolean`
- `DELETE_WHERE`
- `ExistsByString(fldName As String, fldValue As Object) As Boolean`
- `Exists(fldName As String, fldValue As Object) As Boolean`
- `ExistsWhere(where As Map) As Boolean`
- `SELECT_WHERE As List`
- `SELECT_WHERE1 As List`
- `NextID As String`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetImage(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveStart`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `deleteWhere(priKey As String, whereMap As Map, whereOps As List) As Boolean`
- `findWhere(whereMap As Map, whereOps As List) As List`
- `findWhereOrderBy(whereMap As Map, whereOps As List, orderByList As List) As List`
- `SetRecordAsIs(rec As Map)`
- `ADD_ORDER_BY_UPDATED_AT As SDUIMySQLREST`
- `ADD_ORDER_BY_CREATED_AT As SDUIMySQLREST`
- `COUNT_ALL As Int`
- `GetRecordsCount As Int`
- `SelectDistinct(tblfields As List, orderByList As List) As List`
- `AddHeader(prop As String, value As String)`
- `ClearHeaders`
- `SchemaAddRelation(bools As List) As SDUIMySQLREST`
- `SchemaAddRelation1(b As String) As SDUIMySQLREST`
- `SchemaAddJson(bools As List) As SDUIMySQLREST`
- `SchemaAddJson1(b As String) As SDUIMySQLREST`
- `SetFieldsFromDataModel(models As Map)`
- `SetFieldsFromDataModel1(tblName As String, models As Map)`
- `RemoveFields(themFields As List)`
- `SchemaToPocketBase As Map`
- `GetDataModelsPB(e As String, p As String) As Map`
- `SELECT_ALL_FETCH As List`
- `SELECT_WHERE_FETCH As List`
- `SELECT_WHERE1_FETCH As List`
- `findWhereFetch(whereMap As Map, whereOps As List) As List`
- `findWhereOrderByFetch(whereMap As Map, whereOps As List, orderByx As List) As List`
- `CREATE_FETCH As String`
- `UPDATE_FETCH As String`
- `DELETE_FETCH(delID As String) As Boolean`
- `READ_FETCH(id As String) As Map`
- `READ_BY_FETCH(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING_FETCH(fldName As String, fldValue As Object) As Map`
- `READ_FIELDS(fldValue As Object, theseFlds As List) As Map`
- `READ_FIELDS_FETCH(fldValue As Object, theseFlds As List) As Map`
- `READ_BY_STRING_FIELDS_FETCH(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_FIELDS_FETCH(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_STRING_FIELDS(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_FIELDS(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_STRING_FIELDS1(fldName As String, fldValue As Object) As Map`
- `GET_ID_BY_FIELD_FETCH(fldName As String, fldValue As String) As String`
- `READ_ID_BY_FETCH(fldName As String, fldValue As String) As String`
- `READ_ID_BY_STRING_FETCH(fldName As String, fldValue As String) As String`
- `ContainsKeyFetch(id As String) As Boolean`
- `ContainsFieldFetch(fldName As String, id As String) As Boolean`
- `ExistsFetch(fldName As String, fldValue As Object) As Boolean`
- `ExistsByStringFetch(fldName As String, fldValue As Object) As Boolean`
- `ExistsWhereFetch(where As Map) As Boolean`
- `GetFirstListItem(tblName As String) As Map`
- `GetFirstListItemFetch(tblName As String) As Map`
- `FILE_FIELD(fld As String, fldUrl As String) As SDUIMySQLREST`
- `ADD_FILE_FIELD(fld As String, fldURL As String) As SDUIMySQLREST`
- `BuildFileURL(id As String, fileName As String) As String`
- `BuildFileThumbNailURL(id As String, fileName As String, width As String, height As String) As String`
- `getFileURL(rec As Map, filesFieldName As String) As String`
- `GetURLLink(filesFieldName As String) As String`
- `GetRecordURLLink(rec As Map, tblName As String, filesFieldName As String) As String`
- `EstablishFileUrl(fileField As String, urlField As String)`
- `EstablishFileUrl1(rec As Map, fileField As String, urlField As String)`
- `GetDocumentURL(fileField As String) As String`
- `getFileURLTo(rec As Map, fileField As String, urlField As String)`
- `PrepareForm`
- `SetForm(m As Map)`
- `SetFormField(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `SetFormFile(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `FORMS_READ(Id As String, IncludeFiles As Boolean, fldsParam As String) As Map`
- `FORMS_LIST(IncludeFiles As Boolean, fldsParam As String) As List`
- `FORMS_GET_FILES(Id As String, fldsParam As String) As Map`
- `FORMS_PATCH_FILES(Id As String) As Map`
- `FORMS_DELETE(Id As String) As Boolean`
- `CREATE_FORM As Map`
- `CREATE_FORMDATA(fileField As String) As Map`
- `UPDATE_FORM(sID As String) As Map`
- `UPDATE_FORMDATA(sID As String) As String`
- `UPDATE_FILE(sid As String, fileField As String, fileObj As Object) As String`
- `CREATE_OR_UPDATE_FORM(sID As String) As String`
- `SetAuthorizationBearerToken(sToken As String)`
- `USER_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`
- `USER_AUTH_REFRESH As Map`
- `ADMIN_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`
- `ADMIN_AUTH_REFRESH As Map`
- `USER_SIGNOUT`
- `USER_TOKEN As String`
- `USER_MODEL As String`
- `USER_ISVALID As Boolean`
- `USER_REQUEST_VERIFICATION(email As String) As Map`
- `USER_CONFIRM_VERIFICATION(token As String) As Map`
- `USER_REQUEST_PASSWORD_RESET(email As String) As Boolean`
- `USER_CONFIRM_PASSWORD_RESET(token As String, password As String, passwordConfirm As String) As Map`
- `USER_REQUEST_EMAIL_CHANGE(newEmail As String) As Map`
- `USER_CONFIRM_EMAIL_CHANGE(token As String, password As String) As Map`
- `ADMIN_REQUEST_PASSWORD_RESET(email As String) As Boolean`
- `ADMIN_CONFIRM_PASSWORD_RESET(token As String, password As String, passwordConfirm As String) As Map`
- `CREATE_USER(profile As Map) As Map`
- `CREATE_USER_FORM As Map`
- `UPDATE_USER(Id As String, profile As Map) As Map`
- `UPDATE_USER_FORM(Id As String) As Map`
- `DELETE_USER(Id As String) As Boolean`
- `CREATE_ADMIN(profile As Map) As Map`
- `UPDATE_ADMIN(Id As String, profile As Map) As Map`
- `DELETE_ADMIN(Id As String) As Boolean`
- `CHANGE_USER_PASSWORD(uEmail As String, newPassword As String, confirmPassword As String) As Map`
- `USER_AUTH_WITH_GOOGLE As profileType`
- `USER_REVOKE_GOOGLE_TOKEN`
- `SERVER_DATE_TIME As Map`
- `SEND_EMAIL_REST(toEmail As String, Subject As String, Message As String) As Map`
- `GetViews(e As String, p As String) As List`
- `CREATE_VIEW(nameOf As String, qry As String) As Map`
- `SELECT_VIEW(viewName As String)`
- `DELETE_ALL_REST(tblName As String) As Map`
- `DELETE_ALL_RESTAUTH(tblName As String) As Map`
- `READ_USER(id As String) As Map`
- `READ_ADMIN(id As String) As Map`
- `ADD_EXPAND(sexpand As String) As SDUIMySQLREST`
- `ADD_GROUP_BY(grpBys As List) As SDUIMySQLREST`
- `ADD_OR_WHERE(fld As String, operator As String, value As Object) As SDUIMySQLREST`
- `ADD_OR_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIMySQLREST`
- `getFields As List`
- `setFields(tflds As List)`
- `orderBy(fldNames As List) As SDUIMySQLREST`
- `orderByDesc(fldNames As List) As SDUIMySQLREST`
- `groupBy(fldNames As List) As SDUIMySQLREST`
- `selectFields(fldNames As List) As SDUIMySQLREST`
- `whereEqual(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereEqual(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereGreaterThan(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereGreaterThan(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereLike(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereLike(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereNotLike(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereNotLike(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereLessThan(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `OrWhereLessThan(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `whereBetween(fldName As String, fldStart As Object, fldEnd As Object) As SDUIMySQLREST`
- `OrWhereNotEqual(fldName As String, fldValue As Object) As SDUIMySQLREST`
- `SetAutoCancellation(b As Boolean)`
- `CancelAllRequests`
- `CancelRequest(reqKey As String)`
- `setNoCache(b As Boolean)`
- `getNoCache As Boolean`
- `setTableName(s As String)`
- `PutRecursive(data As Map, path As String, value As Object)`
- `SetNextID`
- `SetRecords(lst As List)`
- `SetRecordAt(pos As Int, rec As Map)`
- `BATCH_CREATE`
- `BATCH_ADD_CREATE`
- `BATCH_ADD_UPSERT`
- `BATCH_ADD_UPDATE`
- `BATCH_ADD_DELETE`
- `BATCH_SEND As Object`
- `SELECT_COLLECTIONS As List`
- `SELECT_ALL_COLLECTIONS(e As String, p As String) As List`
- `SELECT_ALL_COLLECTIONS_NAMES(e As String, p As String) As List`
- `READ_COLLECTION(id As String) As Map`
- `CREATE_COLLECTION(nameOf As String, colType As String, colSchema As List) As Map`
- `UPDATE_COLLECTION(colName As String, colSchema As Map) As Map`
- `DELETE_COLLECTION(colName As String) As Boolean`
- `Schema_CreateCollection(nameOf As String, colType As String, options As Map) As Map`
- `SELECT_ALL_USERS As List`
- `SELECT_ALL_ADMINS As List`
- `GetDataModel As Map`
- `GetDataModelOfTable(tblName As String) As Map`
- `SEND(EndPoint As String, options As Map) As Map`
- `Subscribe(Module As Object, Topic As String)`
- `SubscribeToRecord(Module As Object, Topic As String, id As String)`
- `UnSubscribe(Topic As String)`
- `UnSubscribeToRecord(Topic As String, id As String)`
- `RealtimeSubscribe(Module As Object, topicName As String)`
- `RealtimeUnSubscribe(topicName As String)`
- `RealtimeUnSubscribeByPrefix(topicName As String)`
- `RealtimePublish(Module As Object, topicName As String, value As String)`

## SDUIMySQLRESTNative

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `NewList As List`
- `whereNotEqual(fldName As String, fldValue As Object) As SDUIMySQLRESTNative`
- `Initialize(Module As Object, eventName As String, url As String, sTableName As String)`
- `EscapeField(f As String) As String`
- `CREATE_TABLE As String`
- `GetAffectedID`
- `SchemaAddLongText1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddLongText(bools As List) As SDUIMySQLRESTNative`
- `SetLimit(s As String)`
- `SchemaClear As SDUIMySQLRESTNative`
- `SchemaAddIndex(idxName As String, bUnique As Boolean)`
- `SchemaAddIndexes(idxNames1 As List)`
- `SchemaAddUniqueIndexes(idxNames1 As List)`
- `SchemaAddBoolean(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddBoolean1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddDouble1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddDouble(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddFloat1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddFloat(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddText1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddText(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddInt1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddInt(bools As List) As SDUIMySQLRESTNative`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SetSchemaFromDataModel(models As Map)`
- `SchemaAddBlob(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddFile(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddFile1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddBlob1(b As String) As SDUIMySQLRESTNative`
- `SchemaAddNumber(bools As List) As SDUIMySQLRESTNative`
- `SchemaAddNumber1(b As String) As SDUIMySQLRESTNative`
- `SELECT_ALL As List`
- `CREATE As String`
- `DELETE(id As String) As Boolean`
- `DELETE_MULTIPLE(items As List) As Boolean`
- `UPDATE As String`
- `UPDATE_WHERE As String`
- `READ(id As String) As Map`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING(fldName As String, fldValue As Object) As Map`
- `READ_ID_WHERE(whereIs As Map) As String`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `ContainsKey(id As String) As Boolean`
- `ContainsField(fldName As String, id As String) As Boolean`
- `ListKeys As List`
- `DELETE_ALL`
- `GetKeyValues(bHasNothing As Boolean, k As String, v As String) As Map`
- `GetKeyValuesFromList(source As List, bHasNothing As Boolean, k As String, v As String) As Map`
- `CREATE_OR_UPDATE As String`
- `CREATE_OR_UPDATE_BY_FIELD(fldName As String) As String`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `SetField(fldName As String, fldValue As Object) As SDUIMySQLRESTNative`
- `RemoveField(fldName As String)`
- `FirstRecord As Map`
- `RecordFromMap(sm As Map)`
- `CLEAR_WHERE As SDUIMySQLRESTNative`
- `Reset As SDUIMySQLRESTNative`
- `ADD_FIELD(fld As String) As SDUIMySQLRESTNative`
- `ADD_JOIN(fld As String) As SDUIMySQLRESTNative`
- `ADD_FIELDS(fields As List) As SDUIMySQLRESTNative`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUIMySQLRESTNative`
- `ADD_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIMySQLRESTNative`
- `WHERE_OR(pos As Int) As SDUIMySQLRESTNative`
- `WHERE_AND(pos As Int) As SDUIMySQLRESTNative`
- `ADD_ORDER_BY(fld As String) As SDUIMySQLRESTNative`
- `ADD_ORDER_BY_DESC(fld As String) As SDUIMySQLRESTNative`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `DELETE_BY(fldName As String, fldValue As String)`
- `DELETE_BY_STRING(fldName As String, fldValue As String)`
- `DELETE_WHERE`
- `ExistsByString(fldName As String, fldValue As Object) As Boolean`
- `Exists(fldName As String, fldValue As Object) As Boolean`
- `ExistsWhere(where As Map) As Boolean`
- `SELECT_WHERE As List`
- `SELECT_WHERE1 As List`
- `NextID As String`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetImage(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveStart`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `deleteWhere(priKey As String, whereMap As Map, whereOps As List) As Boolean`
- `findWhere(whereMap As Map, whereOps As List) As List`
- `findWhereOrderBy(whereMap As Map, whereOps As List, orderBy As List) As List`
- `SetRecordAsIs(rec As Map)`
- `ADD_ORDER_BY_UPDATED_AT As SDUIMySQLRESTNative`
- `ADD_ORDER_BY_CREATED_AT As SDUIMySQLRESTNative`

## SDUIPocketBase

### Events

- `Connect(data As Map)`
- `Disconnect(data As Map)`
- `ConnectError(data As Map)`
- `RealTime(data As Map)`
- `Changes(e As Map)`
- `Change(Action As String, Record As Map, TableName As String)`
- `AuthChange(Token As String, Model As Map)`
- `BeforeSend(url As object, options As Object)`
- `AfterSend(response As Object, data As Object)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, eventName As String, url As String, TableName As String) As SDUIPocketBase`
- `InitializeOnConnection(Module As Object, connection As BANanoObject, eventName As String, url As String, TableName As String) As SDUIPocketBase`
- `AddFilter(fltr As String)`
- `ClearHeaders`
- `setApiKey(s As String)`
- `CancelAllRequests As BANanoPromise`
- `SetAutoCancellation(b As Boolean) As BANanoPromise`
- `CancelRequest(reqKey As String) As BANanoPromise`
- `setNoCache(b As Boolean)`
- `getNoCache As Boolean`
- `SchemaAddLongText1(b As String) As SDUIPocketBase`
- `SchemaAddLongText(bools As List) As SDUIPocketBase`
- `SEND(EndPoint As String, options As Map) As BANanoPromise`
- `PutRecursive(data As Map, path As String, value As Object)`
- `GetRecursive(data As Map, path As String) As Object`
- `RealtimePublish(Module As Object, topicName As String, value As String)`
- `DELETE_ALL_REST(tableName As String) As Map`
- `DELETE_ALL_RESTAUTH(tableName As String) As Map`
- `SERVER_DATE_TIME As Map`
- `SEND_EMAIL_REST(toEmail As String, Subject As String, Message As String) As Map`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SetSchemaFromDataModel(models As Map)`
- `SetFieldsFromDataModel(models As Map)`
- `RemoveFields(themFields As List)`
- `BuildFileURL(id As String, fileName As String) As String`
- `BuildFileThumbNailURL(id As String, fileName As String, width As String, height As String) As String`
- `getFileURL(rec As Map, filesFieldName As String) As String`
- `GetURLLink(filesFieldName As String) As String`
- `GetRecordURLLink(rec As Map, tableName As String, filesFieldName As String) As String`
- `setTableName(s As String)`
- `SchemaAddIndex(idxName As String, bUnique As Boolean) As SDUIPocketBase`
- `SchemaAddIndexes(idxNames1 As List) As SDUIPocketBase`
- `SchemaAddUniqueIndexes(idxNames1 As List) As SDUIPocketBase`
- `SchemaAddBlob(bools As List) As SDUIPocketBase`
- `SchemaAddFile(bools As List) As SDUIPocketBase`
- `SchemaAddFile1(b As String) As SDUIPocketBase`
- `SchemaAddBlob1(b As String) As SDUIPocketBase`
- `SchemaAddBoolean(bools As List) As SDUIPocketBase`
- `SchemaAddBoolean1(b As String) As SDUIPocketBase`
- `SchemaAddDouble1(b As String) As SDUIPocketBase`
- `SchemaAddDouble(bools As List) As SDUIPocketBase`
- `SchemaAddFloat1(b As String) As SDUIPocketBase`
- `SchemaAddFloat(bools As List) As SDUIPocketBase`
- `SchemaAddText1(b As String) As SDUIPocketBase`
- `SchemaAddText(bools As List) As SDUIPocketBase`
- `SchemaAddInt1(b As String) As SDUIPocketBase`
- `SchemaAddInt(bools As List) As SDUIPocketBase`
- `SchemaAddNumber(bools As List) As SDUIPocketBase`
- `SchemaAddNumber1(b As String) As SDUIPocketBase`
- `SchemaAddRelation(bools As List) As SDUIPocketBase`
- `SchemaAddRelation1(b As String) As SDUIPocketBase`
- `SchemaAddJson(bools As List) As SDUIPocketBase`
- `SchemaAddJson1(b As String) As SDUIPocketBase`
- `AddHeader(prop As String, value As String)`
- `SELECT_RAW(qry As String) As List`
- `SELECT_ALL As List`
- `SELECT_ALL_FETCH As List`
- `CREATE_FETCH As String`
- `UPDATE_FETCH As String`
- `DELETE_FETCH(delID As String) As Boolean`
- `findWhereOrderByFetch(whereMap As Map, whereOps As List, orderByx As List) As List`
- `SELECT_ALL_USERS As List`
- `SELECT_ALL_ADMINS As List`
- `GetDataModel As Map`
- `GetDataModelOfTable(tblName As String) As Map`
- `GetDataModels(e As String, p As String) As Map`
- `GetViews(e As String, p As String) As List`
- `SELECT_ALL_COLLECTIONS_NAMES(e As String, p As String) As List`
- `SELECT_COLLECTIONS As List`
- `SELECT_ALL_COLLECTIONS(e As String, p As String) As List`
- `Subscribe(Module As Object, TableName As String)`
- `RealtimeSubscribe(Module As Object, topicName As String)`
- `RealtimeUnSubscribe(topicName As String)`
- `RealtimeUnSubscribeByPrefix(topicName As String)`
- `SubscribeToRecord(Module As Object, TableName As String, id As String)`
- `UnSubscribe(TableName As String)`
- `UnSubscribeToRecord(TableName As String, id As String)`
- `CREATE_OR_UPDATE As String`
- `GetAffectedID As SDUIPocketBase`
- `CREATE_OR_UPDATE_FORM(sID As String) As String`
- `CREATE_OR_UPDATE_BY_FIELD(fldName As String) As String`
- `UPDATE_FILE(sid As String, fileField As String, fileObj As Map) As String`
- `CREATE As String`
- `CREATE_FORM As Map`
- `UPDATE_FORM(sID As String) As Map`
- `CREATE_FORMDATA(fileField As String) As Map`
- `EstablishFileUrl(fileField As String, urlField As String)`
- `SELECT_VIEW(viewName As String)`
- `GetRecordsCount As Int`
- `EstablishFileUrl1(rec As Map, fileField As String, urlField As String)`
- `GetDocumentURL(fileField As String) As String`
- `getFileURLTo(rec As Map, fileField As String, urlField As String)`
- `UPDATE_FORMDATA(sID As String) As String`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `GET_ID_BY_FIELD_FETCH(fldName As String, fldValue As String) As String`
- `READ_ID_BY_FETCH(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `UPDATE As String`
- `UPDATE_PER_FIELD As String`
- `READ(id As String) As Map`
- `READ_FIELDS(fldValue As Object, theseFlds As List) As Map`
- `READ_USER(id As String) As Map`
- `READ_ADMIN(id As String) As Map`
- `READ_COLLECTION(id As String) As Map`
- `READ_BY_STRING(fldName As String, fldValue As Object) As Map`
- `READ_ID_WHERE(whereIs As Map) As String`
- `READ_BY_STRING_FETCH(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING_FIELDS(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_STRING_FIELDS_FETCH(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_FETCH(id As String) As Map`
- `READ_FIELDS_FETCH(fldValue As Object, theseFlds As List) As Map`
- `READ_BY_STRING_FIELDS1(fldName As String, fldValue As Object) As Map`
- `READ_ID_BY(fldName As String, fldValue As String) As String`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `READ_ID_BY_STRING_FETCH(fldName As String, fldValue As String) As String`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `READ_BY_FETCH(fldName As String, fldValue As Object) As Map`
- `READ_BY_FIELDS(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_BY_FIELDS_FETCH(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `ContainsKey(id As String) As Boolean`
- `ContainsKeyFetch(id As String) As Boolean`
- `ContainsField(fldName As String, id As String) As Boolean`
- `ContainsFieldFetch(fldName As String, id As String) As Boolean`
- `ListKeys As List`
- `DELETE_ALL`
- `GetKeyValues(bHasNothing As Boolean, k As String, v As String) As Map`
- `GetKeyValuesFromList(source As List, bHasNothing As Boolean, k As String, v As String) As Map`
- `DELETE(id As String) As Boolean`
- `DELETE_MULTIPLE(items As List) As Boolean`
- `SetField(fldName As String, fldValue As Object) As SDUIPocketBase`
- `RecordFromMap(sm As Map)`
- `FirstRecord As Map`
- `CLEAR_WHERE As SDUIPocketBase`
- `ADD_GROUP_BY(grpBys As List)`
- `Reset As SDUIPocketBase`
- `ADD_FIELD(fld As String) As SDUIPocketBase`
- `getFields As List`
- `setFields(tflds As List)`
- `FILE_FIELD(fld As String, fldUrl As String) As SDUIPocketBase`
- `ADD_FILE_FIELD(fld As String, fldURL As String) As SDUIPocketBase`
- `ADD_FIELDS(fields As List) As SDUIPocketBase`
- `ADD_EXPAND(sexpand As String) As SDUIPocketBase`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUIPocketBase`
- `ADD_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIPocketBase`
- `ADD_OR_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIPocketBase`
- `ADD_OR_WHERE(fld As String, operator As String, value As Object) As SDUIPocketBase`
- `WHERE_OR(pos As Int) As SDUIPocketBase`
- `WHERE_AND(pos As Int) As SDUIPocketBase`
- `ADD_ORDER_BY(fld As String) As SDUIPocketBase`
- `ADD_ORDER_BY_DESC(fld As String) As SDUIPocketBase`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `PrepareRecord`
- `PrepareForm`
- `SetFormFile(fldName As String, fldValue As Object) As SDUIPocketBase`
- `SetForm(m As Map)`
- `SetFormField(fldName As String, fldValue As Object) As SDUIPocketBase`
- `setPosition(pos As Int)`
- `SetRecordAt(pos As Int, rec As Map)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetImage(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `findWhereOrderBy(whereMap As Map, whereOps As List, orderByx As List) As List`
- `findWhere(whereMap As Map, whereOps As List) As List`
- `findWhereFetch(whereMap As Map, whereOps As List) As List`
- `DELETE_BY(fldName As String, fldValue As String) As Boolean`
- `DELETE_BY_STRING(fldName As String, fldValue As String) As Boolean`
- `deleteWhere(priKey As String, whereMap As Map, whereOps As List) As Boolean`
- `DELETE_WHERE`
- `ExistsByString(fldName As String, fldValue As Object) As Boolean`
- `ExistsByStringFetch(fldName As String, fldValue As Object) As Boolean`
- `Exists(fldName As String, fldValue As Object) As Boolean`
- `ExistsFetch(fldName As String, fldValue As Object) As Boolean`
- `ExistsWhere(where As Map) As Boolean`
- `ExistsWhereFetch(where As Map) As Boolean`
- `COUNT_ALL As Int`
- `SELECT_WHERE As List`
- `SELECT_WHERE_FETCH As List`
- `GetFirstListItem(tableName As String) As Map`
- `GetFirstListItemFetch(tableName As String) As Map`
- `SELECT_WHERE1 As List`
- `SELECT_WHERE1_FETCH As List`
- `SetRecords(lst As List)`
- `NextID As String`
- `AssignRealRecord(dbRecord As Map)`
- `GetRealRecord(dbRecord As Map) As Map`
- `IsRecordValid(m As Map, props As List) As Boolean`
- `CREATE_USER(profile As Map) As Map`
- `CREATE_USER_FORM As Map`
- `CHANGE_USER_PASSWORD(uEmail As String, newPassword As String, confirmPassword As String) As Map`
- `CREATE_ADMIN(profile As Map) As Map`
- `CREATE_COLLECTION(nameOf As String, colType As String, colSchema As List) As Map`
- `Schema_CreateCollection(nameOf As String, colType As String, options As Map) As Map`
- `CREATE_COLLECTION_ORIGINAL(col As Map) As Map`
- `UPDATE_COLLECTION(colName As String, colSchema As Map) As Map`
- `UPDATE_COLLECTION_ORIGINAL(col As Map) As Map`
- `UPDATE_USER(id As String, profile As Map) As Map`
- `UPDATE_USER_FORM(id As String) As Map`
- `UPDATE_ADMIN(id As String, profile As Map) As Map`
- `DELETE_USER(id As String) As Boolean`
- `DELETE_ADMIN(id As String) As Boolean`
- `DELETE_COLLECTION(colName As String) As Boolean`
- `USER_REQUEST_VERIFICATION(email As String) As Map`
- `USER_REQUEST_PASSWORD_RESET(email As String) As Boolean`
- `USER_REQUEST_EMAIL_CHANGE(email As String) As Map`
- `USER_CONFIRM_EMAIL_CHANGE(token As String, email As String) As Map`
- `USER_CONFIRM_VERIFICATION(token As String) As Map`
- `USER_CONFIRM_PASSWORD_RESET(token As String, newPassword As String, confimPassword As String) As Map`
- `USER_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`
- `USER_AUTH_REFRESH As Map`
- `ADMIN_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`
- `ADMIN_REQUEST_PASSWORD_RESET(email As String) As Boolean`
- `ADMIN_CONFIRM_PASSWORD_RESET(token As String, newPassword As String, confimPassword As String) As Map`
- `ADMIN_AUTH_REFRESH As Map`
- `BATCH_CREATE`
- `BATCH_SEND As Object`
- `BATCH_ADD_CREATE`
- `BATCH_ADD_UPSERT`
- `BATCH_ADD_UPDATE`
- `BATCH_ADD_DELETE`
- `USER_SIGNOUT`
- `USER_TOKEN As String`
- `USER_MODEL As String`
- `USER_ISVALID As Boolean`
- `SchemaToPocketBase As Map`
- `SchemaRestoreFromAsset(sassetFile As String, semail As String, spassword As String) As Boolean`
- `SchemaAddFromAsset(sassetFile As String, semail As String, spassword As String) As Boolean`
- `SchemaRestore(surl As String, semail As String, spassword As String, collections As List) As Boolean`
- `SchemaAdd(surl As String, semail As String, spassword As String, collections As List) As Boolean`
- `SchemaUpdate(surl As String, semail As String, spassword As String, collections As List) As Boolean`
- `SchemaBackUp(prjName As String, surl As String, semail As String, spassword As String) As Boolean`
- `SetRecordAsIs(rec As Map)`
- `SchemaGet(prjName As String, surl As String, semail As String, spassword As String) As List`
- `SchemaTableGet(ftblName As String, surl As String, semail As String, spassword As String) As Map`
- `MoveStart`
- `SetNextID`
- `ADD_ORDER_BY_UPDATED_AT As SDUIPocketBase`
- `ADD_ORDER_BY_CREATED_AT As SDUIPocketBase`
- `USER_REVOKE_GOOGLE_TOKEN`
- `USER_AUTH_WITH_GOOGLE As profileType`
- `SchemaClear`
- `RemoveField(fldName As String)`
- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `SELECT_TO_VIEW(nameOf As String)`
- `SELECT_TO_VIEW_ONLY(nameOf As String)`
- `orderBy(fldNames As List) As SDUIPocketBase`
- `groupBy(fldNames As List) As SDUIPocketBase`
- `orderByDesc(fldNames As List) As SDUIPocketBase`
- `selectFields(fldNames As List) As SDUIPocketBase`
- `whereEqual(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereEqual(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereGreaterThan(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereGreaterThan(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereLike(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereLike(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereNotLike(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereNotLike(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereLessThan(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereLessThan(fldName As String, fldValue As Object) As SDUIPocketBase`
- `whereBetween(fldName As String, fldStart As Object, fldEnd As Object) As SDUIPocketBase`
- `whereNotEqual(fldName As String, fldValue As Object) As SDUIPocketBase`
- `OrWhereNotEqual(fldName As String, fldValue As Object) As SDUIPocketBase`
- `SetAuthorizationBearerToken(sToken As String)`
- `CREATE_VIEW(nameOf As String, qry As String)`

## SDUIPouchDB

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, EventName As String, DataBase As String, TableName As String)`
- `setTableName(s As String)`
- `getTableName As String`
- `setIncludeDesignLocal(b As Boolean)`
- `getIncludeDesignLocal As Boolean`
- `setIncludeDocs(b As Boolean)`
- `getIncludeDocs As Boolean`
- `setIncludeAttachments(b As Boolean)`
- `getIncludeAttachments As Boolean`
- `setAutoKeys(b As Boolean)`
- `getAutoKeys As Boolean`
- `MoveStart`
- `orderBy(fldNames As List) As SDUIPouchDB`
- `orderByDesc(fldNames As List) As SDUIPouchDB`
- `selectFields(fldNames As List) As SDUIPouchDB`
- `whereEqual(fldName As String, fldValue As Object) As SDUIPouchDB`
- `whereGreaterThan(fldName As String, fldValue As Object) As SDUIPouchDB`
- `whereGreaterThanEqualTo(fldName As String, fldValue As Object) As SDUIPouchDB`
- `whereLike(fldName As String, fldValue As Object) As SDUIPouchDB`
- `SetNextID`
- `ConnectRemote(xHost As String, xPort As String, xUserName As String, xPassword As String, xDBName As String, xTableName As String)`
- `Sync(bLive As Boolean, bRetry As Boolean) As RelaxSync`
- `GetAffectedID`
- `NextID As String`
- `Info As Map`
- `COUNT_ALL As Int`
- `COMPACT`
- `WATCH_CHANGES(sinceWhen As String, live As Boolean, includedocs As Boolean)`
- `CREATE As String`
- `SELECT_RANGE(range As String)`
- `READ(docID As String) As Map`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `ContainsField(fldName As String, id As String) As Boolean`
- `GetKeyValues(bHasNothing As Boolean, k As String, v As String) As Map`
- `ContainsKey(id As String) As Boolean`
- `READ_BY_STRING_FIELDS(fldName As String, fldValue As Object, theseFlds As List) As Map`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `READ_ID_BY(fldName As String, fldValue As String) As String`
- `READ_FIELDS(fldValue As Object, theseFlds As List) As Map`
- `SetRecordAt(pos As Int, rec As Map)`
- `GetImage(fld As String) As String`
- `DELETE(docID As String) As Boolean`
- `PURGE(docID As String) As Boolean`
- `UPDATE As String`
- `UPDATE_BULK(nrecs As List)`
- `DELETE_BULK(nrecs As List)`
- `CREATE_BULK(nrecs As List)`
- `SELECT_ALL`
- `FirstRecord As Map`
- `GetIndexes As Map`
- `CreateIndexes(idName As String, xFields As List) As Map`
- `CreateMultipleIndexes(xFields As List)`
- `CreateIndex(idxName As String) As Map`
- `SELECT_WHERE1 As List`
- `SetRecords(lst As List)`
- `SetRecordAsIs(rec As Map)`
- `SELECT_WHERE`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `CLEAR_WHERE`
- `ADD_FIELDS(flds As List)`
- `ADD_FIELD(fld As String)`
- `ADD_ORDER_BY(fld As String)`
- `ADD_ORDER_BY_DESC(fld As String)`
- `ADD_WHERE(fld As String, operator As String, value As Object)`
- `CLOSE`
- `GetRecordsCount As Int`
- `SchemaAddBlob(bools As List)`
- `SchemaAddBoolean(bools As List)`
- `SchemaAddDouble(bools As List)`
- `SchemaAddFloat(bools As List)`
- `SchemaAddText(bools As List)`
- `SchemaAddInt(bools As List)`
- `SchemaAddField(fldName As String, fldType As String)`
- `SchemaClear`
- `PrepareRecord`
- `SetRecord(rec As Map)`
- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `RecordFromMap(sm As Map)`
- `getFields As List`
- `setFields(tflds As List)`
- `SetField(fldName As String, fldValue As Object)`
- `SetFieldAttachment(fileName As String, mimeType As String, base64Data As String)`
- `PutAttachment(sid As String, fileName As String, base64Data As String, mimeType As String) As Map`
- `GetAttachment(sid As String, fileName As String) As Map`
- `NextRow As Boolean`
- `setPosition(pos As Int)`
- `SchemaAddLongText1(b As String)`
- `SchemaAddLongText(bools As List)`
- `SchemaAddFile(bools As List)`
- `SchemaAddFile1(b As String)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `IsRecordValid(m As Map, props As List) As Boolean`
- `whereLessThanEqualTo(fldName As String, fldValue As Object) As SDUIPouchDB`
- `whereLessThan(fldName As String, fldValue As Object) As SDUIPouchDB`
- `whereBetween(fldName As String, fldStart As Object, fldEnd As Object) As SDUIPouchDB`
- `whereNotEqual(fldName As String, fldValue As Object) As SDUIPouchDB`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `DELETE_BY(fldName As String, fldValue As String) As Boolean`
- `deleteWhere(priKey As String, whereMap As Map, whereOps As List) As Boolean`
- `DELETE_WHERE`
- `GetRecord(pos As Int) As Map`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `PutRecursive(data As Map, path As String, value As Object)`
- `PutRecursiveDelim(data As Map, path As String, value As Object, delim As String)`
- `GetRecursive(data As Map, path As String) As Object`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SchemaAddBoolean1(b As String)`
- `SchemaAddDouble1(b As String)`
- `SchemaAddInt1(b As String)`
- `SchemaAddText1(b As String)`
- `SetSchemaFromDataModel(models As Map)`
- `SetFieldsFromDataModel(models As Map)`
- `RemoveFields(themFields As List)`
- `SchemaAddIndex(idxName As String, bUnique As Boolean)`
- `SchemaAddIndexes(idxNames1 As List)`
- `SchemaAddUniqueIndexes(idxNames1 As List)`

## SDUIRestApi

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, eventName As String, url As String, sTableName As String)`
- `InitializeApiKey(Module As Object, eventName As String, url As String, sTableName As String, apiKey As String)`
- `setDBName(s As String)`
- `getDBName As String`
- `EscapeField(f As String) As String`
- `CreateTable As String`
- `CREATE_TABLE`
- `GetAffectedID`
- `SchemaAddLongText1(b As String) As SDUIRestApi`
- `SchemaAddLongText(bools As List) As SDUIRestApi`
- `SetLimit(s As String)`
- `SchemaClear As SDUIRestApi`
- `SchemaAddIndex(idxName As String, bUnique As Boolean)`
- `SchemaAddIndexes(idxNames1 As List)`
- `SchemaAddUniqueIndexes(idxNames1 As List)`
- `SchemaAddBoolean(bools As List) As SDUIRestApi`
- `SchemaAddBoolean1(b As String) As SDUIRestApi`
- `SchemaAddDouble1(b As String) As SDUIRestApi`
- `SchemaAddDouble(bools As List) As SDUIRestApi`
- `SchemaAddFloat1(b As String) As SDUIRestApi`
- `SchemaAddFloat(bools As List) As SDUIRestApi`
- `SchemaAddText1(b As String) As SDUIRestApi`
- `SchemaAddText(bools As List) As SDUIRestApi`
- `SchemaAddInt1(b As String) As SDUIRestApi`
- `SchemaAddInt(bools As List) As SDUIRestApi`
- `SetSchemaFromDataModel1(sourceTable As String, models As Map)`
- `SetSchemaFromDataModel(models As Map)`
- `SchemaAddBlob(bools As List) As SDUIRestApi`
- `SchemaAddFile(bools As List) As SDUIRestApi`
- `SchemaAddFile1(b As String) As SDUIRestApi`
- `SchemaAddBlob1(b As String) As SDUIRestApi`
- `SchemaAddNumber(bools As List) As SDUIRestApi`
- `SchemaAddNumber1(b As String) As SDUIRestApi`
- `SELECT_ALL As List`
- `CREATE As Map`
- `DELETE(id As String) As Boolean`
- `DELETE_MULTIPLE(items As List) As Boolean`
- `UPDATE As String`
- `UPDATE_WHERE As String`
- `READ(id As String) As Map`
- `READ_BY(fldName As String, fldValue As Object) As Map`
- `READ_BY_STRING(fldName As String, fldValue As Object) As Map`
- `READ_ID_BY_STRING(fldName As String, fldValue As String) As String`
- `READ_ID_BY(fldName As String, fldValue As String) As String`
- `ContainsKey(id As String) As Boolean`
- `ContainsField(fldName As String, id As String) As Boolean`
- `ListKeys As List`
- `DELETE_ALL`
- `GetKeyValues(bHasNothing As Boolean, k As String, v As String) As Map`
- `GetKeyValuesFromList(source As List, bHasNothing As Boolean, k As String, v As String) As Map`
- `CREATE_OR_UPDATE As String`
- `CREATE_OR_UPDATE_BY_FIELD(fldName As String) As String`
- `GET_ID_BY_FIELD(fldName As String, fldValue As String) As String`
- `UPDATE_BY_STRING(fldName As String, fldValue As String) As String`
- `UPDATE_BY(fldName As String, fldValue As String) As String`
- `SetField(fldName As String, fldValue As Object) As SDUIRestApi`
- `RemoveField(fldName As String)`
- `FirstRecord As Map`
- `RecordFromMap(sm As Map)`
- `CLEAR_WHERE As SDUIRestApi`
- `Reset As SDUIRestApi`
- `ADD_FIELD(fld As String) As SDUIRestApi`
- `ADD_JOIN(fld As String) As SDUIRestApi`
- `ADD_FIELDS(fields As List) As SDUIRestApi`
- `ADD_WHERE(fld As String, operator As String, value As Object) As SDUIRestApi`
- `ADD_WHERE_STRING(fld As String, operator As String, value As Object) As SDUIRestApi`
- `WHERE_OR(pos As Int) As SDUIRestApi`
- `WHERE_AND(pos As Int) As SDUIRestApi`
- `ADD_ORDER_BY(fld As String) As SDUIRestApi`
- `ADD_ORDER_BY_DESC(fld As String) As SDUIRestApi`
- `NextRow As Boolean`
- `SetRecord(rec As Map)`
- `DELETE_BY(fldName As String, fldValue As String)`
- `DELETE_BY_STRING(fldName As String, fldValue As String)`
- `DELETE_WHERE`
- `ExistsByString(fldName As String, fldValue As Object) As Boolean`
- `Exists(fldName As String, fldValue As Object) As Boolean`
- `ExistsWhere(where As Map) As Boolean`
- `SELECT_WHERE As List`
- `SELECT_WHERE1 As List`
- `NextID As String`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetImage(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveStart`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`
- `deleteWhere(priKey As String, whereMap As Map, whereOps As List) As Boolean`
- `findWhere(whereMap As Map, whereOps As List) As List`
- `findWhereOrderBy(whereMap As Map, whereOps As List, orderBy As List) As List`
- `SetRecordAsIs(rec As Map)`
- `ADD_ORDER_BY_UPDATED_AT As SDUIRestApi`
- `ADD_ORDER_BY_CREATED_AT As SDUIRestApi`
- `COUNT_ALL As Int`
- `GetRecordsCount As Int`
- `SELECT_RAW(query As String) As List`
- `GetDataModels As Map`
- `SelectDistinctWhere(tblfields As List, tblWhere As Map, operators As List, orderBy As List) As List`
- `ShowDatabases As List`
- `DATABASE_EXISTS As Boolean`
- `DELETE_TABLE(stableName As String) As Boolean`
- `TABLE_EXISTS(tblName As String) As Boolean`
- `ShowTableNames(Dbase As String) As List`
- `ShowIndexes(Dbase As String) As List`
- `ShowForeignKeys(Dbase As String) As List`

## SDUISQLiteBrowser

### Events

- `Ready`
- `Error(Task As string, Message As String)`
- `Complete(Task As string)`

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize(Module As Object, EventName As String, fileName As String)`
- `OpenDatabase`
- `setTableName(s As String)`
- `getTableName As String`
- `ExecQueryResult(qry As String)`
- `SELECT_TABLES`
- `TABLE_SCHEMA(tblName As String)`
- `TABLE_INDEX_LIST(tblName As String)`
- `TABLE_INDEX_INFO(idxName As String)`
- `TABLE_FOREIGN_KEY_LIST(tblName As String)`
- `TABLE_COUNT(tblName As String)`
- `TABLE_SUM(tblName As String, fldName As String)`
- `SELECT_ALL(tblName As String)`
- `CLEAR_WHERE`
- `ADD_FIELD(fld As String)`
- `ADD_FIELDS(fields As List)`
- `ADD_WHERE(fld As String, operator As String, value As Object)`
- `ADD_ORDER_BY(fld As String)`
- `SetField(fldName As String, fldValue As Object)`
- `RecordFromMap(sm As Map)`
- `FirstRecord As Map`
- `NextRow As Boolean`
- `SchemaClear`
- `SetRecord(rec As Map)`
- `PrepareRecord`
- `setPosition(pos As Int)`
- `getPosition As Int`
- `GetInt(fld As String) As Int`
- `GetLong(fld As String) As Long`
- `GetString(fld As String) As String`
- `GetBoolean(fld As String) As Boolean`
- `GetDouble(fld As String) As Double`
- `GetRecord(pos As Int) As Map`
- `MoveFirst`
- `MoveLast`
- `MovePrevious`
- `MoveNext`

## SithasoDaisy5

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `Initialize`

## UIShared

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `CreateList As List`
- `RandomTimeBetween(StartTime As String, EndTime As String) As String`
- `DateIconv(InputDate As String) As Long`
- `DateOconv(PickDays As Long, OutputFormat As String) As String`
- `GetDeviceSizes(varOffsets As String) As Map`
- `ExcelColumnName(n As Int) As String`
- `ExcelColumnIndex(ColumnName As String) As Int`
- `ExtractDateOfBirthFromRSAID(IDNumber As String) As String`
- `ListAddUnique(lst As List, item As String)`
- `PlayAudio(af As String)`
- `AddCode(cd As StringBuilder, cl As String)`
- `SearchList(lst As List, key As String, value As String) As Int`
- `JoinQuote(delimiter As String, lst As List) As String`
- `CopyMapByKeys(source As Map, keys As List) As Map`
- `ExtractFirstWords(input As String, numwords As Int) As String`
- `CDbl(o As String) As Double`
- `Len(Text As String) As Int`
- `PadRight(Value As String, MaxLen As Int, PadChar As String) As String`
- `Initialize(self As Object)`
- `Focus(mElement As BANanoElement)`
- `FocusByID(sID As String)`
- `SetReadOnly(mElement As BANanoElement, b As Boolean)`
- `SetNoArrows(mElement As BANanoElement)`
- `GetElementByID(sID As String) As BANanoElement`
- `GetElementObjectByID(sID As String) As BANanoObject`
- `EnsureVisibleByID(sID As String)`
- `RemoveElementByID(sID As String)`
- `SetProps(props As Map)`
- `BuildExAttributes As String`
- `BuildExStyle As String`
- `GetMonthName3(sMonth As String) As String`
- `GetHexColor(Color As String, Intensity As String) As String`
- `FixColor(prefix As String, v As String) As String`
- `BuildExClass As String`
- `BuildStyles(o As Map) As String`
- `SetParentID(s As String)`
- `GetParentID As String`
- `SetBorderRadius(mElement As BANanoElement, s As String)`
- `GetBorderRadius As String`
- `SetBorderWidth(mElement As BANanoElement, s As String)`
- `GetBorderWidth As String`
- `SetBorderStyle(mElement As BANanoElement, s As String)`
- `GetBorderStyle As String`
- `SetBorderColorStyle(mElement As BANanoElement, s As String)`
- `SetBorderColor(mElement As BANanoElement, s As String)`
- `SetBorderColorByID(sID As String, s As String)`
- `GetBorderColor As String`
- `SetSize(mElement As BANanoElement, sizeName As String, prefix As String, s As String)`
- `SetGap(mElement As BANanoElement, s As String)`
- `SetSizeByID(sID As String, sizeName As String, prefix As String, s As String)`
- `SetColor(mElement As BANanoElement, colorName As String, prefix As String, s As String)`
- `SetColumns(mElement As BANanoElement, s As String)`
- `SetGridCols(mElement As BANanoElement, s As String)`
- `GetColor As String`
- `SetColorByID(sID As String, colorName As String, prefix As String, s As String)`
- `SetColorStyle(mElement As BANanoElement, s As String)`
- `SetColorStyleByID(sID As String, s As String)`
- `SetBackgroundColorStyle(mElement As BANanoElement, s As String)`
- `SetBackgroundColorStyleByID(sID As String, s As String)`
- `SetBackgroundColor(mElement As BANanoElement, s As String)`
- `RemoveBackgroundColor(mElement As BANanoElement)`
- `RemoveBackgroundColorByID(sID As String)`
- `GetBackgroundColor As String`
- `SetTextColor(mElement As BANanoElement, s As String)`
- `SetCheckedColor(mElement As BANanoElement, s As String)`
- `SetCheckedColorByID(sID As String, s As String)`
- `SetCheckedTextColor(mElement As BANanoElement, s As String)`
- `SetCheckedTextColorByID(sID As String, s As String)`
- `UpdateClassByID(sID As String, k As String, v As String)`
- `RemoveClassByID(sID As String, s As String)`
- `SetBackgroundColorByID(sID As String, s As String)`
- `SetTextColorByID(sID As String, s As String)`
- `SetButtonImageSize(mElement As BANanoElement, s As String)`
- `SetButtonImageSizeByID(sID As String, s As String)`
- `SetTextSizeByID(sID As String, s As String)`
- `SetMaskByID(sID As String, s As String)`
- `SetRoundedByID(sID As String, s As String)`
- `SetRoundedBoxByID(sID As String, b As Boolean)`
- `SetRingColorByID(sID As String, s As String)`
- `SetTextByID(sID As String, s As String)`
- `SetRingColor(mElement As BANanoElement, s As String)`
- `SetMask(mElement As BANanoElement, s As String)`
- `SetRounded(mElement As BANanoElement, s As String)`
- `SetRoundedTL(mElement As BANanoElement, s As String)`
- `SetRoundedTR(mElement As BANanoElement, s As String)`
- `SetRoundedBR(mElement As BANanoElement, s As String)`
- `SetRoundedBL(mElement As BANanoElement, s As String)`
- `SetRoundedBox(mElement As BANanoElement, b As Boolean)`
- `SetShadow(mElement As BANanoElement, s As String)`
- `SetShadowByID(sID As String, s As String)`
- `SetRoundedTLByID(sID As String, s As String)`
- `SetRoundedTRByID(sID As String, s As String)`
- `SetRoundedBLByID(sID As String, s As String)`
- `SetRoundedBRByID(sID As String, s As String)`
- `SetTextSize(mElement As BANanoElement, s As String)`
- `GetTextColor As String`
- `AddVisibleDT(b As Boolean)`
- `AddClassDT(sclsName As String)`
- `UpdateClassDT(className As String, sclsName As String)`
- `AddClass(mElement As BANanoElement, s As String)`
- `AddClassList(mElement As BANanoElement, lst As List)`
- `AddStyleMap(mElement As BANanoElement, ms As Map)`
- `ClearByID(sID As String)`
- `Clear(mElement As BANanoElement)`
- `Append(mElement As BANanoElement, sContent As String)`
- `AppendByID(sID As String, sContent As String)`
- `SetHTML(mElement As BANanoElement, sContent As String)`
- `SetHTMLByID(sID As String, sContent As String)`
- `GetHTML As String`
- `SetAttributes(mElement As BANanoElement, s As String)`
- `SetAttributesByID(sID As String, s As String)`
- `GetAttributes As String`
- `SetPositionByID(sID As String, s As String)`
- `SetPosition(mElement As BANanoElement, s As String)`
- `GetPosition As String`
- `SetPaddingAXYTBLR(mElement As BANanoElement, s As String)`
- `SetPaddingAXYTBLRByID(sID As String, s As String)`
- `GetPaddingAXYTBLR As String`
- `SetMarginAXYTBLR(mElement As BANanoElement, s As String)`
- `SetMarginAXYTBLRByID(sID As String, s As String)`
- `GetMarginAXYTBLR As String`
- `SetClasses(mElement As BANanoElement, s As String)`
- `SetClassesByID(sID As String, s As String)`
- `GetClasses As String`
- `SetPositionStyle(mElement As BANanoElement, s As String)`
- `GetPositionStyle As String`
- `SetStyles(mElement As BANanoElement, s As String)`
- `SetStylesByID(sID As String, s As String)`
- `GetStyles As String`
- `SetVisible(mElement As BANanoElement, bVisible As Boolean)`
- `SetCursorPointer(mElement As BANanoElement)`
- `SetCursorPointerByID(sID As String)`
- `Show(sID As String)`
- `Hide(sID As String)`
- `SetVisibleByID(sID As String, b As Boolean)`
- `OnEventMethod(mElement As BANanoElement, event As String, Module As Object, MethodName As String)`
- `OnEventMethodByID(sID As String, event As String, CallBack As Object, MethodName As String)`
- `OnEventByID(sID As String, event As String, CallBack As Object, MethodName As String)`
- `OnEvent(mElement As BANanoElement, event As String, CallBack As Object, MethodName As String)`
- `GetVisible(mElement As BANanoElement) As Boolean`
- `SetEnabled(mElement As BANanoElement, bEnabled As Boolean)`
- `SetEnabledByID(sID As String, bEnabled As Boolean)`
- `SetButtonEnabledByID(sID As String, bEnabled As Boolean)`
- `GetEnabled(mElement As BANanoElement) As Boolean`
- `SetData(mElement As BANanoElement, k As String, v As String)`
- `GetData(mElement As BANanoElement, k As String) As String`
- `RemoveAttr(mElement As BANanoElement, attr As String)`
- `SetStyle(mElement As BANanoElement, k As String, v As String)`
- `SetStyleByID(sID As String, k As String, v As String)`
- `RemoveStyle(mElement As BANanoElement, k As String)`
- `RemoveStyleByID(sID As String, k As String)`
- `GetStyleByID(sID As String, k As String) As String`
- `GetComputedStyleByID(sID As String, k As String) As String`
- `GetComputedStyle(mElement As BANanoElement, k As String) As String`
- `AddStyle(mElement As BANanoElement, k As String, v As String)`
- `AddClassByID(sID As String, k As String)`
- `AddStyleByID(sID As String, k As String, v As String)`
- `AddStyleDT(k As String, v As String)`
- `AddAttr(mElement As BANanoElement, attr As String, text As String)`
- `AddAttrByID(sID As String, k As String, v As String)`
- `SetAttr(mElement As BANanoElement, Attr As String, text As String)`
- `SetAttrByID(sID As String, k As String, v As String)`
- `RemoveAttrByID(sID As String, k As String)`
- `AddAttrDT(attr As String, text As Object)`
- `AddDataAttrDT(attr As String, text As String)`
- `AddDataAttr(mElement As BANanoElement, attr As String, text As String)`
- `SetDataAttrByID(sID As String, k As String, v As String)`
- `GetDataAttr(mElement As BANanoElement, k As String) As String`
- `GetAttr(mElement As BANanoElement, attr As String) As String`
- `GetDataAttrByID(sID As String, attr As String) As String`
- `GetAttrByID(sID As String, attr As String) As String`
- `AddAttrMap(mElement As BANanoElement, ms As Map)`
- `SetIconNameByID(elName As String, scontent As String)`
- `RemoveLastClassByID(sID As String, xClass As String)`
- `RemoveLastClass(mElement As BANanoElement, xattr As String)`
- `UpdateClass(mElement As BANanoElement, rpClass As String, nv As String)`
- `UpdateClassOnly(mElement As BANanoElement, rpClass As String, nv As String)`
- `RemoveClass(mElement As BANanoElement, xtext As String)`
- `RemoveClassList(mElement As BANanoElement, lst As List)`
- `GetOptions(varStyles As String) As List`
- `GetKeyValues(varStyles As String, deCamel As Boolean) As Map`
- `MvField(sValue As String, iPosition As Int, Delimiter As String) As String`
- `StrMid(Text As String, Start As Int) As String`
- `OnChildEvent(child As String, event As String, Module As Object, methodName As String)`
- `SetChecked(mElement As BANanoElement, v As Boolean)`
- `GetChecked(mElement As BANanoElement) As Boolean`
- `SetImage(mElement As BANanoElement, s As String)`
- `SetHeight(mElement As BANanoElement, s As String)`
- `SetHeightResponsive(mElement As BANanoElement, breakpoint As String, s As String)`
- `SetHeightByID(sID As String, s As String)`
- `SetHeightResponsiveByID(sID As String, breakpoint As String, s As String)`
- `SetWidth(mElement As BANanoElement, s As String)`
- `FixIconSize(s As String) As String`
- `SetIconSize(mElement As BANanoElement, s As String)`
- `SetIconColor(mElement As BANanoElement, s As String)`
- `SetIconColorByID(sID As String, s As String)`
- `SetSVGFill(mElement As BANanoElement, s As String)`
- `SetSVGFillByID(sID As String, s As String)`
- `FixIconSizeByButtonSize(s As String) As String`
- `ResizeIconByIDFromButtonSize(sID As String, btnSize As String)`
- `ResizeIconByID(sID As String, sPercentage As String)`
- `SizeIconByID(sID As String, sPercentage As String)`
- `Increment(ival As Int) As Int`
- `Decrement(ival As Int) As Int`
- `PercentOf(cvalue As Int, tvalue As Int) As Double`
- `SetIconSizeByID(sID As String, s As String)`
- `SetIconWidth(mElement As BANanoElement, s As String)`
- `SetIconHeight(mElement As BANanoElement, s As String)`
- `SetIconWidthByID(sID As String, s As String)`
- `SetIconHeightByID(sID As String, s As String)`
- `SetAttrWidthByID(sID As String, s As String)`
- `SetAttrHeightByID(sID As String, s As String)`
- `SetAttrWidth(mElement As BANanoElement, s As String)`
- `SetAttrHeight(mElement As BANanoElement, s As String)`
- `SetWidthResponsive(mElement As BANanoElement, breakpoint As String, s As String)`
- `SetMaxWidthResponsive(mElement As BANanoElement, breakpoint As String, s As String)`
- `SetMaxWidthResponsiveByID(sID As String, breakpoint As String, s As String)`
- `SetMaxHeightResponsiveByID(sID As String, breakpoint As String, s As String)`
- `SetMaxHeightResponsive(mElement As BANanoElement, breakpoint As String, s As String)`
- `SetWidthResponsiveByID(sID As String, breakpoint As String, s As String)`
- `SetMaxHeight(mElement As BANanoElement, s As String)`
- `SetMinHeight(mElement As BANanoElement, s As String)`
- `SetMaxWidth(mElement As BANanoElement, s As String)`
- `SetMinWidth(mElement As BANanoElement, s As String)`
- `SetMaxWidthByID(sID As String, s As String)`
- `SetMaxHeightByID(sID As String, s As String)`
- `SetMinHeightByID(sID As String, s As String)`
- `SetMinWidthByID(sID As String, s As String)`
- `SetWidthByID(sID As String, s As String)`
- `SetImageByID(sID As String, s As String)`
- `GetCheckedByID(sID As String) As Boolean`
- `SetCheckedByID(sID As String, b As Boolean)`
- `ToggleDropDownByID(sID As String)`
- `CloseDropDownByID(sID As String)`
- `OpenDropDownByID(sID As String)`
- `ToggleClassByID(sID As String, sClass As String)`
- `ToggleClass(mElement As BANanoElement, sClass As String)`
- `ToggleByID(sID As String)`
- `Toggle(mElement As BANanoElement)`
- `SetText(mElement As BANanoElement, hx As String)`
- `GetText(mElement As BANanoElement) As String`
- `GetTextByID(sID As String) As String`
- `GetValue(mElement As BANanoElement) As Object`
- `GetValueByID(sID As String) As String`
- `SetValue(mElement As BANanoElement, v As Object)`
- `SetValueByID(sID As String, v As Object)`
- `ResponsiveClass(mElement As BANanoElement, className As String, xs As Boolean, sm As Boolean, md As Boolean, lg As Boolean)`
- `AddTextColorDT(tc As String)`
- `AddBackgroundColorDT(tc As String)`
- `AddSizeDT(prefix As String, tc As String)`
- `AddCenterChildrenDT`
- `AddWidthDT(s As String)`
- `AddMinWidthDT(s As String)`
- `AddMaxWidthDT(s As String)`
- `AddHeightDT(s As String)`
- `AddMaxHeightDT(s As String)`
- `AddMinHeightDT(s As String)`
- `AddColorDT(prefix As String, tc As String)`
- `AddBorderColorDT(tc As String)`
- `AddMaskDT(tc As String)`
- `AddRoundedDT(tc As String)`
- `AddRoundedTLDT(tc As String)`
- `AddRoundedTRDT(tc As String)`
- `AddRoundedBRDT(tc As String)`
- `AddRoundedBLDT(tc As String)`
- `AddRoundedBoxDT`
- `AddShadowDT(s As String)`
- `AddTextSizeDT(tc As String)`
- `AddBackgroundImageDT(s As String)`
- `SetBackgroundImage(mElement As BANanoElement, s As String)`
- `SetBackgroundImageByID(sID As String, s As String)`
- `AddPlacementDT(sprefix As String, sPlacement As String)`
- `SetPlacement(mElement As BANanoElement, sprefix As String, sPlacement As String)`
- `SetIconFillByID(sID As String, s As String)`
- `SetIconFill(mElement As BANanoElement, s As String)`
- `SetPlacementByID(sID As String, sprefix As String, splacement As String)`
- `SetCenterChildren(mElement As BANanoElement, b As Boolean)`
- `SetCenterChildrenByID(sID As String, b As Boolean)`
- `SetField(mElement As BANanoElement, k As String, v As String)`
- `GetField(mElement As BANanoElement, k As String) As String`
- `SetFieldByID(sID As String, k As String, v As String)`
- `GetFieldByID(sID As String, k As String) As String`
- `ProperSubName(vx As String, removePref As Boolean) As String`
- `GetAvatarColor(color As String) As String`
- `GetAvatarTextColor(color As String) As String`
- `GetAvatarColorMap As Map`
- `GetAvatarTextColorMap As Map`
- `ProperCase(myStr As String) As String`
- `MvCount(strMV As String, Delimiter As String) As Int`
- `MvLast(delim As String, value As String) As String`
- `GetRecursive(data As Map, path As String) As Object`
- `DateAdd(mDate As String, HowManyDays As Int) As String`
- `GetDatesBetween(startDate As String, endDate As String) As List`
- `FixColorIntensity(prefix As String, v As String, i As String) As String`
- `LoremIpsum(count As Int) As String`
- `CleanID(s As String) As String`
- `CBool(v As Object) As Boolean`
- `CStr(o As Object) As String`
- `Join(delimiter As String, lst As List) As String`
- `FormatDisplayDate(item As String, sFormat As String) As String`
- `Val(value As String) As String`
- `InStr(sText As String, sFind As String) As Int`
- `FormatDisplayNumber(item As String, sFormat As String) As String`
- `FormatFileSize(Bytes As Float) As String`
- `NiceDate(sdate As String) As String`
- `NiceMonth(sdate As String) As String`
- `NiceYear(sdate As String) As String`
- `NiceTime(stime As String) As String`
- `NiceDateTime(stime As String) As String`
- `NiceMoney(smoney As String) As String`
- `Thousands(smoney As String) As String`
- `NiceFileSize(fsx As String) As String`
- `FixSize(prefix As String, v As String) As String`
- `FixMask(mask As String) As String`
- `FixRounded(s As String) As String`
- `ListToSelectOptionsSort(lst As List) As Map`
- `MapToOptionsString(m As Map) As String`
- `PutRecursive(data As Map, path As String, value As Object)`
- `MvRemoveItems(delim As String, value As String, sitems As String) As String`
- `MapMakeLowerCaseKeys(m As Map) As Map`
- `ListOfMapsKeysToLowerCase(lst As List)`
- `ListToSelectOptions(lst As List) As Map`
- `FixShadow(s As String) As String`
- `CInt(o As Object) As Int`
- `FixOffset(s As String) As String`
- `ListTrimItems(cols As List) As List`
- `StrParseTrim(delim As String, inputString As String) As List`
- `DeCamelCase(st As String) As String`
- `StrParse(delim As String, inputString As String) As List`
- `ListRemoveDuplicates(lst As List, bSort As Boolean) As List`
- `RightSize(v As String) As String`
- `Left(Text As String, xLength As Long) As String`
- `GetAlphaColor(a As String) As String`
- `Initials(FullName As String) As String`
- `InsertCSSRule(selector As String, ostyles As Object)`
- `RemoveCSSRule(selector As String)`
- `ListPaginate(lst As List, pageSize As Int, pageNumber As Int) As Paginate`
- `Alpha(value As String) As String`
- `RemDelim(sValue As String, Delim As String) As String`
- `ListOfMapsToCSV(content As List, quotes As Boolean, delimiter As String, hasHeader As Boolean) As String`
- `InStr1(Text As String, sFind As String) As Int`
- `ShowLoader`
- `HideLoader`
- `ListIndexOf(lst As List, prop As String, value As String) As Int`
- `ShuffleList(pl As List) As List`
- `CamelCase(idName As String) As String`
- `CamelCaseOthers(vx As String) As String`
- `DeCamelCaseSpace(st As String) As String`
- `BeautifyB4X(sc As String) As Boolean`
- `DownloadTextFile(content As String, fileName As String)`
- `PrettierCode(code As String) As String`
- `Space(HM As Int) As String`
- `IsBlockStart(strLine As String) As Boolean`
- `IsBlockEnd(strLine As String) As Boolean`
- `TimeAgo(dt As String) As String`
- `MakeMoney(sValue As String) As String`
- `YYYYMMDD(sdate As String) As String`
- `YYYYMM(sdate As String) As String`
- `TimeNow As String`
- `DateNow As String`
- `DateOnDaysFromToday(days2Add As Int) As String`
- `DateTimeNow As String`
- `DateTimeNowBackUp As String`
- `Now As String`
- `LongDateTimeToday As String`
- `GetWorkingDates(startDate As String, endDate As String) As List`
- `GetWeekEnds(startDate As String, endDate As String) As List`
- `OpenURLTab(url As String)`
- `OpenURLTarget(url As String, target As String)`
- `OpenURLWhatsApp(tel As String)`
- `OpenURLWhatsAppText(tel As String, text As String)`
- `OpenURLTel(tel As String)`
- `GeneratePassword(plength As Int, includeLowercase As Boolean,  includeUppercase As Boolean, includeNumbers As Boolean, includeSpecialChars As Boolean) As String`
- `RunMethodByID(sID As String, sEvent As String)`
- `SetToolTipByID(sID As String, tooltip As String, tooltipPosition As String)`
- `SetToolTip(mElement As BANanoElement, tooltip As String, tooltipPosition As String)`
- `ToKiloBytes(kbSize As Int) As Int`
- `ToBytes(kbSize As Int) As Long`
- `dataURLToBlob(dataURL As String) As Object`
- `dataURLtoFile(dataURL As String, fileName As String) As Object`
- `fileToDataURL(fileObj As Object) As String`
- `CompressBase64(dataURL As String) As String`
- `DeCompressBase64(dataURL As String) As String`
- `GetMonthStartEnd(dateString As String) As List`
- `StrMid1(Text As String, Start As Int, iLength As Int) As String`
- `GetGenderFromRSAID(IDNumber As String) As String`
- `IsValidRSAID_Luhn(IDNumber As String) As Boolean`
- `CalculateAge(birthDateString As String) As Int`
- `DateDiff(dateStr1 As String, dateStr2 As String) As Int`
- `YearDiff(currentDate As String, otherDate As String) As Int`
- `MonthDiff(currentDate As String, otherDate As String) As Int`
- `MinuteDiff(currentDate As String, otherDate As String) As Int`
- `ListSingleQuoteItems(lst As List)`
- `ListDoubleQuoteItems(lst As List)`
- `ListToArrayVariable(lst As List) As String`
- `MvRest(delim As String, svalue As String, startPos As String) As String`
- `ReadTextFileFromAssets(fn As String) As String`
- `ReadJSONFileFromAssets(fn As String) As Object`
- `ReadBase64FileFromAssets(fn As String) As Object`
- `AESEncrypt(v As String, s As String) As String`
- `AESDecrypt(v As String, s As String) As String`
- `GetString(m As Map, fld As String) As String`
- `GetBoolean(m As Map, fld As String) As Boolean`
- `GetInt(m As Map, fld As String) As Int`
- `GetDouble(m As Map, fld As String) As Double`
- `GetLong(m As Map, fld As String) As Long`
- `MapPropertiesToList(m As Map, props As List) As List`
- `MapKeysToList(m As Map) As List`
- `MapValuesToList(m As Map) As List`
- `LoadAssetsOnDemand(Key As String, Items As List)`
- `YearNow As String`
- `MonthNow As String`
- `ConvertMinutesToHours(totalMinutes As Int) As String`
- `ConvertHoursToMinutes(hours As String) As Int`
- `TimeAdd(currentTime As String, minutes2Add As String) As String`
- `TimeAdd1(currentDate As String, currentTime As String, minutes2Add As String) As String`
- `StartOfMonth(mDate As String) As String`
- `StartOfThisMonth As String`
- `EndOfThisMonth As String`
- `EndOfMonth(mDate As String) As String`
- `MonthAdd(mDate As String, HowManyMonths As Int) As String`
- `YearsAdd(mDate As String, HowManyYears As Int) As String`
- `NumberOfDaysBetweenDates(CurrentDate As String, OtherDate As String) As Int`
- `PeriodBetweenInDays(CurrentDate As String, OtherDate As String) As Int`
- `TimeDiff(startTime As String, endTime As String) As String`
- `GetBase64BlackPercentage(base64 As String) As Int`
- `GetActualGradient(source As String) As String`
- `SetLinearGradientByID(sID As String, orientation As String, firstColor As String, secondColor As String)`
- `SetLinearGradient(mElement As BANanoElement, orientation As String, firstColor As String, secondColor As String)`
- `MapLowerKeys(m As Map) As Map`
- `SetBorder(mElement As BANanoElement, width As String, color As String, radius As String)`
- `SetBoxShadowNone(mElement As BANanoElement)`
- `SetBoxShadowInner(mElement As BANanoElement)`
- `SetBoxShadowSM(mElement As BANanoElement)`
- `SetBoxShadowMD(mElement As BANanoElement)`
- `SetBoxShadowLG(mElement As BANanoElement)`
- `SetBoxShadowXL(mElement As BANanoElement)`
- `SetBoxShadow2XL(mElement As BANanoElement)`
- `SetBoxShadow(mElement As BANanoElement)`
- `FieldExists(el As BANanoElement, fldName As String) As Boolean`
- `SetRotate(mElement As BANanoElement, deg As String)`
- `SetColorAndBorder(mElement As BANanoElement, BackGroundColor As String, BorderWidth As String, BorderColor As String, BorderCornerRadius As String)`
- `SetLayout(mElement As BANanoElement, sLeft As String, sTop As String, sWidth As String, sHeight As String)`
- `SetLayoutRadius(mElement As BANanoElement, sLeft As String, stop As String, swidth As String, sheight As String, sradius As String)`
- `CenterHorizontally(mElement As BANanoElement)`
- `CenterVertically(mElement As BANanoElement)`
- `SetRadius(mElement As BANanoElement, radius As String)`
- `SetScale(mElement As BANanoElement, scale As Double)`
- `SetFontSize(mElement As BANanoElement, size As String)`
- `SetOpacity(mElement As BANanoElement, b As Boolean)`
- `SetAlpha(mElement As BANanoElement, v As Double)`
- `SetStyleProperty(mElement As BANanoElement, key As String, value As String)`
- `GetStyleProperty(mElement As BANanoElement, key As String) As Object`
- `SetPadding(mElement As BANanoElement, LeftM As Int, TopM As Int, RightM As Int, BottomM As Int)`
- `SetMargin(mElement As BANanoElement, LeftM As Int, TopM As Int, RightM As Int, BottomM As Int)`
- `GetPaddingLeft(mElement As BANanoElement) As String`
- `GetPaddingTop(mElement As BANanoElement) As String`
- `GetPaddingBottom(mElement As BANanoElement) As String`
- `GetPaddingRight(mElement As BANanoElement) As String`
- `GetMarginLeft(mElement As BANanoElement) As String`
- `GetMarginTop(mElement As BANanoElement) As String`
- `GetMarginBottom(mElement As BANanoElement) As String`
- `GetMarginRight(mElement As BANanoElement) As String`
- `GetTopStyle(mElement As BANanoElement) As String`
- `GetBottomStyle(mElement As BANanoElement) As String`
- `GetLeftStyle(mElement As BANanoElement) As String`
- `GetRightStyle(mElement As BANanoElement) As String`
- `SetTop(mElement As BANanoElement, s As String)`
- `SetLeft(mElement As BANanoElement, s As String)`
- `SetWidth1(mElement As BANanoElement, s As String)`
- `SetHeigh1(mElement As BANanoElement, s As String)`
- `SetColorAnimated(mElement As BANanoElement,duration As Int, FromColor As String, ToColor As String) As BANanoAnimeJS`
- `SetScaleAnimated(mElement As BANanoElement,duration As Int, FromScale As Double, ToScale As Double) As BANanoAnimeJS`
- `SetVisibleAnimated(mElement As BANanoElement,duration As Int, b As Boolean) As BANanoAnimeJS`
- `SetAlphaAnimated(mElement As BANanoElement,duration As Int, dAlpha As Double) As BANanoAnimeJS`
- `SetLayoutAnimated(mElement As BANanoElement, duration As Int, sLeft As String, stop As String, swidth As String, sheight As String) As BANanoAnimeJS`
- `SetLayoutAnimatedRadius(mElement As BANanoElement,duration As Int, sLeft As String, stop As String, swidth As String, sheight As String, sradius As String) As BANanoAnimeJS`
- `SetWidthAnimated(mElement As BANanoElement,duration As Int, width As String) As BANanoAnimeJS`
- `SetHeightAnimated(mElement As BANanoElement,duration As Int, height As String) As BANanoAnimeJS`
- `SetRadiusAnimated(mElement As BANanoElement,duration As Int, radius As String) As BANanoAnimeJS`
- `SetTextSizeAnimated(mElement As BANanoElement,duration As Int, textSize As String) As BANanoAnimeJS`
- `SetLeftAnimated(mElement As BANanoElement,duration As Int, sLeft As String) As BANanoAnimeJS`
- `SetTopAnimated(mElement As BANanoElement,duration As Int, top As String) As BANanoAnimeJS`
- `SetRotationAnimated(mElement As BANanoElement,duration As Int, degrees As Int) As BANanoAnimeJS`
- `ColorToHSL(n As String) As String`
- `ColorToHex(n As String) As String`
- `HexToHSL(h As String) As String`
- `GetHTML1(mElement As BANanoElement) As String`
- `GetHTMLByID(sid As String) As String`
- `GetElementByData(dataattr As String, value As String) As BANanoElement`
- `GetHTMLTemplate(mElement As BANanoElement) As String`
- `CreateCSSRule(className As String, important As Boolean)`
- `ClearCSSRule`
- `AddCSSRuleMap(m As Map)`
- `AddCSSRule(key As String, value As String)`
- `ApplyCSSRule`
- `GetAbbreviations(fullName As String) As String`
- `Json2CreateMap(svalue As String) As String`
- `AddCodeLine(lst As List, cl As String)`
- `BuildCodeLine(lst As List) As String`
- `AddComment(sb1 As StringBuilder, cl As String)`
- `BuildCode(sb1 As StringBuilder) As String`
- `OptionsToMap(opt As String) As Map`
- `Right(Text As String, lLength As Long) As String`
- `Mid(Text As String, Start As Int, lLength As Int) As String`
- `ReplaceString(Text As String, sFind As String, sReplaceWith As String) As String`
- `LCase(Text As String) As String`
- `UCase(Text As String) As String`
- `TrimString(Text As String) As String`
- `InStrRev(Text As String, str As String) As Int`
- `ListSum(lst As List) As String`
- `MvSearch(searchvalues As String,strsearch As String,delim As String) As Int`
- `rgbaToHexAuto(rgba As String) As String`
- `hexToRgba(shex As String) As String`

## modSD5

### Events

_None declared._

### Designer Properties

_None declared._

### Public Methods & Properties

- `NumberFormat2Fix(number As Double, minimumIntegers As Int, maximumFractions As Int, minimumFractions As Int, groupingUsed As Boolean) As Double`
- `Val(InputStr As String) As String`
- `CInt(o As Object) As Int`
- `CleanID(s As String) As String`
- `DOMContentLoaded As String`
- `InitDays`
- `Len(Text As String) As Int`
- `CStr(o As Object) As String`
- `PadRight(Value As String, MaxLen As Int, PadChar As String) As String`
- `InitColors`
- `InitMonths`
- `InitCountries`
- `InitLanguages`
