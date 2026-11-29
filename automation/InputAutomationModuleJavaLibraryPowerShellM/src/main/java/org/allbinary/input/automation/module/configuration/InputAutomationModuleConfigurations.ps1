# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration

class InputAutomationModuleConfigurations : JObject {
    [object] $logUtil = $null
    [object] $hashMap = $null

    [void] initFields_InputAutomationModuleConfigurations() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleConfigurations_2([object]$abeClientInformation, [object]$file) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfigurations()
        $this.setHashMap_1([HashMap]::new().jinit_HashMap_0())
        $bytes = [sbyte[]]::new(100000)
        $idFile = [FileInputStream]::new().jinit_FileInputStream_1($file)
        $length = $idFile.read_1($bytes)
        $data = [JString]::newString_1($bytes)
        $endIndex = $data.lastIndexOf_1(62)
        $document = [DomDocumentHelper]::create_1($data.substring_2(0, [JR]::i32($endIndex + 1)))
        $nodeList = $document.getElementsByTagName_1([NewInputAutomationModulesData]::NAME)
        if (($nodeList.getLength_0() -gt 0)) {
            $nameNodeList = $document.getElementsByTagName_1([InputAutomationModuleData]::NAME)
            $this.logUtil.putF_3(('Number Of Module(s) Specified: ' + [JR]::str($nameNodeList.getLength_0())), $this, 'Contructor')
            $index = 0
            for (; ($index -lt $nameNodeList.getLength_0()); $index++) {
                $node = $nameNodeList.item_1($index)
                $this.add_1([InputAutomationModuleConfiguration]::new().jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node))
            }
        }
        return $this
    }
    [object] jinit_InputAutomationModuleConfigurations_2([object]$abeClientInformation, [object]$document) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfigurations()
        $this.setHashMap_1([HashMap]::new().jinit_HashMap_0())
        $nameNodeList = $document.getElementsByTagName_1([InputAutomationModuleData]::NAME)
        $this.logUtil.putF_3(('Number Of Module(s) Specified: ' + [JR]::str($nameNodeList.getLength_0())), $this, 'Contructor')
        $index = 0
        for (; ($index -lt $nameNodeList.getLength_0()); $index++) {
            $node = $nameNodeList.item_1($index)
            $this.add_1([InputAutomationModuleConfiguration]::new().jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node))
        }
        return $this
    }
    [object] jinit_InputAutomationModuleConfigurations_1($inputAutomationModuleConfigurationList) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfigurations()
        $this.setHashMap_1([HashMap]::new().jinit_HashMap_0())
        $size = $inputAutomationModuleConfigurationList.size_0()
        $inputAutomationModuleConfiguration = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList.get_1($index)
            $this.add_1($inputAutomationModuleConfiguration)
        }
        return $this
    }
    [object] jinit_InputAutomationModuleConfigurations_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfigurations()
        $this.setHashMap_1([HashMap]::new().jinit_HashMap_0())
        return $this
    }
    [void] add_1($inputAutomationModuleConfiguration) {
        $this.getHashMap_0().put_2($inputAutomationModuleConfiguration.getClassName_0(), $inputAutomationModuleConfiguration)
    }
    [void] remove_1($inputAutomationModuleConfiguration) {
        $this.getHashMap_0().remove_1($inputAutomationModuleConfiguration.getClassName_0())
    }
    [object] getHashMap_0() {
        return $this.hashMap
        return $null
    }
    [void] setHashMap_1($hashMap_l) {
        $this.hashMap = $hashMap_l
    }
}


