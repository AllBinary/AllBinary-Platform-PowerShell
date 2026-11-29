# Generated Code Do Not Modify
# package org.allbinary.globals

class UrlGlobalsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '

    [void] initFields_UrlGlobalsView() {
    }
    [object] jinit_UrlGlobalsView_0() {
        $this.jinit_JObject_0()
        $this.initFields_UrlGlobalsView()
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([UrlGlobalsData]::WEBAPPPATH, [JR]::getStatic([UrlGlobalsView], 'URLGLOBALS').getWebappPath_0())
        $node = [ModDomHelper]::createNameValueNodes_3($document, [UrlGlobalsData]::NAME, $hashMap)
        return $node
        return $null
    }
}


