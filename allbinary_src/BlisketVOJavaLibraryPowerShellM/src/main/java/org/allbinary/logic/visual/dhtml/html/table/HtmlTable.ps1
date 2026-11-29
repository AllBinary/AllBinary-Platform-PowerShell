# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table

class HtmlTable : HtmlTag {
    [object] $END = $null
    [object] $START = $null
    [object] $ENDTAG = $null
    [object] $CLASS = $null
    [object] $DIRECTION = $null
    [object] $ID = $null
    [object] $LANG = $null
    [object] $UNITS = $null
    [object] $BORDER_6 = $null
    [object] $CELLPADDING_11 = $null
    [object] $CELLSPACING_11 = $null
    [object] $COLS = $null
    [object] $FLOAT = $null
    [object] $FRAME = $null
    [object] $RULES = $null
    [object] $STYLE_5 = $null
    [object] $BORDERCOLLAPSE = $null
    [object] $numberOfColumns = 0
    [object] $before = $null
    [object] $border_0 = $null
    [object] $cellpadding_0 = $null
    [object] $cellspacing_0 = $null
    [object] $style_0 = $null
    [object] $name = $null
    [object] $after = $null
    [object] $htmlRowsVector = $null

    [void] initFields_HtmlTable() {
        $this.END = '>'
        $this.START = '<table '
        $this.ENDTAG = '</table>'
        $this.CLASS = 'class'
        $this.DIRECTION = 'dir'
        $this.ID = 'id'
        $this.LANG = 'lang'
        $this.UNITS = 'units'
        $this.BORDER_6 = 'border'
        $this.CELLPADDING_11 = 'cellpadding'
        $this.CELLSPACING_11 = 'cellspacing'
        $this.COLS = 'cols'
        $this.FLOAT = 'float'
        $this.FRAME = 'frame'
        $this.RULES = 'rules'
        $this.STYLE_5 = 'style'
        $this.BORDERCOLLAPSE = 'border-collapse: collapse'
        $this.numberOfColumns = 0
    }
    [object] jinit_HtmlTable_4($before_l, $cellpadding_l, $cellspacing_l, $after_l) {
        $this.jinit_HtmlTag_0()
        $this.initFields_HtmlTable()
        $this.before = $before_l
        $this.cellpadding_0 = $cellpadding_l
        $this.cellspacing_0 = $cellspacing_l
        $this.after = $after_l
        $this.htmlRowsVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.addAttribute_2($this.BORDER_6, [CommonPhoneStrings]::getInstance_0().ZERO)
        $this.addAttribute_2($this.CELLPADDING_11, $this.cellpadding_0)
        $this.addAttribute_2($this.CELLSPACING_11, $this.cellspacing_0)
        $this.addAttribute_2($this.STYLE_5, $this.BORDERCOLLAPSE)
        return $this
    }
    [void] addRow_1($htmlRow) {
        if (($this.numberOfColumns -lt $htmlRow.getNumberOfColumns_0())) {
            $this.numberOfColumns = $htmlRow.getNumberOfColumns_0()
        }
        $this.htmlRowsVector.add_1($htmlRow)
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $attributeKeys = $this.otherAttributes.keySet_0().toArray_0()
        $result = $this.before
        $result = ([JR]::str($result) + $this.START)
        $result = ([JR]::str($result) + ' ')
        $i = 0
        for (; ($i -lt $attributeKeys.Length); $i++) {
            $key = $attributeKeys[$i]
            $value = $this.otherAttributes.get_1($key)
            if (((-not [JR]::isNull($value)) -and ($value.compareTo_1($stringUtil.EMPTY_STRING) -ne 0))) {
                $result = ([JR]::str($result) + $key)
                $result = ([JR]::str($result) + "=`"")
                $result = ([JR]::str($result) + $value)
                $result = ([JR]::str($result) + "`" ")
            }
        }
        $result = ([JR]::str($result) + $this.END)
        $size = $this.htmlRowsVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $result = ([JR]::str($result) + $this.htmlRowsVector.get_1($i).toString_0())
            $result = ([JR]::str($result) + ' ')
        }
        $result = ([JR]::str($result) + $this.ENDTAG)
        $result = ([JR]::str($result) + $this.after)
        return $result
        return $null
    }
}


