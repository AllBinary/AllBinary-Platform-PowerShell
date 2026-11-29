# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageRotationUtil : JObject {
    [object] $imageSwtRotationUtil = $null
    [object] $features = $null
    static [object] $instance = $null

    static ImageRotationUtil() {
        [ImageRotationUtil]::instance = [ImageRotationUtil]::new().jinit_ImageRotationUtil_0()
    }

    [void] initFields_ImageRotationUtil() {
        $this.imageSwtRotationUtil = [ImageSwtRotationUtil]::getInstance_0()
        $this.features = [Features]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageRotationUtil]::instance
        return $null
    }
    [object] jinit_ImageRotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageRotationUtil()
        return $this
    }
    [void] rotateImage_3($originalImage, $image, $totalAngle) {
        $originalImage2 = $originalImage
        if ($this.features.isFeature_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            if (($image.getType_0() -ge [OpenGLESImage]::TYPE)) {
                $openGLESImage = [SwtOpenGLESImageBridge]::getOpenGLESImage_1($image)
                $openGLESImage.openGLESImageProperties.angle = $totalAngle
                return
            } else {
                [PreLogUtil]::put_3(((('OpenGL but image is: ' + [JR]::str($image)) + ' type: ') + [JR]::str($image.getType_0())), $this, 'rotateImage')
            }
        }
        $originalSwtImage = ($originalImage2.getImage_0())
        $gc = $null
        $copySwtImage = $null
        if ($image.isMutable_0()) {
            $swtImage = $image
            $copySwtImage = $swtImage.getImage_0()
            $gc = $swtImage.getGc_0()
            $this.imageSwtRotationUtil.rotateImage_4($originalSwtImage, $copySwtImage, $gc, $totalAngle)
        } else {
            [PreLogUtil]::put_3(('No rotation for: ' + $image.toString_0()), $this, 'rotateImage')
        }
    }
    [object] createRotatedImage_2($originalImage, $rotationInDegrees) {
        return $originalImage
        return $null
    }
}


