---@meta
-- =========================================================================
-- 原神·千星奇域 客户端脚本 API 定义
-- 由 gen_library.py 自动生成，请勿手工编辑
-- 文档: https://act.mihoyo.com/ys/ugc/tutorial/detail/mhtakr07vej4
-- =========================================================================

-- ============ 全局变量 ============
---@type Script
script = {}

-- ============ 全局函数 ============
---脚本初始化时调用
function OnInit() end

---脚本启动时调用
function OnStart() end

---脚本启用时调用
function OnEnable() end

---脚本停用时调用
function OnDisable() end

---脚本逐帧更新时调用，不受关卡时停影响
---@param dt number
function OnUpdate(dt) end

---关卡逐帧更新时调用，受关卡时停影响
---@param dt number
function OnLevelUpdate(dt) end

---脚本销毁时调用
function OnDestroy() end

---返回运行时类型名称；用于识别宿主对象
---@param value any
---@return string ret1
function typeof(value) end

---将传入值写入普通级别日志；该函数不阻断运行
---@vararg any
function print(...) end

---将传入值写入错误级别日志；该函数不抛出 Lua 错误，也不阻断运行
---@vararg any
function printerr(...) end

-- ============ 全局表 game ============
game = {}

---将当前客户端控件树按父子层级写入日志
function game.PrintClientUITree() end

---根据已配置的控件模板索引，在 parent 下创建控件实例
---@param controlPrefabIndex integer
---@param parent ClientUIBaseControl
---@return ClientUIBaseControl ret1
function game.InstantiateClientUIControl(controlPrefabIndex, parent) end

---销毁指定客户端控件实例
---@param control ClientUIBaseControl
function game.DestroyClientUIControl(control) end

---按客户端控件运行时ID获取控件
---@param controlId integer
---@return ClientUIBaseControl ret1
function game.GetClientUIControl(controlId) end

---查找名称为 nodeName 的 UI 根控件
---@param nodeName string
---@return ClientUIBaseControl ret1
function game.FindClientUIRoot(nodeName) end

---获取全部 UI 根控件。即实际显示的客户端控件容器画布中的默认容器节点
---@return ClientUIBaseControl[] ret1
function game.GetClientUIRoots() end

---获取 UI 画布宽高
---@return number x
---@return number y
function game.GetUICanvasSize() end

---获取光标 UI 坐标
---@return number x
---@return number y
function game.GetCursorUIPos() end

---获取当前输入设备类型
---@return Device ret1
function game.GetDevice() end

---设置手柄当前聚焦控件
---@param control ClientUIBaseControl
function game.SetControllerFocus(control) end

---获取当前聚焦控件
---@return ClientUIBaseControl ret1
function game.GetControllerFocus() end

---获取左摇杆轴值
---@return number horizontal
---@return number vertical
function game.GetControllerLeftStickAxis() end

---获取右摇杆轴值
---@return number horizontal
---@return number vertical
function game.GetControllerRightStickAxis() end

---按目标字段和持续时间为对象创建补间动画。传入参数分别为传入对象、传入对象的tweenable字段名为键，目标值为值组成的table，持续时间。
---@param object any
---@param tweenDataTable table
---@param duration number
---@return Tween ret1
function game.Tween(object, tweenDataTable, duration) end

---创建空的补间动画序列
---@return TweenSequence ret1
function game.TweenSequence() end

---使用服务器约定的信号名称 signalName 创建服务器信号
---@param signalName string
---@return ServerSignal ret1
function game.ServerSignal(signalName) end

---读取 entityType 和 customVariableName 对应的全局自定义变量，支持复杂变量结构（列表、字典、结构体）
---@param entityType CustomVariableEntityType
---@param customVariableName string
---@return any ret1
function game.GetGlobalCustomVariableValue(entityType, customVariableName) end

---单人模式下设置关卡时停状态； true 开启， false 关闭；不暂停脚本自身
---@param pause boolean
function game.PauseLevelTime(pause) end

---查询是否处于关卡时停
---@return boolean ret1
function game.IsLevelTimePaused() end

---按已配置的音效 ID 播放 2D 音效，并返回音效实例 ID
---@param audioId integer
---@return integer ret1
function game.PlayAudio2D(audioId) end

---停止指定音效实例
---@param audioInstanceId integer
function game.StopAudio(audioInstanceId) end

---查询音效实例是否存活
---@param audioInstanceId integer
---@return boolean ret1
function game.IsAudioAlive(audioInstanceId) end

---获取当前语言
---@return LanguageType ret1
function game.GetLanguageType() end

---获取当前关卡模式
---@return StageMode ret1
function game.GetStageMode() end

---查询当前是否处于测试游玩状态
---@return boolean ret1
function game.IsTestPlay() end

---按已配置的文本映射 ID 获取本地化文本
---@param textMapId string
---@return string ret1
function game.GetText(textMapId) end

-- ============ 全局表 math ============
---判断数值是否为 NaN
---@param n any
---@return boolean ret1
function math.isnan(n) end

---判断数值是否为正负无穷
---@param n any
---@return boolean ret1
function math.isinf(n) end

-- ============ 类定义 ============
---@class ClientUIAnimationControl : ClientUIBaseControl
---@field animationId integer 动效 ID
---@field playSoundEffect boolean 是否播放动效音效
---@field layer UIAnimationLayer 动效层级
ClientUIAnimationControl = {}

---播放界面动效
function ClientUIAnimationControl:PlayAnimation() end

---停止界面动效
function ClientUIAnimationControl:StopAnimation() end

---@class ClientUIBaseControl
---@field alive boolean 控件是否存活
---@field id integer 运行时ID
---@field prefabIndex integer 控件模板索引
---@field active boolean 激活状态； true 时控件可见且挂载脚本逻辑运行， false 时控件不可见且脚本逻辑停止运行。默认为false。
---@field activeInHierarchy boolean 计入全部父级后的实际激活状态
---@field visible boolean 仅控制可见性，不改变激活状态或脚本逻辑运行状态
---@field name string 控件名称
---@field parent ClientUIBaseControl 父控件
---@field anchoredPositionX number 位置、Tweenable
---@field anchoredPositionY number 位置、Tweenable
---@field sizeDeltaX number 大小差异、Tweenable
---@field sizeDeltaY number 大小差异、Tweenable
---@field anchorMinX number 最小锚点、Tweenable
---@field anchorMinY number 最小锚点、Tweenable
---@field anchorMaxX number 最大锚点、Tweenable
---@field anchorMaxY number 最大锚点、Tweenable
---@field pivotX number 中心、Tweenable
---@field pivotY number 中心、Tweenable
---@field localScaleX number 缩放、Tweenable
---@field localScaleY number 缩放、Tweenable
---@field localScaleZ number 缩放、Tweenable
---@field localRotationX number 旋转、Tweenable
---@field localRotationY number 旋转、Tweenable
---@field localRotationZ number 旋转、Tweenable
---@field canControllerFocus boolean 可被手柄导航摇杆聚焦
ClientUIBaseControl = {}

---获取直接子控件
---@return ClientUIBaseControl[] ret1
function ClientUIBaseControl:GetChildren() end

---获取当前控件中名称为 name 的直接子控件
---@param name any
---@return ClientUIBaseControl ret1
function ClientUIBaseControl:GetChild(name) end

---按路径查找子控件
---@param path any
---@return ClientUIBaseControl ret1
function ClientUIBaseControl:FindChild(path) end

---设置激活状态；关闭后控件不可见且挂载脚本逻辑停止运行。
---@param active any
function ClientUIBaseControl:SetActive(active) end

---仅设置可见性，不改变激活状态，也不停止脚本逻辑
---@param visible any
function ClientUIBaseControl:SetVisible(visible) end

---获取同级排序索引；返回值范围为 0 到父控件的子控件数量减一
---@return integer ret1
function ClientUIBaseControl:GetSiblingIndex() end

---设置同级排序索引；index 范围为 0 到父控件的子控件数量减一；数值越大通常越靠后、显示越靠上
---@param index any
---@return boolean ret1
function ClientUIBaseControl:SetSiblingIndex(index) end

---移到同级首位
---@return boolean ret1
function ClientUIBaseControl:SetAsFirstSibling() end

---移到同级末位
---@return boolean ret1
function ClientUIBaseControl:SetAsLastSibling() end

---无父层级时，以画布左下为原点获取位置；存在父层级时，获取与父层级中心的相对偏移。
---@return number x
---@return number y
function ClientUIBaseControl:GetAnchoredPosition() end

---无父层级时，以画布左下为原点设置位置；存在父层级时，设置与父层级中心的相对偏移。
---@param x any
---@param y any
function ClientUIBaseControl:SetAnchoredPosition(x, y) end

