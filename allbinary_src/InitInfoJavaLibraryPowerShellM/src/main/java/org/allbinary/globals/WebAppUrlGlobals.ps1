# Generated Code Do Not Modify
# package org.allbinary.globals

class WebAppUrlGlobals : UrlGlobalsInterface {
    [object] $path = $null
    [object] $isWebappPathSet = $false

    [void] initFields_WebAppUrlGlobals() {
        $this.isWebappPathSet = $false
    }

    [object] jinit_WebAppUrlGlobals_0() {
        $this.jinit_UrlGlobalsInterface_0()
        $this.initFields_WebAppUrlGlobals()
        return $this
    }
    [object] isTestingMode_0() {
        return [InitInfo]::getInstance_0().isTesting_0()
        return $null
    }
    [object] getWebappPath_0() {
        return $this.path
        return $null
    }
    [void] setWebappPath_1($path_l) {
        $path_l = $path_l
        $this.isWebappPathSet = $true
    }
    [object] getTestHtmlPath_0() {
        return [InitInfo]::getInstance_0().getTestHtmlPath_0()
        return $null
    }
    [object] getMainPath_0() {
        $mainPath = [InitInfo]::getInstance_0().getMainPath_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($mainPath))) {
            return $mainPath
        } elseif ($this.isWebappPathSet) {
            return $this.getWebappPath_0()
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Webapp Path is not set'))
        }
        return $null
    }
}


