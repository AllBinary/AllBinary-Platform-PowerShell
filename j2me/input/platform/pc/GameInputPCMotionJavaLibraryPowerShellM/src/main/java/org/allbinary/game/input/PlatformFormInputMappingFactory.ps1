# Generated Code Do Not Modify
# package org.allbinary.game.input

class PlatformFormInputMappingFactory : JObject {
    [object] $logUtil = $null
    [object] $inputToGameKeyMapping = $null
    static [object] $instance = $null

    static PlatformFormInputMappingFactory() {
        [PlatformFormInputMappingFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_PlatformFormInputMappingFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.inputToGameKeyMapping = [InputToGameKeyMapping]::getNullInstance_0()
    }

    [object] jinit_PlatformFormInputMappingFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformFormInputMappingFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([PlatformFormInputMappingFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [PlatformFormInputMappingFactory]::instance = [PlatformFormInputMappingFactory]::new().jinit_PlatformFormInputMappingFactory_0()
        }
        return [PlatformFormInputMappingFactory]::instance
        return $null
    }
    [object] getOrCreate_0() {
        try {
            if (([JR]::eq($this.inputToGameKeyMapping, [InputToGameKeyMapping]::getNullInstance_0()))) {
                $pcKeyFactory = [PCKeyFactory]::getInstance_0()
                $inputToGameKeyMapping_l = [InputToGameKeyMapping]::new().jinit_InputToGameKeyMapping_0()
                $gameKeyFactory = [GameKeyFactory]::getInstance_0()
                $basicTouchInputFactory = [BasicTouchInputFactory]::getInstance_0()
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.UP, $pcKeyFactory.DPAD_UP)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.DOWN, $pcKeyFactory.DPAD_DOWN)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.LEFT, $pcKeyFactory.DPAD_LEFT)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.RIGHT, $pcKeyFactory.DPAD_RIGHT)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.KEY_NUM1, $pcKeyFactory.ENTER)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.UP, $basicTouchInputFactory.UP)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.LEFT, $basicTouchInputFactory.LEFT)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.RIGHT, $basicTouchInputFactory.RIGHT)
                $inputToGameKeyMapping_l.add_2($gameKeyFactory.DOWN, $basicTouchInputFactory.DOWN)
                $this.inputToGameKeyMapping = $inputToGameKeyMapping_l
            }
        } catch {
            $jcaughtN70455 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70455, [Exception])) {
                $e = $jcaughtN70455
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            } else {
                throw $jcaughtN70455
            }
        }
        return $this.inputToGameKeyMapping
        return $null
    }
}


