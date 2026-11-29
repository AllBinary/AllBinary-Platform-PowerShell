# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GraphicsFeatureFactory : JObject {
    [object] $NONE = $null
    [object] $TRANSPARENT_IMAGE_CREATION = $null
    [object] $IMAGE_GRAPHICS = $null
    [object] $IMAGE_ROTATION_ON_THE_FLY = $null
    [object] $IMAGE_TO_ARRAY_GRAPHICS = $null
    [object] $SPRITE_QUARTER_ROTATION_GRAPHICS = $null
    [object] $SPRITE_FULL_GRAPHICS = $null
    [object] $VECTOR_GRAPHICS = $null
    [object] $VECTOR_TO_IMAGE_GRAPHICS = $null
    static [object] $instance = $null

    static GraphicsFeatureFactory() {
        [GraphicsFeatureFactory]::instance = [GraphicsFeatureFactory]::new().jinit_GraphicsFeatureFactory_0()
    }

    [void] initFields_GraphicsFeatureFactory() {
        $this.NONE = [GraphicsFeature]::new().jinit_GraphicsFeature_1([StringUtil]::getInstance_0().NULL_STRING)
        $this.TRANSPARENT_IMAGE_CREATION = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Transparent Image Creation')
        $this.IMAGE_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Image Graphics')
        $this.IMAGE_ROTATION_ON_THE_FLY = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Image Rotated On The Fly')
        $this.IMAGE_TO_ARRAY_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Image To Array Graphics')
        $this.SPRITE_QUARTER_ROTATION_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Sprite Quarter Rotation Graphics')
        $this.SPRITE_FULL_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('Sprite Full Rotation Graphics')
        $this.VECTOR_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('BasicArrayList Graphics')
        $this.VECTOR_TO_IMAGE_GRAPHICS = [GraphicsFeature]::new().jinit_GraphicsFeature_1('BasicArrayList To Image Graphics')
    }
    static [object] getInstance_0() {
        return [GraphicsFeatureFactory]::instance
        return $null
    }
    [object] jinit_GraphicsFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GraphicsFeatureFactory()
        return $this
    }
}


