# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html

class HtmlForm : JObject {
    [object] $FORMBEGIN = $null
    [object] $END = $null
    [object] $FORMEND = $null
    [object] $ACTION_6 = $null
    [object] $GET = $null
    [object] $POST = $null
    [object] $METHODS = $null
    [object] $METHOD_6 = $null
    [object] $method_0 = $null
    [object] $action_0 = $null
    [object] $inputs = $null

    [void] initFields_HtmlForm() {
        $this.FORMBEGIN = '<form '
        $this.END = '>'
        $this.FORMEND = '</form>'
        $this.ACTION_6 = "ACTION=`""
        $this.GET = "GET`""
        $this.POST = "POST`""
        $this.METHODS = [object[]]@($this.GET, $this.POST)
        $this.METHOD_6 = "METHOD=`""
    }
    [object] jinit_HtmlForm_1($action_l) {
        $this.jinit_JObject_0()
        $this.initFields_HtmlForm()
        $this.action_0 = $action_l
        $this.inputs = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] setPost_0() {
        $this.method_0 = $this.POST
    }
    [void] setGet_0() {
        $this.method_0 = $this.GET
    }
    [void] addInput_1($htmlInput) {
        $this.inputs.add_1($htmlInput)
    }
    [void] addTable_1($htmlTable) {
        $this.inputs.add_1($htmlTable)
    }
    [object] toString_0() {
        $stringUtil = [StringUtil]::getInstance_0()
        $result = $stringUtil.EMPTY_STRING
        $inputArray = $this.inputs.toArray_0()
        $inputSize = $inputArray.Length
        $result = $this.FORMBEGIN
        $result = ([JR]::str($result) + $this.METHOD_6)
        $result = ([JR]::str($result) + $this.method_0)
        $result = ([JR]::str($result) + "`" ")
        $result = ([JR]::str($result) + $this.ACTION_6)
        $result = ([JR]::str($result) + $this.action_0)
        $result = ([JR]::str($result) + "`" ")
        $result = ([JR]::str($result) + $this.END)
        $i = 0
        for (; ($i -lt $inputSize); $i++) {
            $result = ([JR]::str($result) + $inputArray[$i].toString_0())
            $result = ([JR]::str($result) + ' ')
        }
        $result = ([JR]::str($result) + $this.FORMEND)
        return $result
        return $null
    }
}


