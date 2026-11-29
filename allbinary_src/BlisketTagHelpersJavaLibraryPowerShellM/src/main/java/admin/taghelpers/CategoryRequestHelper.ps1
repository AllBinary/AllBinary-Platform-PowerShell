# Generated Code Do Not Modify
# package admin.taghelpers

class CategoryRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $pageContext = $null
    [object] $hashMap = $null
    [object] $request = $null
    [object] $categoryLoaderInterface = $null
    [object] $categoryInterface = $null
    [object] $childCategoryInterface = $null
    [object] $transformInfoInterface = $null
    static [object] $categoryRequest = $null

    static CategoryRequestHelper() {
        [CategoryRequestHelper]::categoryRequest = [StringMaker]::new().jinit_StringMaker_0().append_1('<').append_1([CategoryData]::getInstance_0().REQUEST).append_1('>').toString_0()
    }

    [void] initFields_CategoryRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryRequestHelper_2($hashMap_l, $pageContext_l) {
        $this.jinit_ModifyTable_0()
        $this.initFields_CategoryRequestHelper()
        try {
            $this.request = $pageContext_l.getRequest_0()
            $this.pageContext = $pageContext_l
            $this.hashMap = $hashMap_l
            $this.getXmlData_0()
        } catch {
            $jcaughtN73336 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73336, [Exception])) {
                $e = $jcaughtN73336
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'CategoryRequestHelper()', $e)
            }
            } else {
                throw $jcaughtN73336
            }
        }
        return $this
    }
    [void] getXmlData_0() {
        try {
            $map = $this.request.getParameterMap_0()
            $categoryData = [CategoryData]::getInstance_0()
            $keys = $map.keySet_0()
            $keyArray = $keys.toArray_0()
            $size = $keyArray.Length
            if (($size -gt 0)) {
                $xmlRequest = $keyArray[0]
                $index = 1
                while ((($index -lt $size) -and (-not $xmlRequest.startsWith_1([CategoryRequestHelper]::categoryRequest)))) {
                    $xmlRequest = $keyArray[$index]
                    if ($xmlRequest.startsWith_1([CategoryRequestHelper]::categoryRequest)) {
                        break
                    }
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3($xmlRequest, $this, 'getXmlData()')
                }
                $document = [DomDocumentHelper]::create_1($xmlRequest)
                $requestNode = [DomSearchHelper]::getNode_2($categoryData.REQUEST, $document.getChildNodes_0())
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3([XmlDocumentHelper]::toString_1($document), $this, 'getXmlData()')
                }
                $this.setCategoryLoader_1($requestNode)
                $parentCategoryNode = [DomSearchHelper]::getNode_2($categoryData.PARENT, $requestNode.getChildNodes_0())
                $categoryNode = [DomSearchHelper]::getNode_2($categoryData.NAME, $parentCategoryNode.getChildNodes_0())
                $this.categoryInterface = [StoreCategoryFactory]::new().jinit_StoreCategoryFactory_1($this.transformInfoInterface).getRootInstanceFromNode_1($categoryNode)
                $this.categoryInterface = $this.categoryLoaderInterface.get_1($this.categoryInterface)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.categoryInterface.log_0()
                    $this.logUtil.putF_3('Loaded Parent Category', $this, 'getXmlData()')
                }
                $childCategoryNode = [DomSearchHelper]::getNodeNoThrow_2($categoryData.NAME, $requestNode.getChildNodes_0())
                if ((-not [JR]::isNull($childCategoryNode))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                        $this.logUtil.putF_3('Loading Child Category', $this, 'getXmlData()')
                    }
                    $this.childCategoryInterface = [StoreCategoryFactory]::new().jinit_StoreCategoryFactory_1($this.transformInfoInterface).getInstance_1($childCategoryNode)
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                        $this.childCategoryInterface.log_0()
                        $this.logUtil.putF_3('Loaded Child Category', $this, 'getXmlData()')
                    }
                } else {
                    $this.childCategoryInterface = $this.categoryInterface
                }
            }
        } catch {
            $jcaughtN73801 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73801, [Exception])) {
                $e = $jcaughtN73801
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getXmlData()', $e)
            }
            } else {
                throw $jcaughtN73801
            }
        }
    }
    [void] setCategoryLoader_1($requestNode) {
        $storeNameNode = [DomSearchHelper]::getNode_2([StoreFrontData]::getInstance_0().NAME, $requestNode.getChildNodes_0())
        if ((-not [JR]::isNull($storeNameNode))) {
            $storeName = [DomNodeHelper]::getTextNodeValue_1($storeNameNode)
            if ((-not [JR]::isNull($storeName))) {
                $storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
                $this.transformInfoInterface = [TransformInfoBasic]::new().jinit_TransformInfoBasic_3($storeFrontInterface, $this.hashMap, $this.pageContext)
                if (([JR]::isNull($this.transformInfoInterface))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('TransformInfo null'))
                }
                $storeCategoryFactory = [StoreCategoryFactory]::new().jinit_StoreCategoryFactory_1($this.transformInfoInterface)
                $this.categoryLoaderInterface = [CategoryLoaderFactory]::getInstance_1($storeCategoryFactory)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Store Name Error: ' + $storeName)))
            }
        }
    }
    [object] insert_0() {
        try {
            $success = 'Successfully Added the following to the Category table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('inserting', $this, 'insert()')
            }
            $this.categoryLoaderInterface.insert_2($this.categoryInterface, $this.childCategoryInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN76333 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76333, [Exception])) {
                $e = $jcaughtN76333
            $error_ = 'Failed to add item to Category'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76333
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = ((('Successfully Removed ' + [CategoryData]::getInstance_0().NAME) + '=') + [JR]::str($this.childCategoryInterface.getPath_0()))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Deleting', $this, 'delete()')
            }
            $this.categoryLoaderInterface.delete_2($this.categoryInterface, $this.childCategoryInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN76871 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76871, [Exception])) {
                $e = $jcaughtN76871
            try {
                $error_ = ('Failed to remove category: ' + [JR]::str($this.childCategoryInterface.getPath_0()))
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                    $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
                }
                return $error_
            } catch {
                $jcaughtN77246 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN77246, [Exception])) {
                    $e2 = $jcaughtN77246
                $error_ = 'Failed to remove category and show the path of the failed category'
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                    $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e2)
                }
                return $error_
                } else {
                    throw $jcaughtN77246
                }
            }
            } else {
                throw $jcaughtN76871
            }
        }
        return $null
    }
    [object] viewCategory_0() {
        try {
            $document = [CategoryComponent]::new().jinit_CategoryComponent_1($this.childCategoryInterface).toXmlDoc_0()
            $xmlString = [XmlDocumentHelper]::toString_1($document)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($xmlString, $this, 'viewCategory()')
            }
            return $xmlString
        } catch {
            $jcaughtN77694 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77694, [Exception])) {
                $e = $jcaughtN77694
            $error_ = 'Failed to get Category'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewCategory()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN77694
            }
        }
        return $null
    }
    [object] viewCategories_0() {
        try {
            $success = [StringUtil]::getInstance_0().EMPTY_STRING
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'viewCategories()')
            }
            return $success
        } catch {
            $jcaughtN78161 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78161, [Exception])) {
                $e = $jcaughtN78161
            $error_ = 'Failed to view Categories table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewCategories()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN78161
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'New Item Successfully added'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN78568 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78568, [Exception])) {
                $e = $jcaughtN78568
            $error_ = 'Failed to add Item'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN78568
            }
        }
        return $null
    }
}


