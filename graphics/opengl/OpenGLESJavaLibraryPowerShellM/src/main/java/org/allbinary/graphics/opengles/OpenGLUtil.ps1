# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $renderStrings = $null
    [object] $canvasStrings = $null
    [object] $displayInfoSingleton = $null
    [object] $preResourceImageUtil = $null
    [object] $lockObject = $null
    [object] $anyType = $null
    [object] $list = $null
    [object] $runnableList = $null
    [object] $created = $false
    [object] $surfaceCreatedAndInitialized = $false
    static [object] $instance = $null

    static OpenGLUtil() {
        [OpenGLUtil]::instance = [OpenGLUtil]::new().jinit_OpenGLUtil_0()
    }

    [void] initFields_OpenGLUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.renderStrings = [RendererStrings]::getInstance_0()
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $this.lockObject = [SynchObject]::new().jinit_SynchObject_0()
        $this.anyType = [SynchObject]::new().jinit_SynchObject_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.runnableList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.created = $false
        $this.surfaceCreatedAndInitialized = $false
    }

    [object] jinit_OpenGLUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLUtil]::instance
        return $null
    }
    [void] onSurfaceCreated_1($gl) {
        try {
            if ((-not $this.created)) {
                $this.created = $true
                [PreLogUtil]::put_3(([CommonLabels]::getInstance_0().START_LABEL + [OpenGLCapabilities]::getInstance_0().toString_0()), $this, $this.renderStrings.ON_SURFACE_CREATED)
            }
        } catch {
            $jcaughtN87234 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87234, [Exception])) {
                $e = $jcaughtN87234
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.renderStrings.ON_SURFACE_CREATED, $e)
            } else {
                throw $jcaughtN87234
            }
        }
    }
    [void] onSurfaceCreated_2($gl, $loadTextures) {
        try {
            $loadTextures.load_1($gl)
            [OpenGLLogUtil]::getInstance_0().logError_1($gl)
        } catch {
            $jcaughtN87552 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87552, [Exception])) {
                $e = $jcaughtN87552
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.renderStrings.ON_SURFACE_CREATED, $e)
            } else {
                throw $jcaughtN87552
            }
        }
    }
    [void] onSurfaceChanged_2($gl, $graphics) {
        if ((-not $this.surfaceCreatedAndInitialized)) {
            $graphics.init_0()
            $this.surfaceCreatedAndInitialized = $true
        }
        $graphics.update_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.update_1($graphics)
        ([OpenGLImageCacheFactory]::getInstance_0()).update_1($gl)
        $this.processRunnables_0()
        $this.set_1($gl)
    }
    [object] addImage_1($image) {
        $encapsulateImage = $this.preResourceImageUtil.encapsulate_1($image)
        if ((-not [JR]::eq($encapsulateImage, $image))) {
            if ($true) {
                $this.list.add_1($encapsulateImage)
            }
            return $encapsulateImage
        }
        return $image
        return $null
    }
    [void] clear_0() {
        if ($true) {
            $this.list.clear_0()
        }
    }
    [void] addRunnable_1($runnable) {
        if ($true) {
            if ((-not $this.runnableList.contains_1($runnable))) {
                $this.runnableList.add_1($runnable)
                $this.displayInfoSingleton.add_1($this.canvasStrings.SCALED_IMAGES)
            }
        }
    }
    [void] processRunnables_0() {
        if ($true) {
            $runnable = $null
            $size = $this.runnableList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $runnable = $this.runnableList.get_1($index)
                $runnable.run_0()
            }
            $this.runnableList.clear_0()
        }
    }
    [void] set_1($gl) {
        $size = $this.list.size_0()
        $image = $null
        $index2 = 0
        for (; ($index2 -lt $size); $index2++) {
            $image = $this.list.get_1($index2)
            $image.set_1($gl)
        }
    }
}


