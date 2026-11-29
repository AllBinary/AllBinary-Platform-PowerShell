# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

class ProfileActionScriptItem : DefaultMutableTreeNode {
    static [string] $jinterfaces = ' ProfileActionScriptItemInterface ActionListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $jPopupMenu = $null
    static [object] $EDIT = 'Edit'
    static [object] $DELETE = 'Delete'
    static [object] $NEW_CONDITION = 'New Condition'
    static [object] $NEW_INPUT = 'New Input'
    static [object] $NEW_OUTPUT = 'New Output'
    static [object] $NEW_COLOR_AT = 'Color At'
    static [object] $NEW_TIME_INTERVAL = 'Time Interval'
    static [object] $NEW_ALWAYS = 'Always On/Off'
    static [object] $NEW_KEY_INPUT = 'Key'
    static [object] $NEW_MOUSE_INPUT = 'Mouse'
    static [object] $NEW_JOYSTICK_INPUT = 'Joystick'
    static [object] $NEW_IMAGE_OUTPUT = 'Image'

    [void] initFields_ProfileActionScriptItem() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ProfileActionScriptItem_2($label, $node) {
        $this.jinit_DefaultMutableTreeNode_1($label)
        $this.initFields_ProfileActionScriptItem()
        $this.init_0()
        $this.logUtil.putF_3(('Label: ' + $label), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] jinit_ProfileActionScriptItem_1($label) {
        $this.jinit_DefaultMutableTreeNode_1($label)
        $this.initFields_ProfileActionScriptItem()
        $this.init_0()
        $this.logUtil.putF_3(('Label: ' + $label), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [void] init_0() {
        $this.setJPopupMenu_1([JPopupMenu]::new().jinit_JPopupMenu_0())
        $jMenuItemEdit = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::EDIT)
        $jMenuItemDelete = [JMenuItem]::new().jinit_JMenuItem_1([ProfileActionScriptItem]::DELETE)
        $jMenuItemEdit.addActionListener_1($this)
        $jMenuItemDelete.addActionListener_1($this)
        $this.getJPopupMenu_0().add_1($jMenuItemEdit)
        $this.getJPopupMenu_0().add_1($jMenuItemDelete)
    }
    [void] process_1($frame) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getJPopupMenu_0() {
        return $this.jPopupMenu
        return $null
    }
    [void] showDialog_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] actionPerformed_1($actionEvent) {
        if (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::EDIT) -eq 0)) {
            $this.showDialog_0()
        }
    }
    [void] setJPopupMenu_1($jPopupMenu_l) {
        $this.jPopupMenu = $jPopupMenu_l
    }
}


