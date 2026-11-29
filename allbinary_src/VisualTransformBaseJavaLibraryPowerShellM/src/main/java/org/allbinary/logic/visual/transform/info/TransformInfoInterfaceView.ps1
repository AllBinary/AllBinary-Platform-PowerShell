# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoInterfaceView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $transformInfoInterface = $null

    [void] initFields_TransformInfoInterfaceView() {
    }
    [object] jinit_TransformInfoInterfaceView_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoInterfaceView()
        $this.transformInfoInterface = $transformInfoInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        return [ModDomHelper]::createNameValueNodes_3($document, [TransformInfoData]::getInstance_0().NAME, $this.transformInfoInterface.toHashMap_0())
        return $null
    }
}


