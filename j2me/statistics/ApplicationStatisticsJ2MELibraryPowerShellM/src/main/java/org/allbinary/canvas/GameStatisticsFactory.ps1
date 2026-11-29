# Generated Code Do Not Modify
# package org.allbinary.canvas

class GameStatisticsFactory : BaseGameStatistics {
    [object] $stringBuffer = $null
    static [object] $instance = $null

    static GameStatisticsFactory() {
        [GameStatisticsFactory]::instance = [GameStatisticsFactory]::new().jinit_GameStatisticsFactory_0()
    }

    [void] initFields_GameStatisticsFactory() {
        $this.stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
    }

    [object] jinit_GameStatisticsFactory_0() {
        $this.jinit_BaseGameStatistics_0()
        $this.initFields_GameStatisticsFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameStatisticsFactory]::instance
        return $null
    }
    [void] add_1($string) {
        if (($this.stringBuffer.length_0() -gt 12000)) {
            $this.stringBuffer.delete_2(0, $this.stringBuffer.length_0())
            $this.stringBuffer.append_1('Old Stats Cleared')
        }
        $this.stringBuffer.append_1($string)
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([BaseGameStatistics]$this).toString_0()).append_1($this.stringBuffer.toString_0()).toString_0()
        return $null
    }
}


