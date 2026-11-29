# Generated Code Do Not Modify
# package org.allbinary.logic.math

class SmallIntegerSingletonFactory : JObject {
    [object] $NEGATIVE_MAX = 0
    [object] $POSITIVE_MAX = 0
    [object] $INTEGER_ARRAY = $null
    [object] $STRING_ARRAY = $null
    [object] $MIN = 0
    [object] $lastMin = 0
    [object] $lastNegativeMin = 0
    static [object] $instance = $null

    static SmallIntegerSingletonFactory() {
        [SmallIntegerSingletonFactory]::instance = [SmallIntegerSingletonFactory]::new().jinit_SmallIntegerSingletonFactory_0()
    }

    [void] initFields_SmallIntegerSingletonFactory() {
        $this.NEGATIVE_MAX = 500
        $this.POSITIVE_MAX = 0x2D1
        $this.INTEGER_ARRAY = [object[]]::new([JR]::i32($this.NEGATIVE_MAX + $this.POSITIVE_MAX))
        $this.STRING_ARRAY = [object[]]::new([JR]::i32($this.NEGATIVE_MAX + $this.POSITIVE_MAX))
        $this.MIN = 0
        $this.lastMin = 0
        $this.lastNegativeMin = 0
    }
    static [object] getInstance_0() {
        return [SmallIntegerSingletonFactory]::instance
        return $null
    }
    [object] getMin_0() {
        $minAllowed = $this.getMinAllowed_0()
        if (($this.MIN -le $minAllowed)) {
            if ([J2MEUtil]::isJ2ME_0()) {
            } elseif ([AndroidUtil]::isAndroid_0()) {
                $logUtil = [LogUtil]::getInstance_0()
                $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Android InputFactory was initialized before GameMidlet: ').appendint_1($this.MIN).toString_0(), $this, 'getMin')
                $this.initWithRange_2(0x291, 6)
            } else {
                $logUtil = [LogUtil]::getInstance_0()
                $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ').appendint_1($this.MIN).toString_0(), $this, 'getMin')
                $this.initWithRange_2(0x2D0, 6)
            }
        }
        if (($this.MIN -le $minAllowed)) {
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.put_4('This means you loaded the InputFactory before determining the platform input size requirements.', $this, 'getMin', [Exception]::new().jinit_Exception_0())
        }
        return $this.MIN
        return $null
    }
    [object] getMinAllowed_0() {
        if ([J2MEUtil]::isJ2ME_0()) {
            return 0
        } else {
            if ([AndroidUtil]::isAndroid_0()) {
                return 0x101
            } else {
                return 23
            }
        }
        return $null
    }
    [void] initWithRange_2($value, $negativeValue) {
        $index = [JR]::i32($value - 1)
        for (; ($index -ge $this.lastMin); $index--) {
            $this.INTEGER_ARRAY[[JR]::i32($index + $this.NEGATIVE_MAX)] = $index
        }
        $index = [JR]::i32($negativeValue - 1)
        for (; ($index -ge $this.lastNegativeMin); $index--) {
            $this.INTEGER_ARRAY[$index] = [JR]::i32(-$index)
        }
        if (($this.lastMin -lt $value)) {
            $this.lastMin = $value
            $this.MIN = $value
        }
        if (($this.lastNegativeMin -lt $negativeValue)) {
            $this.lastNegativeMin = $negativeValue
        }
    }
    [void] init_0() {
        if ((($this.lastMin -lt $this.POSITIVE_MAX) -or ($this.lastNegativeMin -lt $this.NEGATIVE_MAX))) {
            $index = [JR]::i32($this.POSITIVE_MAX - 1)
            for (; ($index -ge $this.lastMin); $index--) {
                $this.INTEGER_ARRAY[[JR]::i32($index + $this.NEGATIVE_MAX)] = $index
            }
            $index = [JR]::i32($this.NEGATIVE_MAX - 1)
            for (; ($index -ge $this.lastNegativeMin); $index--) {
                $this.INTEGER_ARRAY[$index] = [JR]::i32(-$index)
            }
            $this.lastMin = $this.POSITIVE_MAX
            $this.MIN = $this.lastMin
            $this.lastNegativeMin = $this.NEGATIVE_MAX
        }
    }
    [object] jinit_SmallIntegerSingletonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SmallIntegerSingletonFactory()
        $this.initWithRange_2(23, 0)
        return $this
    }
    [object] getAt_1($index) {
        return $this.INTEGER_ARRAY[[JR]::i32($index + $this.NEGATIVE_MAX)]
        return $null
    }
    [object] getAtNoThrow_1($index) {
        if (([JR]::i32($index + $this.NEGATIVE_MAX) -gt [JR]::i32($this.INTEGER_ARRAY.Length - 1))) {
            return $this.INTEGER_ARRAY[[JR]::i32([JR]::i32(-1) + $this.NEGATIVE_MAX)]
        }
        return $this.INTEGER_ARRAY[[JR]::i32($index + $this.NEGATIVE_MAX)]
        return $null
    }
    [object] createInstance_1($index) {
        $integer = $this.getAt_1($index)
        if (([JR]::isNull($integer))) {
            $integer = $index
        }
        return $integer
        return $null
    }
    [object] getString_1($index) {
        $i = [JR]::i32($index + $this.NEGATIVE_MAX)
        if (([JR]::isNull($this.STRING_ARRAY[$i]))) {
            $this.STRING_ARRAY[$i] = $this.INTEGER_ARRAY[$i].toString_0()
        }
        return $this.STRING_ARRAY[$i]
        return $null
    }
}


