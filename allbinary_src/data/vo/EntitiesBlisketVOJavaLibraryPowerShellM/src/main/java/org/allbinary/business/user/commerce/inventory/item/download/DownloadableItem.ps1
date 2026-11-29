# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItem : JObject {
    [object] $id = $null
    [object] $basicItemId = $null
    [object] $enabled = $null
    [object] $system = $null
    [object] $platform = $null
    [object] $specialName = $null
    [object] $version = $null
    [object] $changes = $null
    [object] $licenseFile = $null
    [object] $file = $null
    [object] $size = $null
    [object] $validTime = $null
    [object] $retries = $null

    [void] initFields_DownloadableItem() {
    }
    [object] jinit_DownloadableItem_1([string]$id_l) {
        $this.jinit_JObject_0()
        $this.initFields_DownloadableItem()
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.id = [ProductIdGenerator]::new().jinit_ProductIdGenerator_0().getNext_0()
        $this.basicItemId = $id_l
        $this.enabled = [EntryData]::getInstance_0().YES
        $this.system = 'Java'
        $this.platform = 'Android'
        $this.specialName = $EMPTY_STRING
        $this.version = $EMPTY_STRING
        $this.changes = $EMPTY_STRING
        $this.licenseFile = $EMPTY_STRING
        $this.file = $EMPTY_STRING
        $this.size = [JLong]::valueOf_1(0)
        $this.validTime = [JLong]::valueOf_1(0)
        $this.retries = $EMPTY_STRING
        return $this
    }
    [object] jinit_DownloadableItem_1([object]$hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_DownloadableItem()
        $this.id = $hashMap.get_1([DownloadItemData]::ID)
        $this.basicItemId = $hashMap.get_1([BasicItemData]::getInstance_0().ID)
        $this.enabled = $hashMap.get_1([EntryData]::getInstance_0().ENABLE)
        $this.system = $hashMap.get_1([DownloadItemData]::SYSTEM)
        $this.platform = $hashMap.get_1([DownloadItemData]::PLATFORM)
        $this.specialName = $hashMap.get_1([DownloadItemData]::SPECIAL_NAME)
        $this.version = $hashMap.get_1([DownloadItemData]::VERSION)
        $this.changes = $hashMap.get_1([DownloadItemData]::CHANGES)
        $this.licenseFile = $hashMap.get_1([DownloadItemData]::LICENSE_FILE)
        $this.file = $hashMap.get_1([DownloadItemData]::FILE)
        $value = $hashMap.get_1([DownloadItemData]::SIZE)
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($value))) {
            $this.size = [JLong]::valueOf_1($value)
        } else {
            $this.size = 0
        }
        $validTime_l = $hashMap.get_1([DownloadItemData]::VALID_TIME)
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($validTime_l))) {
            $this.validTime = [JLong]::valueOf_1($validTime_l)
        } else {
            $totalYears = $hashMap.get_1([DownloadItemData]::VALID_TIME_YEARS)
            $totalMonths = $hashMap.get_1([DownloadItemData]::VALID_TIME_MONTHS)
            $totalDays = $hashMap.get_1([DownloadItemData]::VALID_TIME_DAYS)
            $totalHours = $hashMap.get_1([DownloadItemData]::VALID_TIME_HOURS)
            $totalMinutes = $hashMap.get_1([DownloadItemData]::VALID_TIME_MINUTES)
            $totalSeconds = $hashMap.get_1([DownloadItemData]::VALID_TIME_SECONDS)
            $totalTime = [TimeUtil]::getInstance_0().getTotalTime_6($totalYears, $totalMonths, $totalDays, $totalHours, $totalMinutes, $totalSeconds)
            $this.validTime = $totalTime
        }
        $this.retries = $hashMap.get_1([DownloadItemData]::RETRIES)
        return $this
    }
    [object] toVector_0() {
        $calendar = [Calendar]::getInstance_0()
        $time = $calendar.getTimeInMillis_0().toString_0()
        $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $values.add_1($this.getId_0())
        $values.add_1($this.basicItemId)
        $values.add_1($this.enabled)
        $values.add_1($this.getSpecialName_0())
        $values.add_1($this.getVersion_0())
        $values.add_1($this.getChanges_0())
        $values.add_1($this.getSystem_0())
        $values.add_1($this.getPlatform_0())
        $values.add_1($this.getLicenseFile_0())
        $values.add_1($this.getFile_0())
        $values.add_1($this.getSize_0().toString_0())
        $values.add_1($this.getValidTime_0().toString_0())
        $values.add_1($this.getRetries_0())
        $values.add_1($time)
        $values.add_1($time)
        return $values
        return $null
    }
    [object] toHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2([DownloadItemData]::ID, $this.getId_0())
        $values.put_2([BasicItemData]::getInstance_0().ID, $this.basicItemId)
        $values.put_2([EntryData]::getInstance_0().ENABLE, $this.enabled)
        $values.put_2([DownloadItemData]::SYSTEM, $this.getSystem_0())
        $values.put_2([DownloadItemData]::PLATFORM, $this.getPlatform_0())
        $values.put_2([DownloadItemData]::SPECIAL_NAME, $this.getSpecialName_0())
        $values.put_2([DownloadItemData]::VERSION, $this.getVersion_0())
        $values.put_2([DownloadItemData]::CHANGES, $this.getChanges_0())
        $values.put_2([DownloadItemData]::LICENSE_FILE, $this.getLicenseFile_0())
        $values.put_2([DownloadItemData]::FILE, $this.getFile_0())
        $values.put_2([DownloadItemData]::SIZE, $this.getSize_0().toString_0())
        $values.put_2([DownloadItemData]::VALID_TIME, $this.getValidTime_0().toString_0())
        $values.put_2([DownloadItemData]::RETRIES, $this.getRetries_0())
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $values
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getSystem_0() {
        return $this.system
        return $null
    }
    [object] getPlatform_0() {
        return $this.platform
        return $null
    }
    [object] getSpecialName_0() {
        return $this.specialName
        return $null
    }
    [object] getVersion_0() {
        return $this.version
        return $null
    }
    [object] getChanges_0() {
        return $this.changes
        return $null
    }
    [object] getLicenseFile_0() {
        return $this.licenseFile
        return $null
    }
    [object] getFile_0() {
        return $this.file
        return $null
    }
    [object] getSize_0() {
        return $this.size
        return $null
    }
    [object] getValidTime_0() {
        return $this.validTime
        return $null
    }
    [object] getRetries_0() {
        return $this.retries
        return $null
    }
}


