# Generated Code Do Not Modify
# package org.allbinary.canvas

class GameStatisticsFactory : BaseGameStatistics {
    static [object] $instance = $null

    static GameStatisticsFactory() {
        [GameStatisticsFactory]::instance = [GameStatisticsFactory]::new().jinit_GameStatisticsFactory_0()
    }

    [void] initFields_GameStatisticsFactory() {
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
    }
    [object] toString_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


