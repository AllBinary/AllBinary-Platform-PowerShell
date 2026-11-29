# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class CommandTextItem : ABTextItem {
    [object] $command = $null

    [void] initFields_CommandTextItem() {
    }
    [object] jinit_CommandTextItem_5($command_l, $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABTextItem_5($command_l.getLabel_0(), $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_CommandTextItem()
        $this.command = $command_l
        return $this
    }
    [object] isFocusable_0() {
        return $true
        return $null
    }
    [object] getCommand_0() {
        return $this.command
        return $null
    }
}


