# Generated Code Do Not Modify
# package org.allbinary.data.tree.category

class CategoryPrivateTree : JObject {
    [object] $logUtil = $null
    [object] $categoryFactoryInterface = $null

    [void] initFields_CategoryPrivateTree() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryPrivateTree_1($categoryFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryPrivateTree()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.START, $this, 'CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)')
        }
        $this.categoryFactoryInterface = $categoryFactoryInterface_l
        return $this
    }
    [void] save_1($categoryInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3(('Saving Category File: ' + [JR]::str($categoryInterface.getFilePath_0())), $this, 'save()')
        }
        $document = [CategoryComponent]::new().jinit_CategoryComponent_1($categoryInterface).toXmlDoc_0()
        $cryptFileWriter = [CryptFileWriter]::new().jinit_CryptFileWriter_2([CategoryData]::getInstance_0().UNCRYPTED_EXTENSION, [CategoryData]::getInstance_0().ENCRYPTED_EXTENSION)
        $cryptFileWriter.write_2($categoryInterface.getFilePath_0(), $document)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3('end', $this, 'save()')
        }
    }
    [void] delete_1($categoryInterface) {
        if ($categoryInterface.isLeaf_0()) {
            $categoryFile = [AbFile]::createAbFileFromAbPath_1($categoryInterface.getFilePath_0())
            if ($categoryFile.delete_0()) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(('Removed: ' + [JR]::str($categoryInterface.getFilePath_0())), $this, 'delete(CategoryInterface)')
                }
            }
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3('Not a leaf unable to remove', $this, 'delete(CategoryInterface)')
            }
        }
    }
}


