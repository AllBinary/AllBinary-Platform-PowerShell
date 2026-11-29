# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileAction : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $name = $null
    [object] $genericProfileActionScript = $null
    [object] $genericProfileActionJPanel = $null

    [void] initFields_GenericProfileAction() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericProfileAction_2($genericProfileActionJPanel_l, $node) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileAction()
        $actionNameNode = [DomSearchHelper]::getNode_2([GenericProfileActionData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNameNode))) {
            $this.name = [DomNodeHelper]::getTextNodeValue_1($actionNameNode)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Profile Action Name Node Null'))
        }
        $this.setGenericProfileActionScript_1([GenericProfileActionScript]::new().jinit_GenericProfileActionScript_2($this.genericProfileActionJPanel, $node))
        return $this
    }
    [object] jinit_GenericProfileAction_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileAction()
        $this.name = $name_l
        $this.setGenericProfileActionScript_1([GenericProfileActionScript]::new().jinit_GenericProfileActionScript_1($this.genericProfileActionJPanel))
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([GenericProfileActionData]::NAME, $this.name)
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNodeWithValueNodes_3($document, [GenericProfileActionData]::NAME, $this.toHashMap_0())
        $node.appendChild_1($this.getGenericProfileActionScript_0().toXmlNode_1($document))
        return $node
        return $null
    }
    [object] getGenericProfileActionScript_0() {
        return $this.genericProfileActionScript
        return $null
    }
    [void] setGenericProfileActionScript_1($genericProfileActionScript_l) {
        $this.genericProfileActionScript = $genericProfileActionScript_l
    }
}


