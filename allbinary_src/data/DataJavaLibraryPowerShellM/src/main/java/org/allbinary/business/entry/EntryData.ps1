# Generated Code Do Not Modify
# package org.allbinary.business.entry

class EntryData : JObject {
    [object] $ID = $null
    [object] $ENCRYPTION = $null
    [object] $TIMECREATED = $null
    [object] $LASTMODIFIED = $null
    [object] $DEFAULT = $null
    [object] $SPECIAL = $null
    [object] $ENABLE = $null
    [object] $YES = $null
    [object] $NO = $null
    static [object] $instance = $null

    static EntryData() {
        [EntryData]::instance = [EntryData]::new().jinit_EntryData_0()
    }

    [void] initFields_EntryData() {
        $this.ID = 'ENTRY_ID'
        $this.ENCRYPTION = 'ENTRY_ENCRYPTION'
        $this.TIMECREATED = 'ENTRY_TIMECREATED'
        $this.LASTMODIFIED = 'ENTRY_LASTMODIFIED'
        $this.DEFAULT = 'ENTRY_DEFAULT'
        $this.SPECIAL = 'ENTRY_SPECIAL'
        $this.ENABLE = 'ENTRY_ENABLE'
        $this.YES = 'Yes'
        $this.NO = 'No'
    }
    static [object] getInstance_0() {
        return [EntryData]::instance
        return $null
    }
    [object] jinit_EntryData_0() {
        $this.jinit_JObject_0()
        $this.initFields_EntryData()
        return $this
    }
}


