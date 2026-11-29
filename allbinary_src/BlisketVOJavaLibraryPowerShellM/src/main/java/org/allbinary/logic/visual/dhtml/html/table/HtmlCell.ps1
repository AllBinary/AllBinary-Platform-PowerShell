# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table

class HtmlCell : HtmlTag {
    [object] $END = $null
    [object] $START = $null
    [object] $ENDTAG = $null
    [object] $HEIGHT_6 = $null
    [object] $WIDTH_5 = $null
    [object] $height_0 = $null
    [object] $width_0 = $null
    [object] $before = $null
    [object] $body = $null
    [object] $after = $null

    [void] initFields_HtmlCell() {
        $this.END = '>'
        $this.START = '<td '
        $this.ENDTAG = '</td>'
        $this.HEIGHT_6 = 'height'
        $this.WIDTH_5 = 'width'
    }
    [object] jinit_HtmlCell_4($before_l, $width_l, $height_l, $after_l) {
        $this.jinit_HtmlTag_0()
        $this.initFields_HtmlCell()
        $this.before = [JString]::newString_1($before_l)
        $this.after = [JString]::newString_1($after_l)
        $this.height_0 = [JString]::newString_1($height_l)
        $this.width_0 = [JString]::newString_1($width_l)
        $this.addAttribute_2($this.HEIGHT_6, $this.height_0)
        $this.addAttribute_2($this.WIDTH_5, $this.width_0)
        return $this
    }
    [void] addText_1($body_l) {
        $this.body = $body_l
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $attributeKeys = $this.otherAttributes.keySet_0().toArray_0()
        $attributeSize = $attributeKeys.Length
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
        $result = ([JR]::str($result) + $this.body)
        $result = ([JR]::str($result) + $this.ENDTAG)
        $result = ([JR]::str($result) + $this.after)
        return $result
        return $null
    }
}