---获取大小
---@return number x
---@return number y
function ClientUIBaseControl:GetSizeDelta() end

---设置大小
---@param x any
---@param y any
function ClientUIBaseControl:SetSizeDelta(x, y) end

---获取最小锚点
---@return number x
---@return number y
function ClientUIBaseControl:GetAnchorMin() end

---设置最小锚点
---@param x any
---@param y any
function ClientUIBaseControl:SetAnchorMin(x, y) end

---获取最大锚点
---@return number x
---@return number y
function ClientUIBaseControl:GetAnchorMax() end

---设置最大锚点
---@param x any
---@param y any
function ClientUIBaseControl:SetAnchorMax(x, y) end

---获取中心
---@return number x
---@return number y
function ClientUIBaseControl:GetPivot() end

---设置中心
---@param x any
---@param y any
function ClientUIBaseControl:SetPivot(x, y) end

---获取缩放
---@return number x
---@return number y
---@return number z
function ClientUIBaseControl:GetLocalScale() end

---设置缩放
---@param x any
---@param y any
---@param z any
function ClientUIBaseControl:SetLocalScale(x, y, z) end

---获取旋转
---@return number x
---@return number y
---@return number z
function ClientUIBaseControl:GetLocalRotation() end

---设置旋转
---@param x any
---@param y any
---@param z any
function ClientUIBaseControl:SetLocalRotation(x, y, z) end

---按路径获取挂载脚本
---@param scriptPath any
---@return Script ret1
function ClientUIBaseControl:GetScriptByPath(scriptPath) end

---按脚本映射ID获取脚本
---@param scriptMappingId any
---@return Script ret1
function ClientUIBaseControl:GetScript(scriptMappingId) end

---获取控件上全部脚本
---@return Script[] ret1
function ClientUIBaseControl:GetScripts() end

---注册指定按键事件监听；回调返回 boolean ；移除单个监听时需保留该回调引用。同一个容器中，如果交互按键事件被lua回调响应，并标记为已处理，容器内的其他按键不会也响应此次按键事件
---@param eventType any
---@param callback any
function ClientUIBaseControl:AddKeyEventListener(eventType, callback) end

---移除指定按键事件和回调的监听；回调必须与注册时的引用相同
---@param eventType any
---@param callback any
function ClientUIBaseControl:RemoveKeyEventListener(eventType, callback) end

---移除指定按键事件的全部监听
---@param eventType any
function ClientUIBaseControl:RemoveKeyEventListeners(eventType) end

---移除全部按键事件监听
function ClientUIBaseControl:RemoveAllKeyEventListeners() end

---注册指定手柄导航事件监听
---@param eventType any
---@param callback any
function ClientUIBaseControl:AddNavigationEventListener(eventType, callback) end

---移除指定手柄导航事件和回调的监听
---@param eventType any
---@param callback any
function ClientUIBaseControl:RemoveNavigationEventListener(eventType, callback) end

---移除指定手柄导航事件的全部监听
---@param eventType any
function ClientUIBaseControl:RemoveNavigationEventListeners(eventType) end

---移除全部手柄导航事件监听
function ClientUIBaseControl:RemoveAllNavigationEventListeners() end

---设置指定方向的导航模式和目标控件；目标可以为 nil
---@param navigationDir ControllerNavigationDir
---@param navigationMode ControllerNavigationMode
---@param navigationTarget ClientUIBaseControl?
function ClientUIBaseControl:SetControllerNavigation(navigationDir, navigationMode, navigationTarget) end

---获取指定方向的导航模式和目标控件
---@param navigationDir ControllerNavigationDir
---@return ControllerNavigationMode navigationMode
---@return ClientUIBaseControl navigationTarget
function ClientUIBaseControl:GetControllerNavigation(navigationDir) end

---@class ClientUIContainerControl : ClientUIBaseControl
---@field isolateNavigation boolean 是否隔离手柄导航
---@field disableKeyEventPassthrough boolean 是否屏蔽按键事件穿透
---@field disableCursorEventPassthrough boolean 是否屏蔽区域内点击事件穿透
---@field showCursor boolean 是否显示常驻光标；CursorEvent相关方法都需设置该参数为真后才可正常使用
ClientUIContainerControl = {}

---@class ClientUICursorEventAreaControl : ClientUIBaseControl
---@field raycastTarget boolean 可被光标射线检测
ClientUICursorEventAreaControl = {}

---注册指定光标事件监听；回调接收 CursorEventData
---@param eventType CursorEventType
---@param callback fun(eventData: CursorEventData)
function ClientUICursorEventAreaControl:AddCursorEventListener(eventType, callback) end

---移除指定光标事件和回调的监听
---@param eventType CursorEventType
---@param callback fun(eventData: CursorEventData)
function ClientUICursorEventAreaControl:RemoveCursorEventListener(eventType, callback) end

---移除指定光标事件的全部监听
---@param eventType CursorEventType
function ClientUICursorEventAreaControl:RemoveCursorEventListeners(eventType) end

---移除全部光标事件监听
function ClientUICursorEventAreaControl:RemoveAllCursorEventListeners() end

---按顺序模拟 CursorDown 、 CursorUp 与 CursorClick
function ClientUICursorEventAreaControl:SimulateCursorClick() end

---@class ClientUIFullscreenAnimationControl : ClientUIBaseControl
---@field animationId integer 动效 ID
---@field playSoundEffect boolean 是否播放动效音效
ClientUIFullscreenAnimationControl = {}

---@class ClientUIGridScrollerControl : ClientUIBaseControl
---@field itemCount integer 列表项数量
---@field itemPrefabIndex integer 列表项控件模板索引
---@field raycastTarget boolean 可被光标射线检测
---@field showScrollBar boolean 是否显示滚动条
---@field interactable boolean 是否可交互
---@field scrollDirection ScrollDirection 滚动方向
---@field layoutConstraint ScrollLayoutConstraint 列表项布局约束
---@field layoutConstraintFixedCount number 固定布局时每行或每列的列表项数量
---@field scrollProgress number 滚动进度、Tweenable
ClientUIGridScrollerControl = {}

---刷新列表项并逐项调用回调；刷新回调形式为 fun(control: ClientUIBaseControl, index: integer) ，参数依次为当前列表项控件和列表项索引
---@param itemCount any
---@param refreshCallback any
function ClientUIGridScrollerControl:RefreshItems(itemCount, refreshCallback) end

---获取列表项控件的索引
---@param control any
---@return integer ret1
function ClientUIGridScrollerControl:GetItemIndex(control) end

---获取列表项宽度与高度
---@return number x
---@return number y
function ClientUIGridScrollerControl:GetItemSize() end

---获取列表项的水平与垂直间距
---@return number x
---@return number y
function ClientUIGridScrollerControl:GetItemSpacing() end

---获取内容区域的上、下、左、右内边距
---@return number top
---@return number bottom
---@return number left
---@return number right
function ClientUIGridScrollerControl:GetPadding() end

---滚动到索引为 index 的列表项，并按 scrollAlignType 对齐
---@param index any
---@param scrollAlignType any
function ClientUIGridScrollerControl:ScrollToItemAt(index, scrollAlignType) end

---获取滚动内容在滚动方向上的长度
---@return number ret1
function ClientUIGridScrollerControl:GetContentLength() end

---@class ClientUIImageControl : ClientUIBaseControl
---@field imageSource ImageSource 图片来源
---@field imageId integer 图片 ID
---@field imageColor ColorValue 图片颜色、Tweenable
---@field imageType ImageType 基础或拉伸类型
---@field enableMask boolean 是否启用遮罩
---@field enableSoftEdge boolean 是否启用边缘羽化
---@field softEdgeMode ImageMaskSoftEdgeMode 边缘羽化模式
---@field softEdgeWidthX number 水平边缘羽化宽度、Tweenable
---@field softEdgeWidthY number 垂直边缘羽化宽度、Tweenable
---@field horizontalSoftRange number 水平边缘羽化范围、Tweenable
---@field verticalSoftRange number 垂直边缘羽化范围、Tweenable
---@field reverseMaskArea boolean 是否反转遮罩区域
---@field fillType ImageFillType 当前填充方式
---@field fillHorizontalType ImageFillHorizontalType 水平填充方向
---@field fillVerticalType ImageFillVerticalType 垂直填充方向
---@field fillRadial90Type ImageFillRadial90Type 90度环绕起点
---@field fillRadialType ImageFillRadialType 180度环绕和 360度环绕的起点
---@field fillAmount number 进度
ClientUIImageControl = {}

---设置图片来源与图片 ID
---@param imageSource any
---@param imageId any
function ClientUIImageControl:SetImage(imageSource, imageId) end

