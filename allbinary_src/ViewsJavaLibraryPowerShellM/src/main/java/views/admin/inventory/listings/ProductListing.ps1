# Generated Code Do Not Modify
# package views.admin.inventory.listings

class ProductListing : JObject {
    static [string] $jinterfaces = ' ProductListingInterface '
    [object] $logUtil = $null
    [object] $directory = $null
    [object] $basicItemData = $null
    [object] $storeFronts = $null
    [object] $staticPages = $null
    [object] $inventory_0 = $null
    [object] $searchRequest = $null
    [object] $INVENTORY_9 = $null

    [void] initFields_ProductListing() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.INVENTORY_9 = '.InventoryView'
    }
    [object] jinit_ProductListing_1($searchRequest_l) {
        $this.jinit_JObject_0()
        $this.initFields_ProductListing()
        $this.searchRequest = $searchRequest_l
        $this.storeFronts = [StoreFrontsEntity]::new().jinit_StoreFrontsEntity_0()
        $this.staticPages = [StaticPagesEntity]::new().jinit_StaticPagesEntity_0()
        $this.inventory_0 = [InventoryEntity]::new().jinit_InventoryEntity_0()
        return $this
    }
    [object] getHashSet_1($storeFront) {
        $inventoryColumnUtil = [InventoryColumnUtil]::getInstance_0()
        $keywords = $inventoryColumnUtil.getColumnWhereLike_3($this.inventory_0, $storeFront.getCategoryPath_0(), $this.basicItemData.KEYWORDS)
        $subStoreVector = $storeFront.getSubStores_0()
        $size = $subStoreVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $subStore = $subStoreVector.get_1($index)
            $substoreKeywords = $inventoryColumnUtil.getColumnWhereLike_3($this.inventory_0, ([AbPathData]::getInstance_0().SEPARATOR + $subStore), $this.basicItemData.CATEGORY)
            $keywords.addAllList_1($substoreKeywords)
        }
        $uniqueTokens = [UniqueTokens]::new().jinit_UniqueTokens_0()
        $keywordHashSet = $uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens_1($keywords)
        return $keywordHashSet
        return $null
    }
    [void] savePage_2($file, $data) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STATICPAGEGENERATIONLOGGING)) {
            $this.logUtil.putF_3(('Creating File: ' + $file), $this, 'generateAll()')
        }
        $newFile = [AbFile]::createAbFile_1($file)
        if ($newFile.exists_0()) {
            $newFile.delete_0()
        }
        $newFile.createNewFile_0()
        if ($newFile.exists_0()) {
            $idOutData = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($newFile)
            $idOutData.writeBytes_1($data)
            $idOutData.flush_0()
            [StreamUtil]::getInstance_0().close_1($idOutData)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                $this.logUtil.putF_3(('Wrote Total Bytes: ' + [JR]::str($newFile.length_0())), $this, 'generateAll()')
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Could Not Create: ' + $file)))
        }
    }
    [void] create_4($keywordData, $keywordFilenameHashMap, $vector, $staticPath) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $hashMap = [SpecialCharacterUtil]::getHashMap_0()
        $hashMap.put_2([CommonSeps]::getInstance_0().SPACE, [StringUtil]::getInstance_0().EMPTY_STRING)
        $pageName = [Replace]::new().jinit_Replace_1($hashMap).all_1($keywordData)
        $searchParams = $this.searchRequest.getParams_0()
        $searchParams.add_2($this.basicItemData.KEYWORDS, $keywordData)
        $searchParams.setStartPage_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.searchRequest.setParams_1($searchParams)
        $this.searchRequest.setFileBaseName_1($pageName)
        $abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $inventorySearchUtil = [InventorySearchUtil]::getInstance_0()
        $productListingPages = $inventorySearchUtil.search_3($abeClientInformation, $this.searchRequest, $vector)
        $index = 0
        for (; ($index -lt $productListingPages.Length); $index++) {
            if (([JR]::isNull($productListingPages[$index]))) {
                break
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                $this.logUtil.putF_3(('Saving Listing: ' + [JR]::str($index)), $this, 'generateAll()')
            }
            $indexStr = [StringUtil]::getInstance_0().EMPTY_STRING
            if (($index -gt 0)) {
                $indexStr = $index.toString_0()
            }
            $keywordFilenameHashMap.put_2($keywordData, ($pageName + $indexStr))
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($staticPath.toString_0())
            $stringBuffer.append_1($pageName)
            $stringBuffer.append_1($indexStr)
            $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
            $stringBuffer.append_1([InputOutputTypeData]::getInstance_0().DEFAULT)
            $file = $stringBuffer.toString_0()
            if ((-not $this.directory.create_1($staticPath))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Could Not Create Directory: ' + [JR]::str($staticPath))))
            }
            $this.savePage_2($file, $productListingPages[$index])
        }
    }
    [void] addStaticPageInfoToDatabase_2($storeFront, $keywordFilenameHashMap) {
        $keywordHashSet = $keywordFilenameHashMap.keySet_0()
        $keywordArray = $keywordHashSet.toArray_0()
        $size = $keywordArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $insertVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $keywordData = $keywordArray[$index]
            $fileName = $keywordFilenameHashMap.get_1($keywordData)
            $insertVector.add_1($storeFront.getName_0())
            $insertVector.add_1($keywordData)
            $insertVector.add_1($fileName)
            $this.staticPages.insert_1($insertVector)
        }
    }
    [object] generateAll_0() {
        try {
            $storeFront = $this.searchRequest.getStoreFront_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
            $stringBuffer.append_1($storeFront.getName_0())
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $stringBuffer.append_1($storeFront.getStaticPath_0())
            $staticPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STATICPAGEGENERATIONLOGGING)) {
                $this.logUtil.putF_3(('Store Static Pages Path: ' + [JR]::str($staticPath)), $this, 'generateAll()')
            }
            $keywordHashSet = $this.getHashSet_1($storeFront)
            $keywordArray = $keywordHashSet.toArray_0()
            $size = $keywordArray.Length
            $keywordFilenameHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            if (($size -eq 0)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Products For ')
                $stringBuffer.append_1($storeFront.getName_0())
                $stringBuffer.append_1(' Store Not Found')
                return $stringBuffer.toString_0()
            }
            $inventorySearchUtil = [InventorySearchUtil]::getInstance_0()
            $vector = $inventorySearchUtil.getBasicItemIdColumn_1($this.searchRequest)
            $index = 0
            for (; ($index -lt $size); $index++) {
                $keywordData = $keywordArray[$index]
                if (($keywordData.length_0() -gt 1)) {
                    $this.create_4($keywordData, $keywordFilenameHashMap, $vector, $staticPath)
                }
            }
            $this.addStaticPageInfoToDatabase_2($storeFront, $keywordFilenameHashMap)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('Static Files Generated Successfully For ')
            $stringBuffer.append_1($storeFront.getName_0())
            $stringBuffer.append_1(' it used packages ')
            $stringBuffer.append_1($storeFront.getPackageLocation_0())
            $stringBuffer.append_1($this.INVENTORY_9)
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN82636 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82636, [Exception])) {
                $e = $jcaughtN82636
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN82636
            }
        }
        return $null
    }
    [object] generateAll_1($storeName) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not [JR]::isNull($storeName))) {
                if (($storeName.compareTo_1([GLOBALS2]::GENERATEALLSTORES) -ne 0)) {
                    $this.searchRequest.setStoreFront_1($this.storeFronts.getStoreFrontInterface_1($storeName))
                    $stringBuffer.append_1($this.generateAll_0())
                    $stringBuffer.append_1('<br />')
                } else {
                    $storeFrontVector = $this.storeFronts.getStoreFrontNames_0()
                    $size = $storeFrontVector.size_0()
                    $index = 0
                    for (; ($index -lt $size); $index++) {
                        $storeName = $storeFrontVector.get_1($index)
                        $this.searchRequest.setStoreFront_1($this.storeFronts.getStoreFrontInterface_1($storeName))
                        $stringBuffer.append_1($this.generateAll_0())
                        $stringBuffer.append_1('<br />')
                    }
                }
            } else {
                return 'Generation Failed No Store Specified<br/>'
            }
            $stringBuffer.append_1('All Static Pages Generated<br/>')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN84195 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84195, [Exception])) {
                $e = $jcaughtN84195
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN84195
            }
        }
        return $null
    }
}


