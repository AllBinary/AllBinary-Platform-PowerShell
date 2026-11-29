# Generated Code Do Not Modify
# package org.allbinary.game.input

class J2MEKeyFactory : JObject {
    [object] $gameKeyFactory = $null
    static [object] $instance = $null

    static J2MEKeyFactory() {
        [J2MEKeyFactory]::instance = [J2MEKeyFactory]::new().jinit_J2MEKeyFactory_0()
    }

    [void] initFields_J2MEKeyFactory() {
        $this.gameKeyFactory = [GameKeyFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [J2MEKeyFactory]::instance
        return $null
    }
    [object] jinit_J2MEKeyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_J2MEKeyFactory()
        return $this
    }
    [void] init_0() {
        $gameKeyArray = [object[]]@($this.gameKeyFactory.DOWN, $this.gameKeyFactory.FIRE, $this.gameKeyFactory.GAME_A, $this.gameKeyFactory.GAME_B, $this.gameKeyFactory.GAME_C, $this.gameKeyFactory.GAME_D, $this.gameKeyFactory.KEY_NUM0, $this.gameKeyFactory.KEY_NUM1, $this.gameKeyFactory.KEY_NUM2, $this.gameKeyFactory.KEY_NUM3, $this.gameKeyFactory.KEY_NUM4, $this.gameKeyFactory.KEY_NUM5, $this.gameKeyFactory.KEY_NUM6, $this.gameKeyFactory.KEY_NUM7, $this.gameKeyFactory.KEY_NUM8, $this.gameKeyFactory.KEY_NUM9, $this.gameKeyFactory.KEY_POUND, $this.gameKeyFactory.KEY_STAR, $this.gameKeyFactory.LEFT, $this.gameKeyFactory.LEVEL_DOWN, $this.gameKeyFactory.LEVEL_UP, $this.gameKeyFactory.NONE, $this.gameKeyFactory.RIGHT, $this.gameKeyFactory.UP)
        $inputFactory = [InputFactory]::getInstance_0()
        $index = $gameKeyArray.Length
        for (; ((--$index) -ge 0); ) {
            $inputFactory.add_2($gameKeyArray[$index].getId_0(), $gameKeyArray[$index])
        }
    }
    [object] isSubmission_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.FIRE))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isDelete_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.GAME_D))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isBackSpace_1($input_) {
        return $false
        return $null
    }
    [object] isUp_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.UP))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isDown_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.DOWN))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isLeft_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.LEFT))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isRight_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.RIGHT))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isEnter_1($input_) {
        if (([JR]::eq($input_, $this.gameKeyFactory.FIRE))) {
            return $true
        }
        return $false
        return $null
    }
}


