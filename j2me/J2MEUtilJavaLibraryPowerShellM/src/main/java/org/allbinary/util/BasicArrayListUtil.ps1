# Generated Code Do Not Modify
# package org.allbinary.util

class BasicArrayListUtil : JObject {
    [object] $NULL_ARRAY_OF_ARRAY = $null
    [object] $myRandomFactory = $null
    [object] $immutableInstance = $null
    static [object] $instance = $null

    static BasicArrayListUtil() {
        [BasicArrayListUtil]::instance = [BasicArrayListUtil]::new().jinit_BasicArrayListUtil_0()
    }

    [void] initFields_BasicArrayListUtil() {
        $this.NULL_ARRAY_OF_ARRAY = [JR]::newArray2('object', 0, 0)
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
        $this.immutableInstance = [ImmutableBasicArrayList]::new().jinit_ImmutableBasicArrayList_2('Immutable', 0)
    }

    [object] jinit_BasicArrayListUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicArrayListUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicArrayListUtil]::instance
        return $null
    }
    [object] getRandom_1($list) {
        $i_random = $this.getRandomIndex_1($list)
        return $list.objectArray[$i_random]
        return $null
    }
    [object] getRandomIndex_1($list) {
        return $this.myRandomFactory.getAbsoluteNextInt_1($list.size_0())
        return $null
    }
    [void] reverse_1($list) {
        $lastMinusOneIndex = [JR]::i32($list.size_0() - 2)
        $temp = $null
        $size = [JR]::idiv($lastMinusOneIndex, 2)
        $secondSwapIndex = 0
        $index = 0
        for (; ($index -le $size); $index++) {
            $secondSwapIndex = [JR]::i32($lastMinusOneIndex - $index)
            $temp = $list.removeAt_1($index)
            $list.addAt_2($index, $list.removeAt_1($secondSwapIndex))
            $list.addAt_2([JR]::i32($secondSwapIndex + 1), $temp)
        }
    }
    [object] log_1($list) {
        $S_LABEL = ' s: '
        $size = $list.size_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([CommonLabels]::getInstance_0().TOTAL_LABEL)
        $stringBuffer.appendint_1($size)
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $usedList = $list.objectArray[$index]
            $stringBuffer.append_1($S_LABEL)
            $stringBuffer.appendint_1($usedList.size_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getImmutableInstance_0() {
        return $this.immutableInstance
        return $null
    }
    static [void] main_1($args_) {
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $list.add_1($commonPhoneStrings.ONE)
        $list.add_1($commonPhoneStrings.TWO)
        $list.add_1($commonPhoneStrings.THREE)
        $list.add_1($commonPhoneStrings.FOUR)
        $list.add_1($commonPhoneStrings.FIVE)
        $list.add_1($commonPhoneStrings.SIX)
        $list.add_1($commonPhoneStrings.SEVEN)
        $list.add_1($commonPhoneStrings.EIGHT)
        $list.add_1($commonPhoneStrings.NINE)
        [BasicArrayListUtil]::getInstance_0().reverse_1($list)
        [JSystem]::out.println_1($list.toString_0())
    }
}


