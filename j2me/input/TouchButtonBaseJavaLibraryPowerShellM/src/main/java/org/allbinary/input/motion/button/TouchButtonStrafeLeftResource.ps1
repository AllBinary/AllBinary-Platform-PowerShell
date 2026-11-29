# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonStrafeLeftResource : TouchButtonResource {
    static [object] $instance = $null

    static TouchButtonStrafeLeftResource() {
        [TouchButtonStrafeLeftResource]::instance = [TouchButtonStrafeLeftResource]::new().jinit_TouchButtonStrafeLeftResource_0()
    }

    [void] initFields_TouchButtonStrafeLeftResource() {
    }
    static [object] getInstance_0() {
        return [TouchButtonStrafeLeftResource]::instance
        return $null
    }
    [object] jinit_TouchButtonStrafeLeftResource_0() {
        $this.jinit_TouchButtonResource_2('/touch_button_strafe_left_arrow_64_by_64.png', '/touch_button_strafe_left_arrow_hint_64_by_64.png')
        $this.initFields_TouchButtonStrafeLeftResource()
        return $this
    }
}


