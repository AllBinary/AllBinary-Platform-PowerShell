# Generated Code Do Not Modify
# package org.allbinary.globals

class URLGLOBALS : JObject {
    static [object] $urlGlobalsInterface = $null

    static URLGLOBALS() {
        [URLGLOBALS]::urlGlobalsInterface = [AppUrlGlobals]::NULL_APP_URL_GLOBALS
    }

    [void] initFields_URLGLOBALS() {
    }

    [object] jinit_URLGLOBALS_0() {
        $this.jinit_JObject_0()
        $this.initFields_URLGLOBALS()
        return $this
    }
    static [void] init_1($urlGlobalsInterface_l) {
        [URLGLOBALS]::urlGlobalsInterface = $urlGlobalsInterface_l
    }
    static [object] isTestingMode_0() {
        return [URLGLOBALS]::urlGlobalsInterface.isTestingMode_0()
        return $null
    }
    static [object] getWebappPath_0() {
        return [URLGLOBALS]::urlGlobalsInterface.getWebappPath_0()
        return $null
    }
    static [object] getTestHtmlPath_0() {
        return [URLGLOBALS]::urlGlobalsInterface.getTestHtmlPath_0()
        return $null
    }
    static [object] getMainPath_0() {
        return [URLGLOBALS]::urlGlobalsInterface.getMainPath_0()
        return $null
    }
}


