# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory : TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {

    [void] initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory() {
    }
    [object] jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0() {
        $this.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('OpenGL TouchButton Animations')
        $this.initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory()
        return $this
    }
    [void] init_1($level) {
        ([TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory]$this).initImageCache_2([OpenGLImageCacheFactory]::getInstance_0(), $level)
    }
    [object] isFeature_0() {
        if ([Features]::getInstance_0().isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


