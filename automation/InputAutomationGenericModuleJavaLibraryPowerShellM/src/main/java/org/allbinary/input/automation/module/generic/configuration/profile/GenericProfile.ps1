# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfile : JObject {
    [object] $logUtil = $null
    [object] $name = $null
    [object] $vector = $null
    [object] $genericProfileActions = $null

    [void] initFields_GenericProfile() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericProfile_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfile()
        $this.setName_1([DomNodeHelper]::getTextNodeValue_1($node))
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $nodeList = $node.getChildNodes_0()
        $this.logUtil.putF_3(((('Name: ' + $this.getName_0()) + ' Child Nodes: ') + [JR]::str($nodeList.getLength_0())), $this, 'Contructor')
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $profileNode = $nodeList.item_1($index)
            if (($profileNode.getNodeName_0().compareTo_1([GenericProfileDataWorkerData]::NAME) -eq 0)) {
                $genericProfileDataWorkerType = [GenericProfileDataWorkerType]::getInstance_1($profileNode)
                $this.logUtil.putF_3(('Adding GenericProfileDataWorkerType: ' + $genericProfileDataWorkerType.toString_0()), $this, 'Contructor')
                $this.vector.add_1($genericProfileDataWorkerType)
            }
        }
        return $this
    }
    [object] jinit_GenericProfile_1([string]$name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfile()
        $this.setName_1($name_l)
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] getGenericProfileDataWorkerTypeVector_0() {
        return $this.vector
        return $null
    }
    [void] add_1($genericProfileDataWorkerType) {
        if ((-not $this.vector.contains_1($genericProfileDataWorkerType))) {
            $this.vector.add_1($genericProfileDataWorkerType)
        }
    }
    [void] remove_1($genericProfileDataWorkerType) {
        $this.vector.remove_1($genericProfileDataWorkerType)
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createTextNode_3($document, [GenericProfileData]::NAME, $this.name)
        $size = $this.vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $genericProfileDataWorkerType = $this.vector.get_1($index)
            $node.appendChild_1($genericProfileDataWorkerType.toXmlNode_1($document))
        }
        return $node
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getGenericProfileActions_0() {
        return $this.genericProfileActions
        return $null
    }
    [void] setGenericProfileActions_1($genericProfileActions_l) {
        $this.genericProfileActions = $genericProfileActions_l
    }
}


