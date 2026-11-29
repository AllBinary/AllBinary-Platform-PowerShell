# Generated Code Do Not Modify
# package org.allbinary.globals

class AppUrlGlobals : UrlGlobalsInterface {
    [object] $path = $null
    static [object] $NULL_APP_URL_GLOBALS = $null

    static AppUrlGlobals() {
        [AppUrlGlobals]::NULL_APP_URL_GLOBALS = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
    }

    [void] initFields_AppUrlGlobals() {
        $this.path = [StringUtil]::getInstance_0().EMPTY_STRING
    }

    [object] jinit_AppUrlGlobals_0() {
        $this.jinit_UrlGlobalsInterface_0()
        $this.initFields_AppUrlGlobals()
        return $this
    }
    [object] isTestingMode_0() {
        return $false
        return $null
    }
    [object] getWebappPath_0() {
        return $this.path
        return $null
    }
    [void] setWebappPath_1($path_l) {
        $this.path = $path_l
        if ((-not (($this.path.endsWith_1("\") -or $this.path.endsWith_1('/'))))) {
            $this.path = ($this.path + "\")
        }
    }
    [object] getTestHtmlPath_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getMainPath_0() {
        return $this.path
        return $null
    }
}


