# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class OperatingSystems : JObject {
    [object] $LINUX = $null
    [object] $WINDOWS = $null
    [object] $SOLARIS = $null
    [object] $WINDOWS2000 = $null
    [object] $WINDOWS_NT = $null
    [object] $WINDOWS_10 = $null
    [object] $WINDOWS_11 = $null
    [object] $WINDOWS_VISTA = $null
    [object] $WINDOWS_XP = $null
    [object] $ANDROID = $null
    [object] $HARMONY = $null
    [object] $unknownSpecificOSAllowed = $false
    static [object] $instance = $null

    static OperatingSystems() {
        [OperatingSystems]::instance = [OperatingSystems]::new().jinit_OperatingSystems_0()
    }

    [void] initFields_OperatingSystems() {
        $this.LINUX = 'Linux'
        $this.WINDOWS = 'Windows'
        $this.SOLARIS = 'Solaris'
        $this.WINDOWS2000 = 'Windows 2000'
        $this.WINDOWS_NT = 'Windows NT'
        $this.WINDOWS_10 = 'Windows 10'
        $this.WINDOWS_11 = 'Windows 11'
        $this.WINDOWS_VISTA = 'Windows Vista'
        $this.WINDOWS_XP = 'Windows XP'
        $this.ANDROID = $this.LINUX
        $this.HARMONY = 'HarmonyOS'
        $this.unknownSpecificOSAllowed = $true
    }
    [object] jinit_OperatingSystems_0() {
        $this.jinit_JObject_0()
        $this.initFields_OperatingSystems()
        return $this
    }
    [object] isUnknownSpecificOSAllowed_0() {
        return $this.unknownSpecificOSAllowed
        return $null
    }
    [void] setUnknownSpecificOSAllowed_1($aUnknownSpecificOSAllowed) {
        $this.unknownSpecificOSAllowed = $aUnknownSpecificOSAllowed
    }
    static [object] getInstance_0() {
        return [OperatingSystems]::instance
        return $null
    }
}


