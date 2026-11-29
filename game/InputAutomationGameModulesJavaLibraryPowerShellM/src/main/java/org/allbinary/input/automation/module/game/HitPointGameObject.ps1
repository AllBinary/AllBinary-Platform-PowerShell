# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game

class HitPointGameObject : MeteredGameObject {
    static [string] $jinterfaces = ' HitPointGameObjectInterface '
    [object] $damaged = $false
    [object] $closeDeath = $false
    [object] $HP_LABEL = $null
    [object] $IS_DAMAGED_LABEL = $null
    [object] $IS_CLOSE_DEATH_LABEL = $null

    [void] initFields_HitPointGameObject() {
        $this.damaged = $false
        $this.closeDeath = $false
        $this.HP_LABEL = 'HP: '
        $this.IS_DAMAGED_LABEL = 'isDamaged: '
        $this.IS_CLOSE_DEATH_LABEL = 'isCloseDeath: '
    }
    [object] jinit_HitPointGameObject_4($bufferedImage, $minX_l, $maxX_l, $y_l) {
        $this.jinit_MeteredGameObject_4($bufferedImage, $minX_l, $maxX_l, $y_l)
        $this.initFields_HitPointGameObject()
        if (($this.getRatios_0()[[JR]::i32($bufferedImage.Length - 1)].doubleValue_0() -lt [double]([JR]::f32(1.0)))) {
            $this.setDamaged_1($true)
        } else {
            $this.setDamaged_1($false)
        }
        if (($this.getRatios_0()[[JR]::i32($bufferedImage.Length - 1)].doubleValue_0() -gt [double]([JR]::f32(0.25)))) {
            $this.closeDeath = $false
        } else {
            $this.closeDeath = $true
        }
        return $this
    }
    [object] isMoreThan_1($aFloat) {
        if (($this.getRatios_0()[[JR]::i32($this.getRatios_0().Length - 1)].doubleValue_0() -gt [double]($aFloat))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isCloseDeath_0() {
        return $this.closeDeath
        return $null
    }
    [void] setCloseDeath_1($closeDeath_l) {
        $this.closeDeath = $closeDeath_l
    }
    [object] isDamaged_0() {
        return $this.damaged
        return $null
    }
    [void] setDamaged_1($damaged_l) {
        $this.damaged = $damaged_l
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.HP_LABEL)
        $stringBuffer.append_1(([MeteredGameObject]$this).toString_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.IS_DAMAGED_LABEL)
        $stringBuffer.appendboolean_1($this.isDamaged_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.IS_CLOSE_DEATH_LABEL)
        $stringBuffer.appendboolean_1($this.isCloseDeath_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


