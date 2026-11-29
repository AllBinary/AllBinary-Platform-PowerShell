# Generated Code Do Not Modify
# package org.allbinary.data.tree.category

class CategoryModifierTree : CategoryPrivateTree {
    static [string] $jinterfaces = ' CategoryModifierTreeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $directory = $null

    [void] initFields_CategoryModifierTree() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
    }
    [object] jinit_CategoryModifierTree_1($categoryFactoryInterface_l) {
        $this.jinit_CategoryPrivateTree_1($categoryFactoryInterface_l)
        $this.initFields_CategoryModifierTree()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)')
        }
        return $this
    }
    [void] insert_2($parentCategoryInterface, $newChildCategoryInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3('Inserting', $this, 'insert()')
            }
            if ($parentCategoryInterface.isValid_0().booleanValue_0()) {
                $parentCategoryInterface.addChild_1($newChildCategoryInterface)
                $directoryToBeCreatedAbPath = [AbPath]::new().jinit_AbPath_2(($newChildCategoryInterface.getRootFilePath_0().toString_0() + $newChildCategoryInterface.getPath_0().toString_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
                $this.directory.create_1($directoryToBeCreatedAbPath)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                    $this.logUtil.putF_3('Saving', $this, 'insert()')
                }
                $this.save_1($parentCategoryInterface)
                $this.save_1($newChildCategoryInterface)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Will Not Add Null Category'))
            }
        } catch {
            $jcaughtN69747 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69747, [Exception])) {
                $e = $jcaughtN69747
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'insert', $e)
            }
            } else {
                throw $jcaughtN69747
            }
        }
    }
    [void] delete_2($parentCategoryInterface, $existingChildCategoryInterface) {
        try {
            if ($parentCategoryInterface.isValid_0().booleanValue_0()) {
                $parentCategoryInterface.addChild_1($existingChildCategoryInterface)
                $directoryToBeDeletedAbPath = [AbPath]::new().jinit_AbPath_2(($existingChildCategoryInterface.getRootFilePath_0().toString_0() + $existingChildCategoryInterface.getPath_0().toString_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
                $this.delete_1($existingChildCategoryInterface)
                $parentCategoryInterface.removeChild_1($existingChildCategoryInterface)
                $this.save_1($parentCategoryInterface)
                $this.directory.remove_1($directoryToBeDeletedAbPath)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Will Not Add Null Category'))
            }
        } catch {
            $jcaughtN70477 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70477, [Exception])) {
                $e = $jcaughtN70477
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete_0, $e)
            }
            } else {
                throw $jcaughtN70477
            }
        }
    }
}


