# Generated Code Do Not Modify
# package org.allbinary.game.input.resource

class TouchButtonDowngradeResource : TouchButtonResource {
    static [object] $instance = $null

    static TouchButtonDowngradeResource() {
        [TouchButtonDowngradeResource]::instance = [TouchButtonDowngradeResource]::new().jinit_TouchButtonDowngradeResource_0()
    }

    [void] initFields_TouchButtonDowngradeResource() {
    }
    static [object] getInstance_0() {
        return [TouchButtonDowngradeResource]::instance
        return $null
    }
    [object] jinit_TouchButtonDowngradeResource_0() {
        $this.jinit_TouchButtonResource_2('/touch_button_downgrade_64_by_64.png', '/touch_button_downgrade_hint_64_by_64.png')
        $this.initFields_TouchButtonDowngradeResource()
        return $this
    }
}


