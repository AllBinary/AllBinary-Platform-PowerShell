# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme

class ThemeData : JObject {
    [object] $NAME = $null
    [object] $PATH = $null
    [object] $PREVIEW_IMAGE_NAME = $null
    [object] $PREVIEW_IMAGE_PATH = $null
    static [object] $instance = $null

    static ThemeData() {
        [ThemeData]::instance = [ThemeData]::new().jinit_ThemeData_0()
    }

    [void] initFields_ThemeData() {
        $this.NAME = 'THEME_NAME'
        $this.PATH = 'THEME_PATH'
        $this.PREVIEW_IMAGE_NAME = 'THEME_PREVIEW_IMAGE_NAME'
        $this.PREVIEW_IMAGE_PATH = 'THEME_PREVIEW_IMAGE_PATH'
    }
    static [object] getInstance_0() {
        return [ThemeData]::instance
        return $null
    }
    [object] jinit_ThemeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThemeData()
        return $this
    }
}


