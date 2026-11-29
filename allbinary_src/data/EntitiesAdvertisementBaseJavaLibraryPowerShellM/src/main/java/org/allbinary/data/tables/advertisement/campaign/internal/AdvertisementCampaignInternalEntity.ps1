# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.campaign.internal

class AdvertisementCampaignInternalEntity : AbSqlBean {
    static [string] $jinterfaces = ' AdvertisementCampaignInternalEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_AdvertisementCampaignInternalEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'adCampaignInternal'
    }
    [object] jinit_AdvertisementCampaignInternalEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_AdvertisementCampaignInternalEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([StoreFrontData]::getInstance_0().NAME, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN73632 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73632, [Exception])) {
                $e = $jcaughtN73632
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN73632
            }
        }
    }
    [object] getCampaignsInStore_1($storeName) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
        $hashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $hashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashMap = $hashMapVector.get_1($index)
            if ((-not [JR]::isNull($hashMap))) {
                $vector.add_1([AdvertisementCampaign]::new().jinit_AdvertisementCampaign_1($hashMap))
            }
        }
        return [AdvertisementCampaigns]::new().jinit_AdvertisementCampaigns_1($vector)
        return $null
    }
    [object] get_2($storeName, $name) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
        $keysAndValues.put_2([AdvertisementCampaignData]::getInstance_0().NAME, $name)
        $hashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        if ((-not [JR]::isNull($hashMap))) {
            return [AdvertisementCampaign]::new().jinit_AdvertisementCampaign_1($hashMap)
        } else {
            return $null
        }
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([EntryData]::getInstance_0().getInstance_0().ID, $updatedValues.get_1([EntryData]::getInstance_0().getInstance_0().ID), $updatedValues)
    }
    [object] createTableStatement_0() {
        $entryData = [EntryData]::getInstance_0().getInstance_0()
        $advertisementCampaignData = [AdvertisementCampaignData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($entryData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([StoreFrontData]::getInstance_0().NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.DESCRIPTION).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.CONFIG).append_1($this.sqlTypeStrings.BLOB_NOT_NULL).append_1([TimeData]::getInstance_0().START).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([TimeData]::getInstance_0().END).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($entryData.ID).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        $returnStr = ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $returnStr
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] insert_1($values) {
        ([AbSqlBean]$this).insert_1($values)
    }
}


