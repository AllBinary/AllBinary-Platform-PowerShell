# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickupBehavior : JObject {
    static [string] $jinterfaces = ' PickupBehaviorInterface '
    [object] $logUtil = $null
    [object] $countedIndex = 0
    [object] $ownerLayerInterface = $null
    static [object] $NULL_PICKUP_BEHAVIOR = $null

    static PickupBehavior() {
        [PickupBehavior]::NULL_PICKUP_BEHAVIOR = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_PickupBehavior() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([PickupBehavior]::NULL_PICKUP_BEHAVIOR, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [PickupBehavior]::NULL_PICKUP_BEHAVIOR = [PickupBehavior]::new().jinit_PickupBehavior_2([CollidableCompositeLayer]::getNullInstance_0(), 0)
        }
        return [PickupBehavior]::NULL_PICKUP_BEHAVIOR
        return $null
    }
    [object] jinit_PickupBehavior_2($ownerLayerInterface_l, $countedIndex_l) {
        $this.jinit_JObject_0()
        $this.initFields_PickupBehavior()
        $this.ownerLayerInterface = $ownerLayerInterface_l
        $this.countedIndex = $countedIndex_l
        return $this
    }
    [void] doPickup_1($pickupProcessorInterface) {
        try {
            $healthInterfaceCompositeInterface = $this.ownerLayerInterface
            if ($healthInterfaceCompositeInterface.getHealthInterface_0().isAlive_0()) {
                $pickupProcessorInterface.process_1($this.ownerLayerInterface)
            }
        } catch {
            $jcaughtN70405 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70405, [Exception])) {
                $e = $jcaughtN70405
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'doPickup', $e)
            } else {
                throw $jcaughtN70405
            }
        }
    }
    [void] doPickupLayer_1($pickupLayerInterface) {
        try {
            $pickedUpLayerInterfaceFactoryInterface = $pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface_0()
            $pickedUpLayerType = $pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0()
            $pickedUpLayerTypeFactory = [PickedUpLayerTypeFactory]::getInstance_0()
            if ((((([JR]::eq($pickedUpLayerType, $pickedUpLayerTypeFactory.BEAM)) -or ([JR]::eq($pickedUpLayerType, $pickedUpLayerTypeFactory.MINE))) -or ([JR]::eq($pickedUpLayerType, $pickedUpLayerTypeFactory.PROJECTILE))) -or ([JR]::eq($pickedUpLayerType, $pickedUpLayerTypeFactory.ENHANCEMENT)))) {
                $this.add_1($pickedUpLayerInterfaceFactoryInterface)
            } elseif (([JR]::eq($pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType_0(), $pickedUpLayerTypeFactory.PART))) {
                $collidableDestroyableDamageableLayer = $this.ownerLayerInterface
                $collidableDestroyableDamageableLayer.addPart_1($pickedUpLayerInterfaceFactoryInterface)
            } elseif (([JR]::eq($pickedUpLayerType, $pickedUpLayerTypeFactory.NONE))) {
            } else {
                $pickupProcessorInterface = $pickedUpLayerInterfaceFactoryInterface
                $this.doPickup_1($pickupProcessorInterface)
            }
            $pickupLayerInterface.setPickedUp_0()
        } catch {
            $jcaughtN70755 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70755, [Exception])) {
                $e = $jcaughtN70755
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'doPickup', $e)
            } else {
                throw $jcaughtN70755
            }
        }
    }
    [void] add_1($countedPickedUpLayerInterfaceFactoryInterface) {
        $partIndex = [JR]::i32($countedPickedUpLayerInterfaceFactoryInterface.getId_0() + $this.countedIndex)
        $this.addAt_2($countedPickedUpLayerInterfaceFactoryInterface, $partIndex)
    }
    [void] addAt_2($countedPickedUpLayerInterfaceFactoryInterface, $partIndex) {
        $collidableDestroyableDamageableLayer = $this.ownerLayerInterface
        $countedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$partIndex]
        $countedLayerInterfaceFactory.setTotal_1([JR]::i32($countedLayerInterfaceFactory.getTotal_0() + $countedPickedUpLayerInterfaceFactoryInterface.getTotal_0()))
    }
    [object] getFirstAvailableCountedLayerInterfaceFactory_1($pickedUpLayerTypeArray) {
        $collidableDestroyableDamageableLayer = $this.ownerLayerInterface
        $partInterfaceArray = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $nextCountedLayerInterfaceFactory = $null
        $countedPickedUpLayerInterfaceFactory = $null
        $index = $this.countedIndex
        for (; ($index -lt $size); $index++) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$index]
            $countedPickedUpLayerInterfaceFactory = $nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0()
            $index2 = $pickedUpLayerTypeArray.Length
            for (; ((--$index2) -ge 0); ) {
                if (([JR]::eq($countedPickedUpLayerInterfaceFactory.getPickedUpLayerType_0(), $pickedUpLayerTypeArray[$index2]))) {
                    if (($nextCountedLayerInterfaceFactory.getTotal_0() -gt 0)) {
                        return $nextCountedLayerInterfaceFactory
                    }
                }
            }
        }
        return [CountedLayerInterfaceFactoryPart]::NULL_COUNTED_LAYER_INTERFACE_FACTORY
        return $null
    }
    [object] getCountedLayerInterfaceFactoryForSlot_1($slotIndex) {
        $currentSlot = 0
        $collidableDestroyableDamageableLayer = $this.ownerLayerInterface
        $partInterfaceArray = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $nextCountedLayerInterfaceFactory = $null
        $index = $this.countedIndex
        for (; ($index -lt $size); $index++) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer.getPartInterfaceArray_0()[$index]
            if (($nextCountedLayerInterfaceFactory.getTotal_0() -gt 0)) {
                if (($currentSlot -eq $slotIndex)) {
                    return $nextCountedLayerInterfaceFactory
                } else {
                    $currentSlot++
                }
            }
        }
        return [CountedLayerInterfaceFactoryPart]::NULL_COUNTED_LAYER_INTERFACE_FACTORY
        return $null
    }
    [object] getCountedIndex_0() {
        return $this.countedIndex
        return $null
    }
}


