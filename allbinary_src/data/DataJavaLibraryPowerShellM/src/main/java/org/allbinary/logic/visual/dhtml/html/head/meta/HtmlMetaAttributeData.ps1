# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeData : JObject {
    [object] $id = 0
    [object] $name = $null

    [void] initFields_HtmlMetaAttributeData() {
    }
    [object] jinit_HtmlMetaAttributeData_2($id_l, $value) {
        $this.jinit_JObject_0()
        $this.initFields_HtmlMetaAttributeData()
        $this.name = $value
        $this.id = $id_l
        return $this
    }
    [object] equals_1($htmlMetaAttributeData) {
        if (([JR]::eq($htmlMetaAttributeData.id, $this.id))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


