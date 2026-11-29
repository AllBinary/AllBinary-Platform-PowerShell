# Generated Code Do Not Modify
# package org.allbinary.game.input

class PlatformKeyFactory : JObject {
    [object] $androidKeyFactory = $null
    static [object] $instance = $null

    static PlatformKeyFactory() {
        [PlatformKeyFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_PlatformKeyFactory() {
        $this.androidKeyFactory = [ActivityFractureControllerUtilFactory]::getInstance_0()
    }

    [object] jinit_PlatformKeyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformKeyFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([PlatformKeyFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [PlatformKeyFactory]::instance = [PlatformKeyFactory]::new().jinit_PlatformKeyFactory_0()
        }
        return [PlatformKeyFactory]::instance
        return $null
    }
    [object] getString_1($keyCode) {
        return [AndroidGameKey]::getString_1($keyCode)
        return $null
    }
    [object] isSubmission_1($input_) {
        return $this.androidKeyFactory.isSubmission_1($input_)
        return $null
    }
    [object] isDelete_1($input_) {
        return $this.androidKeyFactory.isDelete_1($input_)
        return $null
    }
    [object] isBackSpace_1($input_) {
        return $this.androidKeyFactory.isBackSpace_1($input_)
        return $null
    }
    [object] isLeft_1($input_) {
        return $this.androidKeyFactory.isLeft_1($input_)
        return $null
    }
    [object] isRight_1($input_) {
        return $this.androidKeyFactory.isRight_1($input_)
        return $null
    }
    [object] isUp_1($input_) {
        return $this.androidKeyFactory.isUp_1($input_)
        return $null
    }
    [object] isDown_1($input_) {
        return $this.androidKeyFactory.isDown_1($input_)
        return $null
    }
    [object] isEnter_1($input_) {
        return $this.androidKeyFactory.isEnter_1($input_)
        return $null
    }
}


