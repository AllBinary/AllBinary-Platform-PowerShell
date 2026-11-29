# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoDomNodeView : TransformInfoDomNode {
    static [string] $jinterfaces = ' DomNodeInterface '

    [void] initFields_TransformInfoDomNodeView() {
    }
    [object] jinit_TransformInfoDomNodeView_2([object]$transformInfoInterface_l, [string]$mapping) {
        $this.jinit_TransformInfoDomNode_2($transformInfoInterface_l, $mapping)
        $this.initFields_TransformInfoDomNodeView()
        return $this
    }
    [object] jinit_TransformInfoDomNodeView_1([object]$transformInfoInterface_l) {
        $this.jinit_TransformInfoDomNode_1($transformInfoInterface_l)
        $this.initFields_TransformInfoDomNodeView()
        return $this
    }
    [object] jinit_TransformInfoDomNodeView_2([string]$name, [string]$mappedName_l) {
        $this.jinit_TransformInfoDomNode_2($name, $mappedName_l)
        $this.initFields_TransformInfoDomNodeView()
        return $this
    }
    [object] jinit_TransformInfoDomNodeView_1([string]$name) {
        $this.jinit_TransformInfoDomNode_2($name, $null)
        $this.initFields_TransformInfoDomNodeView()
        return $this
    }
    [object] toXmlNode_1($document) {
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $subViewNode = $document.createElement_1($transformInfoData.NAME)
        $viewNameAttr = $document.createAttribute_1($transformInfoData.NAME)
        $viewNameAttr.setValue_1($this.getTransformInfoInterface_0().getName_0())
        $componentNodeAttributes = $subViewNode.getAttributes_0()
        $componentNodeAttributes.setNamedItem_1($viewNameAttr)
        if ((-not [JR]::isNull($this.getMappedName_0()))) {
            $mappedNameAttr = $document.createAttribute_1($transformInfoData.MAPPED)
            $mappedNameAttr.setValue_1($this.getMappedName_0())
            $componentNodeAttributes.setNamedItem_1($mappedNameAttr)
        }
        return $subViewNode
        return $null
    }
}


