# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItemView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $downloadableItem = $null

    [void] initFields_DownloadableItemView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_DownloadableItemView_1($downloadableItem_l) {
        $this.jinit_JObject_0()
        $this.initFields_DownloadableItemView()
        $this.downloadableItem = $downloadableItem_l
        return $this
    }
    [object] toXmlNode_1($document) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'toXmlNode')
        }
        $hashMap = $this.downloadableItem.toHashMap_0()
        $totalTime = $this.downloadableItem.getValidTime_0().longValue_0()
        $calendar = [Calendar]::getInstance_0()
        $year = $calendar.get_1([Calendar]::YEAR)
        $month = $calendar.get_1([Calendar]::MONTH)
        $day = $calendar.get_1([Calendar]::DAY_OF_MONTH)
        $hour = $calendar.get_1([Calendar]::HOUR)
        $minute = $calendar.get_1([Calendar]::MINUTE)
        $second = $calendar.get_1([Calendar]::SECOND)
        $calendar.setTimeInMillis_1([JR]::i64($calendar.getTimeInMillis_0() + $totalTime))
        $yearDelta = $calendar.get_1([Calendar]::YEAR)
        $monthDelta = $calendar.get_1([Calendar]::MONTH)
        $dayDelta = $calendar.get_1([Calendar]::DAY_OF_MONTH)
        $hourDelta = $calendar.get_1([Calendar]::HOUR)
        $minuteDelta = $calendar.get_1([Calendar]::MINUTE)
        $secondDelta = $calendar.get_1([Calendar]::SECOND)
        $hashMap.put_2([DownloadItemData]::VALID_TIME_YEARS, [JInteger]::valueOf_1([JR]::i32($yearDelta - $year)))
        $hashMap.put_2([DownloadItemData]::VALID_TIME_MONTHS, [JInteger]::valueOf_1([JR]::i32($monthDelta - $month)))
        $hashMap.put_2([DownloadItemData]::VALID_TIME_DAYS, [JInteger]::valueOf_1([JR]::i32($dayDelta - $day)))
        $hashMap.put_2([DownloadItemData]::VALID_TIME_HOURS, [JInteger]::valueOf_1([JR]::i32($hourDelta - $hour)))
        $hashMap.put_2([DownloadItemData]::VALID_TIME_MINUTES, [JInteger]::valueOf_1([JR]::i32($minuteDelta - $minute)))
        $hashMap.put_2([DownloadItemData]::VALID_TIME_SECONDS, [JInteger]::valueOf_1([JR]::i32($secondDelta - $second)))
        $keySet = $hashMap.keySet_0()
        $node = $document.createElement_1([DownloadItemData]::NAME)
        $stringUtil = [StringUtil]::getInstance_0()
        $nameArray = $keySet.toArray_0()
        $size = $nameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $name = $nameArray[$index]
            $value = $hashMap.get_1($name)
            $value = $stringUtil.getNonNull_1($value)
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
        }
        return $node
        return $null
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
}


