# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class GenericOperatingSystem : JObject {
    static [string] $jinterfaces = ' OperatingSystemInterface '
    [object] $osName = $null
    [object] $osArch = $null
    [object] $osVersion = $null
    [object] $characterSet = $null
    [object] $scalable = $false

    [void] initFields_GenericOperatingSystem() {
        $this.characterSet = [CharacterSet]::new().jinit_CharacterSet_0()
        $this.scalable = $false
    }
    [object] jinit_GenericOperatingSystem_0() {
        $this.jinit_JObject_0()
        $this.initFields_GenericOperatingSystem()
        $systemProperties = [SystemProperties]::getInstance_0()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        if ($stringValidationUtil.isEmpty_1($systemProperties.getName_0())) {
            $this.osName = $EMPTY_STRING
        } else {
            $this.osName = $systemProperties.getName_0()
        }
        if ($stringValidationUtil.isEmpty_1($systemProperties.getArch_0())) {
            $this.osArch = $EMPTY_STRING
        } else {
            $this.osArch = $systemProperties.getArch_0()
        }
        if ($stringValidationUtil.isEmpty_1($systemProperties.getVersion_0())) {
            $this.osVersion = $EMPTY_STRING
        } else {
            $this.osVersion = $systemProperties.getVersion_0()
        }
        return $this
    }
    [object] getName_0() {
        return $this.osName
        return $null
    }
    [object] getVersion_0() {
        return $this.osVersion
        return $null
    }
    [object] getArch_0() {
        return $this.osArch
        return $null
    }
    [object] getCharacterSet_0() {
        return $this.characterSet
        return $null
    }
    [object] isOverScan_0() {
        return $false
        return $null
    }
    [object] getOverScanXPercent_0() {
        return 100
        return $null
    }
    [object] getOverScanYPercent_0() {
        return 100
        return $null
    }
    [object] isScalable_0() {
        return $this.scalable
        return $null
    }
    [object] isAutoHide_0() {
        return $false
        return $null
    }
    [object] toString_0() {
        $NEW_LINE = [CommonSeps]::getInstance_0().NEW_LINE
        $osBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $osBuffer.append_1("Operating System Info: `n")
        $osBuffer.append_1($this.getName_0())
        $osBuffer.append_1($NEW_LINE)
        $osBuffer.append_1($this.getArch_0())
        $osBuffer.append_1($NEW_LINE)
        $osBuffer.append_1($this.getVersion_0())
        $osBuffer.append_1($NEW_LINE)
        $osBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getCharacterSet_0()))
        $osBuffer.append_1($NEW_LINE)
        return $osBuffer.toString_0()
        return $null
    }
}


