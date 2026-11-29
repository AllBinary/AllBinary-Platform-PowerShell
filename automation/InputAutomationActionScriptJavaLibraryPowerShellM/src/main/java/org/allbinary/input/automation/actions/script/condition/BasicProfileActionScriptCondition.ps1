# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class BasicProfileActionScriptCondition : ProfileActionScriptItem {
    static [string] $jinterfaces = ' ProfileActionScriptConditionInterface '
    [object] $logUtil = $null
    [object] $profileActionProcessorInterfaceVector = $null
    [object] $profileActionConditionInterfaceVector = $null

    [void] initFields_BasicProfileActionScriptCondition() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicProfileActionScriptCondition_2($label, $node) {
        $this.jinit_ProfileActionScriptItem_2($label, $node)
        $this.initFields_BasicProfileActionScriptCondition()
        $this.init_0()
        $nodeList = $node.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $actionItemNode = $nodeList.item_1($index)
            if (([JR]::eq($actionItemNode.getNodeType_0(), [Node]::ELEMENT_NODE))) {
                if (($actionItemNode.getNodeName_0().compareTo_1([GenericProfileActionScriptConditionData]::NAME) -eq 0)) {
                    $this.addCondition_1([ProfileActionScriptConditionFactory]::getInstance_1($actionItemNode))
                } elseif (($actionItemNode.getNodeName_0().compareTo_1([GenericProfileActionScriptInputData]::NAME) -eq 0)) {
                    $this.addProcessor_1([ProfileActionScriptInputFactory]::getInstance_1($actionItemNode))
                } elseif (($actionItemNode.getNodeName_0().compareTo_1([GenericProfileActionScriptOutputData]::NAME) -eq 0)) {
                    $this.addProcessor_1([ProfileActionScriptOutputFactory]::getInstance_1($actionItemNode))
                }
            }
        }
        return $this
    }
    [void] addProcessorNodes_1($node) {
        $nodeList = $node.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $processorActionItemNode = $nodeList.item_1($index)
            if (($processorActionItemNode.getNodeName_0().compareTo_1([GenericProfileActionScriptInputData]::NAME) -eq 0)) {
                $this.addProcessor_1([ProfileActionScriptInputFactory]::getInstance_1($processorActionItemNode))
            } elseif (($processorActionItemNode.getNodeName_0().compareTo_1([GenericProfileActionScriptOutputData]::NAME) -eq 0)) {
                $this.addProcessor_1([ProfileActionScriptOutputFactory]::getInstance_1($processorActionItemNode))
            }
        }
    }
    [object] jinit_BasicProfileActionScriptCondition_1($label) {
        $this.jinit_ProfileActionScriptItem_1($label)
        $this.initFields_BasicProfileActionScriptCondition()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.setProfileActionProcessorInterfaceVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        $this.setProfileActionConditionInterfaceVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        $this.getJPopupMenu_0().add_1($this.getConditionJPopupMenu_0())
        $this.getJPopupMenu_0().add_1($this.getInputJPopupMenu_0())
        $this.getJPopupMenu_0().add_1($this.getOutputJPopupMenu_0())
    }
    [object] getConditionJPopupMenu_0() {
        $jMenu = [JMenu]::new().jinit_JMenu_1([ProfileActionScriptItem]::NEW_CONDITION)
        $jMenuItemColorAt = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_COLOR_AT)
        $jMenuItemAlways = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_ALWAYS)
        $jMenuItemTimeInterval = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_TIME_INTERVAL)
        $jMenuItemColorAt.addActionListener_1($this)
        $jMenuItemAlways.addActionListener_1($this)
        $jMenuItemTimeInterval.addActionListener_1($this)
        $jMenu.add_1($jMenuItemColorAt)
        $jMenu.add_1($jMenuItemAlways)
        $jMenu.add_1($jMenuItemTimeInterval)
        return $jMenu
        return $null
    }
    [object] getInputJPopupMenu_0() {
        $jMenu = [JMenu]::new().jinit_JMenu_1([ProfileActionScriptItem]::NEW_INPUT)
        $jMenuItemKey = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_KEY_INPUT)
        $jMenuItemMouse = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_MOUSE_INPUT)
        $jMenuItemJoystick = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_JOYSTICK_INPUT)
        $jMenuItemKey.addActionListener_1($this)
        $jMenuItemMouse.addActionListener_1($this)
        $jMenuItemJoystick.addActionListener_1($this)
        $jMenu.add_1($jMenuItemKey)
        $jMenu.add_1($jMenuItemMouse)
        $jMenu.add_1($jMenuItemJoystick)
        return $jMenu
        return $null
    }
    [object] getOutputJPopupMenu_0() {
        $jMenu = [JMenu]::new().jinit_JMenu_1([ProfileActionScriptItem]::NEW_OUTPUT)
        $jMenuItemImage = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::NEW_IMAGE_OUTPUT)
        $jMenuItemImage.addActionListener_1($this)
        $jMenu.add_1($jMenuItemImage)
        return $jMenu
        return $null
    }
    [void] addProcessor_1($profileActionProcessorInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'addInput')
        $this.getProfileActionProcessorInterfaceVector_0().add_1($profileActionProcessorInterface)
        $this.add_1($profileActionProcessorInterface)
    }
    [void] removeProcessor_1($profileActionProcessorInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'removeInput')
        $this.getProfileActionProcessorInterfaceVector_0().remove_1($profileActionProcessorInterface)
        $this.remove_1($profileActionProcessorInterface)
    }
    [void] removeCondition_1($profileActionScriptNodeInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'removeCondition')
        $this.getProfileActionConditionInterfaceVector_0().remove_1($profileActionScriptNodeInterface)
        $this.remove_1($profileActionScriptNodeInterface)
    }
    [void] addCondition_1($profileActionScriptNodeInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'addCondition')
        $this.getProfileActionConditionInterfaceVector_0().add_1($profileActionScriptNodeInterface)
        $this.add_1($profileActionScriptNodeInterface)
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptConditionData]::NAME)
        $profileActionConditionInterfaceVector_l = $this.getProfileActionConditionInterfaceVector_0()
        $size = $profileActionConditionInterfaceVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $profileActionConditionInterface = $profileActionConditionInterfaceVector_l.get_1($index)
            $node.appendChild_1($profileActionConditionInterface.toXmlNode_1($document))
        }
        $profileActionProcessorInterfaceVector_l = $this.getProfileActionProcessorInterfaceVector_0()
        $size2 = $profileActionProcessorInterfaceVector_l.size_0()
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $profileActionProcessorInterface = $profileActionProcessorInterfaceVector_l.get_1($index)
            $node.appendChild_1($profileActionProcessorInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
    [object] getProfileActionConditionInterfaceVector_0() {
        return $this.profileActionConditionInterfaceVector
        return $null
    }
    [void] setProfileActionConditionInterfaceVector_1($profileActionConditionInterfaceVector_l) {
        $this.profileActionConditionInterfaceVector = $profileActionConditionInterfaceVector_l
    }
    [void] actionPerformed_1($actionEvent) {
        try {
            ([ProfileActionScriptItem]$this).actionPerformed_1($actionEvent)
            if (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::DELETE) -eq 0)) {
                if ([JR]::instanceOf($this.getParent_0(), [ProfileActionScriptNodeInterface])) {
                    $profileActionScriptNodeInterface = $this.getParent_0()
                    $profileActionScriptNodeInterface.removeCondition_1($this)
                    [JTreeInterfaceFactory]::getInstance_0().getJTreeInterface_0().updateJTree_0()
                }
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_COLOR_AT) -eq 0)) {
                $this.addCondition_1([ColorAtActionScriptCondition]::new().jinit_ColorAtActionScriptCondition_0())
                $this.updateTree_0()
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_ALWAYS) -eq 0)) {
                $this.addCondition_1([AlwaysActionScriptCondition]::new().jinit_AlwaysActionScriptCondition_0())
                $this.updateTree_0()
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_TIME_INTERVAL) -eq 0)) {
                $this.addCondition_1([TimeIntervalActionScriptCondition]::new().jinit_TimeIntervalActionScriptCondition_0())
                $this.updateTree_0()
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_KEY_INPUT) -eq 0)) {
                $this.addProcessor_1([KeyboardActionScriptInput]::new().jinit_KeyboardActionScriptInput_0())
                $this.updateTree_0()
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_MOUSE_INPUT) -eq 0)) {
                $this.addProcessor_1([MouseActionScriptInput]::new().jinit_MouseActionScriptInput_0())
                $this.updateTree_0()
            } elseif (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::NEW_IMAGE_OUTPUT) -eq 0)) {
                $this.addProcessor_1([ImageActionScriptOutput]::new().jinit_ImageActionScriptOutput_0())
                $this.updateTree_0()
            }
        } catch {
            $jcaughtN76079 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76079, [Exception])) {
                $e = $jcaughtN76079
            $this.logUtil.put_4('Error', $this, 'actionPerformed', $e)
            } else {
                throw $jcaughtN76079
            }
        }
    }
    [object] getProfileActionProcessorInterfaceVector_0() {
        return $this.profileActionProcessorInterfaceVector
        return $null
    }
    [void] setProfileActionProcessorInterfaceVector_1($profileActionProcessorInterfaceVector_l) {
        $this.profileActionProcessorInterfaceVector = $profileActionProcessorInterfaceVector_l
    }
    [void] updateTree_0() {
        [JTreeInterfaceFactory]::getInstance_0().getJTreeInterface_0().updateJTree_0()
        $treePath = [TreePath]::new().jinit_TreePath_1($this)
        [JTreeInterfaceFactory]::getInstance_0().getJTreeInterface_0().getActionScriptJTree_0().expandPath_1($treePath)
    }
    [object] shouldProcess_1($frame) {
        $profileActionConditionInterfaceVector_l = $this.getProfileActionConditionInterfaceVector_0()
        $size = $profileActionConditionInterfaceVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $profileActionScriptConditionInterface = $profileActionConditionInterfaceVector_l.get_1($index)
            if ((-not $profileActionScriptConditionInterface.shouldProcess_1($frame))) {
                return $false
            }
        }
        return $true
        return $null
    }
    [void] process_1($frame) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Start - Processing ').appendint_1($this.getProfileActionProcessorInterfaceVector_0().size_0()).append_1(' inputs').toString_0(), $this, $this.commonStrings.PROCESS)
        $profileActionProcessorInterfaceVector_l = $this.getProfileActionProcessorInterfaceVector_0()
        $size = $profileActionProcessorInterfaceVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $profileActionScriptProcessorInterface = $profileActionProcessorInterfaceVector_l.get_1($index)
            $profileActionScriptProcessorInterface.process_1($frame)
        }
    }
}