---设置水平与垂直边缘羽化宽度
---@param widthX any
---@param widthY any
function ClientUIImageControl:SetSoftEdgeWidth(widthX, widthY) end

---设置为不使用填充
function ClientUIImageControl:SetFillUnused() end

---设置水平填充
---@param fillHorizontalType any
---@param fillAmount any
function ClientUIImageControl:SetFillHorizontal(fillHorizontalType, fillAmount) end

---设置垂直填充
---@param fillVerticalType any
---@param fillAmount any
function ClientUIImageControl:SetFillVertical(fillVerticalType, fillAmount) end

---设置 90度环绕填充
---@param fillRadial90Type any
---@param fillAmount any
function ClientUIImageControl:SetFillRadial90(fillRadial90Type, fillAmount) end

---设置 180度环绕填充
---@param fillRadialType any
---@param fillAmount any
function ClientUIImageControl:SetFillRadial180(fillRadialType, fillAmount) end

---设置 360度环绕填充
---@param fillRadialType any
---@param fillAmount any
function ClientUIImageControl:SetFillRadial360(fillRadialType, fillAmount) end

---@class ClientUIKeyHintControl : ClientUIBaseControl
---@field keyboardKeyCode KeyboardKeyCode 键鼠按键枚举值
---@field controllerKeyCode ControllerKeyCode 手柄按键枚举值
ClientUIKeyHintControl = {}

---@class ClientUIPresetButtonControl : ClientUIBaseControl
---@field interactable boolean 是否可交互
---@field clickAudioId integer 点击音效 ID
---@field raycastTarget boolean 可被光标射线检测
ClientUIPresetButtonControl = {}

---注册指定光标事件监听；回调接收 CursorEventData
---@param eventType any
---@param callback any
function ClientUIPresetButtonControl:AddCursorEventListener(eventType, callback) end

---移除指定光标事件和回调的监听
---@param eventType any
---@param callback any
function ClientUIPresetButtonControl:RemoveCursorEventListener(eventType, callback) end

---移除指定光标事件的全部监听
---@param eventType any
function ClientUIPresetButtonControl:RemoveCursorEventListeners(eventType) end

---移除全部光标事件监听
function ClientUIPresetButtonControl:RemoveAllCursorEventListeners() end

---按顺序模拟 CursorDown 、 CursorUp 与 CursorClick
function ClientUIPresetButtonControl:SimulateCursorClick() end

---@class ClientUIReferenceControl : ClientUIBaseControl
---@field referencedPrefabIndex integer 引用控件模板索引
ClientUIReferenceControl = {}

---@class ClientUITextBoxControl : ClientUIBaseControl
---@field text string 显示文本
---@field fontSize integer 字号，Tweenable
---@field fontColor ColorValue 字色，Tweenable
---@field bgColor ColorValue 背景色，Tweenable
---@field enableOutline boolean 是否启用描边
---@field outlineColor ColorValue 描边色，Tweenable
---@field horizontalAlignment TextHorizontalAlignment 水平对齐
---@field verticalAlignment TextVerticalAlignment 垂直对齐
---@field adaptiveFontSize boolean 字号自适应
---@field minimumFontSize integer 字号自适应的最小字号，Tweenable
ClientUITextBoxControl = {}

---@class ClientUITextWindowControl : ClientUIBaseControl
---@field interactable boolean 是否可交互；与 showScrollBar 同时为 false 时，手柄无法滚动文本视窗
---@field showScrollBar boolean 是否显示滚动条
---@field text string 显示文本
---@field fontSize integer 字号，Tweenable
---@field fontColor ColorValue 字色，Tweenable
---@field bgColor ColorValue 背景色，Tweenable
---@field enableOutline boolean 是否启用描边
---@field outlineColor ColorValue 描边色，Tweenable
---@field horizontalAlignment TextHorizontalAlignment 水平对齐
---@field verticalAlignment TextVerticalAlignment 垂直对齐
---@field adaptiveFontSize boolean 字号自适应
---@field minimumFontSize integer 字号自适应的最小字号，Tweenable
ClientUITextWindowControl = {}

---@class Color
---@operator call fun(r: number, g: number, b: number, a: number?): ColorValue
Color = {}

---由 0–255 RGB 创建颜色
---@param r number
---@param g number
---@param b number
---@return ColorValue ret1
function Color.FromRGB(r, g, b) end

---由 0–255 RGBA 创建颜色； a 可省略或传 nil 。传nil时等同于255（不透明）
---@param r number
---@param g number
---@param b number
---@param a number?
---@return ColorValue ret1
function Color.FromRGBA(r, g, b, a) end

---将颜色拆分为0-255的RGBA四个值
---@param colorValue ColorValue
---@return number r
---@return number g
---@return number b
---@return number a
function Color.ToRGBA(colorValue) end

---@class CursorEventData
---@field dragging boolean 当前是否在拖拽
---@field touchId integer 触点 ID
CursorEventData = {}

---以画布左下角为原点，获取当前屏幕 UI 坐标。坐标比例和布局坐标一致。
---@return number x
---@return number y
function CursorEventData:GetUIPos() end

---获取按下时的屏幕 UI 坐标
---@return number x
---@return number y
function CursorEventData:GetPressUIPos() end

---获取本次事件的屏幕 UI 位移
---@return number x
---@return number y
function CursorEventData:GetUIPosDelta() end

---@class EnumItem
---@field Name string 枚举值名称
---@field FullName string 枚举值完整名称
---@field EnumType string 枚举类型名称
EnumItem = {}

---@class Script
---@field alive boolean 脚本实例是否存活
---@field scriptMappingId integer 脚本映射ID
---@field object any 脚本所挂载的宿主对象
---@field path string 脚本路径
---@field enabled boolean 脚本启用状态
Script = {}

---控制当前脚本的 Tick 更新； false 关闭， true 重新启用
---@param enabled boolean
function Script:EnableUpdate(enabled) end

---按变量名称 paramName 读取当前脚本内对应变量的参数
---@param paramName string
---@return any ret1
function Script:GetParam(paramName) end

---在UI脚本内定义的全局方法（脚本内环境）；调用当前脚本中名称为 funcName 的函数；参数应使用运行时支持的可传递类型
---@param funcName string
---@vararg any
function Script:Invoke(funcName, ...) end

---注册 signalName 对应的服务器信号监听；回调参数依次为信号名称和信号参数数组
---@param signalName string
---@param callback fun(signalName: string, signalParams: any[])
function Script:RegisterServerSignalHandler(signalName, callback) end

---移除 signalName 对应的服务器信号监听
---@param signalName string
function Script:UnregisterServerSignalHandler(signalName) end

---监听 entityType 和 customVariableName 对应的全局自定义变量变化；回调仅提供实体类型和变量名称，当前值需通过 game.GetGlobalCustomVariableValue 读取
---@param entityType CustomVariableEntityType
---@param customVariableName string
---@param callback fun(entityType: CustomVariableEntityType, customVariableName: string)
function Script:RegisterCustomVariableChangedHandler(entityType, customVariableName, callback) end

---移除 entityType 和 customVariableName 对应的自定义变量监听
---@param entityType CustomVariableEntityType
---@param customVariableName string
function Script:UnregisterCustomVariableChangedHandler(entityType, customVariableName) end

---@class ServerSignal
ServerSignal = {}

---paramType 指定参数类型， paramValue 指定参数值
---@param paramType ParamType
---@param paramValue any
function ServerSignal:AddParam(paramType, paramValue) end

---发送已构建的 服务器信号
function ServerSignal:SendSignal() end

---添加整数参数
---@param intValue integer
function ServerSignal:AddInt(intValue) end

---添加整数列表参数
---@param intListValue integer[]
function ServerSignal:AddIntList(intListValue) end

---添加浮点数参数
---@param floatValue number
function ServerSignal:AddFloat(floatValue) end

---添加浮点数列表参数
---@param floatListValue number[]
function ServerSignal:AddFloatList(floatListValue) end

---添加字符串参数
---@param stringValue string
function ServerSignal:AddString(stringValue) end

---添加字符串列表参数
---@param stringListValue string[]
function ServerSignal:AddStringList(stringListValue) end

---添加三维向量参数；传入以x,y,z为键，目标值为值组成的table
---@param vector3Value table
function ServerSignal:AddVector3(vector3Value) end

---添加三维向量列表参数；传入以x,y,z为键，目标值为值组成的table列表。
---@param vector3ListValue table[]
function ServerSignal:AddVector3List(vector3ListValue) end

---添加布尔值参数
---@param boolValue boolean
function ServerSignal:AddBool(boolValue) end

---添加布尔值列表参数
---@param boolListValue boolean[]
function ServerSignal:AddBoolList(boolListValue) end

