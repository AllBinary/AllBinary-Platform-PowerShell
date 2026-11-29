# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation

class TextItemVisitor : Visitor {

    [void] initFields_TextItemVisitor() {
    }
    [object] jinit_TextItemVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_TextItemVisitor()
        return $this
    }
    [object] visit_1($anyType) {
        $value = $anyType
        if (($value.length_0() -lt 2)) {
            return [BooleanFactory]::getInstance_0().TRUE
        } else {
            return [BooleanFactory]::getInstance_0().FALSE
        }
        return $null
    }
}


