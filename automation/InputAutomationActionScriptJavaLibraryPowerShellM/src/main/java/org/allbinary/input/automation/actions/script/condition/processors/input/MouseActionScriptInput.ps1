# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseActionScriptInput : BasicProfileActionScriptInput {
    static [string] $jinterfaces = ' MouseActionScriptInputInterface '
    [object] $logUtil = $null
    [object] $point = $null
    [object] $buttons = 0
    [object] $mouseActionScriptInputJPanel = $null
    static [object] $NAME = 'Mouse'

    [void] initFields_MouseActionScriptInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MouseActionScriptInput_1($node) {
        $this.jinit_BasicProfileActionScriptInput_2([MouseActionScriptInput]::NAME, $node)
        $this.initFields_MouseActionScriptInput()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.point = [Point]::new().jinit_Point_0()
        $actionNode = [DomSearchHelper]::getNode_2([MouseActionScriptInputData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if (($childNode.getNodeName_0().compareTo_1([MouseActionScriptInputData]::BUTTONS) -eq 0)) {
                    $buttons_l = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setButtonClicks_1([JInteger]::valueOf_1($buttons_l).intValue_0())
                } elseif (($childNode.getNodeName_0().compareTo_1([MouseActionScriptInputData]::MOVE) -eq 0)) {
                    $mouseXNode = [DomSearchHelper]::getNode_2([MouseActionScriptInputData]::MOVE_X, $childNode.getChildNodes_0())
                    $mouseXString = [DomNodeHelper]::getTextNodeValue_1($mouseXNode)
                    $mouseXInteger = [JInteger]::valueOf_1($mouseXString)
                    $mouseYNode = [DomSearchHelper]::getNode_2([MouseActionScriptInputData]::MOVE_Y, $childNode.getChildNodes_0())
                    $mouseYString = [DomNodeHelper]::getTextNodeValue_1($mouseYNode)
                    $mouseYInteger = [JInteger]::valueOf_1($mouseYString)
                    $newPoint = [Point]::new().jinit_Point_2($mouseXInteger.intValue_0(), $mouseYInteger.intValue_0())
                    $this.setPoint_1($newPoint)
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Input Unknown Node'))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Input Node Null'))
        }
        $this.setAllowsChildren_1($false)
        $this.mouseActionScriptInputJPanel = [MouseActionScriptInputJPanel]::new().jinit_MouseActionScriptInputJPanel_1($this)
        return $this
    }
    [object] jinit_MouseActionScriptInput_0() {
        $this.jinit_BasicProfileActionScriptInput_1([MouseActionScriptInput]::NAME)
        $this.initFields_MouseActionScriptInput()
        $this.point = [Point]::new().jinit_Point_0()
        $this.setAllowsChildren_1($false)
        $this.mouseActionScriptInputJPanel = [MouseActionScriptInputJPanel]::new().jinit_MouseActionScriptInputJPanel_1($this)
        return $this
    }
    [void] setPoint_1($point_l) {
        $this.point = $point_l
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [object] getButtonClicks_0() {
        return $this.buttons
        return $null
    }
    [void] setButtonClicks_1($buttons_l) {
        $this.buttons = $buttons_l
    }
    [void] showDialog_0() {
        $this.mouseActionScriptInputJPanel.getMouseActionJDialog_0().setVisible_1($true)
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([MouseActionScriptInputData]::BUTTONS, [JInteger]::toString_1($this.getButtonClicks_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptInput]$this).toXmlNode_1($document)
        $mouseNode = [ModDomHelper]::createNodeWithValueNodes_3($document, [MouseActionScriptInputData]::NAME, $this.toHashMap_0())
        $node.appendChild_1($mouseNode)
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([MouseActionScriptInputData]::MOVE_X, [JInteger]::toString_1($this.getPoint_0().x))
        $hashMap.put_2([MouseActionScriptInputData]::MOVE_Y, [JInteger]::toString_1($this.getPoint_0().y))
        $mouseNode.appendChild_1([ModDomHelper]::createNodeWithValueNodes_3($document, [MouseActionScriptInputData]::MOVE, $hashMap))
        return $node
        return $null
    }
    [void] process_1($frame) {
        [MouseInputAutomationProcessor]::process_1($this)
    }
    [void] log_0() {
        $buttonStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $buttonStringBuffer.append_1('1: ')
        $booleanFactory = [BooleanFactory]::getInstance_0()
        if ((-not [JR]::eq((($this.getButtonClicks_0() -band [InputEvent]::BUTTON1_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.TRUE_STRING)
        } else {
            $buttonStringBuffer.append_1($booleanFactory.FALSE_STRING)
        }
        $buttonStringBuffer.append_1(' 2: ')
        if ((-not [JR]::eq((($this.getButtonClicks_0() -band [InputEvent]::BUTTON2_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.TRUE_STRING)
        } else {
            $buttonStringBuffer.append_1($booleanFactory.FALSE_STRING)
        }
        $buttonStringBuffer.append_1(' 3: ')
        if ((-not [JR]::eq((($this.getButtonClicks_0() -band [InputEvent]::BUTTON3_MASK)), 0))) {
            $buttonStringBuffer.append_1($booleanFactory.TRUE_STRING)
        } else {
            $buttonStringBuffer.append_1($booleanFactory.FALSE_STRING)
        }
        $this.logUtil.putF_3(((((('Input Type: ' + $this.getInputRobotInterface_0().getName_0()) + ' Point: ') + [JR]::str($this.getPoint_0())) + ' Buttons Clicked: ') + $buttonStringBuffer.toString_0()), $this, 'log')
    }
}


