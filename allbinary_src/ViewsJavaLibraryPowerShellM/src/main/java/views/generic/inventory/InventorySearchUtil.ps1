# Generated Code Do Not Modify
# package views.generic.inventory

class InventorySearchUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonPhoneStrings = $null
    [object] $basicItemData = $null
    static [object] $instance = $null

    static InventorySearchUtil() {
        [InventorySearchUtil]::instance = [InventorySearchUtil]::new().jinit_InventorySearchUtil_0()
    }

    [void] initFields_InventorySearchUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }

    [object] jinit_InventorySearchUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventorySearchUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [InventorySearchUtil]::instance
        return $null
    }
    [object] getBasicItemIdColumn_1($searchRequest) {
        $inventoryEntityInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
        $storeFrontInterface = $searchRequest.getStoreFront_0()
        $inventorySearchUtil = [InventoryColumnUtil]::getInstance_0()
        $column = $inventorySearchUtil.getColumnWhereLike_3($inventoryEntityInterface, $storeFrontInterface.getCategoryPath_0(), $this.basicItemData.ID)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3(('Number Of Items Found: ' + [JR]::str($column.size_0())), $this, 'search')
        }
        $subStoreVector = $storeFrontInterface.getSubStores_0()
        $size = $subStoreVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $subStore = $subStoreVector.get_1($index)
            $substoreIdColumn = $inventorySearchUtil.getColumnWhereLike_3($inventoryEntityInterface, $subStore, $this.basicItemData.ID)
            $column.addAllList_1($substoreIdColumn)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3(('Number Of Items Found Including SubStores: ' + [JR]::str($column.size_0())), $this, 'search')
        }
        return $column
        return $null
    }
    [object] getNoResults_2($viewDocumentInterface, $inventoryNode) {
        $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::TOTAL_NUMBER_PAGES, $this.commonPhoneStrings.ZERO))
        $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::TOTAL_NUMBER_ITEMS, $this.commonPhoneStrings.ZERO))
        $success = [XmlDocumentHelper]::toString_1($viewDocumentInterface.getDoc_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3(('No Results Xml: ' + $success), $this, 'search')
        }
        return $success
        return $null
    }
    [object] search_3($abeClientInformation, $searchRequest, $column) {
        try {
            $inventoryEntityInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $searchParams = $searchRequest.getParams_0()
            $startPage = $searchParams.getStartPageInt_0().intValue_0()
            $endPage = $searchParams.getEndPageInt_0().intValue_0()
            $pageLength = $searchParams.getLengthInt_0().intValue_0()
            $savedPagesInRange = 0
            $columnValueHashMap = $searchParams.get_0()
            $keyword = [Replace]::new().jinit_Replace_2('-', [CommonSeps]::getInstance_0().SPACE).all_1($columnValueHashMap.get_1($this.basicItemData.KEYWORDS))
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($keyword)) {
                return $null
            }
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (($startPage -ge 0)) {
                if (($pageLength -eq 0)) {
                    $pageLength = [SearchData]::DEFAULT_PAGE_LENGTH
                }
                $MAXPAGES = 100
                $productListingPages = [object[]]::new($MAXPAGES)
                $documents = [object[]]::new($MAXPAGES)
                $inventoryNodes = [object[]]::new($MAXPAGES)
                $keyword = $keyword.toUpperCase_0()
                $lastPage = [JR]::i32(-1)
                $numberOfResultsOnCurrentPage = 0
                $numberOfResults = 0
                $viewDocumentInterface = [TransformStoreDocumentFactory]::getInstance_1($searchRequest)
                $inventoryNode = $viewDocumentInterface.getDoc_0().createElement_1([InventoryData]::INVENTORY)
                $viewDocumentInterface.getBaseNode_0().appendChild_1($inventoryNode)
                $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::PAGE, $startPage.toString_0()))
                if ((-not [JR]::isNull($searchRequest.getFileBaseName_0()))) {
                    $inventoryNode.appendChild_1($searchRequest.getFileBaseNameNode_1($viewDocumentInterface.getDoc_0()))
                }
                $currentPage = [JR]::i32(-1)
                $size = $column.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $product = [JString]::newString_1($column.get_1($index))
                    $itemInterface = $inventoryEntityInterface.getItem_1($product)
                    $keywords = $itemInterface.getKeywords_0()
                    $keywords = $keywords.toUpperCase_0()
                    if (($keywords.indexOf_1($keyword) -ne [JR]::i32(-1))) {
                        if ((([JR]::i32($currentPage + 1) -ge $startPage) -and ([JR]::i32($currentPage + 1) -le $endPage))) {
                            $itemNode = [BasicItemView]::new().jinit_BasicItemView_2($itemInterface, [BasicArrayListD]::new().jinit_BasicArrayListD_0()).toXmlNode_1($viewDocumentInterface.getDoc_0())
                            $itemNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [BasketData]::ITEMTOTALINBASKET, $this.commonPhoneStrings.ONE))
                            $inventoryNode.appendChild_1($itemNode.cloneNode_1($true))
                        }
                        $currentPage = [JR]::i32(([JR]::idiv(([JR]::i32($numberOfResults + 1)), $pageLength)) - 1)
                        $numberOfResultsOnCurrentPage++
                        if (($lastPage -lt $currentPage)) {
                            if ((($currentPage -ge $startPage) -and ($currentPage -le $endPage))) {
                                $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, $numberOfResultsOnCurrentPage.toString_0()))
                                $documents[$currentPage] = $viewDocumentInterface.getDoc_0()
                                $inventoryNodes[$currentPage] = $inventoryNode
                                $savedPagesInRange++
                                $viewDocumentInterface = [TransformStoreDocumentFactory]::getInstance_1($searchRequest)
                                $inventoryNode = $viewDocumentInterface.getDoc_0().createElement_1([InventoryData]::INVENTORY)
                                $viewDocumentInterface.getBaseNode_0().appendChild_1($inventoryNode)
                                $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::PAGE, [JR]::i32($currentPage + 1).toString_0()))
                                if ((-not [JR]::isNull($searchRequest.getFileBaseName_0()))) {
                                    $inventoryNode.appendChild_1($searchRequest.getFileBaseNameNode_1($viewDocumentInterface.getDoc_0()))
                                }
                            }
                            $lastPage = $currentPage
                            $numberOfResultsOnCurrentPage = 0
                        }
                        $numberOfResults++
                        if (($lastPage -ge [JR]::i32($MAXPAGES - 1))) {
                            break
                        }
                    }
                }
                if ((($numberOfResultsOnCurrentPage -gt 0) -and ((([JR]::i32($currentPage + 1) -ge $startPage) -and ([JR]::i32($currentPage + 1) -le $endPage))))) {
                    $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($viewDocumentInterface.getDoc_0(), [SearchData]::TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, [JR]::i32($numberOfResultsOnCurrentPage - 1).toString_0()))
                    $documents[[JR]::i32($lastPage + 1)] = $viewDocumentInterface.getDoc_0()
                    $inventoryNodes[[JR]::i32($lastPage + 1)] = $inventoryNode
                    $savedPagesInRange++
                }
                if (($numberOfResultsOnCurrentPage -gt 0)) {
                    $lastPage++
                }
                if (($endPage -gt [JR]::i32($MAXPAGES - 1))) {
                    $endPage = [JR]::i32($MAXPAGES - 1)
                }
                $index = $startPage
                for (; ($index -le $endPage); $index++) {
                    if (($index -le $lastPage)) {
                        $tempDocument = $documents[$index]
                        $inventoryNodes[$index].appendChild_1([ModDomHelper]::createNameValueNodes_3($tempDocument, [SearchData]::TOTAL_NUMBER_PAGES, [JR]::i32($lastPage + 1).toString_0()))
                        $inventoryNodes[$index].appendChild_1([ModDomHelper]::createNameValueNodes_3($tempDocument, [SearchData]::TOTAL_NUMBER_ITEMS, $numberOfResults.toString_0()))
                        $pageIndex = 0
                        for (; ($pageIndex -le $lastPage); $pageIndex++) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0())
                            $stringBuffer.append_1($searchRequest.getFileBaseName_0())
                            if (($stringBuffer.length_0() -gt 0)) {
                                if (($pageIndex -ne 0)) {
                                    $stringBuffer.append_1([JInteger]::toString_1($pageIndex))
                                }
                                $inventoryNodes[$index].appendChild_1([ModDomHelper]::createNameValueNodes_4($tempDocument, [SearchData]::PAGE_INFO, [JInteger]::toString_1($pageIndex), $stringBuffer.toString_0()))
                            } else {
                                $inventoryNodes[$index].appendChild_1([ModDomHelper]::createNameValueNodes_4($tempDocument, [SearchData]::PAGE_INFO, [JInteger]::toString_1($pageIndex), [SearchData]::SEARCH))
                            }
                        }
                        $success = [XmlDocumentHelper]::toString_1($tempDocument)
                        $productListingPages[$index] = [StoreTransformer]::new().jinit_StoreTransformer_2($abeClientInformation, [TransformInfoHttpSearch]::new().jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($success)
                    }
                }
                if (($savedPagesInRange -eq 0)) {
                    $result = $this.getNoResults_2($viewDocumentInterface, $inventoryNode)
                    $productListingPages[0] = [StoreTransformer]::new().jinit_StoreTransformer_2($abeClientInformation, [TransformInfoHttpSearch]::new().jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($result)
                }
                return $productListingPages
            } else {
                return $null
            }
        } catch {
            $jcaughtN78946 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78946, [Exception])) {
                $e = $jcaughtN78946
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'search', $e)
            }
            return $null
            } else {
                throw $jcaughtN78946
            }
        }
        return $null
    }
}


