# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlInputData : JObject {
    [object] $TEXT = $null
    [object] $RADIO = $null
    [object] $CHECKBOX = $null
    [object] $HIDDEN = $null
    [object] $IMAGE = $null
    [object] $PASSWORD = $null
    [object] $RESET = $null
    [object] $SUBMIT = $null
    [object] $TYPES = $null
    static [object] $instance = $null

    static HtmlInputData() {
        [HtmlInputData]::instance = [HtmlInputData]::new().jinit_HtmlInputData_0()
    }

    [void] initFields_HtmlInputData() {
        $this.TEXT = 'text'
        $this.RADIO = 'radio'
        $this.CHECKBOX = 'checkbox'
        $this.HIDDEN = 'hidden'
        $this.IMAGE = 'image'
        $this.PASSWORD = 'password'
        $this.RESET = 'reset'
        $this.SUBMIT = 'submit'
        $this.TYPES = [object[]]@($this.TEXT, $this.RADIO, $this.CHECKBOX, $this.HIDDEN, $this.IMAGE, $this.PASSWORD, $this.RADIO, $this.RESET, $this.SUBMIT)
    }

    [object] jinit_HtmlInputData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlInputData()
        return $this
    }
    static [object] getInstance_0() {
        return [HtmlInputData]::instance
        return $null
    }
}


