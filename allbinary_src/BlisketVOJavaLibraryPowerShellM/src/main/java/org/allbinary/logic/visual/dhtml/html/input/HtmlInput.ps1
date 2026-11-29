# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlInput : HtmlTag {
    [object] $END = $null
    [object] $STARTINPUT = $null
    [object] $ENDINPUT = $null
    [object] $TYPE_4 = $null
    [object] $NAME_4 = $null
    [object] $before = $null
    [object] $type_0 = $null
    [object] $name_0 = $null
    [object] $after = $null

    [void] initFields_HtmlInput() {
        $this.END = '>'
        $this.STARTINPUT = '<INPUT '
        $this.ENDINPUT = '</INPUT>'
        $this.TYPE_4 = "TYPE=`""
        $this.NAME_4 = "NAME=`""
    }
    [object] jinit_HtmlInput_4($before_l, $type_l, $name_l, $after_l) {
        $this.jinit_HtmlTag_0()
        $this.initFields_HtmlInput()
        $this.before = $before_l
        $this.type_0 = $type_l
        $this.name_0 = $name_l
        $this.after = $after_l
        return $this
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $attributeKeys = $this.otherAttributes.keySet_0().toArray_0()
        $attributeSize = $attributeKeys.Length
        $result = $this.before
        $result = ([JR]::str($result) + $this.STARTINPUT)
        $result = ([JR]::str($result) + $this.TYPE_4)
        $result = ([JR]::str($result) + $this.type_0)
        $result = ([JR]::str($result) + "`" ")
        $result = ([JR]::str($result) + $this.NAME_4)
        $result = ([JR]::str($result) + $this.name_0)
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
        $result = ([JR]::str($result) + $this.END)
        $result = ([JR]::str($result) + $this.ENDINPUT)
        $result = ([JR]::str($result) + $this.after)
        return $result
        return $null
    }
}


