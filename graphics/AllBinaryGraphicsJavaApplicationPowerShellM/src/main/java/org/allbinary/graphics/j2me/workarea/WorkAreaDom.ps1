# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea

class WorkAreaDom : JObject {
    [object] $name_0 = $null
    [object] $canvasNodeList = $null
    static [object] $WORKAREA = 'workArea'
    static [object] $NAME_4 = 'name'
    static [object] $FRAMES = 'frames'

    [void] initFields_WorkAreaDom() {
    }
    [object] jinit_WorkAreaDom_1($document) {
        $this.jinit_JObject_0()
        $this.initFields_WorkAreaDom()
        $workAreaNodeList = $document.getElementsByTagName_1([WorkAreaDom]::WORKAREA)
        if ((-not [JR]::isNull($workAreaNodeList))) {
            $numberOfworkAreas = $workAreaNodeList.getLength_0()
            if (($numberOfworkAreas -eq 1)) {
                $numberOfNodes = $workAreaNodeList.getLength_0()
                $nameNode = [DomHelper]::getInstance_0().searchNodeList_2([WorkAreaDom]::NAME_4, $workAreaNodeList.item_1(0).getChildNodes_0())
                $nameTextNode = $nameNode.getFirstChild_0()
                $this.name_0 = $nameTextNode.getNodeValue_0()
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Wrong Number of WorkAreas: ' + [JR]::str($numberOfworkAreas))))
            }
            $this.canvasNodeList = [DomHelper]::getInstance_0().getChildrenWithoutTextNodes_2([WorkAreaDom]::FRAMES, $workAreaNodeList.item_1(0).getChildNodes_0())
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('workArea Node Not Found'))
        }
        return $this
    }
    [object] getName_0() {
        return $this.name_0
        return $null
    }
    [object] getCanvasNodes_0() {
        return $this.canvasNodeList
        return $null
    }
}


