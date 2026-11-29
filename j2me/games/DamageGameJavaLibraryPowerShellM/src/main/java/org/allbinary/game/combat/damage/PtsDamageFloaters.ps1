# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class PtsDamageFloaters : DamageFloaters {
    [object] $basicSetColorUtil = $null
    [object] $layerInterface = $null
    [object] $lastDamage = $null
    [object] $lastDamageString = $null
    [object] $lastDamageStringSizeArray = $null
    [object] $circularIndexUtil = $null
    [object] $primitiveLongUtil = $null
    [object] $myRandomFactory = $null
    static [object] $basicColorArrayIndexer = $null

    static PtsDamageFloaters() {
        [PtsDamageFloaters]::basicColorArrayIndexer = [BasicColorArrayIndexer]::new().jinit_BasicColorArrayIndexer_1([object[]]@([BasicColorFactory]::getInstance_0().WHITE, [BasicColorFactory]::getInstance_0().RED, [BasicColorFactory]::getInstance_0().YELLOW, [BasicColorFactory]::getInstance_0().BLUE))
    }

    [void] initFields_PtsDamageFloaters() {
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.lastDamage = [int[]]::new(5)
        $this.lastDamageString = [JR]::newArray2('int', 5, 0)
        $this.lastDamageStringSizeArray = [int[]]::new(5)
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1(5)
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
    }
    [object] jinit_PtsDamageFloaters_1($layerInterface_l) {
        $this.jinit_DamageFloaters_0()
        $this.initFields_PtsDamageFloaters()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(100000)
        $this.layerInterface = $layerInterface_l
        $CHAR_ARRAY = [CharArrayFactory]::getInstance_0().getZeroCharArray_0()
        $index = [JR]::i32($this.lastDamageString.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.lastDamageString[$index] = $CHAR_ARRAY
        }
        return $this
    }
    [void] add_1($damage) {
        $index = $this.circularIndexUtil.getIndex_0()
        $this.lastDamage[$index] = $damage
        $this.lastDamageString[$index] = $this.primitiveLongUtil.getCharArray_1($this.lastDamage[$index])
        $this.lastDamageStringSizeArray[$index] = $this.primitiveLongUtil.getCurrentTotalDigits_0()
        $this.circularIndexUtil.next_0()
    }
    [void] paint_1($graphics) {
        $viewPosition = $this.layerInterface.getViewPosition_0()
        $x = $viewPosition.getX_0()
        $y = $viewPosition.getY_0()
        $index = [JR]::i32($this.lastDamage.Length - 1)
        for (; ($index -ge 0); $index--) {
            if (($this.lastDamage[$index] -ne 0)) {
                $delta = [JR]::imul(10, ([JR]::i32($index + 2)))
                $this.basicSetColorUtil.setBasicColorP_2($graphics, [PtsDamageFloaters]::basicColorArrayIndexer.get_0())
                $graphics.drawChars_6($this.lastDamageString[$index], 0, $this.lastDamageStringSizeArray[$index], [JR]::i32($x - $this.myRandomFactory.getNextInt_1($delta)), [JR]::i32($y - $delta), 0)
                [PtsDamageFloaters]::basicColorArrayIndexer.next_0()
            }
            $this.lastDamage[$index] = 0
        }
    }
}


