# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class DefaultListModelHelper : JObject {
    [object] $defaultListModel = $null
    [object] $vector = $null

    [void] initFields_DefaultListModelHelper() {
    }
    [object] jinit_DefaultListModelHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DefaultListModelHelper()
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.defaultListModel = [DefaultListModel]::new().jinit_DefaultListModel_0()
        return $this
    }
    [void] initDefaultModelList_0() {
        $this.defaultListModel = [DefaultListModel]::new().jinit_DefaultListModel_0()
        $size = $this.vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $moduleName = $this.vector.get_1($index)
            $this.defaultListModel.addElement_1($moduleName)
        }
    }
    [object] getListModel_0() {
        return $this.defaultListModel
        return $null
    }
    [void] add_1($string) {
        $this.vector.add_1($string)
    }
    [void] remove_1($string) {
        $this.vector.remove_1($string)
    }
}


