# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme

class StoreThemeCategoriesView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $categoryInterface = $null

    [void] initFields_StoreThemeCategoriesView() {
    }
    [object] jinit_StoreThemeCategoriesView_1($categoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreThemeCategoriesView()
        $this.categoryInterface = $categoryInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = [StoreThemeCategoryView]::new().jinit_StoreThemeCategoryView_1($this.categoryInterface).toXmlNode_1($document)
        $childArray = $this.categoryInterface.getChildNodes_0().toArray_0()
        $size = $childArray.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $childCategoryInterface = $childArray[$i]
            $childCategoryNode = [StoreThemeCategoriesView]::new().jinit_StoreThemeCategoriesView_1($childCategoryInterface).toXmlNode_1($document)
            $node.appendChild_1($childCategoryNode)
        }
        return $node
        return $null
    }
}


