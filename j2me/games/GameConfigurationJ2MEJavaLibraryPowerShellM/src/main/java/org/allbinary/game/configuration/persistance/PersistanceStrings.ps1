# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class PersistanceStrings : JObject {
    [object] $SAVING = $null
    [object] $NUMBER_OF_RECORDS = $null
    [object] $LOADING_ID = $null
    [object] $LOAD_ALL = $null
    [object] $DELETING_WITH_ID = $null
    [object] $CLOSING_RECORDSTORE = $null
    [object] $NOT_SAVING = $null
    [object] $ERROR_LOADING = $null
    [object] $ERROR_LOADING_ID = $null
    [object] $ID = $null
    [object] $GAME_ACTION_INPUT = $null
    static [object] $instance = $null

    static PersistanceStrings() {
        [PersistanceStrings]::instance = [PersistanceStrings]::new().jinit_PersistanceStrings_0()
    }

    [void] initFields_PersistanceStrings() {
        $this.SAVING = 'Saving: '
        $this.NUMBER_OF_RECORDS = 'Number of records: '
        $this.LOADING_ID = 'Loading data with id: '
        $this.LOAD_ALL = 'loadAll'
        $this.DELETING_WITH_ID = 'Deleting data with id: '
        $this.CLOSING_RECORDSTORE = 'Closing RecordStore'
        $this.NOT_SAVING = 'Not Saving: '
        $this.ERROR_LOADING = 'Error Loading gameActionInput: '
        $this.ERROR_LOADING_ID = 'Error Loading id: '
        $this.ID = ' id: '
        $this.GAME_ACTION_INPUT = ' GameActionInput: '
    }

    [object] jinit_PersistanceStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_PersistanceStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [PersistanceStrings]::instance
        return $null
    }
}


