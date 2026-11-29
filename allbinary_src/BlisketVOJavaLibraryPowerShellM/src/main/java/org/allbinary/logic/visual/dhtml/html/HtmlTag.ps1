# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html

class HtmlTag : JObject {
    [object] $otherAttributes = $null

    [void] initFields_HtmlTag() {
    }
    [object] jinit_HtmlTag_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlTag()
        $this.otherAttributes = [StdUtil]::getInstance_0().createHashMap_0()
        return $this
    }
    [void] addAttribute_2($key, $value) {
        $this.otherAttributes.put_2($key, $value)
    }
}


