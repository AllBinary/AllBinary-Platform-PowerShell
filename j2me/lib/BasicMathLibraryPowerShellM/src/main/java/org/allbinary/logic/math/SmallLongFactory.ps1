# Generated Code Do Not Modify
# package org.allbinary.logic.math

class SmallLongFactory : JObject {
    [object] $NEGATIVE_MAX = 0
    [object] $POSITIVE_MAX = 0
    [object] $INTEGER_ARRAY = $null
    [object] $STRING_ARRAY = $null
    [object] $MIN = 0
    [object] $lastMin = 0
    [object] $lastNegativeMin = 0
    static [object] $instance = $null

    static SmallLongFactory() {
        [SmallLongFactory]::instance = [SmallLongFactory]::new().jinit_SmallLongFactory_0()
    }

    [void] initFields_SmallLongFactory() {
        $this.NEGATIVE_MAX = 500
        $this.POSITIVE_MAX = 0x2D1
        $this.INTEGER_ARRAY = [object[]]::new([JR]::i32($this.NEGATIVE_MAX + $this.POSITIVE_MAX))
        $this.STRING_ARRAY = [object[]]::new([JR]::i32($this.NEGATIVE_MAX + $this.POSITIVE_MAX))
        $this.MIN = 0
        $this.lastMin = 0
        $this.lastNegativeMin = 0
    }
    static [object] getInstance_0() {
        return [SmallLongFactory]::instance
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
        if (([JR]::isNull($this.INTEGER_ARRAY[0]))) {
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
                $this.lastNegativeMin = $this.NEGATIVE_MAX
            }
        }
    }
    [object] jinit_SmallLongFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SmallLongFactory()
        return $this
    }
    [object] getInstanceNoThrow_1($index) {
        if (([JR]::i64($index + [long]($this.NEGATIVE_MAX)) -gt [long]([JR]::i32($this.INTEGER_ARRAY.Length - 1)))) {
            return $this.INTEGER_ARRAY[[JR]::i32([JR]::i32(-1) + $this.NEGATIVE_MAX)]
        }
        return $this.INTEGER_ARRAY[[JR]::i32(([JR]::i32($index)) + $this.NEGATIVE_MAX)]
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


