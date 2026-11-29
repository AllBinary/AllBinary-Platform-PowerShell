# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation

class TextFieldItemValidator : ValidatorBase {
    [object] $textFieldItem = $null
    [object] $min = 0
    [object] $max = 0
    [object] $allowOnEmpty = $false

    [void] initFields_TextFieldItemValidator() {
    }
    [object] jinit_TextFieldItemValidator_4($textFieldItem_l, $min_l, $max_l, $allowOnEmpty_l) {
        $this.jinit_ValidatorBase_0()
        $this.initFields_TextFieldItemValidator()
        $this.textFieldItem = $textFieldItem_l
        $this.min = $min_l
        $this.max = $max_l
        $this.allowOnEmpty = $allowOnEmpty_l
        return $this
    }
    [object] isValid_0() {
        $booleanFactory = [BooleanFactory]::getInstance_0()
        $result = $booleanFactory.TRUE
        $string = $this.textFieldItem.getString_0()
        $textLength = $string.length_0()
        if ((((($textLength -eq 0) -and $this.allowOnEmpty)) -or (($textLength -gt $this.min) -and ($textLength -lt $this.max)))) {
        } else {
            if (($textLength -lt $this.min)) {
                $result = $booleanFactory.FALSE
            } elseif (($textLength -gt $this.max)) {
                $result = $booleanFactory.FALSE
            }
        }
        return $result
        return $null
    }
    [object] toList_0() {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $string = $this.textFieldItem.getString_0()
        $textLength = $string.length_0()
        if ((($textLength -gt $this.min) -and ($textLength -lt $this.max))) {
        } else {
            $label = $this.textFieldItem.getLabel_0()
            $name = $label.substring_2(0, [JR]::i32($label.length_0() - 2))
            if (($textLength -lt $this.min)) {
                $list.add_1([StringMaker]::new().jinit_StringMaker_0().append_1($name).append_1(' is to short').toString_0())
            } elseif (($textLength -gt $this.max)) {
                $list.add_1([StringMaker]::new().jinit_StringMaker_0().append_1($name).append_1(' is to long').toString_0())
            }
        }
        return $list
        return $null
    }
}


