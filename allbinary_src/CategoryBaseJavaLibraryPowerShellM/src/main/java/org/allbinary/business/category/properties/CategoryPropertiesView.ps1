# Generated Code Do Not Modify
# package org.allbinary.business.category.properties

class CategoryPropertiesView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $categoryPropertiesInterface = $null

    [void] initFields_CategoryPropertiesView() {
    }
    [object] jinit_CategoryPropertiesView_1($categoryPropertiesInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryPropertiesView()
        $this.categoryPropertiesInterface = $categoryPropertiesInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $categoryNode = $document.createElement_1([CategoryData]::getInstance_0().NAME)
        $newCategoryNode = $categoryNode
        $newCategoryNode.setAttribute_2([CategoryData]::getInstance_0().LABEL, $this.categoryPropertiesInterface.getValue_0())
        return $categoryNode
        return $null
    }
}


