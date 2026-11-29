# Generated Code Do Not Modify
# package org.allbinary.game.resource

class FeaturedResourceRelativeRelationshipFactory : FeaturedResourceFactory {
    [object] $basicArrayListUtil = $null
    static [object] $INSTANCE = $null

    static FeaturedResourceRelativeRelationshipFactory() {
        [FeaturedResourceRelativeRelationshipFactory]::INSTANCE = [FeaturedResourceRelativeRelationshipFactory]::new().jinit_FeaturedResourceRelativeRelationshipFactory_0()
    }

    [void] initFields_FeaturedResourceRelativeRelationshipFactory() {
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_FeaturedResourceRelativeRelationshipFactory_0() {
        $this.jinit_FeaturedResourceFactory_0()
        $this.initFields_FeaturedResourceRelativeRelationshipFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FeaturedResourceRelativeRelationshipFactory]::INSTANCE
        return $null
    }
    [object] getRelativeRelationshipList_2($resource, $layer) {
        $featureReleaseList = $this.getList_0()
        $size = $this.getList_0().size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $featureInterface = $featureReleaseList.objectArray[$index]
            if ($featureInterface.isFeature_0()) {
                $list_l = $featureInterface.getResourceRelativeRelationshipList_1($resource)
                if ((-not [JR]::eq($list_l, $this.basicArrayListUtil.getImmutableInstance_0()))) {
                    return $this.duplicate_2($list_l, $layer)
                }
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Not available for current feature selection or Resource: ').append_1($resource).toString_0()))
        return $null
    }
    [object] duplicate_2($list_l, $layer) {
        $pointFactory = [PointFactory]::getInstance_0()
        $newList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $list_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $relativeRelationship = $list_l.objectArray[$index]
            $newList.add_1([RelativeLayerRelationship]::new().jinit_RelativeLayerRelationship_3($layer, $pointFactory.createXY_2($relativeRelationship.getX_0(), $relativeRelationship.getY_0()), [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()))
        }
        return $newList
        return $null
    }
}


