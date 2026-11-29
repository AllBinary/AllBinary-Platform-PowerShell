# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class FormTypeFactory : JObject {
    [object] $UNK = $null
    [object] $NULL_FORM_TYPE = $null
    [object] $TEMP_HORIZONTAL_FORM = $null
    [object] $HORIZONTAL_FORM = $null
    [object] $VERTICAL_CENTER_FORM = $null
    static [object] $instance = $null

    static FormTypeFactory() {
        [FormTypeFactory]::instance = [FormTypeFactory]::new().jinit_FormTypeFactory_0()
    }

    [void] initFields_FormTypeFactory() {
        $this.UNK = 'Unknown FormType'
        $this.NULL_FORM_TYPE = [FormType]::new().jinit_FormType_1([StringUtil]::getInstance_0().NULL_STRING)
        $this.TEMP_HORIZONTAL_FORM = [FormType]::new().jinit_FormType_1('TempHorizontal')
        $this.HORIZONTAL_FORM = [FormType]::new().jinit_FormType_1('Horizontal')
        $this.VERTICAL_CENTER_FORM = [FormType]::new().jinit_FormType_1('Vertical')
    }

    [object] jinit_FormTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FormTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FormTypeFactory]::instance
        return $null
    }
    [object] getFormType_0() {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $formType = $null
        if ($displayInfo.isPortrait_0()) {
            $formType = $this.VERTICAL_CENTER_FORM
        } else {
            $formType = $this.HORIZONTAL_FORM
        }
        return $formType
        return $null
    }
}