---添加 GUID 参数
---@param guidValue integer
function ServerSignal:AddGuid(guidValue) end

---添加 GUID 列表参数
---@param guidListValue integer[]
function ServerSignal:AddGuidList(guidListValue) end

---添加实体参数
---@param entityValue integer
function ServerSignal:AddEntity(entityValue) end

---添加实体列表参数
---@param entityListValue integer[]
function ServerSignal:AddEntityList(entityListValue) end

---添加元件 ID 参数
---@param prefabIdValue integer
function ServerSignal:AddPrefabId(prefabIdValue) end

---添加元件 ID 列表参数
---@param prefabIdListValue integer[]
function ServerSignal:AddPrefabIdList(prefabIdListValue) end

---添加配置 ID 参数
---@param configIdValue integer
function ServerSignal:AddConfigId(configIdValue) end

---添加配置 ID 列表参数
---@param configIdListValue integer[]
function ServerSignal:AddConfigIdList(configIdListValue) end

---@class Tween
Tween = {}

---设置缓动类型并返回当前实例
---@param easeType EaseType
---@return Tween ret1
function Tween:SetEase(easeType) end

---设置 tweenDataTable 中目标值的解释方式； false 表示绝对目标值， true 表示相对当前值的增量
---@param relative boolean
---@return Tween ret1
function Tween:SetRelative(relative) end

---开始播放并返回当前实例
---@return Tween ret1
function Tween:Play() end

---暂停并保留当前进度
function Tween:Pause() end

---从暂停处继续播放
function Tween:Resume() end

---回到初始状态并重新播放
function Tween:Restart() end

---立即切换到结束状态并完成
function Tween:Complete() end

---销毁实例； true 表示先切换到结束状态并触发完成回调， false 表示保持当前状态结束且不触发完成回调
---@param complete boolean
function Tween:Kill(complete) end

---设置全部循环完成后的回调并返回当前实例
---@param onComplete fun()
---@return Tween ret1
function Tween:SetOnComplete(onComplete) end

---设置步骤完成回调并返回当前实例
---@param onStepComplete fun()
---@return Tween ret1
function Tween:SetOnStepComplete(onStepComplete) end

---设置循环次数并返回当前实例；负数表示无限循环
---@param times integer
---@return Tween ret1
function Tween:SetLoops(times) end

---@class TweenSequence
TweenSequence = {}

---在序列末尾接入补间动画补间动画
---@param tween Tween
---@return TweenSequence ret1
function TweenSequence:Append(tween) end

---在序列末尾接入指定秒数的等待时间
---@param interval number
---@return TweenSequence ret1
function TweenSequence:AppendInterval(interval) end

---在序列末尾接入回调
---@param callback fun()
---@return TweenSequence ret1
function TweenSequence:AppendCallback(callback) end

---与当前队尾步骤同时播放；该步骤以最晚结束者为准
---@param tween Tween
---@return TweenSequence ret1
function TweenSequence:Join(tween) end

---在指定时间点插入并行补间动画补间动画
---@param time number
---@param tween Tween
---@return TweenSequence ret1
function TweenSequence:Insert(time, tween) end

---在指定时间点插入回调
---@param time number
---@param callback fun()
---@return TweenSequence ret1
function TweenSequence:InsertCallback(time, callback) end

---开始播放并返回当前实例
---@return TweenSequence ret1
function TweenSequence:Play() end

---暂停序列
function TweenSequence:Pause() end

---继续播放序列
function TweenSequence:Resume() end

---回到初始状态并重新播放
function TweenSequence:Restart() end

---立即完成整个序列
function TweenSequence:Complete() end

---销毁序列； true 表示先完成， false 表示保持当前状态结束
---@param complete boolean
function TweenSequence:Kill(complete) end

---设置整个序列完成回调并返回当前实例
---@param onComplete fun()
---@return TweenSequence ret1
function TweenSequence:SetOnComplete(onComplete) end

---设置步骤完成回调并返回当前实例
---@param onStepComplete fun()
---@return TweenSequence ret1
function TweenSequence:SetOnStepComplete(onStepComplete) end

---设置循环次数并返回当前实例；负数表示无限循环
---@param times integer
---@return TweenSequence ret1
function TweenSequence:SetLoops(times) end

-- ============ 枚举 ============
Enum = {}

---@enum ControllerKeyCode
Enum.ControllerKeyCode = {
    CraftspersonKey1 = "CraftspersonKey1", -- 奇匠按键1
    CraftspersonKey2 = "CraftspersonKey2", -- 奇匠按键2
    CraftspersonKey3 = "CraftspersonKey3", -- 奇匠按键3
    CraftspersonKey4 = "CraftspersonKey4", -- 奇匠按键4
    CraftspersonKey5 = "CraftspersonKey5", -- 奇匠按键5
    CraftspersonKey6 = "CraftspersonKey6", -- 奇匠按键6
    CraftspersonKey7 = "CraftspersonKey7", -- 奇匠按键7
    CraftspersonKey8 = "CraftspersonKey8", -- 奇匠按键8
    CraftspersonKey9 = "CraftspersonKey9", -- 奇匠按键9
    CraftspersonKey10 = "CraftspersonKey10", -- 奇匠按键10
    CraftspersonKey11 = "CraftspersonKey11", -- 奇匠按键11
    CraftspersonKey12 = "CraftspersonKey12", -- 奇匠按键12
    CraftspersonKey13 = "CraftspersonKey13", -- 奇匠按键13
    CraftspersonKey14 = "CraftspersonKey14", -- 奇匠按键14
    SprintKey = "SprintKey", -- 冲刺
    JumpKey = "JumpKey", -- 跳跃
    InteractKey = "InteractKey", -- 拾取/交互
    NormalAttackKey = "NormalAttackKey", -- 普通攻击
    CharacterSkill1Key = "CharacterSkill1Key", -- 角色技能1
    CharacterSkill2Key = "CharacterSkill2Key", -- 角色技能2
    CharacterSkill3Key = "CharacterSkill3Key", -- 角色技能3
    CharacterSkill4Key = "CharacterSkill4Key", -- 角色技能4
    MenuConfirmKey = "MenuConfirmKey", -- 菜单确认
    MenuBackKey = "MenuBackKey", -- 菜单返回
    None = "None", -- 无
}

---@enum ControllerNavigationDir
Enum.ControllerNavigationDir = {
    Up = "Up", -- 向上
    Down = "Down", -- 向下
    Left = "Left", -- 向左
    Right = "Right", -- 向右
}

---@enum ControllerNavigationEventType
Enum.ControllerNavigationEventType = {
    Confirm = "Confirm", -- 确认
    Cancel = "Cancel", -- 取消
    Focus = "Focus", -- 进入聚焦
    LostFocus = "LostFocus", -- 退出聚焦
    RightStickUp = "RightStickUp", -- 右摇杆向上
    RightStickDown = "RightStickDown", -- 右摇杆向下
    RightStickRight = "RightStickRight", -- 右摇杆向右
    RightStickLeft = "RightStickLeft", -- 右摇杆向左
    LeftStickUp = "LeftStickUp", -- 左摇杆向上
    LeftStickDown = "LeftStickDown", -- 左摇杆向下
    LeftStickRight = "LeftStickRight", -- 左摇杆向右
    LeftStickLeft = "LeftStickLeft", -- 左摇杆向左
}

---@enum ControllerNavigationMode
Enum.ControllerNavigationMode = {
    None = "None", -- 无导航
    NearestControl = "NearestControl", -- 导航至最近控件
    Specified = "Specified", -- 导航至指定控件
}

---@enum CursorEventType
Enum.CursorEventType = {
    CursorDown = "CursorDown", -- 光标按下
    CursorUp = "CursorUp", -- 光标抬起
    CursorEnter = "CursorEnter", -- 光标进入检测区域
    CursorExit = "CursorExit", -- 光标离开检测区域
    CursorDrag = "CursorDrag", -- 光标拖拽
    CursorBeginDrag = "CursorBeginDrag", -- 开始拖拽
    CursorEndDrag = "CursorEndDrag", -- 结束拖拽
    CursorClick = "CursorClick", -- 完成点击
}

---@enum CustomVariableEntityType
Enum.CustomVariableEntityType = {
    Level = "Level", -- 关卡
    PlayerSelf = "PlayerSelf", -- 玩家自身
    AvatarSelf = "AvatarSelf", -- 角色自身
}

---@enum Device
Enum.Device = {
    KeyboardAndMouse = "KeyboardAndMouse", -- 键鼠
    Mobile = "Mobile", -- 移动端触屏
    Controller = "Controller", -- 主机手柄
    MobileController = "MobileController", -- 移动端手柄
}

