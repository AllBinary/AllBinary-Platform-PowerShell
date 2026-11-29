# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class TerrainPatrolAI : PacePatrolAI {
    [object] $terrainEventListener = $null
    [object] $DOWN = $null
    [object] $CLIFF = $null

    [void] initFields_TerrainPatrolAI() {
        $this.terrainEventListener = [TerrainEventListener]::new().jinit_TerrainEventListener_0()
        $this.DOWN = [AngleFactory]::getInstance_0().DOWN
        $this.CLIFF = [BasicTerrainInfo]::new().jinit_BasicTerrainInfo_1($this.DOWN)
    }
    [object] jinit_TerrainPatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_PacePatrolAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l)
        $this.initFields_TerrainPatrolAI()
        [TerrainEventHandler]::getInstance_1($ownerLayerInterface_l).addListener_1($this.terrainEventListener)
        $this.terrainEventListener.onTerrainEvent_1([TerrainEventCircularStaticPool]::getInstance_0().getNext_1($this.CLIFF))
        return $this
    }
    [void] update_0() {
        ([PacePatrolAI]$this).update_0()
        $this.changeDirectionIfCliffReached_0()
    }
    [void] changeDirectionIfCliffReached_0() {
        $list = $this.terrainEventListener.getList_0()
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $terrainEvent = $list.removeAt_1($index)
            $basicTerrainInfo = $terrainEvent.getBasicTerrainInfo_0()
            $angle = $basicTerrainInfo.getAngle_0()
            if (([JR]::eq($angle, $this.DOWN))) {
                $this.nextDirection_0()
                if ((-not $this.isFollowLimitedByTerrain)) {
                    $this.logUtil.putF_3('Following Limited', $this, 'onTerrainEvent')
                    $this.isFollowLimitedByTerrain = $true
                }
            }
        }
    }
}


