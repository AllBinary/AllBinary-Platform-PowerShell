# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardActionScriptInput : BasicProfileActionScriptInput {
    static [string] $jinterfaces = ' KeyboardActionScriptInputInterface '
    [object] $logUtil = $null
    [object] $keyArray = $null
    [object] $keyboardActionScriptInputJPanel = $null
    [object] $press = $false
    [object] $release = $false
    [object] $delayBetweenKeys = 0
    static [object] $NAME = 'Keyboard'

    [void] initFields_KeyboardActionScriptInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.keyArray = [object[]]@(,([KeySingletonFactory]::getInstance_1([KeyEvent]::VK_0)))
    }
    [object] jinit_KeyboardActionScriptInput_1($node) {
        $this.jinit_BasicProfileActionScriptInput_2([KeyboardActionScriptInput]::NAME, $node)
        $this.initFields_KeyboardActionScriptInput()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $actionNode = [DomSearchHelper]::getNode_2([KeyboardActionScriptInputData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if ($childNode.getNodeName_0().startsWith_1([KeyboardActionScriptInputData]::KEY)) {
                    $keyString = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $vector.add_1([JInteger]::valueOf_1($keyString))
                } elseif (($childNode.getNodeName_0().compareTo_1([KeyboardActionScriptInputData]::DELAY_BETWEEN_KEYS) -eq 0)) {
                    $time_l = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setDelayBetweenKeys_1([JInteger]::valueOf_1($time_l).intValue_0())
                } elseif (($childNode.getNodeName_0().compareTo_1([KeyboardActionScriptInputData]::PRESS) -eq 0)) {
                    $value = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setPress_1([JBoolean]::valueOf_1($value))
                } elseif (($childNode.getNodeName_0().compareTo_1([KeyboardActionScriptInputData]::RELEASE) -eq 0)) {
                    $value = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setRelease_1([JBoolean]::valueOf_1($value))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Input Unknown Node'))
                }
            }
            $this.setKeyArray_1($vector.toArrayType_1([object[]]::new($vector.size_0())))
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Input Node Null'))
        }
        $this.setAllowsChildren_1($false)
        if (((-not $this.isPress_0()) -and (-not $this.isRelease_0()))) {
            $this.setNormal_0()
        }
        $this.keyboardActionScriptInputJPanel = [KeyboardActionScriptInputJPanel]::new().jinit_KeyboardActionScriptInputJPanel_1($this)
        return $this
    }
    [object] jinit_KeyboardActionScriptInput_0() {
        $this.jinit_BasicProfileActionScriptInput_1([KeyboardActionScriptInput]::NAME)
        $this.initFields_KeyboardActionScriptInput()
        if (((-not $this.isPress_0()) -and (-not $this.isRelease_0()))) {
            $this.setNormal_0()
        }
        $this.setAllowsChildren_1($false)
        $this.setTime_1(120)
        $this.keyboardActionScriptInputJPanel = [KeyboardActionScriptInputJPanel]::new().jinit_KeyboardActionScriptInputJPanel_1($this)
        return $this
    }
    [object] getDelayBetweenKeys_0() {
        return $this.delayBetweenKeys
        return $null
    }
    [void] setDelayBetweenKeys_1($delayBetweenKeys_l) {
        $this.delayBetweenKeys = $delayBetweenKeys_l
    }
    [object] isPress_0() {
        return $this.press
        return $null
    }
    [void] setPress_1($press_l) {
        $this.press = $press_l
    }
    [object] isRelease_0() {
        return $this.release
        return $null
    }
    [void] setRelease_1($release_l) {
        $this.release = $release_l
    }
    [object] isNormal_0() {
        return ($this.isRelease_0() -and $this.isPress_0())
        return $null
    }
    [void] setNormal_0() {
        $this.setPress_1($true)
        $this.setRelease_1($true)
    }
    [object] getKeyArray_0() {
        return $this.keyArray
        return $null
    }
    [void] setKeyArray_1($keyArray_l) {
        if ((-not [JR]::isNull($keyArray_l))) {
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + [JR]::str($keyArray_l.Length)), $this, 'setKeyArray')
        }
        $this.keyArray = $keyArray_l
    }
    [void] showDialog_0() {
        $this.keyboardActionScriptInputJPanel.getKeyActionJDialog_0().setVisible_1($true)
    }
    [object] getText_0() {
        return $this.getText_1($this.getKeyArray_0())
        return $null
    }
    [void] setText_1($text) {
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + $text), $this, 'setText')
        $integerArray = $this.integerArrayValue_1($text)
        $this.setKeyArray_1($integerArray)
    }
    static [object] getText_1($integerArray) {
        $index = 0
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        while (($index -lt $integerArray.Length)) {
            $nextInteger = $integerArray[$index]
            if ([KeyUtil]::isNormallyDisplayed_1($nextInteger)) {
                $stringBuffer.append_1([KeyEvent]::getKeyText_1($nextInteger))
            } else {
                $stringBuffer.append_1((('&#' + [JR]::str($nextInteger)) + ';'))
            }
            $index++
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] integerArrayValue_1($text) {
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + $text), $this, 'integerArrayValue')
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        while (($index -lt $text.length_0())) {
            $aChar = $text.charAt_1($index)
            if (($aChar -eq 38)) {
                if (($text.charAt_1([JR]::i32($index + 1)) -eq 35)) {
                    $endIndex = $text.indexOf_2(59, [JR]::i32($index + 1))
                    if (($endIndex -ne [JR]::i32(-1))) {
                        $nextCharString = $text.substring_2([JR]::i32($index + 2), $endIndex)
                        $this.logUtil.putF_3((([CommonLabels]::getInstance_0().NEXT + ' Char String: ') + $nextCharString), $this, 'integerArrayValue')
                        $vector.add_1([JInteger]::valueOf_1($nextCharString.substring_2($index, $nextCharString.length_0())))
                        $index = [JR]::i32([JR]::i32($index + $nextCharString.length_0()) + 3)
                        continue
                    }
                }
            }
            $vector.add_1([KeySingletonFactory]::getHashtable_0().get_1([JString]::valueOf_1($aChar)))
            $index++
        }
        $integerArray = $vector.toArrayType_1([object[]]::new($vector.size_0()))
        return $integerArray
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $index = 0
        for (; ($index -lt $this.getKeyArray_0().Length); $index++) {
            $hashMap.put_2(([KeyboardActionScriptInputData]::KEY + [JR]::str($index)), [JInteger]::toString_1($this.getKeyArray_0()[$index]))
        }
        $hashMap.put_2([KeyboardActionScriptInputData]::DELAY_BETWEEN_KEYS, [JInteger]::toString_1($this.getDelayBetweenKeys_0()))
        $hashMap.put_2([KeyboardActionScriptInputData]::PRESS, [JBoolean]::toString_1($this.isPress_0()))
        $hashMap.put_2([KeyboardActionScriptInputData]::RELEASE, [JBoolean]::toString_1($this.isRelease_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptInput]$this).toXmlNode_1($document)
        $node.appendChild_1([ModDomHelper]::createNodeWithValueNodes_3($document, [KeyboardActionScriptInputData]::NAME, $this.toHashMap_0()))
        return $node
        return $null
    }
    [void] process_1($frame) {
        [KeyboardInputAutomationProcessor]::process_1($this)
    }
    [void] log_0() {
        $this.logUtil.putF_3($this.toString_0(), $this, 'log')
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicProfileActionScriptInput]$this).toString_0())
        $stringBuffer.append_1(' Text: ')
        $stringBuffer.append_1($this.getText_0())
        $stringBuffer.append_1(' isPress: ')
        $stringBuffer.appendboolean_1($this.isPress_0())
        $stringBuffer.append_1(' isRelease: ')
        $stringBuffer.appendboolean_1($this.isRelease_0())
        $stringBuffer.append_1(' Between Key Delay: ')
        $stringBuffer.appendint_1($this.getDelayBetweenKeys_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


