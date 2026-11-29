# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money

class Money : JObject {
    [object] $units = $null
    [object] $DEFAULT_CURRENCY = $null

    [void] initFields_Money() {
        $this.DEFAULT_CURRENCY = 'USD'
    }
    [object] jinit_Money_1([Money]$money) {
        $this.jinit_JObject_0()
        $this.initFields_Money()
        $this.units = $money.getUnits_0()
        return $this
    }
    [object] jinit_Money_0() {
        $this.jinit_JObject_0()
        $this.initFields_Money()
        $this.units = 0
        return $this
    }
    [object] jinit_Money_1([string]$usDollarStr) {
        $this.jinit_JObject_0()
        $this.initFields_Money()
        if (((-not [JR]::isNull($usDollarStr)) -and [StringValidationUtil]::getInstance_0().isNumber_1($usDollarStr))) {
            $this.units = $this.convertUsdToUnits_1($usDollarStr)
        }
        return $this
    }
    [object] jinit_Money_1([long]$units_l) {
        $this.jinit_JObject_0()
        $this.initFields_Money()
        $this.units = $units_l
        return $this
    }
    [object] isValid_0() {
        if ((((-not [JR]::isNull($this.units)) -and ($this.units.longValue_0() -gt 0L)) -and ($this.units.longValue_0() -lt [JLong]::MAX_VALUE))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] add_1([Money]$moreMoney) {
        $this.add_1($moreMoney.toString_0())
    }
    [void] add_1([string]$usDollarStr) {
        $this.units = [JR]::i64($this.units.longValue_0() + $this.convertUsdToUnits_1($usDollarStr))
    }
    [void] subtract_1($usDollarStr) {
        $this.units = [JR]::i64($this.units.longValue_0() - $this.convertUsdToUnits_1($usDollarStr))
    }
    [void] multiply_1([object]$multiplier) {
        $this.units = [JR]::f32([JR]::f32([JR]::f32($this.units.longValue_0()) * $multiplier.floatValue_0())).longValue_0()
    }
    [void] multiply_1([int]$multiplier) {
        $this.units = [JR]::lmul($this.units.longValue_0(), [long]($multiplier))
    }
    [object] convertUnitsTo_1($currency) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if (($currency.compareTo_1($this.DEFAULT_CURRENCY) -eq 0)) {
            $dollar = [JR]::ldiv($this.units.longValue_0(), 100L)
            $cents = [JR]::i64($this.units.longValue_0() - ([JR]::lmul($dollar, 100L)))
            $stringBuffer.append_1($dollar.toString_0())
            $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
            if (($cents -lt 10L)) {
                $stringBuffer.append_1([CommonPhoneStrings]::getInstance_0().ZERO)
            }
            $stringBuffer.append_1($cents.toString_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] convertUsdToUnits_1($usDollarStr) {
        $localUnit = 0L
        $index = $usDollarStr.indexOf_1([AbPathData]::getInstance_0().EXTENSION_SEP)
        $stringUtil = [StringUtil]::getInstance_0()
        $dollarStr = $stringUtil.EMPTY_STRING
        $centsStr = $stringUtil.EMPTY_STRING
        if (($index -lt 1)) {
            $dollarStr = [JString]::newString_1($usDollarStr)
            $centsStr = '00'
        } else {
            $dollarStr = [JString]::newString_1($usDollarStr.substring_2(0, $index))
            $centsStr = [JString]::newString_1($usDollarStr.substring_1([JR]::i32($index + 1)))
        }
        $localUnit = [JR]::lmul($dollarStr.longValue_0(), 100L).longValue_0()
        $localUnit = [JR]::i64($localUnit + $centsStr.longValue_0())
        return $localUnit
        return $null
    }
    [object] getUnits_0() {
        return $this.units.longValue_0()
        return $null
    }
    [object] getUnitsLong_0() {
        return $this.units
        return $null
    }
    [object] toString_0() {
        return [JString]::newString_1($this.convertUnitsTo_1($this.DEFAULT_CURRENCY))
        return $null
    }
}


