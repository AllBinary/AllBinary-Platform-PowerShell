# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchScreenFactory : JObject {
    [object] $logUtil = $null
    [object] $touch = $false
    [object] $multiTouch = $false
    [object] $multiTouchDistinct = $false
    [object] $touchScreenType = $null
    static [object] $SINGLETON = $null

    static TouchScreenFactory() {
        [TouchScreenFactory]::SINGLETON = [TouchScreenFactory]::new().jinit_TouchScreenFactory_0()
    }

    [void] initFields_TouchScreenFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.touchScreenType = [TouchScreenTypesFactory]::getInstance_0().NOTOUCH
    }
    [object] jinit_TouchScreenFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchScreenFactory()
        try {
            $this.setTouch_1($true)
            $this.setMultiTouch_1($false)
        } catch {
            $jcaughtN66750 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66750, [Exception])) {
                $e = $jcaughtN66750
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, [TouchScreenFactory]::SINGLETON, $commonStrings.GET_INSTANCE, $e)
            } else {
                throw $jcaughtN66750
            }
        }
        return $this
    }
    static [object] getInstance_0() {
        return [TouchScreenFactory]::SINGLETON
        return $null
    }
    [void] setMultiTouch_1($multiTouch_l) {
        $this.multiTouch = $multiTouch_l
    }
    [object] isMultiTouch_0() {
        return $this.multiTouch
        return $null
    }
    [void] setTouch_1($touch_l) {
        $this.touch = $touch_l
    }
    [object] isTouch_0() {
        return $this.touch
        return $null
    }
    [void] setMultiTouchDistinct_1($multiTouchDistinct_l) {
        $this.multiTouchDistinct = $multiTouchDistinct_l
    }
    [object] isMultiTouchDistinct_0() {
        return $this.multiTouchDistinct
        return $null
    }
    [void] setTouchScreenType_1($touchScreenType_l) {
        $this.touchScreenType = $touchScreenType_l
    }
    [object] getTouchScreenType_0() {
        return $this.touchScreenType
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('TouchScreen: ')
        $stringBuffer.appendboolean_1($this.isTouch_0())
        $stringBuffer.append_1(' MultiTouch: ')
        $stringBuffer.appendboolean_1($this.isMultiTouch_0())
        $stringBuffer.append_1(' Distinct MultiTouch: ')
        $stringBuffer.appendboolean_1($this.isMultiTouchDistinct_0())
        $stringBuffer.append_1(' TouchScreenType: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getTouchScreenType_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


