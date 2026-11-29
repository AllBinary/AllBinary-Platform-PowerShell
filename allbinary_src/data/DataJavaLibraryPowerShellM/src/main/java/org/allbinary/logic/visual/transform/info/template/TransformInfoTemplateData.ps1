# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.template

class TransformInfoTemplateData : JObject {
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static TransformInfoTemplateData() {
        [TransformInfoTemplateData]::instance = [TransformInfoTemplateData]::new().jinit_TransformInfoTemplateData_0()
    }

    [void] initFields_TransformInfoTemplateData() {
        $this.UNCRYPTED_EXTENSION = 'xsl'
        $this.ENCRYPTED_EXTENSION = 'abv'
    }
    static [object] getInstance_0() {
        return [TransformInfoTemplateData]::instance
        return $null
    }
    [object] jinit_TransformInfoTemplateData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoTemplateData()
        return $this
    }
}


