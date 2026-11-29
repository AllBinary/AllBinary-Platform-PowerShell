# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoData : JObject {
    [object] $NAME = $null
    [object] $IMAGEPATH = $null
    [object] $IMAGEFILENAME = $null
    [object] $IMAGE = $null
    static [object] $instance = $null

    static LogoData() {
        [LogoData]::instance = [LogoData]::new().jinit_LogoData_0()
    }

    [void] initFields_LogoData() {
        $this.NAME = 'LOGO_NAME'
        $this.IMAGEPATH = 'LOGO_IMAGE_PATH'
        $this.IMAGEFILENAME = 'LOGO_IMAGE_FILE_NAME'
        $this.IMAGE = 'LOGO_IMAGE'
    }
    static [object] getInstance_0() {
        return [LogoData]::instance
        return $null
    }
    [object] jinit_LogoData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogoData()
        return $this
    }
}


