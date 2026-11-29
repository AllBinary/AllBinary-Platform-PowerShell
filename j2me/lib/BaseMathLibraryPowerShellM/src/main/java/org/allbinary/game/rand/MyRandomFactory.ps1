# Generated Code Do Not Modify
# package org.allbinary.game.rand

class MyRandomFactory : JObject {
    [object] $mathUtil = $null
    [object] $rand = $null
    static [object] $instance = $null

    static MyRandomFactory() {
        [MyRandomFactory]::instance = [MyRandomFactory]::new().jinit_MyRandomFactory_0()
    }

    [void] initFields_MyRandomFactory() {
        $this.mathUtil = [MathUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [MyRandomFactory]::instance
        return $null
    }
    [object] jinit_MyRandomFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyRandomFactory()
        $this.rand = [Random]::new().jinit_Random_1([JSystem]::currentTimeMillis_0())
        return $this
    }
    [void] setSeed_1($seed) {
        $this.rand = [Random]::new().jinit_Random_1($seed)
    }
    [object] getNextInt_1($range) {
        $div = [JR]::i32(([JR]::idiv([JInteger]::MAX_VALUE, $range)) + 1)
        return ([JR]::idiv($this.rand.nextInt_0(), $div))
        return $null
    }
    [object] getAbsoluteNextInt_1($range) {
        return $this.mathUtil.abs_1($this.getNextInt_1($range))
        return $null
    }
    [object] getAbsoluteNextIntAllowZero_1($range) {
        if (($range -eq 0)) {
            return 0
        } else {
            return $this.mathUtil.abs_1($this.getNextInt_1($range))
        }
        return $null
    }
    [void] shuffle_1($intArray) {
        $this.shuffleTotal_2($intArray, [JR]::imul($intArray.Length, 7))
    }
    [void] shuffleTotal_2($intArray, $shuffleTotal) {
        $size = $intArray.Length
        $randomIndex = 0
        $randomIndex2 = 0
        $value = 0
        $index = 0
        for (; ($index -lt $shuffleTotal); $index++) {
            $randomIndex = $this.getAbsoluteNextIntAllowZero_1($size)
            $randomIndex2 = $this.getAbsoluteNextIntAllowZero_1($size)
            $value = $intArray[$randomIndex]
            $intArray[$randomIndex] = $intArray[$randomIndex2]
            $intArray[$randomIndex2] = $value
        }
    }
    [void] shuffle2_2($intArray, $intArray2) {
        $this.shuffle2Total_3($intArray, $intArray2, [JR]::imul($intArray.Length, 7))
    }
    [void] shuffle2Total_3($intArray, $intArray2, $shuffleTotal) {
        $size = $intArray.Length
        $randomIndex = 0
        $randomIndex2 = 0
        $value = 0
        $value2 = 0
        $index = 0
        for (; ($index -lt $shuffleTotal); $index++) {
            $randomIndex = $this.getAbsoluteNextIntAllowZero_1($size)
            $randomIndex2 = $this.getAbsoluteNextIntAllowZero_1($size)
            $value = $intArray[$randomIndex]
            $value2 = $intArray2[$randomIndex]
            $intArray[$randomIndex] = $intArray[$randomIndex2]
            $intArray[$randomIndex2] = $value
            $intArray2[$randomIndex] = $intArray2[$randomIndex2]
            $intArray2[$randomIndex2] = $value2
        }
    }
    static [void] main_1($args_) {
        $randomFactory = [MyRandomFactory]::getInstance_0()
        $stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $size2 = 100
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $stringBuilder.appendint_1($randomFactory.getAbsoluteNextInt_1(3)).append_1($commonSeps.COMMA)
        }
        [JSystem]::out.println_1($stringBuilder.toString_0())
        $stringBuilder.delete_2(0, $stringBuilder.length_0())
        $intArray = [int[]]::new(52)
        $intArray2 = [int[]]::new(52)
        $size = $intArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $intArray[$index] = $index
            $intArray2[$index] = $index
        }
        $randomFactory.shuffle2_2($intArray, $intArray2)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringBuilder.appendint_1($intArray[$index]).append_1($commonSeps.COMMA)
        }
        [JSystem]::out.println_1($stringBuilder.toString_0())
        $stringBuilder.delete_2(0, $stringBuilder.length_0())
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringBuilder.appendint_1($intArray2[$index]).append_1($commonSeps.COMMA)
        }
        [JSystem]::out.println_1($stringBuilder.toString_0())
        $found = $false
        $index = 0
        for (; ($index -lt $size); $index++) {
            $found = $false
            $index2 = 0
            for (; ($index2 -lt $size); $index2++) {
                if (($intArray[$index2] -eq $index)) {
                    $found = $true
                }
            }
            if ((-not $found)) {
                throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            }
        }
    }
}


