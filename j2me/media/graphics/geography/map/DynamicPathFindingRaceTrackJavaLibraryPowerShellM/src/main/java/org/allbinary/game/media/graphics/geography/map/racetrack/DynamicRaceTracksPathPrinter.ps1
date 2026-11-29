# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class DynamicRaceTracksPathPrinter : RaceTracksPathPrinter {
    [object] $logUtil = $null

    [void] initFields_DynamicRaceTracksPathPrinter() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_DynamicRaceTracksPathPrinter_0() {
        $this.jinit_RaceTracksPathPrinter_0()
        $this.initFields_DynamicRaceTracksPathPrinter()
        return $this
    }
    [void] printAllPaths_3($raceTrackGeographicMapInterfaceFactoryInterface, $pathFindingInfo, $size) {
        try {
            $index = 0
            for (; ($index -lt $size); $index++) {
                $geographicMapInterface = $raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance_1([SmallIntegerSingletonFactory]::getInstance_0().getAt_1($index))
                $list = [PathGenerator]::getInstance_0().createList_4($geographicMapInterface, [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0(), $pathFindingInfo, 10)
                [JSystem]::out.println_1(('Track ' + [JR]::str($index)))
                $this.printPaths_1($list)
            }
        } catch {
            $jcaughtN70577 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70577, [Exception])) {
                $e = $jcaughtN70577
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN70577
            }
        }
    }
}


