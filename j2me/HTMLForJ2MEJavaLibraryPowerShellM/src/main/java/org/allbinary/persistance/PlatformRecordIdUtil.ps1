# Generated Code Do Not Modify
# package org.allbinary.persistance

class PlatformRecordIdUtil : JObject {
    [object] $PLATFORM_SHORT_NAME = $null
    static [object] $instance = $null

    static PlatformRecordIdUtil() {
        [PlatformRecordIdUtil]::instance = [PlatformRecordIdUtil]::new().jinit_PlatformRecordIdUtil_0()
    }

    [void] initFields_PlatformRecordIdUtil() {
        $this.PLATFORM_SHORT_NAME = 'HTML'
    }

    [object] jinit_PlatformRecordIdUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformRecordIdUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PlatformRecordIdUtil]::instance
        return $null
    }
    [object] getRecordId_2($abeClientInformation, $baseRecordId) {
        return [StringMaker]::new().jinit_StringMaker_0().append_1($abeClientInformation.toShortString_0()).append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1($this.PLATFORM_SHORT_NAME).append_1($baseRecordId).toString_0()
        return $null
    }
}


