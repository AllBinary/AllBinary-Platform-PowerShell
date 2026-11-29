# Generated Code Do Not Modify
# package admin.taghelpers

class ModifyTable : JObject {
    static [string] $jinterfaces = ' ModifyTableInterface '
    [object] $commonStrings = $null
    [object] $tagStrings = $null

    [void] initFields_ModifyTable() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.tagStrings = [TagStrings]::getInstance_0()
    }

    [object] jinit_ModifyTable_0() {
        $this.jinit_JObject_0()
        $this.initFields_ModifyTable()
        return $this
    }
    [object] insert_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] delete_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] update_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


