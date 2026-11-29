# Generated Code Do Not Modify
# package org.allbinary.business.category

class CategoryData : JObject {
    [object] $PARENT = $null
    [object] $NAME = $null
    [object] $PATH = $null
    [object] $LABEL = $null
    [object] $VIEW = $null
    [object] $LEVEL = $null
    [object] $REQUEST = $null
    [object] $ROOTCATEGORY = $null
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static CategoryData() {
        [CategoryData]::instance = [CategoryData]::new().jinit_CategoryData_0()
    }

    [void] initFields_CategoryData() {
        $this.PARENT = 'CATEGORY_PARENT'
        $this.NAME = 'CATEGORY_NAME'
        $this.PATH = 'CATEGORY_PATH'
        $this.LABEL = 'CATEGORY_LABEL'
        $this.VIEW = 'CATEGORY_VIEW_CATEGORY'
        $this.LEVEL = 'CATEGORY_LEVEL'
        $this.REQUEST = 'request'
        $this.ROOTCATEGORY = 'Category'
        $this.UNCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().UNCRYPTED_EXTENSION
        $this.ENCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().ENCRYPTED_EXTENSION
    }
    static [object] getInstance_0() {
        return [CategoryData]::instance
        return $null
    }
    [object] jinit_CategoryData_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryData()
        return $this
    }
}


