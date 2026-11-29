# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class BasicItem : JObject {
    static [string] $jinterfaces = ' ItemInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $basicItemData = $null
    [object] $itemId = $null
    [object] $number = $null
    [object] $inBaskets = $null
    [object] $weight = $null
    [object] $enabled = $null
    [object] $newOrUsed = $null
    [object] $summary = $null
    [object] $distributor = $null
    [object] $idUsedByDistributor = $null
    [object] $producedBy = $null
    [object] $productionDate = $null
    [object] $startProductionDate = $null
    [object] $description = $null
    [object] $keywords = $null
    [object] $category = $null
    [object] $type = $null
    [object] $smallImage = $null
    [object] $mediumImage = $null
    [object] $largeImage = $null
    [object] $price = $null
    [object] $comment = $null
    [object] $customs = $null
    [object] $downloads = $null
    [object] $groups = $null
    [object] $options = $null
    [object] $permissions = $null
    [object] $specials = $null
    [object] $downloadable = $false
    [object] $timeEntered = $null
    [object] $lastModified = $null

    [void] initFields_BasicItem() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_BasicItem_1($itemHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_BasicItem()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'Constructor(HashMap)')
        }
        $this.itemId = $itemHashMap.get_1($this.basicItemData.ID)
        $this.number = $itemHashMap.get_1($this.basicItemData.NUMBER)
        $this.inBaskets = $itemHashMap.get_1($this.basicItemData.INBASKETS)
        $this.weight = $itemHashMap.get_1($this.basicItemData.WEIGHT)
        $this.enabled = $itemHashMap.get_1([EntryData]::getInstance_0().ENABLE)
        $this.newOrUsed = $itemHashMap.get_1($this.basicItemData.NEWORUSED)
        $this.summary = $itemHashMap.get_1($this.basicItemData.SUMMARY)
        $this.distributor = $itemHashMap.get_1($this.basicItemData.DISTRIBUTOR)
        $this.idUsedByDistributor = $itemHashMap.get_1($this.basicItemData.IDUSEDBYDISTRIBUTOR)
        $this.producedBy = $itemHashMap.get_1($this.basicItemData.PRODUCEDBY)
        $this.productionDate = $itemHashMap.get_1($this.basicItemData.PRODUCTIONDATE)
        $this.startProductionDate = $itemHashMap.get_1($this.basicItemData.STARTPRODUCTIONDATE)
        $this.description = $itemHashMap.get_1($this.basicItemData.DESCRIPTION)
        $this.keywords = $itemHashMap.get_1($this.basicItemData.KEYWORDS)
        $this.category = $itemHashMap.get_1($this.basicItemData.CATEGORY)
        $this.type = $itemHashMap.get_1($this.basicItemData.TYPE)
        $this.smallImage = $itemHashMap.get_1($this.basicItemData.SMALLIMAGE)
        $this.mediumImage = $itemHashMap.get_1($this.basicItemData.MEDIUMIMAGE)
        $this.largeImage = $itemHashMap.get_1($this.basicItemData.LARGEIMAGE)
        $this.timeEntered = $itemHashMap.get_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $itemHashMap.get_1([EntryData]::getInstance_0().LASTMODIFIED)
        $this.price = [Money]::new().jinit_Money_1($itemHashMap.get_1($this.basicItemData.PRICE))
        $this.comment = $itemHashMap.get_1($this.basicItemData.COMMENT)
        $this.customs = $itemHashMap.get_1($this.basicItemData.CUSTOMS)
        $this.setDownloads_1($itemHashMap.get_1($this.basicItemData.DOWNLOADS))
        $this.groups = $itemHashMap.get_1($this.basicItemData.GROUPS)
        $this.options = $itemHashMap.get_1($this.basicItemData.OPTIONS)
        $this.permissions = $itemHashMap.get_1($this.basicItemData.PERMISSIONS)
        $this.specials = $itemHashMap.get_1($this.basicItemData.SPECIALS)
        return $this
    }
    [object] jinit_BasicItem_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicItem()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $EMPTY = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.itemId = [ProductIdGenerator]::new().jinit_ProductIdGenerator_0().getNext_0()
        $this.number = [CommonPhoneStrings]::getInstance_0().ZERO
        $this.inBaskets = $EMPTY
        $this.weight = $EMPTY
        $this.enabled = $EMPTY
        $this.newOrUsed = $EMPTY
        $this.summary = $EMPTY
        $this.distributor = $EMPTY
        $this.idUsedByDistributor = $EMPTY
        $this.producedBy = $EMPTY
        $this.productionDate = $EMPTY
        $this.startProductionDate = $EMPTY
        $this.description = $EMPTY
        $this.keywords = $EMPTY
        $this.category = $EMPTY
        $this.type = $EMPTY
        $this.smallImage = $EMPTY
        $this.mediumImage = $EMPTY
        $this.largeImage = $EMPTY
        $this.timeEntered = $EMPTY
        $this.lastModified = $EMPTY
        $this.price = [Money]::new().jinit_Money_0()
        $this.comment = $EMPTY
        $this.customs = $EMPTY
        $this.setDownloads_1($EMPTY)
        $this.groups = $EMPTY
        $this.options = $EMPTY
        $this.permissions = $EMPTY
        $this.specials = $EMPTY
        return $this
    }
    [void] setId_1($itemId_l) {
        $this.itemId = $itemId_l
    }
    [void] setNumber_1($number_l) {
        $this.number = $number_l
    }
    [void] setInBaskets_1($value) {
        $this.inBaskets = $value
    }
    [void] setWeight_1($value) {
        $this.weight = $value
    }
    [void] setNewOrUsed_1($value) {
        $this.newOrUsed = $value
    }
    [void] setSummary_1($value) {
        $this.summary = $value
    }
    [void] setDistributor_1($value) {
        $this.distributor = $value
    }
    [void] setIdUsedByDistributor_1($value) {
        $this.idUsedByDistributor = $value
    }
    [void] setProducedBy_1($value) {
        $this.producedBy = $value
    }
    [void] setProductionDate_1($value) {
        $this.productionDate = $value
    }
    [void] setStartProductionDate_1($value) {
        $this.startProductionDate = $value
    }
    [void] setDescription_1($value) {
        $this.description = $value
    }
    [void] setKeywords_1($value) {
        $this.keywords = $value
    }
    [void] setCategory_1($value) {
        $this.category = $value
    }
    [void] setType_1($value) {
        $this.type = $value
    }
    [void] setSmallImage_1($value) {
        $this.smallImage = $value
    }
    [void] setMediumImage_1($value) {
        $this.mediumImage = $value
    }
    [void] setLargeImage_1($value) {
        $this.largeImage = $value
    }
    [void] setTimeEntered_1($value) {
        $this.timeEntered = $value
    }
    [void] setLastModified_1($value) {
        $this.lastModified = $value
    }
    [void] setPrice_1($value) {
        $this.price = $value
    }
    [void] setComment_1($value) {
        $this.comment = $value
    }
    [void] setCustoms_1($value) {
        $this.customs = $value
    }
    [void] setDownloads_1($value) {
        $this.downloads = $value
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($this.downloads))) {
            $downloadInteger = [JInteger]::valueOf_1($this.downloads)
            if (($downloadInteger.intValue_0() -ne 0)) {
                $this.setDownloadable_1($true)
            }
        }
    }
    [void] setGroups_1($value) {
        $this.groups = $value
    }
    [void] setOptions_1($value) {
        $this.options = $value
    }
    [void] setPermissions_1($value) {
        $this.permissions = $value
    }
    [void] setSpecials_1($value) {
        $this.specials = $value
    }
    [void] setEnabled_1($value) {
        $this.enabled = $value
    }
    [object] getId_0() {
        return $this.itemId
        return $null
    }
    [object] getNumber_0() {
        return $this.number
        return $null
    }
    [object] getInBaskets_0() {
        return $this.inBaskets
        return $null
    }
    [object] getWeight_0() {
        return $this.weight
        return $null
    }
    [object] getNewOrUsed_0() {
        return $this.newOrUsed
        return $null
    }
    [object] getSummary_0() {
        return $this.summary
        return $null
    }
    [object] getDistributor_0() {
        return $this.distributor
        return $null
    }
    [object] getIdUsedByDistributor_0() {
        return $this.idUsedByDistributor
        return $null
    }
    [object] getProducedBy_0() {
        return $this.producedBy
        return $null
    }
    [object] getProductionDate_0() {
        return $this.productionDate
        return $null
    }
    [object] getStartProductionDate_0() {
        return $this.startProductionDate
        return $null
    }
    [object] getDescription_0() {
        return $this.description
        return $null
    }
    [object] getKeywords_0() {
        return $this.keywords
        return $null
    }
    [object] getCategory_0() {
        return $this.category
        return $null
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] getSmallImage_0() {
        return $this.smallImage
        return $null
    }
    [object] getMediumImage_0() {
        return $this.mediumImage
        return $null
    }
    [object] getLargeImage_0() {
        return $this.largeImage
        return $null
    }
    [object] getTimeEntered_0() {
        return $this.timeEntered
        return $null
    }
    [object] getLastModified_0() {
        return $this.lastModified
        return $null
    }
    [object] getPrice_0() {
        return $this.price
        return $null
    }
    [object] getComment_0() {
        return $this.comment
        return $null
    }
    [object] getCustoms_0() {
        return $this.customs
        return $null
    }
    [object] getDownloads_0() {
        return $this.downloads
        return $null
    }
    [object] getGroups_0() {
        return $this.groups
        return $null
    }
    [object] getOptions_0() {
        return $this.options
        return $null
    }
    [object] getPermissions_0() {
        return $this.permissions
        return $null
    }
    [object] getSpecials_0() {
        return $this.specials
        return $null
    }
    [void] setDownloadable_1($downloadable_l) {
        $this.downloadable = $downloadable_l
    }
    [object] isDownloadable_0() {
        return $this.downloadable
        return $null
    }
    [object] getEnabled_0() {
        return $this.enabled
        return $null
    }
    [object] getTotal_0() {
        $itemTotal = [Money]::new().jinit_Money_1($this.price)
        $itemTotal.multiply_1($this.number.intValue_0())
        return $itemTotal
        return $null
    }
    [object] toHashMap_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'toHashMap')
        }
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2($this.basicItemData.ID, $this.itemId)
        $hashMap.put_2($this.basicItemData.NUMBER, $this.number)
        $hashMap.put_2($this.basicItemData.INBASKETS, $this.inBaskets)
        $hashMap.put_2($this.basicItemData.WEIGHT, $this.weight)
        $hashMap.put_2([EntryData]::getInstance_0().ENABLE, $this.enabled)
        $hashMap.put_2($this.basicItemData.NEWORUSED, $this.newOrUsed)
        $hashMap.put_2($this.basicItemData.SUMMARY, $this.summary)
        $hashMap.put_2($this.basicItemData.DISTRIBUTOR, $this.distributor)
        $hashMap.put_2($this.basicItemData.IDUSEDBYDISTRIBUTOR, $this.idUsedByDistributor)
        $hashMap.put_2($this.basicItemData.PRODUCEDBY, $this.producedBy)
        $hashMap.put_2($this.basicItemData.PRODUCTIONDATE, $this.productionDate)
        $hashMap.put_2($this.basicItemData.STARTPRODUCTIONDATE, $this.startProductionDate)
        $hashMap.put_2($this.basicItemData.DESCRIPTION, $this.description)
        $hashMap.put_2($this.basicItemData.KEYWORDS, $this.keywords)
        $hashMap.put_2($this.basicItemData.CATEGORY, $this.category)
        $hashMap.put_2($this.basicItemData.TYPE, $this.type)
        $hashMap.put_2($this.basicItemData.SMALLIMAGE, $this.smallImage)
        $hashMap.put_2($this.basicItemData.MEDIUMIMAGE, $this.mediumImage)
        $hashMap.put_2($this.basicItemData.LARGEIMAGE, $this.largeImage)
        $calendar = [Calendar]::getInstance_0()
        $time = $calendar.getTimeInMillis_0().toString_0()
        $hashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        $hashMap.put_2($this.basicItemData.PRICE, $this.price.toString_0())
        $hashMap.put_2($this.basicItemData.COMMENT, $this.comment)
        $hashMap.put_2($this.basicItemData.CUSTOMS, $this.customs)
        $hashMap.put_2($this.basicItemData.DOWNLOADS, $this.getDownloads_0())
        $hashMap.put_2($this.basicItemData.GROUPS, $this.groups)
        $hashMap.put_2($this.basicItemData.OPTIONS, $this.options)
        $hashMap.put_2($this.basicItemData.PERMISSIONS, $this.permissions)
        $hashMap.put_2($this.basicItemData.SPECIALS, $this.specials)
        return $hashMap
        return $null
    }
    [object] toVector_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'toVector')
        }
        $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $values.add_1($this.itemId)
        $values.add_1($this.number)
        $values.add_1($this.inBaskets)
        $values.add_1($this.weight)
        $values.add_1($this.enabled)
        $values.add_1($this.newOrUsed)
        $values.add_1($this.summary)
        $values.add_1($this.distributor)
        $values.add_1($this.idUsedByDistributor)
        $values.add_1($this.producedBy)
        $values.add_1($this.productionDate)
        $values.add_1($this.startProductionDate)
        $values.add_1($this.description)
        $values.add_1($this.keywords)
        $values.add_1($this.category)
        $values.add_1($this.type)
        $values.add_1($this.getSmallImage_0())
        $values.add_1($this.getMediumImage_0())
        $values.add_1($this.getLargeImage_0())
        $calendar = [Calendar]::getInstance_0()
        $time = $calendar.getTimeInMillis_0().toString_0()
        $values.add_1($time)
        $values.add_1($time)
        $values.add_1($this.price.toString_0())
        $values.add_1($this.comment)
        $values.add_1($this.customs)
        $values.add_1($this.getDownloads_0())
        $values.add_1($this.groups)
        $values.add_1($this.options)
        $values.add_1($this.permissions)
        $values.add_1($this.specials)
        return $values
        return $null
    }
    [object] getKey_0() {
        return $this.getId_0()
        return $null
    }
}


