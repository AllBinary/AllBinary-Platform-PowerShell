# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.select

class HtmlSelect : HtmlTag {
    [object] $END = $null
    [object] $STARTSELECT = $null
    [object] $ENDSELECT = $null
    [object] $SIZE_4 = $null
    [object] $NAME_4 = $null
    [object] $STARTOPTION = $null
    [object] $SELETED = $null
    [object] $ENDOPTION = $null
    [object] $before = $null
    [object] $name_0 = $null
    [object] $after = $null
    [object] $size_0 = $null
    [object] $selected = $null
    [object] $options = $null
    [object] $multiple = $null
    [object] $isMultipleSelect = $false

    [void] initFields_HtmlSelect() {
        $this.END = '>'
        $this.STARTSELECT = '<SELECT '
        $this.ENDSELECT = '</SELECT>'
        $this.SIZE_4 = "SIZE=`""
        $this.NAME_4 = "NAME=`""
        $this.STARTOPTION = '<OPTION'
        $this.SELETED = 'SELECTED'
        $this.ENDOPTION = '</OPTION>'
        $this.multiple = 'multiple'
        $this.isMultipleSelect = $false
    }
    [object] jinit_HtmlSelect_4($before_l, $size_l, $name_l, $after_l) {
        $this.jinit_HtmlTag_0()
        $this.initFields_HtmlSelect()
        $this.before = $before_l
        $this.size_0 = $size_l
        $this.name_0 = $name_l
        $this.after = $after_l
        $this.options = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] addOption_1($key) {
        $this.options.add_1($key)
    }
    [void] addOptions_1($fileName) {
        try {
            $lineReader = [LineReader]::new().jinit_LineReader_1($fileName)
            while ($lineReader.hasNext_0()) {
                $option = $lineReader.next_0()
                $this.addOption_1($option)
            }
        } catch {
            $jcaughtN69729 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69729, [Exception])) {
                $e = $jcaughtN69729
            $this.addOption_1('Error')
            } else {
                throw $jcaughtN69729
            }
        }
    }
    [void] setSelected_1($selected_l) {
        $this.selected = $selected_l
    }
    [object] isMultiple_0() {
        return $this.isMultipleSelect
        return $null
    }
    [void] setMultiple_1($value) {
        $this.isMultipleSelect = $value
    }
    [object] getOptions_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $optionsArray = $this.options.toArray_0()
        $optionsSize = $optionsArray.Length
        $i = 0
        for (; ($i -lt $optionsSize); $i++) {
            $value = $optionsArray[$i]
            if (((-not [JR]::isNull($value)) -and ($value.compareTo_1($stringUtil.EMPTY_STRING) -ne 0))) {
                $result = ([JR]::str($result) + $this.STARTOPTION)
                $result = ([JR]::str($result) + $this.END)
                $result = ([JR]::str($result) + $value)
                $result = ([JR]::str($result) + $this.ENDOPTION)
            }
        }
        return $result
        return $null
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $attributeKeys = $this.otherAttributes.keySet_0().toArray_0()
        $attributeSize = $attributeKeys.Length
        $result = $this.before
        $result = ([JR]::str($result) + $this.STARTSELECT)
        $result = ([JR]::str($result) + $this.NAME_4)
        $result = ([JR]::str($result) + $this.name_0)
        $result = ([JR]::str($result) + "`" ")
        $result = ([JR]::str($result) + $this.SIZE_4)
        $result = ([JR]::str($result) + $this.size_0)
        $result = ([JR]::str($result) + "`" ")
        $i = 0
        for (; ($i -lt $attributeSize); $i++) {
            $key = $attributeKeys[$i]
            $value = $this.otherAttributes.get_1($key)
            if (((-not [JR]::isNull($value)) -and ($value.compareTo_1($stringUtil.EMPTY_STRING) -ne 0))) {
                $result = ([JR]::str($result) + $key)
                $result = ([JR]::str($result) + "=`"")
                $result = ([JR]::str($result) + $value)
                $result = ([JR]::str($result) + "`" ")
            }
        }
        if ($this.isMultiple_0()) {
            $result = ([JR]::str($result) + ((' ' + $this.multiple) + ' '))
        }
        $result = ([JR]::str($result) + $this.END)
        $result = ([JR]::str($result) + [JR]::str($this.getOptions_0()))
        $result = ([JR]::str($result) + $this.ENDSELECT)
        $result = ([JR]::str($result) + $this.after)
        return $result
        return $null
    }
}


