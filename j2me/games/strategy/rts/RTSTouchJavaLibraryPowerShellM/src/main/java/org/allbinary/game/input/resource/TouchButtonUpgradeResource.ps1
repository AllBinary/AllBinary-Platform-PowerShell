# Generated Code Do Not Modify
# package org.allbinary.game.input.resource

class TouchButtonUpgradeResource : TouchButtonResource {
    static [object] $instance = $null

    static TouchButtonUpgradeResource() {
        [TouchButtonUpgradeResource]::instance = [TouchButtonUpgradeResource]::new().jinit_TouchButtonUpgradeResource_0()
    }

    [void] initFields_TouchButtonUpgradeResource() {
    }
    static [object] getInstance_0() {
        return [TouchButtonUpgradeResource]::instance
        return $null
    }
    [object] jinit_TouchButtonUpgradeResource_0() {
        $this.jinit_TouchButtonResource_2('/touch_button_upgrade_64_by_64.png', '/touch_button_upgrade_hint_64_by_64.png')
        $this.initFields_TouchButtonUpgradeResource()
        return $this
    }
}


