# Generated Code Do Not Modify
# package org.allbinary.business.category

class CategoryView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $categoryInterface = $null

    [void] initFields_CategoryView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryView_1($categoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryView()
        $this.categoryInterface = $categoryInterface_l
        return $this
    }
    [object] getCategoryInterface_0() {
        return $this.categoryInterface
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([CategoryData]::getInstance_0().NAME)
        $childCategoryVector = $this.categoryInterface.getChildNodes_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3(('Number Of Children: ' + [JR]::str($childCategoryVector.size_0())), $this, 'toXmlNode')
        }
        $size = $childCategoryVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $anyType = $childCategoryVector.get_1($i)
            $categoryPropertiesInterface = $null
            if ([InterfaceUtil]::isImplemented_2('CategoryPropertiesInterface', $anyType)) {
                $categoryPropertiesInterface = $anyType
            } elseif ([InterfaceUtil]::isImplemented_2('CategoryInterface', $anyType)) {
                $categoryInterface_l = $anyType
                $categoryPropertiesInterface = $categoryInterface_l.getProperties_0()
            } else {
                $isImpl = [InterfaceUtil]::viewAll_2([JR]::getClass($anyType), [CommonSeps]::getInstance_0().NEW_LINE)
                throw [JR]::throwable([Exception]::new().jinit_Exception_1((("CategoryView found unknown object.`n" + 'Show Testing:') + $isImpl)))
            }
            $childCategoryNode = [CategoryPropertiesView]::new().jinit_CategoryPropertiesView_1($categoryPropertiesInterface).toXmlNode_1($document)
            $node.appendChild_1($childCategoryNode)
        }
        return $node
        return $null
    }
}


