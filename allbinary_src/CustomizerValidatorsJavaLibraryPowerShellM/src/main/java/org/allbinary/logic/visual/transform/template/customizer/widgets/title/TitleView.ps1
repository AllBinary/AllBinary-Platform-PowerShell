# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $title = $null
    static [object] $NAME = 'None'

    [void] initFields_TitleView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TitleView_0() {
        $this.jinit_JObject_0()
        $this.initFields_TitleView()
        $this.title = [TitleView]::NAME
        return $this
    }
    [object] jinit_TitleView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_TitleView()
        $titleTextNode = [DomSearchHelper]::getNode_2([TitleData]::getInstance_0().TEXT, $node.getChildNodes_0())
        $valueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $titleTextNode.getChildNodes_0())
        $this.title = [DomNodeHelper]::getTextNodeValue_1($valueNode)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.title)) {
            $this.title = [TitleView]::NAME
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Title: ' + [JR]::str($this.getTitle_0())), $this, 'Consructor()')
        }
        return $this
    }
    [object] jinit_TitleView_1([object]$hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_TitleView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.getFormData_1($hashMap)
        return $this
    }
    [object] getTitle_0() {
        return $this.title
        return $null
    }
    [void] getFormData_1($hashMap) {
        $this.title = $hashMap.get_1([TitleData]::getInstance_0().TEXT)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.title)) {
            $this.title = [TitleView]::NAME
        }
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([TitleData]::getInstance_0().TEXT, $this.getTitle_0())
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('TitleView HashMap: ' + $hashMap.toString_0()), $this, 'toXmlNode()')
        }
        return [ModDomHelper]::createNameValueNodes_3($document, [TitleData]::getInstance_0().NAME, $hashMap)
        return $null
    }
}


