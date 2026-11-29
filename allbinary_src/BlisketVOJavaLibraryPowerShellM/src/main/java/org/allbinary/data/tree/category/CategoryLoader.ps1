# Generated Code Do Not Modify
# package org.allbinary.data.tree.category

class CategoryLoader : CategoryModifierTree {
    static [string] $jinterfaces = ' CategoryLoaderInterface '
    [object] $logUtil = $null

    [void] initFields_CategoryLoader() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryLoader_1($categoryFactoryInterface_l) {
        $this.jinit_CategoryModifierTree_1($categoryFactoryInterface_l)
        $this.initFields_CategoryLoader()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)')
        }
        return $this
    }
    [object] getDoc_1($categoryInterface) {
        try {
            if ((-not [JR]::isNull($categoryInterface.getProperties_0().getPath_1($categoryInterface.getHierarchy_0())))) {
                if (($categoryInterface.getHierarchy_0().getLevel_0() -eq 1)) {
                    $rootAbFile = [AbFile]::createAbFileFromAbPath_1($categoryInterface.getRootFilePath_0())
                    if ((-not $rootAbFile.isDirectory_0())) {
                        $rootAbFile.mkdirs_0()
                        if ((-not $rootAbFile.isDirectory_0())) {
                            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Could Not Create Directory'))
                        }
                        $this.save_1($categoryInterface)
                    }
                }
                $fileAbPath = $categoryInterface.getFilePath_0()
                $cryptFileReader = [CryptFileReader]::new().jinit_CryptFileReader_2([CategoryData]::getInstance_0().UNCRYPTED_EXTENSION, [CategoryData]::getInstance_0().ENCRYPTED_EXTENSION)
                $document = [DomDocumentHelper]::create_1($cryptFileReader.get_1($fileAbPath))
                return $document
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Null Category'))
            }
        } catch {
            $jcaughtN71818 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71818, [Exception])) {
                $e = $jcaughtN71818
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                try {
                    $categoryInterface.log_0()
                } catch {
                    $jcaughtN72450 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN72450, [Exception])) {
                        $e2 = $jcaughtN72450
                    $this.logUtil.put_4('Could Not Log Category', $this, 'getDoc', $e)
                    } else {
                        throw $jcaughtN72450
                    }
                }
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getDoc', $e)
            }
            return $null
            } else {
                throw $jcaughtN71818
            }
        }
        return $null
    }
    [object] get_1([object]$categoryInterface) {
        try {
            $document = $this.getDoc_1($categoryInterface)
            $categoryNode = [DomSearchHelper]::getNode_2([CategoryData]::getInstance_0().NAME, $document.getChildNodes_0())
            return $this.addProperties_2($categoryInterface, $categoryNode.getChildNodes_0())
        } catch {
            $jcaughtN72707 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72707, [Exception])) {
                $e = $jcaughtN72707
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN72707
            }
        }
        return $null
    }
    [object] get_1([object]$document) {
        try {
            $categoryNode = [DomSearchHelper]::getNode_2([CategoryData]::getInstance_0().NAME, $document.getChildNodes_0())
            $loadedCategoryInterface = $this.categoryFactoryInterface.getRootInstanceFromNode_1($categoryNode)
            return $this.addProperties_2($loadedCategoryInterface, $categoryNode.getChildNodes_0())
        } catch {
            $jcaughtN73128 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73128, [Exception])) {
                $e = $jcaughtN73128
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN73128
            }
        }
        return $null
    }
    [object] getAll_1([object]$categoryInterface) {
        try {
            $document = $this.getDoc_1($categoryInterface)
            return $this.getAll_1($document)
        } catch {
            $jcaughtN73557 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73557, [Exception])) {
                $e = $jcaughtN73557
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN73557
            }
        }
        return $null
    }
    [object] getAll_1([object]$document) {
        try {
            $categoryNode = [DomSearchHelper]::getNode_2([CategoryData]::getInstance_0().NAME, $document.getChildNodes_0())
            $loadedCategoryInterface = $this.categoryFactoryInterface.getRootInstanceFromNode_1($categoryNode)
            return $this.addProperties_2($loadedCategoryInterface, $categoryNode.getChildNodes_0())
        } catch {
            $jcaughtN73876 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73876, [Exception])) {
                $e = $jcaughtN73876
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN73876
            }
        }
        return $null
    }
    [object] getAll_2($parentCategoryInterface, $categoryNodeList) {
        try {
            if ((-not [JR]::isNull($categoryNodeList))) {
                $index = 0
                for (; ($index -lt $categoryNodeList.getLength_0()); $index++) {
                    $categoryNode = $categoryNodeList.item_1($index)
                    if (((-not [JR]::isNull($categoryNode)) -and ($categoryNode.getNodeName_0().compareTo_1([CategoryData]::getInstance_0().NAME) -eq 0))) {
                        $categoryInterface = $this.categoryFactoryInterface.getInstance_3($parentCategoryInterface.getHierarchy_0().getRoot_0(), $parentCategoryInterface, $categoryNode)
                        $parentCategoryInterface.addChild_1($categoryInterface)
                    }
                }
            }
            return $parentCategoryInterface
        } catch {
            $jcaughtN74305 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74305, [Exception])) {
                $e = $jcaughtN74305
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN74305
            }
        }
        return $null
    }
    [object] addProperties_2($loadedCategoryInterface, $categoryNodeList) {
        try {
            if ((-not [JR]::isNull($categoryNodeList))) {
                $index = 0
                for (; ($index -lt $categoryNodeList.getLength_0()); $index++) {
                    $categoryNode = $categoryNodeList.item_1($index)
                    if (((-not [JR]::isNull($categoryNode)) -and ($categoryNode.getNodeName_0().compareTo_1([CategoryData]::getInstance_0().NAME) -eq 0))) {
                        $categoryPropertiesInterface = [CategoryProperties]::new().jinit_CategoryProperties_1($categoryNode)
                        $loadedCategoryInterface.addChildProperty_1($categoryPropertiesInterface)
                    }
                }
            }
            return $loadedCategoryInterface
        } catch {
            $jcaughtN74961 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74961, [Exception])) {
                $e = $jcaughtN74961
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN74961
            }
        }
        return $null
    }
}


