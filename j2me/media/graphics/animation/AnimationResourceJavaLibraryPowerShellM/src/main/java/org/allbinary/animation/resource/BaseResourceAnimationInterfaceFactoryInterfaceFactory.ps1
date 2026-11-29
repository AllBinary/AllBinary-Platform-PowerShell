# Generated Code Do Not Modify
# package org.allbinary.animation.resource

class BaseResourceAnimationInterfaceFactoryInterfaceFactory : JObject {
    static [string] $jinterfaces = ' FeatureResourceAnimationInterfaceFactoryInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $hashtable = $null
    [object] $rectangleHashtable = $null
    [object] $rectangleArrayOfArraysHashtable = $null
    [object] $name = $null
    [object] $initialized = $false

    [void] initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name_l, $hashtable_l, $rectangleHashtable_l, $rectangleArrayHashtable) {
        $this.jinit_JObject_0()
        $this.initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
        $this.hashtable = $hashtable_l
        $this.rectangleHashtable = $rectangleHashtable_l
        $this.rectangleArrayOfArraysHashtable = $rectangleArrayHashtable
        $this.name = $name_l
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] init_1($level) {
        $commonStrings_l = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Available List of Animations: ').append_1($this.hashtable.toString_0()).toString_0(), $this, $commonStrings_l.INIT)
        $this.setInitialized_1($true)
    }
    [void] initImageCache_2($imageCache, $level) {
    }
    [void] add_2($resource, $animationInterfaceFactoryInterface) {
        if ($this.hashtable.containsKey_1($resource)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Resource Already Created: ').append_1($resource).toString_0()))
        }
        $this.hashtable.put_2($resource, $animationInterfaceFactoryInterface)
    }
    [object] getBasicAnimationInterfaceFactoryInstance_1($resource) {
        $basicAnimationInterfaceFactoryInterfaceCanBeNull = $this.hashtable.get_1($resource)
        if (([JR]::isNull($basicAnimationInterfaceFactoryInterfaceCanBeNull))) {
            return [NullAnimationFactory]::NULL_NOT_FOR_USE_ANIMATION_FACTORY
        }
        return $basicAnimationInterfaceFactoryInterfaceCanBeNull
        return $null
    }
    [object] getRectangle_1($resource) {
        $rectangleCanBeNull = $this.rectangleHashtable.get_1($resource)
        if (([JR]::isNull($rectangleCanBeNull))) {
            return [RectangleFactory]::SINGLETON
        }
        return $rectangleCanBeNull
        return $null
    }
    [void] addRectangle_2($resource, $rectangle) {
        $this.rectangleHashtable.put_2($resource, $rectangle)
    }
    [object] getRectangleArrayOfArrays_1($resource) {
        $valueCanBeNull = $this.rectangleArrayOfArraysHashtable.get_1($resource)
        if ((-not [JR]::isNull($valueCanBeNull))) {
            $rectangleArrayOfArrays = $valueCanBeNull
            return $rectangleArrayOfArrays
        } else {
            return [RectangleFactory]::ARRAY_OF_ARRAYS
        }
        return $null
    }
    [void] addRectangleArrayOfArrays_2($resource, $rectangleArrayOfArrays) {
        $this.rectangleArrayOfArraysHashtable.put_2($resource, $rectangleArrayOfArrays)
    }
    [object] isFeature_0() {
        return $false
        return $null
    }
    [object] isLoadingLevel_1($level) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (($level -eq $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([JR]::getClass($this).getName_0()).append_1([CommonSeps]::getInstance_0().SEMICOLON).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.name).toString_0()
        return $null
    }
    [object] getHashtable_0() {
        return $this.hashtable
        return $null
    }
    [object] getRectangleHashtable_0() {
        return $this.rectangleHashtable
        return $null
    }
    [object] getRectangleArrayOfArraysHashtable_0() {
        return $this.rectangleArrayOfArraysHashtable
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


