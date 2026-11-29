# Generated Code Do Not Modify
# package org.allbinary.logic.util.visitor

class Visitor : JObject {
    static [string] $jinterfaces = ' VisitorInterface '
    [object] $nullUtil = $null
    static [object] $instance = $null

    static Visitor() {
        [Visitor]::instance = [Visitor]::new().jinit_Visitor_0()
    }

    [void] initFields_Visitor() {
        $this.nullUtil = [NullUtil]::getInstance_0()
    }

    [object] jinit_Visitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_Visitor()
        return $this
    }
    [object] visit_1($anyType) {
        return $this.nullUtil.NULL_OBJECT
        return $null
    }
    static [object] getInstance_0() {
        return [Visitor]::instance
        return $null
    }
}


