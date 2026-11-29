# Generated Code Do Not Modify
# package admin.taghelpers

class BasicTable : JObject {
    static [string] $jinterfaces = ' BasicTableInterface '
    [object] $commonStrings = $null

    [void] initFields_BasicTable() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_BasicTable_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicTable()
        return $this
    }
    [object] drop_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] create_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] restore_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] backup_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


