# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme

class StoreThemeCategoryView : CategoryView {
    static [string] $jinterfaces = ' DomNodeInterface '

    [void] initFields_StoreThemeCategoryView() {
    }
    [object] jinit_StoreThemeCategoryView_1($categoryInterface_l) {
        $this.jinit_CategoryView_1($categoryInterface_l)
        $this.initFields_StoreThemeCategoryView()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = ([CategoryView]$this).toXmlNode_1($document)
        $storeThemeCategoryInterface = $this.getCategoryInterface_0()
        $themeValidationArray = $storeThemeCategoryInterface.getThemes_0().toArray_0()
        [Arrays]::sort_2($themeValidationArray, [ThemeComparator]::new().jinit_ThemeComparator_0())
        $size = $themeValidationArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $themeValidation = $themeValidationArray[$index]
            $node.appendChild_1($themeValidation.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


