# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector

class Vertex : JObject {
    [object] $x = $null
    [object] $y = $null
    [object] $z = $null

    [void] initFields_Vertex() {
        $this.x = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.y = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.z = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
    }
    [object] jinit_Vertex_0() {
        $this.jinit_JObject_0()
        $this.initFields_Vertex()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.append_1($this.x.toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.append_1($this.y.toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.append_1($this.z.toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


