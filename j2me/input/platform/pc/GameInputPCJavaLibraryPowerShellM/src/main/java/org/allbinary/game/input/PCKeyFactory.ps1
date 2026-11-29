# Generated Code Do Not Modify
# package org.allbinary.game.input

class PCKeyFactory : JObject {
    [object] $keyEventWrapper = $null
    [object] $UNKNOWN = $null
    [object] $ENTER = $null
    [object] $_A = $null
    [object] $_B = $null
    [object] $_C = $null
    [object] $_D = $null
    [object] $_E = $null
    [object] $_F = $null
    [object] $_G = $null
    [object] $_H = $null
    [object] $_I = $null
    [object] $_J = $null
    [object] $_K = $null
    [object] $_L = $null
    [object] $_M = $null
    [object] $_N = $null
    [object] $_O = $null
    [object] $_P = $null
    [object] $_Q = $null
    [object] $_R = $null
    [object] $_S = $null
    [object] $_T = $null
    [object] $_U = $null
    [object] $_V = $null
    [object] $_W = $null
    [object] $_X = $null
    [object] $_Y = $null
    [object] $_Z = $null
    [object] $a = $null
    [object] $b = $null
    [object] $c = $null
    [object] $d = $null
    [object] $e = $null
    [object] $f = $null
    [object] $g = $null
    [object] $h = $null
    [object] $i = $null
    [object] $j = $null
    [object] $k = $null
    [object] $l = $null
    [object] $m = $null
    [object] $n = $null
    [object] $o = $null
    [object] $p = $null
    [object] $q = $null
    [object] $r = $null
    [object] $s = $null
    [object] $t = $null
    [object] $u = $null
    [object] $v = $null
    [object] $w = $null
    [object] $x = $null
    [object] $y = $null
    [object] $z = $null
    [object] $ZERO = $null
    [object] $ONE = $null
    [object] $TWO = $null
    [object] $THREE = $null
    [object] $FOUR = $null
    [object] $FIVE = $null
    [object] $SIX = $null
    [object] $SEVEN = $null
    [object] $EIGHT = $null
    [object] $NINE = $null
    [object] $DPAD_UP = $null
    [object] $DPAD_DOWN = $null
    [object] $DPAD_LEFT = $null
    [object] $DPAD_RIGHT = $null
    [object] $DPAD_UP2 = $null
    [object] $DPAD_DOWN2 = $null
    [object] $DPAD_LEFT2 = $null
    [object] $DPAD_RIGHT2 = $null
    [object] $COMMA = $null
    [object] $SPACE = $null
    [object] $DEL = $null
    [object] $STAR = $null
    [object] $QUESTION = $null
    [object] $PERIOD = $null
    [object] $ESCAPE = $null
    [object] $BACK_SPACE = $null
    static [object] $SINGLETON = $null

    static PCKeyFactory() {
        [PCKeyFactory]::SINGLETON = [PCKeyFactory]::new().jinit_PCKeyFactory_0()
    }

