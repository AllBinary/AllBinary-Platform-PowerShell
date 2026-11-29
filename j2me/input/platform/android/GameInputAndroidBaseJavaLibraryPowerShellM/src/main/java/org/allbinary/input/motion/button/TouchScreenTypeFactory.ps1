# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchScreenTypeFactory : JObject {
    static [object] $instance = $null

    static TouchScreenTypeFactory() {
        [TouchScreenTypeFactory]::instance = [TouchScreenTypeFactory]::new().jinit_TouchScreenTypeFactory_0()
    }

    [void] initFields_TouchScreenTypeFactory() {
    }

    [object] jinit_TouchScreenTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchScreenTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [TouchScreenTypeFactory]::instance
        return $null
    }
    [void] update_1($activity) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $touchScreenFactory = [TouchScreenFactory]::getInstance_0()
        $touchScreenTypesFactory = [TouchScreenTypesFactory]::getInstance_0()
        $configuration = $activity.getResources_0().getConfiguration_0()
        $touchScreen = $configuration.touchscreen
        if (([JR]::eq($touchScreen, [Configuration]::TOUCHSCREEN_FINGER))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.FINGER)
            if ((-not $touchScreenFactory.isTouch_0())) {
                [PreLogUtil]::put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', $this, $commonStrings.PROCESS)
                $touchScreenFactory.setTouch_1($true)
            }
        } elseif (([JR]::eq($touchScreen, [Configuration]::TOUCHSCREEN_STYLUS))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.STYLUS)
            if ((-not $touchScreenFactory.isTouch_0())) {
                [PreLogUtil]::put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', $this, $commonStrings.PROCESS)
                $touchScreenFactory.setTouch_1($true)
            }
        } elseif (([JR]::eq($touchScreen, [Configuration]::TOUCHSCREEN_NOTOUCH))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.NOTOUCH)
        } elseif (([JR]::eq($touchScreen, [Configuration]::TOUCHSCREEN_UNDEFINED))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.UNDEFINED)
        }
    }
}


