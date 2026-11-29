# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonStrafeRightResource : TouchButtonResource {
    static [object] $instance = $null

    static TouchButtonStrafeRightResource() {
        [TouchButtonStrafeRightResource]::instance = [TouchButtonStrafeRightResource]::new().jinit_TouchButtonStrafeRightResource_0()
    }

    [void] initFields_TouchButtonStrafeRightResource() {
    }
    static [object] getInstance_0() {
        return [TouchButtonStrafeRightResource]::instance
        return $null
    }
    [object] jinit_TouchButtonStrafeRightResource_0() {
        $this.jinit_TouchButtonResource_2('/touch_button_strafe_right_arrow_64_by_64.png', '/touch_button_strafe_right_arrow_hint_64_by_64.png')
        $this.initFields_TouchButtonStrafeRightResource()
        return $this
    }
}


