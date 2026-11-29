# Generated Code Do Not Modify
# package org.allbinary.globals

class PATH_GLOBALS : JObject {
    [object] $DATA_PATH = $null
    [object] $INIT_PATH = $null
    [object] $VIEWS_PATH = $null
    [object] $LOG_PATH = $null
    [object] $BACKUP_PATH = $null
    static [object] $instance = $null

    static PATH_GLOBALS() {
        [PATH_GLOBALS]::instance = [PATH_GLOBALS]::new().jinit_PATH_GLOBALS_0()
    }

    [void] initFields_PATH_GLOBALS() {
    }
    static [object] getInstance_0() {
        return [PATH_GLOBALS]::instance
        return $null
    }
    [object] jinit_PATH_GLOBALS_0() {
        $this.jinit_JObject_0()
        $this.initFields_PATH_GLOBALS()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $abPathData = [AbPathData]::getInstance_0()
        $stringBuffer.append_1('data')
        $stringBuffer.append_1($abPathData.SEPARATOR)
        $this.DATA_PATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.DATA_PATH)
        $stringBuffer.append_1([CommonStrings]::getInstance_0().INIT)
        $stringBuffer.append_1($abPathData.SEPARATOR)
        $this.INIT_PATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.DATA_PATH)
        $stringBuffer.append_1('log')
        $stringBuffer.append_1($abPathData.SEPARATOR)
        $this.LOG_PATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.DATA_PATH)
        $stringBuffer.append_1('backup')
        $stringBuffer.append_1($abPathData.SEPARATOR)
        $this.BACKUP_PATH = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($this.INIT_PATH)
        $stringBuffer.append_1('views')
        $stringBuffer.append_1($abPathData.SEPARATOR)
        $this.VIEWS_PATH = $stringBuffer.toString_0()
        return $this
    }
}


