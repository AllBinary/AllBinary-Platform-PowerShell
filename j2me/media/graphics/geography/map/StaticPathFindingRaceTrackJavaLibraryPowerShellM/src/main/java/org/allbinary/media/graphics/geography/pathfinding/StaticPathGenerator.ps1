# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class StaticPathGenerator : JObject {
    static [string] $jinterfaces = ' PathGeneratorInterface '
    [object] $logUtil = $null
    [object] $basicArrayListUtil = $null

    [void] initFields_StaticPathGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_StaticPathGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_StaticPathGenerator()
        [PreLogUtil]::put_3('Using Static Path Finding', $this, [CommonStrings]::getInstance_0().CONSTRUCTOR)
        return $this
    }
    [void] init_2($geographicMapInterface, $totalPaths) {
    }
    [object] getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2($geographicMapCellPositionFactory, $pathList) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $pathList.size_0()
        $basicGeographicMapCellPosition = $null
        $geographicMapCellPosition = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $basicGeographicMapCellPosition = $pathList.get_1($index)
            $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($basicGeographicMapCellPosition.getColumn_0(), $basicGeographicMapCellPosition.getRow_0())
            $list.add_1($geographicMapCellPosition)
        }
        return $list
        return $null
    }
    [object] createList_4($geographicMapInterface, $geographicMapCellHistory, $pathFindingInfo, $totalPaths) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $pathCacheFactory = [PathCacheFactory]::getInstance_0()
            $mapIdInteger = $geographicMapInterface.getAllBinaryTiledLayer_0().getDataId_0()
            $list = $pathCacheFactory.getOrCreate_1($mapIdInteger)
            if (([JR]::eq($list, $this.basicArrayListUtil.getImmutableInstance_0()))) {
                $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
                $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
                $id = [JR]::i32([PathData]::getInstance_0().OFFSET + $mapIdInteger.intValue_0())
                $basicList = $pathCacheFactory.getOrCreate_1($smallIntegerSingletonFactory.getAt_1($id))
                $size = $basicList.size_0()
                $pathList = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $pathList = $this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2($geographicMapCellPositionFactory, $basicList.get_1($index))
                    $list.add_1($pathList)
                }
                $pathCacheFactory.add_2($mapIdInteger, $list)
                $pathCacheFactory.remove_1($smallIntegerSingletonFactory.getAt_1($id))
            }
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Using Cached Path(s): ').append_1([StringUtil]::getInstance_0().toString_1($list)).toString_0(), $this, $commonStrings.GET_INSTANCE)
            return $list
        } catch {
            $jcaughtN71991 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71991, [Exception])) {
                $e = $jcaughtN71991
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            } else {
                throw $jcaughtN71991
            }
        }
        return $null
    }
}


