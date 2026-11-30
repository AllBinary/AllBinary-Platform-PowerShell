# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation

class NumberTextFieldItemValidator : ValidatorBase {
    [object] $textFieldItem = $null
    [object] $min = 0
    [object] $max = 0
    [object] $maxChars = 0

    [void] initFields_NumberTextFieldItemValidator() {
    }
    [object] jinit_NumberTextFieldItemValidator_4($textFieldItem_l, $maxChars_l, $min_l, $max_l) {
        $this.jinit_ValidatorBase_0()
        $this.initFields_NumberTextFieldItemValidator()
        $this.textFieldItem = $textFieldItem_l
        $this.min = $min_l
        $this.max = $max_l
        $this.maxChars = $maxChars_l
        return $this
    }
    [object] isNumberValid_1($value) {
        return [BooleanFactory]::getInstance_0().TRUE
        return $null
    }
    [object] toNumberVector_1($value) {
        return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $null
    }
    [object] isValid_0() {
        $result = [BooleanFactory]::getInstance_0().TRUE
        $string = $this.textFieldItem.getString_0()
        $textLength = $string.length_0()
        if ((($textLength -gt 0) -and ($textLength -lt $this.maxChars))) {
            try {
                [JInteger]::parseInt_1($this.textFieldItem.getString_0())
            } catch {
                $jcaughtN67933 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67933, [NumberFormatException])) {
                    $e = $jcaughtN67933
                $result = [BooleanFactory]::getInstance_0().FALSE
                } else {
                    throw $jcaughtN67933
                }
            }
        } else {
            if (($textLength -lt 1)) {
                $result = [BooleanFactory]::getInstance_0().FALSE
            } elseif (($textLength -gt $this.maxChars)) {
                $result = [BooleanFactory]::getInstance_0().FALSE
            }
        }
        return $result
        return $null
    }
    [object] toList_0() {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $string = $this.textFieldItem.getString_0()
        $textLength = $string.length_0()
        $label = $this.textFieldItem.getLabel_0()
        $name = $label.substring_2(0, [JR]::i32($label.length_0() - 2))
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        if ((($textLength -gt 0) -and ($textLength -lt $this.maxChars))) {
            try {
                $number = $smallIntegerSingletonFactory.createInstance_1([JInteger]::parseInt_1($this.textFieldItem.getString_0()))
                if (($number.intValue_0() -gt $this.min)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0())
                    $list.add_1($stringMaker.append_1($name).append_1(' is to small').toString_0())
                } elseif (($number.intValue_0() -gt $this.max)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0())
                    $list.add_1($stringMaker.append_1($name).append_1(' is to large').toString_0())
                }
            } catch {
                $jcaughtN68847 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68847, [NumberFormatException])) {
                    $e = $jcaughtN68847
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $list.add_1($stringMaker.append_1($name).append_1(' is not a number').toString_0())
                } else {
                    throw $jcaughtN68847
                }
            }
        } else {
            if (($textLength -lt 1)) {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $list.add_1($stringMaker.append_1($name).append_1(' is to short').toString_0())
            } elseif (($textLength -gt $this.maxChars)) {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $list.add_1($stringMaker.append_1($name).append_1(' is to long').toString_0())
            }
        }
        return $list
        return $null
    }
}