---@enum EaseType
Enum.EaseType = {
    Linear = "Linear", -- 线性
    InSine = "InSine", -- 正弦缓入
    OutSine = "OutSine", -- 正弦缓出
    InOutSine = "InOutSine", -- 正弦缓入缓出
    InQuad = "InQuad", -- 二次缓入
    OutQuad = "OutQuad", -- 二次缓出
    InOutQuad = "InOutQuad", -- 二次缓入缓出
    InCubic = "InCubic", -- 三次缓入
    OutCubic = "OutCubic", -- 三次缓出
    InOutCubic = "InOutCubic", -- 三次缓入缓出
    InQuart = "InQuart", -- 四次缓入
    OutQuart = "OutQuart", -- 四次缓出
    InOutQuart = "InOutQuart", -- 四次缓入缓出
    InQuint = "InQuint", -- 五次缓入
    OutQuint = "OutQuint", -- 五次缓出
    InOutQuint = "InOutQuint", -- 五次缓入缓出
    InExpo = "InExpo", -- 指数缓入
    OutExpo = "OutExpo", -- 指数缓出
    InOutExpo = "InOutExpo", -- 指数缓入缓出
    InCirc = "InCirc", -- 圆形缓入
    OutCirc = "OutCirc", -- 圆形缓出
    InOutCirc = "InOutCirc", -- 圆形缓入缓出
    InBack = "InBack", -- 回弹缓入
    OutBack = "OutBack", -- 回弹缓出
    InOutBack = "InOutBack", -- 回弹缓入缓出
    InElastic = "InElastic", -- 弹性缓入
    OutElastic = "OutElastic", -- 弹性缓出
    InOutElastic = "InOutElastic", -- 弹性缓入缓出
    InBounce = "InBounce", -- 弹跳缓入
    OutBounce = "OutBounce", -- 弹跳缓出
    InOutBounce = "InOutBounce", -- 弹跳缓入缓出
}

---@enum ImageFillHorizontalType
Enum.ImageFillHorizontalType = {
    Left = "Left", -- 从左侧开始
    Right = "Right", -- 从右侧开始
}

---@enum ImageFillRadial90Type
Enum.ImageFillRadial90Type = {
    BottomLeft = "BottomLeft", -- 左下
    TopLeft = "TopLeft", -- 左上
    TopRight = "TopRight", -- 右上
    BottomRight = "BottomRight", -- 右下
}

---@enum ImageFillRadialType
Enum.ImageFillRadialType = {
    Bottom = "Bottom", -- 底部
    Left = "Left", -- 左侧
    Top = "Top", -- 顶部
    Right = "Right", -- 右侧
}

---@enum ImageFillType
Enum.ImageFillType = {
    Unused = "Unused", -- 不使用填充
    Horizontal = "Horizontal", -- 水平
    Vertical = "Vertical", -- 垂直
    Radial90 = "Radial90", -- 90度环绕
    Radial180 = "Radial180", -- 180度环绕
    Radial360 = "Radial360", -- 360度环绕
}

---@enum ImageFillVerticalType
Enum.ImageFillVerticalType = {
    Bottom = "Bottom", -- 从底部开始
    Top = "Top", -- 从顶部开始
}

---@enum ImageMaskSoftEdgeMode
Enum.ImageMaskSoftEdgeMode = {
    Percentage = "Percentage", -- 按比例设置边缘羽化
    Pixel = "Pixel", -- 按像素设置边缘羽化
}

---@enum ImageSource
Enum.ImageSource = {
    StaticReference = "StaticReference", -- 静态引用
    Item = "Item", -- 道具
    Equipment = "Equipment", -- 装备
    Skill = "Skill", -- 技能
    UnitStatus = "UnitStatus", -- 单位状态
    Faction = "Faction", -- 阵营
    Currency = "Currency", -- 货币
    Prefab = "Prefab", -- 元件
}

---@enum ImageType
Enum.ImageType = {
    Basic = "Basic", -- 基础
    Stretch = "Stretch", -- 拉伸
}

