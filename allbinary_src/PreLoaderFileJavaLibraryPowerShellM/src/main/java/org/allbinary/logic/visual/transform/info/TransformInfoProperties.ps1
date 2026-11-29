# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoProperties : JObject {
    [object] $name = $null
    [object] $label = $null
    [object] $description = $null
    [object] $objectFileName = $null
    [object] $objectConfigFileName = $null
    [object] $templateFileName = $null

    [void] initFields_TransformInfoProperties() {
    }
    [object] jinit_TransformInfoProperties_6($name_l, $label_l, $description_l, $objectFileName_l, $objectConfigFileName_l, $templateFileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoProperties()
        $this.name = $name_l
        $this.label = $label_l
        $this.description = $description_l
        $this.objectFileName = $objectFileName_l
        $this.templateFileName = $templateFileName_l
        $this.objectConfigFileName = $objectConfigFileName_l
        return $this
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setDescription_1($value) {
        $this.description = $value
    }
    [void] setViewFile_1($value) {
        $this.objectFileName = $value
    }
    [void] setTemplateFile_1($value) {
        $this.templateFileName = $value
    }
    [void] setObjectConfigFile_1($value) {
        $this.objectConfigFileName = $value
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getLabel_0() {
        return $this.label
        return $null
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [object] getViewFile_0() {
        return $this.objectFileName
        return $null
    }
    [object] getTemplateFile_0() {
        return $this.templateFileName
        return $null
    }
    [object] getObjectConfigFile_0() {
        return $this.objectConfigFileName
        return $null
    }
}


