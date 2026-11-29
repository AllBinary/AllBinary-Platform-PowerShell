# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color

class ColorsView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $commonPhoneStrings = $null
    [object] $HEXRADIX = 0
    [object] $MAX = 0
    [object] $delta = 0

    [void] initFields_ColorsView() {
        $this.commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $this.HEXRADIX = 16
        $this.MAX = 255
        $this.delta = 20
    }
    [object] jinit_ColorsView_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorsView()
        return $this
    }
    [object] getColorNode_4($document, $redIndex, $greenIndex, $blueIndex) {
        $hexColorStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if (($redIndex -lt $this.HEXRADIX)) {
            $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
        }
        $hexColorStringBuffer.append_1([JInteger]::toString_2($redIndex, $this.HEXRADIX))
        if (($greenIndex -lt $this.HEXRADIX)) {
            $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
        }
        $hexColorStringBuffer.append_1([JInteger]::toString_2($greenIndex, $this.HEXRADIX))
        if (($blueIndex -lt $this.HEXRADIX)) {
            $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
        }
        $hexColorStringBuffer.append_1([JInteger]::toString_2($blueIndex, $this.HEXRADIX))
        $colorNode = [ModDomHelper]::createNameValueNodes_3($document, [ColorData]::getInstance_0().NAME, $hexColorStringBuffer.toString_0())
        return $colorNode
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNameValueNodes_3($document, [ColorsData]::getInstance_0().NAME, 'RGB Colors In Hex')
        $blackNode = [ModDomHelper]::createNameValueNodes_3($document, [ColorData]::getInstance_0().NAME, '000000')
        $node.appendChild_1($blackNode)
        $index = 0
        for (; ($index -lt $this.MAX); $index = [JR]::i32($index + $this.delta)) {
            $hexColorStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (($index -lt $this.HEXRADIX)) {
                $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
            }
            $hexColorStringBuffer.append_1([JInteger]::toString_2($index, $this.HEXRADIX))
            if (($index -lt $this.HEXRADIX)) {
                $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
            }
            $hexColorStringBuffer.append_1([JInteger]::toString_2($index, $this.HEXRADIX))
            if (($index -lt $this.HEXRADIX)) {
                $hexColorStringBuffer.append_1($this.commonPhoneStrings.ZERO)
            }
            $hexColorStringBuffer.append_1([JInteger]::toString_2($index, $this.HEXRADIX))
            $colorNode = [ModDomHelper]::createNameValueNodes_3($document, [ColorData]::getInstance_0().NAME, $hexColorStringBuffer.toString_0())
            $node.appendChild_1($colorNode)
        }
        $whiteNode = [ModDomHelper]::createNameValueNodes_3($document, [ColorData]::getInstance_0().NAME, 'FFFFFF')
        $node.appendChild_1($whiteNode)
        $blueIndex = [JR]::idiv($this.MAX, 2)
        for (; ($blueIndex -lt $this.MAX); $blueIndex = [JR]::i32($blueIndex + $this.delta)) {
            $greenIndex = 0
            for (; ($greenIndex -lt [JR]::idiv($this.MAX, 2)); $greenIndex = [JR]::i32($greenIndex + $this.delta)) {
                $redIndex = 0
                for (; ($redIndex -lt [JR]::idiv($this.MAX, 2)); $redIndex = [JR]::i32($redIndex + $this.delta)) {
                    $node.appendChild_1($this.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex))
                }
            }
        }
        $redIndex = [JR]::idiv($this.MAX, 2)
        for (; ($redIndex -lt $this.MAX); $redIndex = [JR]::i32($redIndex + $this.delta)) {
            $greenIndex = 0
            for (; ($greenIndex -lt [JR]::idiv($this.MAX, 2)); $greenIndex = [JR]::i32($greenIndex + $this.delta)) {
                $blueIndex = 0
                for (; ($blueIndex -lt [JR]::idiv($this.MAX, 2)); $blueIndex = [JR]::i32($blueIndex + $this.delta)) {
                    $node.appendChild_1($this.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex))
                }
            }
        }
        $greenIndex = [JR]::idiv($this.MAX, 2)
        for (; ($greenIndex -lt $this.MAX); $greenIndex = [JR]::i32($greenIndex + $this.delta)) {
            $redIndex = 0
            for (; ($redIndex -lt [JR]::idiv($this.MAX, 2)); $redIndex = [JR]::i32($redIndex + $this.delta)) {
                $blueIndex = 0
                for (; ($blueIndex -lt [JR]::idiv($this.MAX, 2)); $blueIndex = [JR]::i32($blueIndex + $this.delta)) {
                    $node.appendChild_1($this.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex))
                }
            }
        }
        $greenIndex = 0
        for (; ($greenIndex -lt $this.MAX); $greenIndex = [JR]::i32($greenIndex + [JR]::imul(2, $this.delta))) {
            $redIndex = 0
            for (; ($redIndex -lt $this.MAX); $redIndex = [JR]::i32($redIndex + [JR]::imul(2, $this.delta))) {
                $blueIndex = 0
                for (; ($blueIndex -lt $this.MAX); $blueIndex = [JR]::i32($blueIndex + [JR]::imul(2, $this.delta))) {
                    $node.appendChild_1($this.getColorNode_4($document, $redIndex, $greenIndex, $blueIndex))
                }
            }
        }
        return $node
        return $null
    }
}


