# Generated Code Do Not Modify
# package org.allbinary.data.generator

class OrderHistoryIdGenerator : UniqueIdGenerator {
    [object] $IDFILE = $null

    [void] initFields_OrderHistoryIdGenerator() {
        $this.IDFILE = 'orderhistoryId'
    }
    [object] jinit_OrderHistoryIdGenerator_0() {
        $this.jinit_UniqueIdGenerator_0()
        $this.initFields_OrderHistoryIdGenerator()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().INIT_PATH)
        $stringBuffer.append_1($this.IDFILE)
        $stringBuffer.append_1([UniqueIdGenerator]::EXT)
        ([UniqueIdGenerator]$this).setFile_2($stringBuffer.toString_0(), $this.IDFILE)
        return $this
    }
}


