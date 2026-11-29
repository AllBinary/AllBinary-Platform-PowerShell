# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration

class InputAutomationModuleConfiguration : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $className = $null
    [object] $name = $null
    [object] $inputAutomationModuleInterface = $null

    [void] initFields_InputAutomationModuleConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_InputAutomationModuleConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfiguration()
        return $this
    }
    [object] jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfiguration()
        $this.init_2($abeClientInformation, $node)
        return $this
    }
    [object] jinit_InputAutomationModuleConfiguration_3($abeClientInformation, $name_l, $className_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfiguration()
        $this.setName_1($name_l)
        $this.setClassName_1($className_l)
        $this.init_1($abeClientInformation)
        return $this
    }
    [object] jinit_InputAutomationModuleConfiguration_1($inputAutomationModuleInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_InputAutomationModuleConfiguration()
        $this.setInputAutomationModuleInterface_1($inputAutomationModuleInterface_l)
        $this.setClassName_1([JR]::getClass($this.inputAutomationModuleInterface).getName_0())
        return $this
    }
    [void] init_2($abeClientInformation, $node) {
        $nodeList = $node.getChildNodes_0()
        if ((-not [JR]::isNull($nodeList))) {
            $classNameNode = [DomSearchHelper]::getNode_2([DynamicObjectData]::NAME, $nodeList)
            if ((-not [JR]::isNull($classNameNode))) {
                $this.setClassName_1([DomNodeHelper]::getTextNodeValue_1($classNameNode))
                $this.init_1($abeClientInformation)
            } else {
                $this.logUtil.putF_3('Class Node Null', $this, $this.commonStrings.INIT)
            }
        } else {
            $this.logUtil.putF_3(([InputAutomationData]::NAME + ' Node Has No Children'), $this, 'Contructor')
        }
    }
    [void] init_1($abeClientInformation) {
        try {
            $this.logUtil.putF_3(('Name: ' + $this.getName_0()), $this, $this.commonStrings.INIT)
            $this.logUtil.putF_3(('ClassName: ' + $this.className), $this, $this.commonStrings.INIT)
            $this.setInputAutomationModuleInterface_1([AbeFactory]::getInstance_0().getInstance_0().getInstance_2($abeClientInformation, $this.getClassName_0()))
        } catch {
            $jcaughtN70729 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70729, [Exception])) {
                $e = $jcaughtN70729
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN70729
            }
        }
    }
    [object] toDomNode_1($document) {
        $node = $document.createElement_1([InputAutomationModuleData]::NAME)
        $classNameNode = [ModDomHelper]::createTextNode_3($document, [DynamicObjectData]::NAME, $this.getClassName_0())
        $node.appendChild_1($classNameNode)
        return $node
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.logUtil.putF_3(('Name: ' + $name_l), $this, 'setName')
        $this.name = $name_l
    }
    [object] getClassName_0() {
        return $this.className
        return $null
    }
    [void] setClassName_1($className_l) {
        $this.logUtil.putF_3(('ClassName : ' + $className_l), $this, 'setClassName')
        $this.className = $className_l
    }
    [object] getInputAutomationModuleInterface_0() {
        return $this.inputAutomationModuleInterface
        return $null
    }
    [void] setInputAutomationModuleInterface_1($inputAutomationModuleInterface_l) {
        $this.logUtil.putF_3(('InputAutomationModuleFactoryInterface : ' + [JR]::str($inputAutomationModuleInterface_l)), $this, 'setInputAutomationModuleInterface')
        $this.inputAutomationModuleInterface = $inputAutomationModuleInterface_l
        $this.setName_1($this.inputAutomationModuleInterface.getName_0())
    }
}


