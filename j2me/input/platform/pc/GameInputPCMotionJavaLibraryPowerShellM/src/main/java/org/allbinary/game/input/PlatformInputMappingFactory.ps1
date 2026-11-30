# Generated Code Do Not Modify
# package org.allbinary.game.input

class PlatformInputMappingFactory : JObject {
    [object] $logUtil = $null
    [object] $inputToGameKeyMapping = $null
    static [object] $instance = $null

    static PlatformInputMappingFactory() {
        [PlatformInputMappingFactory]::instance = [PlatformInputMappingFactory]::new().jinit_PlatformInputMappingFactory_0()
    }

    [void] initFields_PlatformInputMappingFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.inputToGameKeyMapping = [PersistentInputMapping]::getNullInstance_0()
    }

    [object] jinit_PlatformInputMappingFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformInputMappingFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PlatformInputMappingFactory]::instance
        return $null
    }
    [object] getPersistentInputMappingInstance_0() {
        try {
            if (([JR]::eq($this.inputToGameKeyMapping, [PersistentInputMapping]::getNullInstance_0()))) {
                $this.inputToGameKeyMapping = [MotionLaptopGameInputMapping]::new().jinit_MotionLaptopGameInputMapping_0()
            }
        } catch {
            $jcaughtN67010 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67010, [Exception])) {
                $e = $jcaughtN67010
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            } else {
                throw $jcaughtN67010
            }
        }
        return $this.inputToGameKeyMapping
        return $null
    }
}


