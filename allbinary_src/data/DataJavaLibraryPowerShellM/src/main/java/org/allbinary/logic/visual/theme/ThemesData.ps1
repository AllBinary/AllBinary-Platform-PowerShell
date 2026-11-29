# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme

class ThemesData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static ThemesData() {
        [ThemesData]::instance = [ThemesData]::new().jinit_ThemesData_0()
    }

    [void] initFields_ThemesData() {
        $this.NAME = 'THEMES_NAME'
    }
    static [object] getInstance_0() {
        return [ThemesData]::instance
        return $null
    }
    [object] jinit_ThemesData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThemesData()
        return $this
    }
}


