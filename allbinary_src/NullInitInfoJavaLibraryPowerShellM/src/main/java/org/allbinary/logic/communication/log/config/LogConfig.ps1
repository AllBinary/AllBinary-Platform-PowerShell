# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config

class LogConfig : JObject {
    [object] $isEnabled = $false
    [object] $name = $null
    [object] $description = $null
    [object] $path = $null
    [object] $fileName = $null

    [void] initFields_LogConfig() {
    }
    [object] jinit_LogConfig_4($aName, $aDescription, $aPath, $aFileName) {
        $this.jinit_JObject_0()
        $this.initFields_LogConfig()
        $this.isEnabled = $false
        $this.name = $aName
        $this.description = $aDescription
        $this.path = $aPath
        $this.fileName = $aFileName
        return $this
    }
    [object] jinit_LogConfig_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_LogConfig()
        $enabledValueNode = [DomSearchHelper]::getNode_2([EntryData]::getInstance_0().ENABLE, $node.getChildNodes_0())
        $isEnabledString = [DomNodeHelper]::getTextNodeValue_1($enabledValueNode)
        $this.isEnabled = [BooleanUtil]::getInstance_0().getFromString_1($isEnabledString)
        $logConfigData = [LogConfigData]::getInstance_0()
        $nameValueNode = [DomSearchHelper]::getNode_2($logConfigData.NAME, $node.getChildNodes_0())
        $this.name = [DomNodeHelper]::getTextNodeValue_1($nameValueNode)
        $descriptionValueNode = [DomSearchHelper]::getNode_2($logConfigData.DESCRIPTION, $node.getChildNodes_0())
        $this.description = [DomNodeHelper]::getTextNodeValue_1($descriptionValueNode)
        $fileValueNode = [DomSearchHelper]::getNode_2($logConfigData.FILE, $node.getChildNodes_0())
        $this.fileName = [DomNodeHelper]::getTextNodeValue_1($fileValueNode)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] isEnabled_0() {
        return $this.isEnabled
        return $null
    }
    [void] enable_0() {
        $this.isEnabled = $true
    }
    [void] disable_0() {
        $this.isEnabled = $false
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [object] getFileName_0() {
        return $this.fileName
        return $null
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setDescription_1($value) {
        $this.description = $value
    }
    [void] setPath_1($value) {
        $this.path = $value
    }
    [void] setFileName_1($value) {
        $this.fileName = $value
    }
    [object] getTypeVector_0() {
        $logKeyVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $logKeyVector
        return $null
    }
}