---@enum KeyEventType
Enum.KeyEventType = {
    KeyboardCraftspersonKey1Down = "KeyboardCraftspersonKey1Down", -- 键鼠：奇匠按键1（按下）
    KeyboardCraftspersonKey2Down = "KeyboardCraftspersonKey2Down", -- 键鼠：奇匠按键2（按下）
    KeyboardCraftspersonKey3Down = "KeyboardCraftspersonKey3Down", -- 键鼠：奇匠按键3（按下）
    KeyboardCraftspersonKey4Down = "KeyboardCraftspersonKey4Down", -- 键鼠：奇匠按键4（按下）
    KeyboardCraftspersonKey5Down = "KeyboardCraftspersonKey5Down", -- 键鼠：奇匠按键5（按下）
    KeyboardCraftspersonKey6Down = "KeyboardCraftspersonKey6Down", -- 键鼠：奇匠按键6（按下）
    KeyboardCraftspersonKey7Down = "KeyboardCraftspersonKey7Down", -- 键鼠：奇匠按键7（按下）
    KeyboardCraftspersonKey8Down = "KeyboardCraftspersonKey8Down", -- 键鼠：奇匠按键8（按下）
    KeyboardCraftspersonKey9Down = "KeyboardCraftspersonKey9Down", -- 键鼠：奇匠按键9（按下）
    KeyboardCraftspersonKey10Down = "KeyboardCraftspersonKey10Down", -- 键鼠：奇匠按键10（按下）
    KeyboardCraftspersonKey11Down = "KeyboardCraftspersonKey11Down", -- 键鼠：奇匠按键11（按下）
    KeyboardCraftspersonKey12Down = "KeyboardCraftspersonKey12Down", -- 键鼠：奇匠按键12（按下）
    KeyboardCraftspersonKey13Down = "KeyboardCraftspersonKey13Down", -- 键鼠：奇匠按键13（按下）
    KeyboardCraftspersonKey14Down = "KeyboardCraftspersonKey14Down", -- 键鼠：奇匠按键14（按下）
    KeyboardCraftspersonKey15Down = "KeyboardCraftspersonKey15Down", -- 键鼠：奇匠按键15（按下）
    KeyboardCraftspersonKey16Down = "KeyboardCraftspersonKey16Down", -- 键鼠：奇匠按键16（按下）
    KeyboardCraftspersonKey17Down = "KeyboardCraftspersonKey17Down", -- 键鼠：奇匠按键17（按下）
    KeyboardCraftspersonKey18Down = "KeyboardCraftspersonKey18Down", -- 键鼠：奇匠按键18（按下）
    KeyboardCraftspersonKey19Down = "KeyboardCraftspersonKey19Down", -- 键鼠：奇匠按键19（按下）
    KeyboardCraftspersonKey20Down = "KeyboardCraftspersonKey20Down", -- 键鼠：奇匠按键20（按下）
    KeyboardCraftspersonKey21Down = "KeyboardCraftspersonKey21Down", -- 键鼠：奇匠按键21（按下）
    KeyboardCraftspersonKey22Down = "KeyboardCraftspersonKey22Down", -- 键鼠：奇匠按键22（按下）
    KeyboardCraftspersonKey23Down = "KeyboardCraftspersonKey23Down", -- 键鼠：奇匠按键23（按下）
    KeyboardCraftspersonKey24Down = "KeyboardCraftspersonKey24Down", -- 键鼠：奇匠按键24（按下）
    KeyboardCraftspersonKey25Down = "KeyboardCraftspersonKey25Down", -- 键鼠：奇匠按键25（按下）
    KeyboardCraftspersonKey26Down = "KeyboardCraftspersonKey26Down", -- 键鼠：奇匠按键26（按下）
    KeyboardCraftspersonKey27Down = "KeyboardCraftspersonKey27Down", -- 键鼠：奇匠按键27（按下）
    KeyboardCraftspersonKey28Down = "KeyboardCraftspersonKey28Down", -- 键鼠：奇匠按键28（按下）
    KeyboardCraftspersonKey29Down = "KeyboardCraftspersonKey29Down", -- 键鼠：奇匠按键29（按下）
    KeyboardCraftspersonKey30Down = "KeyboardCraftspersonKey30Down", -- 键鼠：奇匠按键30（按下）
    KeyboardCraftspersonKey31Down = "KeyboardCraftspersonKey31Down", -- 键鼠：奇匠按键31（按下）
    KeyboardCraftspersonKey32Down = "KeyboardCraftspersonKey32Down", -- 键鼠：奇匠按键32（按下）
    KeyboardCraftspersonKey33Down = "KeyboardCraftspersonKey33Down", -- 键鼠：奇匠按键33（按下）
    KeyboardCraftspersonKey34Down = "KeyboardCraftspersonKey34Down", -- 键鼠：奇匠按键34（按下）
    KeyboardCraftspersonKey35Down = "KeyboardCraftspersonKey35Down", -- 键鼠：奇匠按键35（按下）
    KeyboardCraftspersonKey36Down = "KeyboardCraftspersonKey36Down", -- 键鼠：奇匠按键36（按下）
    KeyboardCraftspersonKey37Down = "KeyboardCraftspersonKey37Down", -- 键鼠：奇匠按键37（按下）
    KeyboardCraftspersonKey38Down = "KeyboardCraftspersonKey38Down", -- 键鼠：奇匠按键38（按下）
    KeyboardCraftspersonKey39Down = "KeyboardCraftspersonKey39Down", -- 键鼠：奇匠按键39（按下）
    KeyboardCraftspersonKey40Down = "KeyboardCraftspersonKey40Down", -- 键鼠：奇匠按键40（按下）
    KeyboardCraftspersonKey41Down = "KeyboardCraftspersonKey41Down", -- 键鼠：奇匠按键41（按下）
    KeyboardCraftspersonKey42Down = "KeyboardCraftspersonKey42Down", -- 键鼠：奇匠按键42（按下）
    KeyboardCraftspersonKey43Down = "KeyboardCraftspersonKey43Down", -- 键鼠：奇匠按键43（按下）
    KeyboardMoveForwardKeyDown = "KeyboardMoveForwardKeyDown", -- 键鼠：向前移动（按下）
    KeyboardMoveBackwardKeyDown = "KeyboardMoveBackwardKeyDown", -- 键鼠：向后移动（按下）
    KeyboardMoveLeftKeyDown = "KeyboardMoveLeftKeyDown", -- 键鼠：向左移动（按下）
    KeyboardMoveRightKeyDown = "KeyboardMoveRightKeyDown", -- 键鼠：向右移动（按下）
    KeyboardSwitchToWalkOrRunKeyDown = "KeyboardSwitchToWalkOrRunKeyDown", -- 键鼠：切换行走/奔跑状态（按下）
    KeyboardSprintKeyDown = "KeyboardSprintKeyDown", -- 键鼠：冲刺（按下）
    KeyboardJumpKeyDown = "KeyboardJumpKeyDown", -- 键鼠：跳跃（按下）
    KeyboardDropKeyDown = "KeyboardDropKeyDown", -- 键鼠：落下（按下）
    KeyboardOpenShortcutWheelKeyDown = "KeyboardOpenShortcutWheelKeyDown", -- 键鼠：呼出快捷轮盘（按下）
    KeyboardInteractKeyDown = "KeyboardInteractKeyDown", -- 键鼠：拾取/交互（按下）
    KeyboardNormalAttackKeyDown = "KeyboardNormalAttackKeyDown", -- 键鼠：普通攻击（按下）
    KeyboardCharacterSkill1KeyDown = "KeyboardCharacterSkill1KeyDown", -- 键鼠：角色技能1（按下）
    KeyboardCharacterSkill2KeyDown = "KeyboardCharacterSkill2KeyDown", -- 键鼠：角色技能2（按下）
    KeyboardCharacterSkill3KeyDown = "KeyboardCharacterSkill3KeyDown", -- 键鼠：角色技能3（按下）
    KeyboardCharacterSkill4KeyDown = "KeyboardCharacterSkill4KeyDown", -- 键鼠：角色技能4（按下）
    KeyboardCraftspersonKey1Up = "KeyboardCraftspersonKey1Up", -- 键鼠：奇匠按键1（抬起）
    KeyboardCraftspersonKey2Up = "KeyboardCraftspersonKey2Up", -- 键鼠：奇匠按键2（抬起）
    KeyboardCraftspersonKey3Up = "KeyboardCraftspersonKey3Up", -- 键鼠：奇匠按键3（抬起）
    KeyboardCraftspersonKey4Up = "KeyboardCraftspersonKey4Up", -- 键鼠：奇匠按键4（抬起）
    KeyboardCraftspersonKey5Up = "KeyboardCraftspersonKey5Up", -- 键鼠：奇匠按键5（抬起）
    KeyboardCraftspersonKey6Up = "KeyboardCraftspersonKey6Up", -- 键鼠：奇匠按键6（抬起）
    KeyboardCraftspersonKey7Up = "KeyboardCraftspersonKey7Up", -- 键鼠：奇匠按键7（抬起）
    KeyboardCraftspersonKey8Up = "KeyboardCraftspersonKey8Up", -- 键鼠：奇匠按键8（抬起）
    KeyboardCraftspersonKey9Up = "KeyboardCraftspersonKey9Up", -- 键鼠：奇匠按键9（抬起）
    KeyboardCraftspersonKey10Up = "KeyboardCraftspersonKey10Up", -- 键鼠：奇匠按键10（抬起）
    KeyboardCraftspersonKey11Up = "KeyboardCraftspersonKey11Up", -- 键鼠：奇匠按键11（抬起）
    KeyboardCraftspersonKey12Up = "KeyboardCraftspersonKey12Up", -- 键鼠：奇匠按键12（抬起）
    KeyboardCraftspersonKey13Up = "KeyboardCraftspersonKey13Up", -- 键鼠：奇匠按键13（抬起）
    KeyboardCraftspersonKey14Up = "KeyboardCraftspersonKey14Up", -- 键鼠：奇匠按键14（抬起）
    KeyboardCraftspersonKey15Up = "KeyboardCraftspersonKey15Up", -- 键鼠：奇匠按键15（抬起）
    KeyboardCraftspersonKey16Up = "KeyboardCraftspersonKey16Up", -- 键鼠：奇匠按键16（抬起）
    KeyboardCraftspersonKey17Up = "KeyboardCraftspersonKey17Up", -- 键鼠：奇匠按键17（抬起）
    KeyboardCraftspersonKey18Up = "KeyboardCraftspersonKey18Up", -- 键鼠：奇匠按键18（抬起）
    KeyboardCraftspersonKey19Up = "KeyboardCraftspersonKey19Up", -- 键鼠：奇匠按键19（抬起）
    KeyboardCraftspersonKey20Up = "KeyboardCraftspersonKey20Up", -- 键鼠：奇匠按键20（抬起）
    KeyboardCraftspersonKey21Up = "KeyboardCraftspersonKey21Up", -- 键鼠：奇匠按键21（抬起）
    KeyboardCraftspersonKey22Up = "KeyboardCraftspersonKey22Up", -- 键鼠：奇匠按键22（抬起）
    KeyboardCraftspersonKey23Up = "KeyboardCraftspersonKey23Up", -- 键鼠：奇匠按键23（抬起）
    KeyboardCraftspersonKey24Up = "KeyboardCraftspersonKey24Up", -- 键鼠：奇匠按键24（抬起）
    KeyboardCraftspersonKey25Up = "KeyboardCraftspersonKey25Up", -- 键鼠：奇匠按键25（抬起）
    KeyboardCraftspersonKey26Up = "KeyboardCraftspersonKey26Up", -- 键鼠：奇匠按键26（抬起）
    KeyboardCraftspersonKey27Up = "KeyboardCraftspersonKey27Up", -- 键鼠：奇匠按键27（抬起）
    KeyboardCraftspersonKey28Up = "KeyboardCraftspersonKey28Up", -- 键鼠：奇匠按键28（抬起）
    KeyboardCraftspersonKey29Up = "KeyboardCraftspersonKey29Up", -- 键鼠：奇匠按键29（抬起）
    KeyboardCraftspersonKey30Up = "KeyboardCraftspersonKey30Up", -- 键鼠：奇匠按键30（抬起）
    KeyboardCraftspersonKey31Up = "KeyboardCraftspersonKey31Up", -- 键鼠：奇匠按键31（抬起）
    KeyboardCraftspersonKey32Up = "KeyboardCraftspersonKey32Up", -- 键鼠：奇匠按键32（抬起）
    KeyboardCraftspersonKey33Up = "KeyboardCraftspersonKey33Up", -- 键鼠：奇匠按键33（抬起）
    KeyboardCraftspersonKey34Up = "KeyboardCraftspersonKey34Up", -- 键鼠：奇匠按键34（抬起）
    KeyboardCraftspersonKey35Up = "KeyboardCraftspersonKey35Up", -- 键鼠：奇匠按键35（抬起）
    KeyboardCraftspersonKey36Up = "KeyboardCraftspersonKey36Up", -- 键鼠：奇匠按键36（抬起）
    KeyboardCraftspersonKey37Up = "KeyboardCraftspersonKey37Up", -- 键鼠：奇匠按键37（抬起）
    KeyboardCraftspersonKey38Up = "KeyboardCraftspersonKey38Up", -- 键鼠：奇匠按键38（抬起）
    KeyboardCraftspersonKey39Up = "KeyboardCraftspersonKey39Up", -- 键鼠：奇匠按键39（抬起）
    KeyboardCraftspersonKey40Up = "KeyboardCraftspersonKey40Up", -- 键鼠：奇匠按键40（抬起）
    KeyboardCraftspersonKey41Up = "KeyboardCraftspersonKey41Up", -- 键鼠：奇匠按键41（抬起）
    KeyboardCraftspersonKey42Up = "KeyboardCraftspersonKey42Up", -- 键鼠：奇匠按键42（抬起）
    KeyboardCraftspersonKey43Up = "KeyboardCraftspersonKey43Up", -- 键鼠：奇匠按键43（抬起）
    KeyboardMoveForwardKeyUp = "KeyboardMoveForwardKeyUp", -- 键鼠：向前移动（抬起）
    KeyboardMoveBackwardKeyUp = "KeyboardMoveBackwardKeyUp", -- 键鼠：向后移动（抬起）
    KeyboardMoveLeftKeyUp = "KeyboardMoveLeftKeyUp", -- 键鼠：向左移动（抬起）
    KeyboardMoveRightKeyUp = "KeyboardMoveRightKeyUp", -- 键鼠：向右移动（抬起）
    KeyboardSwitchToWalkOrRunKeyUp = "KeyboardSwitchToWalkOrRunKeyUp", -- 键鼠：切换行走/奔跑状态（抬起）
    KeyboardSprintKeyUp = "KeyboardSprintKeyUp", -- 键鼠：冲刺（抬起）
    KeyboardJumpKeyUp = "KeyboardJumpKeyUp", -- 键鼠：跳跃（抬起）
    KeyboardDropKeyUp = "KeyboardDropKeyUp", -- 键鼠：落下（抬起）
    KeyboardOpenShortcutWheelKeyUp = "KeyboardOpenShortcutWheelKeyUp", -- 键鼠：呼出快捷轮盘（抬起）
    KeyboardInteractKeyUp = "KeyboardInteractKeyUp", -- 键鼠：拾取/交互（抬起）
    KeyboardNormalAttackKeyUp = "KeyboardNormalAttackKeyUp", -- 键鼠：普通攻击（抬起）
    KeyboardCharacterSkill1KeyUp = "KeyboardCharacterSkill1KeyUp", -- 键鼠：角色技能1（抬起）
    KeyboardCharacterSkill2KeyUp = "KeyboardCharacterSkill2KeyUp", -- 键鼠：角色技能2（抬起）
    KeyboardCharacterSkill3KeyUp = "KeyboardCharacterSkill3KeyUp", -- 键鼠：角色技能3（抬起）
    KeyboardCharacterSkill4KeyUp = "KeyboardCharacterSkill4KeyUp", -- 键鼠：角色技能4（抬起）
    ControllerCraftspersonKey1Down = "ControllerCraftspersonKey1Down", -- 手柄：奇匠按键1（按下）
    ControllerCraftspersonKey2Down = "ControllerCraftspersonKey2Down", -- 手柄：奇匠按键2（按下）
    ControllerCraftspersonKey3Down = "ControllerCraftspersonKey3Down", -- 手柄：奇匠按键3（按下）
    ControllerCraftspersonKey4Down = "ControllerCraftspersonKey4Down", -- 手柄：奇匠按键4（按下）
    ControllerCraftspersonKey5Down = "ControllerCraftspersonKey5Down", -- 手柄：奇匠按键5（按下）
    ControllerCraftspersonKey6Down = "ControllerCraftspersonKey6Down", -- 手柄：奇匠按键6（按下）
    ControllerCraftspersonKey7Down = "ControllerCraftspersonKey7Down", -- 手柄：奇匠按键7（按下）
    ControllerCraftspersonKey8Down = "ControllerCraftspersonKey8Down", -- 手柄：奇匠按键8（按下）
    ControllerCraftspersonKey9Down = "ControllerCraftspersonKey9Down", -- 手柄：奇匠按键9（按下）
    ControllerCraftspersonKey10Down = "ControllerCraftspersonKey10Down", -- 手柄：奇匠按键10（按下）
    ControllerCraftspersonKey11Down = "ControllerCraftspersonKey11Down", -- 手柄：奇匠按键11（按下）
    ControllerCraftspersonKey12Down = "ControllerCraftspersonKey12Down", -- 手柄：奇匠按键12（按下）
    ControllerCraftspersonKey13Down = "ControllerCraftspersonKey13Down", -- 手柄：奇匠按键13（按下）
    ControllerCraftspersonKey14Down = "ControllerCraftspersonKey14Down", -- 手柄：奇匠按键14（按下）
    ControllerSprintKeyDown = "ControllerSprintKeyDown", -- 手柄：冲刺（按下）
    ControllerJumpKeyDown = "ControllerJumpKeyDown", -- 手柄：跳跃（按下）
    ControllerInteractKeyDown = "ControllerInteractKeyDown", -- 手柄：拾取/交互（按下）
    ControllerNormalAttackKeyDown = "ControllerNormalAttackKeyDown", -- 手柄：普通攻击（按下）
    ControllerCharacterSkill1KeyDown = "ControllerCharacterSkill1KeyDown", -- 手柄：角色技能1（按下）
    ControllerCharacterSkill2KeyDown = "ControllerCharacterSkill2KeyDown", -- 手柄：角色技能2（按下）
    ControllerCharacterSkill3KeyDown = "ControllerCharacterSkill3KeyDown", -- 手柄：角色技能3（按下）
    ControllerCharacterSkill4KeyDown = "ControllerCharacterSkill4KeyDown", -- 手柄：角色技能4（按下）
    ControllerMenuConfirmKeyDown = "ControllerMenuConfirmKeyDown", -- 手柄：菜单确认（按下）
    ControllerMenuBackKeyDown = "ControllerMenuBackKeyDown", -- 手柄：菜单返回（按下）
    ControllerCraftspersonKey1Up = "ControllerCraftspersonKey1Up", -- 手柄：奇匠按键1（抬起）
    ControllerCraftspersonKey2Up = "ControllerCraftspersonKey2Up", -- 手柄：奇匠按键2（抬起）
    ControllerCraftspersonKey3Up = "ControllerCraftspersonKey3Up", -- 手柄：奇匠按键3（抬起）
    ControllerCraftspersonKey4Up = "ControllerCraftspersonKey4Up", -- 手柄：奇匠按键4（抬起）
    ControllerCraftspersonKey5Up = "ControllerCraftspersonKey5Up", -- 手柄：奇匠按键5（抬起）
    ControllerCraftspersonKey6Up = "ControllerCraftspersonKey6Up", -- 手柄：奇匠按键6（抬起）
    ControllerCraftspersonKey7Up = "ControllerCraftspersonKey7Up", -- 手柄：奇匠按键7（抬起）
    ControllerCraftspersonKey8Up = "ControllerCraftspersonKey8Up", -- 手柄：奇匠按键8（抬起）
    ControllerCraftspersonKey9Up = "ControllerCraftspersonKey9Up", -- 手柄：奇匠按键9（抬起）
    ControllerCraftspersonKey10Up = "ControllerCraftspersonKey10Up", -- 手柄：奇匠按键10（抬起）
    ControllerCraftspersonKey11Up = "ControllerCraftspersonKey11Up", -- 手柄：奇匠按键11（抬起）
    ControllerCraftspersonKey12Up = "ControllerCraftspersonKey12Up", -- 手柄：奇匠按键12（抬起）
    ControllerCraftspersonKey13Up = "ControllerCraftspersonKey13Up", -- 手柄：奇匠按键13（抬起）
    ControllerCraftspersonKey14Up = "ControllerCraftspersonKey14Up", -- 手柄：奇匠按键14（抬起）
    ControllerSprintKeyUp = "ControllerSprintKeyUp", -- 手柄：冲刺（抬起）
    ControllerJumpKeyUp = "ControllerJumpKeyUp", -- 手柄：跳跃（抬起）
    ControllerInteractKeyUp = "ControllerInteractKeyUp", -- 手柄：拾取/交互（抬起）
    ControllerNormalAttackKeyUp = "ControllerNormalAttackKeyUp", -- 手柄：普通攻击（抬起）
    ControllerCharacterSkill1KeyUp = "ControllerCharacterSkill1KeyUp", -- 手柄：角色技能1（抬起）
    ControllerCharacterSkill2KeyUp = "ControllerCharacterSkill2KeyUp", -- 手柄：角色技能2（抬起）
    ControllerCharacterSkill3KeyUp = "ControllerCharacterSkill3KeyUp", -- 手柄：角色技能3（抬起）
    ControllerCharacterSkill4KeyUp = "ControllerCharacterSkill4KeyUp", -- 手柄：角色技能4（抬起）
    ControllerMenuConfirmKeyUp = "ControllerMenuConfirmKeyUp", -- 手柄：菜单确认（抬起）
    ControllerMenuBackKeyUp = "ControllerMenuBackKeyUp", -- 手柄：菜单返回（抬起）
}

