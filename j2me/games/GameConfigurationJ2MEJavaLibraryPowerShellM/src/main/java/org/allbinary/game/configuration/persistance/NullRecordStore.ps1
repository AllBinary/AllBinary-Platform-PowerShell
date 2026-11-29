# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class NullRecordStore : RecordStore {
    static [object] $NULL_RECORD_STORE = $null

    static NullRecordStore() {
        [NullRecordStore]::NULL_RECORD_STORE = [NullRecordStore]::new().jinit_NullRecordStore_0()
    }

    [void] initFields_NullRecordStore() {
    }

    [object] jinit_NullRecordStore_0() {
        $this.jinit_RecordStore_0()
        $this.initFields_NullRecordStore()
        return $this
    }
}


