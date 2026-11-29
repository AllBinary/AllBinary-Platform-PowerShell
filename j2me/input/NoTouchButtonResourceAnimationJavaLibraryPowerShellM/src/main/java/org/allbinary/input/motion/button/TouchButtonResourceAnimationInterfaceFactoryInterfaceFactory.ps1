# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    [void] initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory() {
    }
    static [object] createFactory_0() {
        return [TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory]::new().jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('TouchButton Animations')
        return $null
    }
    [object] jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1($name_l) {
        $this.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name_l, [StdUtil]::getInstance_0().createHashtable_0(), [StdUtil]::getInstance_0().createHashtable_0(), [StdUtil]::getInstance_0().createHashtable_0())
        $this.initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory()
        return $this
    }
    [void] init_1($level) {
        $this.initImageCache_2([ImageCacheFactory]::getInstance_0(), $level)
    }
    [void] initImageCache_2($imageCache, $level) {
        if ($this.isInitialized_0()) {
            return
        }
        ([BaseResourceAnimationInterfaceFactoryInterfaceFactory]$this).init_1($level)
    }
    [object] isLoadingLevel_1($level) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (($level -eq $resourceLoadingLevelFactory.LOAD_TOUCH.getLevel_0())) {
            return $true
        } else {
            return ([BaseResourceAnimationInterfaceFactoryInterfaceFactory]$this).isLoadingLevel_1($level)
        }
        return $null
    }
    [object] isFeature_0() {
        if ((-not [Features]::getInstance_0().isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