---@enum KeyboardKeyCode
Enum.KeyboardKeyCode = {
    CraftspersonKey1 = "CraftspersonKey1", -- 奇匠按键1
    CraftspersonKey2 = "CraftspersonKey2", -- 奇匠按键2
    CraftspersonKey3 = "CraftspersonKey3", -- 奇匠按键3
    CraftspersonKey4 = "CraftspersonKey4", -- 奇匠按键4
    CraftspersonKey5 = "CraftspersonKey5", -- 奇匠按键5
    CraftspersonKey6 = "CraftspersonKey6", -- 奇匠按键6
    CraftspersonKey7 = "CraftspersonKey7", -- 奇匠按键7
    CraftspersonKey8 = "CraftspersonKey8", -- 奇匠按键8
    CraftspersonKey9 = "CraftspersonKey9", -- 奇匠按键9
    CraftspersonKey10 = "CraftspersonKey10", -- 奇匠按键10
    CraftspersonKey11 = "CraftspersonKey11", -- 奇匠按键11
    CraftspersonKey12 = "CraftspersonKey12", -- 奇匠按键12
    CraftspersonKey13 = "CraftspersonKey13", -- 奇匠按键13
    CraftspersonKey14 = "CraftspersonKey14", -- 奇匠按键14
    CraftspersonKey15 = "CraftspersonKey15", -- 奇匠按键15
    CraftspersonKey16 = "CraftspersonKey16", -- 奇匠按键16
    CraftspersonKey17 = "CraftspersonKey17", -- 奇匠按键17
    CraftspersonKey18 = "CraftspersonKey18", -- 奇匠按键18
    CraftspersonKey19 = "CraftspersonKey19", -- 奇匠按键19
    CraftspersonKey20 = "CraftspersonKey20", -- 奇匠按键20
    CraftspersonKey21 = "CraftspersonKey21", -- 奇匠按键21
    CraftspersonKey22 = "CraftspersonKey22", -- 奇匠按键22
    CraftspersonKey23 = "CraftspersonKey23", -- 奇匠按键23
    CraftspersonKey24 = "CraftspersonKey24", -- 奇匠按键24
    CraftspersonKey25 = "CraftspersonKey25", -- 奇匠按键25
    CraftspersonKey26 = "CraftspersonKey26", -- 奇匠按键26
    CraftspersonKey27 = "CraftspersonKey27", -- 奇匠按键27
    CraftspersonKey28 = "CraftspersonKey28", -- 奇匠按键28
    CraftspersonKey29 = "CraftspersonKey29", -- 奇匠按键29
    CraftspersonKey30 = "CraftspersonKey30", -- 奇匠按键30
    CraftspersonKey31 = "CraftspersonKey31", -- 奇匠按键31
    CraftspersonKey32 = "CraftspersonKey32", -- 奇匠按键32
    CraftspersonKey33 = "CraftspersonKey33", -- 奇匠按键33
    CraftspersonKey34 = "CraftspersonKey34", -- 奇匠按键34
    CraftspersonKey35 = "CraftspersonKey35", -- 奇匠按键35
    CraftspersonKey36 = "CraftspersonKey36", -- 奇匠按键36
    CraftspersonKey37 = "CraftspersonKey37", -- 奇匠按键37
    CraftspersonKey38 = "CraftspersonKey38", -- 奇匠按键38
    CraftspersonKey39 = "CraftspersonKey39", -- 奇匠按键39
    CraftspersonKey40 = "CraftspersonKey40", -- 奇匠按键40
    CraftspersonKey41 = "CraftspersonKey41", -- 奇匠按键41
    CraftspersonKey42 = "CraftspersonKey42", -- 奇匠按键42
    CraftspersonKey43 = "CraftspersonKey43", -- 奇匠按键43
    MoveForwardKey = "MoveForwardKey", -- 向前移动
    MoveBackwardKey = "MoveBackwardKey", -- 向后移动
    MoveLeftKey = "MoveLeftKey", -- 向左移动
    MoveRightKey = "MoveRightKey", -- 向右移动
    SwitchToWalkOrRunKey = "SwitchToWalkOrRunKey", -- 切换行走/奔跑状态
    SprintKey = "SprintKey", -- 冲刺
    JumpKey = "JumpKey", -- 跳跃
    DropKey = "DropKey", -- 落下
    OpenShortcutWheelKey = "OpenShortcutWheelKey", -- 呼出快捷轮盘
    InteractKey = "InteractKey", -- 拾取/交互
    NormalAttackKey = "NormalAttackKey", -- 普通攻击
    CharacterSkill1Key = "CharacterSkill1Key", -- 角色技能1
    CharacterSkill2Key = "CharacterSkill2Key", -- 角色技能2
    CharacterSkill3Key = "CharacterSkill3Key", -- 角色技能3
    CharacterSkill4Key = "CharacterSkill4Key", -- 角色技能4
    None = "None", -- 无
}

