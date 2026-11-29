# Generated Code Do Not Modify
# package org.allbinary.log

class LOGGING : JObject {
    [object] $name = $null
    static [object] $logging = $null
    static [object] $GRAPHICSPAINT = $null
    static [object] $GRAPHICSCREATION = $null
    static [object] $GRAPHICSDELETION = $null
    static [object] $LOADINGERROR = $null
    static [object] $MENUEVENT = $null
    static [object] $MOUSEEVENT = $null
    static [object] $KEYEVENT = $null
    static [object] $ACTIONEVENT = $null
    static [object] $ADJUSTMENTEVENT = $null
    static [object] $COMPONENTEVENT = $null
    static [object] $CONTAINEREVENT = $null
    static [object] $FOCUSEVENT = $null
    static [object] $HIERARCHYEVENT = $null
    static [object] $INPUTEVENT = $null
    static [object] $INVOCATIONEVENT = $null
    static [object] $ITEMEVENT = $null
    static [object] $PAINTEVENT = $null
    static [object] $TEXTEVENT = $null
    static [object] $WINDOWEVENT = $null

    static LOGGING() {
        [LOGGING]::logging = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        [LOGGING]::GRAPHICSPAINT = [LOGGING]::new().jinit_LOGGING_1('Graphics Paint')
        [LOGGING]::GRAPHICSCREATION = [LOGGING]::new().jinit_LOGGING_1('Graphics Creation')
        [LOGGING]::GRAPHICSDELETION = [LOGGING]::new().jinit_LOGGING_1('Graphics Deletion')
        [LOGGING]::LOADINGERROR = [LOGGING]::new().jinit_LOGGING_1('Loading Error')
        [LOGGING]::MENUEVENT = [LOGGING]::new().jinit_LOGGING_1('Menu Action Event')
        [LOGGING]::MOUSEEVENT = [LOGGING]::new().jinit_LOGGING_1('Mouse Action Event')
        [LOGGING]::KEYEVENT = [LOGGING]::new().jinit_LOGGING_1('Keyboard Action Event')
        [LOGGING]::ACTIONEVENT = [LOGGING]::new().jinit_LOGGING_1('Action Event')
        [LOGGING]::ADJUSTMENTEVENT = [LOGGING]::new().jinit_LOGGING_1('Adjustment Action Event')
        [LOGGING]::COMPONENTEVENT = [LOGGING]::new().jinit_LOGGING_1('Component Action Event')
        [LOGGING]::CONTAINEREVENT = [LOGGING]::new().jinit_LOGGING_1('Container Action Event')
        [LOGGING]::FOCUSEVENT = [LOGGING]::new().jinit_LOGGING_1('Focus Action Event')
        [LOGGING]::HIERARCHYEVENT = [LOGGING]::new().jinit_LOGGING_1('Hierarchy Action Event')
        [LOGGING]::INPUTEVENT = [LOGGING]::new().jinit_LOGGING_1('Input Action Event')
        [LOGGING]::INVOCATIONEVENT = [LOGGING]::new().jinit_LOGGING_1('Invocation Action Event')
        [LOGGING]::ITEMEVENT = [LOGGING]::new().jinit_LOGGING_1('Item Action Event')
        [LOGGING]::PAINTEVENT = [LOGGING]::new().jinit_LOGGING_1('Paint Action Event')
        [LOGGING]::TEXTEVENT = [LOGGING]::new().jinit_LOGGING_1('Text Action Event')
        [LOGGING]::WINDOWEVENT = [LOGGING]::new().jinit_LOGGING_1('Window Action Event')
    }

    [void] initFields_LOGGING() {
    }
    [object] jinit_LOGGING_1($value) {
        $this.jinit_JObject_0()
        $this.initFields_LOGGING()
        $this.name = $value
        [LOGGING]::logging.add_1($value)
        return $this
    }
    static [object] contains_1($logType) {
        return [LOGGING]::logging.contains_1($logType.toString_0())
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


