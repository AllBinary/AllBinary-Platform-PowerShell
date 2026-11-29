# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme

class StoreThemeCategoryPathView : CategoryView {
    static [string] $jinterfaces = ' DomNodeInterface '

    [void] initFields_StoreThemeCategoryPathView() {
    }
    [object] jinit_StoreThemeCategoryPathView_1($categoryInterface_l) {
        $this.jinit_CategoryView_1($categoryInterface_l)
        $this.initFields_StoreThemeCategoryPathView()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = ([CategoryView]$this).toXmlNode_1($document)
        $storeThemeCategoryInterface = $this.getCategoryInterface_0()
        $themeArray = $storeThemeCategoryInterface.getThemes_0().toArray_0()
        $size = $themeArray.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $themeValidation = $themeArray[$i]
            $domNodeInterface = [ThemePropertiesView]::new().jinit_ThemePropertiesView_1($themeValidation)
            $node.appendChild_1($domNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


