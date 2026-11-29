# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class DomNodeListHelper : JObject {

    [void] initFields_DomNodeListHelper() {
    }

    [object] jinit_DomNodeListHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomNodeListHelper()
        return $this
    }
    static [object] getVector_1($nodeList) {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $vector.add_1([DomNodeHelper]::getTextNodeValue_1($nodeList.item_1($index)))
        }
        return $vector
        return $null
    }
}


