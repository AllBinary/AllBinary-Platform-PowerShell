# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game

class MagicGameObject : MeteredGameObject {
    static [string] $jinterfaces = ' MagicGameObjectInterface '
    [object] $MP_LABEL = $null

    [void] initFields_MagicGameObject() {
        $this.MP_LABEL = 'MP:'
    }
    [object] jinit_MagicGameObject_4($bufferedImage, $minX_l, $maxX_l, $y_l) {
        $this.jinit_MeteredGameObject_4($bufferedImage, $minX_l, $maxX_l, $y_l)
        $this.initFields_MagicGameObject()
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1($this.MP_LABEL)
        $stringBuffer.append_1(([MeteredGameObject]$this).toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


