# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game

class MeteredGameObject : JObject {
    static [string] $jinterfaces = ' MeteredGameObjectInterface '
    [object] $ratios = $null
    [object] $good = $false
    [object] $dropping = $false
    [object] $minX = $null
    [object] $maxX = $null
    [object] $y = $null
    [object] $size = $null
    [object] $RATIOS_LABEL = $null
    [object] $IS_GOOD_LABEL = $null
    [object] $IS_DROPPPING_LABEL = $null

    [void] initFields_MeteredGameObject() {
        $this.good = $false
        $this.dropping = $false
        $this.RATIOS_LABEL = 'Ratios: '
        $this.IS_GOOD_LABEL = 'isGood: '
        $this.IS_DROPPPING_LABEL = 'isDropping: '
    }
    [object] jinit_MeteredGameObject_4($bufferedImage, $minX_l, $maxX_l, $y_l) {
        $this.jinit_JObject_0()
        $this.initFields_MeteredGameObject()
        $this.setRatios_1([object[]]::new($bufferedImage.Length))
        $this.setMinX_1($minX_l)
        $this.setMaxX_1($maxX_l)
        $this.setY_1($y_l)
        $this.setSize_1(($maxX_l - $minX_l))
        $index = 0
        for (; ($index -lt $bufferedImage.Length); $index++) {
            $nominator = [GraphicsAnalysisUtil]::getNominator_4($bufferedImage[$index], $this.getMinX_0(), $this.getMaxX_0(), $this.getY_0())
            $this.getRatios_0()[$index] = ($nominator / $this.getSize_0())
        }
        if (($this.getRatios_0()[[JR]::i32($bufferedImage.Length - 1)].doubleValue_0() -gt [double]([JR]::f32(0.93)))) {
            $this.setGood_1($true)
        } else {
            $this.setGood_1($false)
        }
        if (($this.getRatios_0()[[JR]::i32($bufferedImage.Length - 1)].doubleValue_0() -lt $this.getRatios_0()[0].doubleValue_0())) {
            $this.setDropping_1($true)
        } else {
            $this.setDropping_1($false)
        }
        return $this
    }
    [object] isGood_0() {
        return $this.good
        return $null
    }
    [void] setGood_1($good_l) {
        $this.good = $good_l
    }
    [object] isDropping_0() {
        return $this.dropping
        return $null
    }
    [void] setDropping_1($dropping_l) {
        $this.dropping = $dropping_l
    }
    [object] getRatios_0() {
        return $this.ratios
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.RATIOS_LABEL)
        $index = 0
        for (; ($index -lt $this.getRatios_0().Length); $index++) {
            $stringBuffer.append_1($this.getRatios_0()[$index].toString_0())
            if (($index -lt [JR]::i32($this.getRatios_0().Length - 1))) {
                $stringBuffer.append_1($commonSeps.COMMA_SEP)
            }
        }
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.IS_GOOD_LABEL)
        $stringBuffer.appendboolean_1($this.isGood_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.IS_DROPPPING_LABEL)
        $stringBuffer.appendboolean_1($this.isDropping_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [void] setRatios_1($ratios_l) {
        $this.ratios = $ratios_l
    }
    [object] getMinX_0() {
        return $this.minX
        return $null
    }
    [void] setMinX_1($minX_l) {
        $this.minX = $minX_l
    }
    [object] getMaxX_0() {
        return $this.maxX
        return $null
    }
    [void] setMaxX_1($maxX_l) {
        $this.maxX = $maxX_l
    }
    [object] getY_0() {
        return $this.y
        return $null
    }
    [void] setY_1($y_l) {
        $this.y = $y_l
    }
    [object] getSize_0() {
        return $this.size
        return $null
    }
    [void] setSize_1($size_l) {
        $this.size = $size_l
    }
}


