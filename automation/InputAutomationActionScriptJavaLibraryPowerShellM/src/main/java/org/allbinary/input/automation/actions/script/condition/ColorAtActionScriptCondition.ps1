# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class ColorAtActionScriptCondition : BasicProfileActionScriptCondition {
    static [string] $jinterfaces = ' ColorAtActionScriptConditionInterface '
    [object] $logUtil = $null
    [object] $colorAtActionScriptConditionJPanel = $null
    [object] $point = $null
    [object] $colorRangeInterface = $null
    static [object] $NAME = 'If Color At'

    [void] initFields_ColorAtActionScriptCondition() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.colorRangeInterface = [ColorRange]::new().jinit_ColorRange_0()
    }
    [object] jinit_ColorAtActionScriptCondition_1($node) {
        $this.jinit_BasicProfileActionScriptCondition_2([ColorAtActionScriptCondition]::NAME, $node)
        $this.initFields_ColorAtActionScriptCondition()
        $this.point = [Point]::new().jinit_Point_2(0, 0)
        $actionNode = [DomSearchHelper]::getNode_2([ColorAtActionScriptConditionData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::LOCATION_X) -eq 0)) {
                    $locationX = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.point.x = [JInteger]::valueOf_1($locationX)
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::LOCATION_Y) -eq 0)) {
                    $locationY = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.point.y = [JInteger]::valueOf_1($locationY)
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MIN_RED) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMinRed_1([JInteger]::valueOf_1($string))
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MAX_RED) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMaxRed_1([JInteger]::valueOf_1($string))
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MIN_GREEN) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMinGreen_1([JInteger]::valueOf_1($string))
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MAX_GREEN) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMaxGreen_1([JInteger]::valueOf_1($string))
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MIN_BLUE) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMinBlue_1([JInteger]::valueOf_1($string))
                } elseif (($childNode.getNodeName_0().compareTo_1([ColorAtActionScriptConditionData]::MAX_BLUE) -eq 0)) {
                    $string = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.getColorRangeInterface_0().setMaxBlue_1([JInteger]::valueOf_1($string))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Color At Action Script Condition Node Null'))
        }
        $this.init_0()
        return $this
    }
    [object] jinit_ColorAtActionScriptCondition_0() {
        $this.jinit_BasicProfileActionScriptCondition_1([ColorAtActionScriptCondition]::NAME)
        $this.initFields_ColorAtActionScriptCondition()
        $this.point = [Point]::new().jinit_Point_2(0, 0)
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.colorAtActionScriptConditionJPanel = [ColorAtActionScriptConditionJPanel]::new().jinit_ColorAtActionScriptConditionJPanel_1($this)
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [void] setPoint_1($point_l) {
        $this.point = $point_l
    }
    [void] showDialog_0() {
        $this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog_0().setVisible_1($true)
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([ColorAtActionScriptConditionData]::LOCATION_X, [JInteger]::toString_1($this.getPoint_0().x))
        $hashMap.put_2([ColorAtActionScriptConditionData]::LOCATION_Y, [JInteger]::toString_1($this.getPoint_0().y))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MIN_RED, [JInteger]::toString_1($this.getColorRangeInterface_0().getMinRed_0()))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MAX_RED, [JInteger]::toString_1($this.getColorRangeInterface_0().getMaxRed_0()))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MIN_GREEN, [JInteger]::toString_1($this.getColorRangeInterface_0().getMinGreen_0()))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MAX_GREEN, [JInteger]::toString_1($this.getColorRangeInterface_0().getMaxGreen_0()))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MIN_BLUE, [JInteger]::toString_1($this.getColorRangeInterface_0().getMinBlue_0()))
        $hashMap.put_2([ColorAtActionScriptConditionData]::MAX_BLUE, [JInteger]::toString_1($this.getColorRangeInterface_0().getMaxBlue_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptCondition]$this).toXmlNode_1($document)
        $node.appendChild_1([ModDomHelper]::createNodeWithValueNodes_3($document, [ColorAtActionScriptConditionData]::NAME, $this.toHashMap_0()))
        return $node
        return $null
    }
    [object] shouldProcess_1($frame) {
        $capturedBufferedImageCacheable = ([CapturedBufferedImagesCacheSingleton]::getInstance_0()).get_1([JLong]::valueOf_1($frame))
        $bufferedImage = $capturedBufferedImageCacheable.getBufferedImage_0()
        $automaticCacheInterface = [ColorCacheFactory]::getInstance_0()
        $colorInteger = [JInteger]::valueOf_1($bufferedImage.getRGB_2($this.getPoint_0().x, $this.getPoint_0().y))
        $colorCacheable = $automaticCacheInterface.get_1($colorInteger)
        $color = $colorCacheable.getColor_0()
        if ($this.colorRangeInterface.isInRange_1($color)) {
            return ([BasicProfileActionScriptCondition]$this).shouldProcess_1($frame)
        }
        return $false
        return $null
    }
    [void] log_0() {
        $message = [StringMaker]::new().jinit_StringMaker_0().append_1('getPoint(): ').append_1($this.getPoint_0().toString_0()).append_1([CommonSeps]::getInstance_0().NEW_LINE).append_1($this.getColorRangeInterface_0().toString_0()).toString_0()
        $this.logUtil.putF_3($message, $this, 'log')
    }
    [object] getColorRangeInterface_0() {
        return $this.colorRangeInterface
        return $null
    }
    [void] setColorRangeInterface_1($colorRangeInterface_l) {
        $this.colorRangeInterface = $colorRangeInterface_l
    }
}


