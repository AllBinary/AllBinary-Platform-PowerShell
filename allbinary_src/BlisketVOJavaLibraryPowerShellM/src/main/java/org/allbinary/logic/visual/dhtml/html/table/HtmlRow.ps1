# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table

class HtmlRow : HtmlTag {
    [object] $END = $null
    [object] $START = $null
    [object] $ENDTAG = $null
    [object] $numberOfColumns = 0
    [object] $before = $null
    [object] $after = $null
    [object] $htmlCellsVector = $null

    [void] initFields_HtmlRow() {
        $this.END = '>'
        $this.START = '<tr '
        $this.ENDTAG = '</tr>'
        $this.numberOfColumns = 0
    }
    [object] jinit_HtmlRow_2($before_l, $after_l) {
        $this.jinit_HtmlTag_0()
        $this.initFields_HtmlRow()
        $this.before = [JString]::newString_1($before_l)
        $this.after = [JString]::newString_1($after_l)
        $this.htmlCellsVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] addCell_1($htmlCell) {
        $this.htmlCellsVector.add_1($htmlCell)
        $this.numberOfColumns++
    }
    [object] getNumberOfColumns_0() {
        return $this.numberOfColumns
        return $null
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $attributeKeys = $this.otherAttributes.keySet_0().toArray_0()
        $attributeSize = $attributeKeys.Length
        $cellSize = $this.htmlCellsVector.size_0()
        $result = $this.before
        $result = ([JR]::str($result) + $this.START)
        $result = ([JR]::str($result) + ' ')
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
        $result = ([JR]::str($result) + $this.END)
        $i = 0
        for (; ($i -lt $cellSize); $i++) {
            $result = ([JR]::str($result) + $this.htmlCellsVector.get_1($i).toString_0())
            $result = ([JR]::str($result) + ' ')
        }
        $result = ([JR]::str($result) + $this.ENDTAG)
        $result = ([JR]::str($result) + $this.after)
        return $result
        return $null
    }
}


