# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class TopUBoundBounceAIFactory : JObject {
    static [string] $jinterfaces = ' ArtificialIntelligenceInterfaceFactoryInterface '

    [void] initFields_TopUBoundBounceAIFactory() {
    }

    [object] jinit_TopUBoundBounceAIFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TopUBoundBounceAIFactory()
        return $this
    }
    [object] getInstance_3($hashtable, $ownerLayerInterface, $gameInput) {
        $velocityInterfaceCompositeInterface = $ownerLayerInterface
        $velocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0()
        $maxDistancePerTick = (([int]$velocityInterface.getMaxForwardVelocity_0() -shr $velocityInterface.getVelocityXBasicDecimalP_0().getScaledFactor_0()))
        $halfWidth = [JR]::i32([JR]::i32([JR]::imul($ownerLayerInterface.getWidth_0(), 2) + $maxDistancePerTick) + 1)
        $halfHeight = [JR]::i32([JR]::i32([JR]::imul($ownerLayerInterface.getHeight_0(), 2) + $maxDistancePerTick) + 1)
        $point = [PointFactory]::getInstance_0().createXY_2($halfWidth, [JR]::i32($halfHeight + 60))
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $rectangle = [Rectangle]::new().jinit_Rectangle_3($point, ([JR]::i32([JR]::i32($displayInfo.getLastWidth_0() - $halfWidth) - $point.getX_0())), ([JR]::i32([JR]::i32($displayInfo.getLastHeight_0() - $halfHeight) - $point.getY_0())))
        return [BoundBounceAI]::new().jinit_BoundBounceAI_4($ownerLayerInterface, $gameInput, [TopULayerBounds]::new().jinit_TopULayerBounds_1($rectangle), [ReverseVelocityBoundsVisitor]::new().jinit_ReverseVelocityBoundsVisitor_1($ownerLayerInterface))
        return $null
    }
}