    [void] initFields_PCKeyFactory() {
        $this.keyEventWrapper = [ABKeyEventWrapper]::getInstance_0()
        $this.UNKNOWN = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_UNDEFINED, 'UNKNOWN')
        $this.ENTER = [PCGameKey]::new().jinit_PCGameKey_2(5, 'Enter')
        $this._A = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_A, 'A')
        $this._B = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_B, 'B')
        $this._C = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_C, 'C')
        $this._D = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_D, 'D')
        $this._E = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_E, 'E')
        $this._F = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_F, 'F')
        $this._G = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_G, 'G')
        $this._H = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_H, 'H')
        $this._I = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_I, 'I')
        $this._J = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_J, 'J')
        $this._K = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_K, 'K')
        $this._L = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_L, 'L')
        $this._M = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_M, 'M')
        $this._N = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_N, 'N')
        $this._O = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_O, 'O')
        $this._P = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_P, 'P')
        $this._Q = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_Q, 'Q')
        $this._R = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_R, 'R')
        $this._S = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_S, 'S')
        $this._T = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_T, 'T')
        $this._U = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_U, 'U')
        $this._V = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_V, 'V')
        $this._W = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_W, 'W')
        $this._X = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_X, 'X')
        $this._Y = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_Y, 'Y')
        $this._Z = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_Z, 'Z')
        $this.a = [PCGameKey]::new().jinit_PCGameKey_2(97, 'a')
        $this.b = [PCGameKey]::new().jinit_PCGameKey_2(98, 'b')
        $this.c = [PCGameKey]::new().jinit_PCGameKey_2(99, 'c')
        $this.d = [PCGameKey]::new().jinit_PCGameKey_2(100, 'd')
        $this.e = [PCGameKey]::new().jinit_PCGameKey_2(101, 'e')
        $this.f = [PCGameKey]::new().jinit_PCGameKey_2(102, 'f')
        $this.g = [PCGameKey]::new().jinit_PCGameKey_2(103, 'g')
        $this.h = [PCGameKey]::new().jinit_PCGameKey_2(104, 'h')
        $this.i = [PCGameKey]::new().jinit_PCGameKey_2(105, 'i')
        $this.j = [PCGameKey]::new().jinit_PCGameKey_2(106, 'j')
        $this.k = [PCGameKey]::new().jinit_PCGameKey_2(107, 'k')
        $this.l = [PCGameKey]::new().jinit_PCGameKey_2(108, 'l')
        $this.m = [PCGameKey]::new().jinit_PCGameKey_2(109, 'm')
        $this.n = [PCGameKey]::new().jinit_PCGameKey_2(110, 'n')
        $this.o = [PCGameKey]::new().jinit_PCGameKey_2(111, 'o')
        $this.p = [PCGameKey]::new().jinit_PCGameKey_2(112, 'p')
        $this.q = [PCGameKey]::new().jinit_PCGameKey_2(113, 'q')
        $this.r = [PCGameKey]::new().jinit_PCGameKey_2(114, 'r')
        $this.s = [PCGameKey]::new().jinit_PCGameKey_2(115, 's')
        $this.t = [PCGameKey]::new().jinit_PCGameKey_2(116, 't')
        $this.u = [PCGameKey]::new().jinit_PCGameKey_2(117, 'u')
        $this.v = [PCGameKey]::new().jinit_PCGameKey_2(118, 'v')
        $this.w = [PCGameKey]::new().jinit_PCGameKey_2(119, 'w')
        $this.x = [PCGameKey]::new().jinit_PCGameKey_2(120, [PositionStrings]::getInstance_0().X)
        $this.y = [PCGameKey]::new().jinit_PCGameKey_2(121, [PositionStrings]::getInstance_0().Y)
        $this.z = [PCGameKey]::new().jinit_PCGameKey_2(122, 'z')
        $this.ZERO = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_0, [CommonPhoneStrings]::getInstance_0().ZERO)
        $this.ONE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_1, [CommonPhoneStrings]::getInstance_0().ONE)
        $this.TWO = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_2, [CommonPhoneStrings]::getInstance_0().TWO)
        $this.THREE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_3, [CommonPhoneStrings]::getInstance_0().THREE)
        $this.FOUR = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_4, [CommonPhoneStrings]::getInstance_0().FOUR)
        $this.FIVE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_5, [CommonPhoneStrings]::getInstance_0().FIVE)
        $this.SIX = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_6, [CommonPhoneStrings]::getInstance_0().SIX)
        $this.SEVEN = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_7, [CommonPhoneStrings]::getInstance_0().SEVEN)
        $this.EIGHT = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_8, [CommonPhoneStrings]::getInstance_0().EIGHT)
        $this.NINE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_9, [CommonPhoneStrings]::getInstance_0().NINE)
        $this.DPAD_UP = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_UP, [CommonPhoneStrings]::getInstance_0().UP)
        $this.DPAD_DOWN = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_DOWN, [CommonPhoneStrings]::getInstance_0().DOWN)
        $this.DPAD_LEFT = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_LEFT, [CommonPhoneStrings]::getInstance_0().LEFT)
        $this.DPAD_RIGHT = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_RIGHT, [CommonPhoneStrings]::getInstance_0().RIGHT)
        $this.DPAD_UP2 = $this.DPAD_UP
        $this.DPAD_DOWN2 = $this.DPAD_DOWN
        $this.DPAD_LEFT2 = $this.DPAD_LEFT
        $this.DPAD_RIGHT2 = $this.DPAD_RIGHT
        $this.COMMA = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_COMMA, 'COMMA')
        $this.SPACE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_SPACE, 'SPACE')
        $this.DEL = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_DELETE, 'DEL')
        $this.STAR = [PCGameKey]::new().jinit_PCGameKey_2(42, [CommonPhoneStrings]::getInstance_0().STAR)
        $this.QUESTION = [PCGameKey]::new().jinit_PCGameKey_2(47, '?')
        $this.PERIOD = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_PERIOD, [CommonSeps]::getInstance_0().PERIOD)
        $this.ESCAPE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_ESCAPE, 'Esc')
        $this.BACK_SPACE = [PCGameKey]::new().jinit_PCGameKey_2($this.keyEventWrapper.VK_BACK_SPACE, 'Backspace')
    }

    [object] jinit_PCKeyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PCKeyFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PCKeyFactory]::SINGLETON
        return $null
    }
    [object] isSubmission_1($input_) {
        if (([JR]::eq($input_, $this.ENTER))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isDelete_1($input_) {
        if (([JR]::eq($input_, $this.DEL))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isBackSpace_1($input_) {
        if (([JR]::eq($input_, $this.BACK_SPACE))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isUp_1($input_) {
        if ((([JR]::eq($input_, $this.DPAD_UP)) -or ([JR]::eq($input_, $this.DPAD_UP2)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isDown_1($input_) {
        if ((([JR]::eq($input_, $this.DPAD_DOWN)) -or ([JR]::eq($input_, $this.DPAD_DOWN2)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isLeft_1($input_) {
        if ((([JR]::eq($input_, $this.DPAD_LEFT)) -or ([JR]::eq($input_, $this.DPAD_LEFT2)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isRight_1($input_) {
        if ((([JR]::eq($input_, $this.DPAD_RIGHT)) -or ([JR]::eq($input_, $this.DPAD_RIGHT2)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isEnter_1($input_) {
        if (([JR]::eq($input_, $this.ENTER))) {
            return $true
        }
        return $false
        return $null
    }
}


