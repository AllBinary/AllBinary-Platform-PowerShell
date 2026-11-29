# Generated Code Do Not Modify
# package org.allbinary.game.resource

class ResourceRelativeRelationshipFactory : JObject {
    static [string] $jinterfaces = ' ResourceRelativeRelationshipFactoryInterface '
    [object] $basicArrayListUtil = $null
    [object] $hashtable = $null
    [object] $initialized = $false

    [void] initFields_ResourceRelativeRelationshipFactory() {
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [object] jinit_ResourceRelativeRelationshipFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ResourceRelativeRelationshipFactory()
        return $this
    }
    [void] init_1($level) {
        $this.setInitialized_1($true)
    }
    [object] getResourceRelativeRelationshipList_1($resource) {
        $listCanBeNull = $this.hashtable.get_1($resource)
        if (([JR]::isNull($listCanBeNull))) {
            return $this.basicArrayListUtil.getImmutableInstance_0()
        }
        return $listCanBeNull
        return $null
    }
    [void] addResourceRelativeRelationship_2($resource, $hardPoint) {
        $list = $this.getResourceRelativeRelationshipList_1($resource)
        if (([JR]::eq($list, $this.basicArrayListUtil.getImmutableInstance_0()))) {
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        }
        $list.add_1($hardPoint)
        $this.hashtable.put_2($resource, $list)
    }
    [object] isLoadingLevel_1($level) {
        return $false
        return $null
    }
    [object] isFeature_0() {
        return $false
        return $null
    }
    [void] setInitialized_1($initialized_l) {
        $this.initialized = $initialized_l
    }
    [object] isInitialized_0() {
        return $this.initialized
        return $null
    }
}