---@enum LanguageType
Enum.LanguageType = {
    LanguageNone = "LanguageNone", -- 未指定
    LanguageEng = "LanguageEng", -- 英语
    LanguageChs = "LanguageChs", -- 简体中文
    LanguageCht = "LanguageCht", -- 繁体中文
    LanguageFra = "LanguageFra", -- 法语
    LanguageDeu = "LanguageDeu", -- 德语
    LanguageSpa = "LanguageSpa", -- 西班牙语
    LanguagePor = "LanguagePor", -- 葡萄牙语
    LanguageRus = "LanguageRus", -- 俄语
    LanguageJpn = "LanguageJpn", -- 日语
    LanguageKor = "LanguageKor", -- 韩语
    LanguageTha = "LanguageTha", -- 泰语
    LanguageVie = "LanguageVie", -- 越南语
    LanguageInd = "LanguageInd", -- 印度尼西亚语
    LanguageTur = "LanguageTur", -- 土耳其语
    LanguageIta = "LanguageIta", -- 意大利语
}

---@enum ParamType
Enum.ParamType = {
    Entity = "Entity", -- 实体
    EntityList = "EntityList", -- 实体列表
    Int = "Int", -- 整数
    IntList = "IntList", -- 整数列表
    Bool = "Bool", -- 布尔值
    BoolList = "BoolList", -- 布尔值列表
    Float = "Float", -- 浮点数
    FloatList = "FloatList", -- 浮点数列表
    String = "String", -- 字符串
    StringList = "StringList", -- 字符串列表
    Vector3 = "Vector3", -- 三维向量
    Vector3List = "Vector3List", -- 三维向量列表
    Guid = "Guid", -- GUID
    GuidList = "GuidList", -- GUID 列表
    ConfigId = "ConfigId", -- 配置 ID
    PrefabId = "PrefabId", -- 元件 ID
    ConfigIdList = "ConfigIdList", -- 配置 ID 列表
    PrefabIdList = "PrefabIdList", -- 元件 ID 列表
}

---@enum ScrollAlignType
Enum.ScrollAlignType = {
    Bottom = "Bottom", -- 底部对齐
    Center = "Center", -- 居中对齐
    Top = "Top", -- 顶部对齐
}

---@enum ScrollDirection
Enum.ScrollDirection = {
    Horizontal = "Horizontal", -- 水平滚动
    Vertical = "Vertical", -- 垂直滚动
}

---@enum ScrollLayoutConstraint
Enum.ScrollLayoutConstraint = {
    AutoWrap = "AutoWrap", -- 自动换行布局
    Fixed = "Fixed", -- 固定行数或列数布局
}

---@enum StageMode
Enum.StageMode = {
    Beyond = "Beyond", -- 超限模式
    Classic = "Classic", -- 经典模式
}

---@enum TextHorizontalAlignment
Enum.TextHorizontalAlignment = {
    Left = "Left", -- 左对齐
    Middle = "Middle", -- 水平居中
    Right = "Right", -- 右对齐
}

---@enum TextVerticalAlignment
Enum.TextVerticalAlignment = {
    Top = "Top", -- 顶部对齐
    Middle = "Middle", -- 垂直居中
    Bottom = "Bottom", -- 底部对齐
}

---@enum UIAnimationLayer
Enum.UIAnimationLayer = {
    AboveAllControls = "AboveAllControls", -- 所有控件之上
    BelowAllControls = "BelowAllControls", -- 所有控件之下
}

-- ============ 类型别名 ============
---颜色值，由 Color(...) 创建
---@alias ColorValue table
