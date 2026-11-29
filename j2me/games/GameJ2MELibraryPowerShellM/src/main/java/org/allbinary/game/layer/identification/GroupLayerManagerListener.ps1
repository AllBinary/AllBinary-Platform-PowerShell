# Generated Code Do Not Modify
# package org.allbinary.game.layer.identification

class GroupLayerManagerListener : LayerManagerEventListener {
    [object] $logUtil = $null
    [object] $list = $null
    static [object] $SINGLETON = $null

    static GroupLayerManagerListener() {
        [GroupLayerManagerListener]::SINGLETON = [GroupLayerManagerListener]::new().jinit_GroupLayerManagerListener_0()
    }

    [void] initFields_GroupLayerManagerListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [GroupLayerManagerListener]::SINGLETON
        return $null
    }
    [object] jinit_GroupLayerManagerListener_0() {
        $this.jinit_LayerManagerEventListener_0()
        $this.initFields_GroupLayerManagerListener()
        [LayerManagerEventHandler]::getInstance_0().addListener_1($this)
        return $this
    }
    [void] clear_0() {
        $groupList = $null
        $size = $this.list.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $groupList = $this.list.objectArray[$index]
            $groupList.clear_0()
        }
    }
    [object] getGroupSizeFromInterface_1($groupInterfaceCompositeInterface) {
        $groupInterfaceArray = $groupInterfaceCompositeInterface.getGroupInterface_0()
        return $this.getGroupSize_1($groupInterfaceArray[0])
        return $null
    }
    [object] getGroupSize_1($groupInterface) {
        $id = $groupInterface.getGroupId_0()
        return $this.getGroupSizeById_1($id)
        return $null
    }
    [object] getList_1($groupInterface) {
        $id = $groupInterface.getGroupId_0()
        return $this.getListById_1($id)
        return $null
    }
    [object] getListById_1($groupId) {
        $groupList = $this.list.objectArray[$groupId]
        return $groupList
        return $null
    }
    [object] getGroupSizeById_1($groupId) {
        $groupList = $this.list.objectArray[$groupId]
        $size = $groupList.size_0()
        return $size
        return $null
    }
    [object] areAllOtherGroupsEmpty_1($groupInterface) {
        $id = $groupInterface.getGroupId_0()
        $size = $this.list.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            if (($id -ne $index)) {
                $groupSize = $this.getGroupSizeById_1($index)
                if (($groupSize -ne 0)) {
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Group Size: ').appendint_1($groupSize).toString_0(), $this, 'areAllOtherGroupsEmpty')
                    return $false
                }
            }
        }
        return $true
        return $null
    }
    [object] isIdInList_2($id, $excludeGroupList) {
        $size = $excludeGroupList.size_0()
        $groupInterfaceArray = $null
        $groupInterface = $null
        $groupId = 0
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $groupInterfaceArray = $excludeGroupList.objectArray[$index]
            $size2 = $groupInterfaceArray.Length
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                $groupInterface = $groupInterfaceArray[$index2]
                $groupId = $groupInterface.getGroupId_0()
                if (($groupId -eq $id)) {
                    return $true
                }
            }
        }
        return $false
        return $null
    }
    [object] areAllOtherGroupsLessThan_2($excludeGroupList, $maxSize) {
        $size = $this.list.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            if ((-not $this.isIdInList_2($index, $excludeGroupList))) {
                $groupSize = $this.getGroupSizeById_1($index)
                if (($groupSize -ge $maxSize)) {
                    return $false
                }
            }
        }
        return $true
        return $null
    }
    [void] init_1($total) {
        while (($this.list.size_0() -le [JR]::i32($total + 1))) {
            $this.list.add_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        }
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onCreateLayerManagerEvent_1($layerManagerEvent) {
        $layerInterface = $layerManagerEvent.getLayerInterface_0()
        $groupInterfaceArray = $layerInterface.getGroupInterface_0()
        $size = $groupInterfaceArray.Length
        $id = 0
        $groupList = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $id = $groupInterfaceArray[$index].getGroupId_0()
            $groupList = $this.list.objectArray[$id]
            if (([JR]::isNull($groupList))) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('id: ').appendint_1($id).toString_0(), $this, 'onCreateLayerManagerEvent')
            }
            if ((-not $groupList.contains_1($layerInterface))) {
                $groupList.add_1($layerInterface)
            } else {
            }
        }
    }
    [void] onDeleteLayerManagerEvent_1($layerManagerEvent) {
        $layerInterface = $layerManagerEvent.getLayerInterface_0()
        $groupInterfaceArray = $layerInterface.getGroupInterface_0()
        $size = $groupInterfaceArray.Length
        $id = 0
        $groupList = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $id = $groupInterfaceArray[$index].getGroupId_0()
            $groupList = $this.list.objectArray[$id]
            $groupList.remove_1($layerInterface)
        }
    }
    [void] log_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $GROUP = 'Group: '
        $SPACE = [CommonSeps]::getInstance_0().SPACE
        $TOTAL_LABEL = [CommonLabels]::getInstance_0().TOTAL_LABEL
        $size = $this.list.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $groupList = $this.list.objectArray[$index]
            $stringBuffer.append_1($GROUP)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1($SPACE)
            $stringBuffer.append_1($TOTAL_LABEL)
            $stringBuffer.appendint_1($groupList.size_0())
            $stringBuffer.append_1($SPACE)
        }
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'log')
    }
}


