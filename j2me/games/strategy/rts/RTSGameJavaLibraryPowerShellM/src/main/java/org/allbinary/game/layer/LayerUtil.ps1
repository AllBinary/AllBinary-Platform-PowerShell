# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LayerUtil : JObject {
    static [object] $HASHTABLE = 'Hashtable: '

    [void] initFields_LayerUtil() {
    }

    [object] jinit_LayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerUtil()
        return $this
    }
    static [object] toString_4($hashtable_l, $x, $y, $z) {
        $commonSeps = [CommonSeps]::getInstance_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([LayerUtil]::HASHTABLE)
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($hashtable_l))
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.appendint_1($x)
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.appendint_1($y)
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.appendint_1($z)
        return $stringBuffer.toString_0()
        return $null
    }
}


