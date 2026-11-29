# Generated Code Do Not Modify
# package org.allbinary.image

class ImageCache : ImageCacheBase {
    [object] $tsUtil = $null
    [object] $concurrentImageLoadingProcessor = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $resourceUtil = $null
    [object] $gameGlobalsFactory = $null
    [object] $gdResources = $null
    [object] $loadNowList = $null
    [object] $loadSoonList = $null
    [object] $loadList = $null
    [object] $loadAfterList = $null
    [object] $lock = $null
    [object] $firstTime = $false
    [object] $totalLoaded = 0
    [object] $progressEnded = $false
    [object] $hasAnyLazyAnimationFactories = $false
    [object] $processor = $null
    [object] $endProcessor = $null
    [object] $LOAD_IMAGE_FOR_ANIMATION = $null
    static [object] $NULL_IMAGE_CACHE = $null

    static ImageCache() {
        [ImageCache]::NULL_IMAGE_CACHE = [ImageCache]::new().jinit_ImageCache_0()
    }

    [void] initFields_ImageCache() {
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.concurrentImageLoadingProcessor = [ConcurrentImageLoadingProcessor]::new().jinit_ConcurrentImageLoadingProcessor_1($this)
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.resourceUtil = [ResourceUtil]::getInstance_0()
        $this.gameGlobalsFactory = [GameGlobalsFactory]::getInstance_0()
        $this.gdResources = [GDResources]::getInstance_0()
        $this.loadNowList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.loadSoonList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.loadList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.loadAfterList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.lock = [SynchObject]::new().jinit_SynchObject_0()
        $this.firstTime = $true
        $this.totalLoaded = 0
        $this.progressEnded = $false
        $this.hasAnyLazyAnimationFactories = $false
        $this.processor = [ImageCache_FirstProcessor]::new().jinit_ImageCache_FirstProcessor_0()
        $this.endProcessor = [Processor]::getInstance_0()
        $this.LOAD_IMAGE_FOR_ANIMATION = 'Load Image Animation'
    }
    [object] jinit_ImageCache_0() {
        $this.jinit_ImageCacheBase_0()
        $this.initFields_ImageCache()
        return $this
    }
    [void] firstProcess_0() {
        $logUtil_l = [LogUtil]::getInstance_0()
        $isHTML = [J2MEUtil]::isHTML_0()
        if ($isHTML) {
            $this.processor = [Processor]::getInstance_0()
            $this.endProcessor = [ImageCache_HTMLEndProcessor]::new().jinit_ImageCache_HTMLEndProcessor_0()
        } else {
            $this.processor = [ImageCache_NotHTMLProcessor]::new().jinit_ImageCache_NotHTMLProcessor_0()
            $this.endProcessor = [ImageCache_NotHTMLEndProcessor]::new().jinit_ImageCache_NotHTMLEndProcessor_0()
            try {
                $this.runTask_0()
            } catch {
                $jcaughtN93983 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN93983, [Exception])) {
                    $e = $jcaughtN93983
                $logUtil_l.putF_3($this.commonStrings.EXCEPTION, $this, $this.commonStrings.END_METHOD_NAME)
                } else {
                    throw $jcaughtN93983
                }
            }
        }
    }
    [void] addListener_1($renderer) {
    }
    [void] waitForLoadNow_0() {
        if ($this.firstTime) {
            $abToGBUtil = [ABToGBUtil]::getInstance_0()
            $abCanvas = $abToGBUtil.abCanvas
            while ((($this.loadNowList.isEmpty_0() -and (((-not $abCanvas.isInitialized_0()) -or (($abCanvas.isInitialized_0() -and $this.hasAnyLazyAnimationFactories))))) -and (-not $this.progressEnded))) {
                [Thread]::sleep_1(120)
            }
            $this.firstTime = $false
        }
    }
    [void] loadImageForAnimation_0() {
        $lazyImageRotationAnimation = $null
        if ($true) {
            if ($this.loadNowList.isEmpty_0()) {
                $this.endProcessor.process_0()
                if ($this.loadSoonList.isEmpty_0()) {
                    if ($this.loadAfterList.isEmpty_0()) {
                        if ($this.firstTime) {
                        } elseif ($this.gameGlobalsFactory.newCanvas) {
                        } else {
                            $this.loadNextImage_0()
                        }
                        return
                    } else {
                        $lazyImageRotationAnimation = $this.loadAfterList.get_1(0)
                        if ($this.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
                            $this.loadAfterList.remove_1($lazyImageRotationAnimation)
                        }
                    }
                } else {
                    $lazyImageRotationAnimation = $this.loadSoonList.get_1(0)
                    if ($this.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
                        $this.loadSoonList.remove_1($lazyImageRotationAnimation)
                    }
                }
                return
            }
            $lazyImageRotationAnimation = $this.loadNowList.get_1(0)
        }
        if ($this.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
            if ($true) {
                $this.loadNowList.remove_1($lazyImageRotationAnimation)
            }
            if (($lazyImageRotationAnimation.layoutIndex -ne 0)) {
                $list = $this.getAssociated_1($lazyImageRotationAnimation)
                if ($true) {
                    $size_l = $list.size_0()
                    if (($size_l -gt 0)) {
                        $this.loadSoonList.addAllList_1($list)
                    }
                }
            }
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $isHTML = [J2MEUtil]::isHTML_0()
            if (($this.loadNowList.isEmpty_0() -and (((-not $isHTML) -or $this.firstTime)))) {
                $progressCanvas.endFromInitialLazyLoadingComplete_0()
            } else {
                if ((($this.totalLoaded % 10) -eq 0)) {
                    $progressCanvas.addNormalPortion_2(1, $this.LOAD_IMAGE_FOR_ANIMATION)
                }
            }
        }
    }
    [void] loadImages_0() {
        while (((-not $this.loadList.isEmpty_0()) -or (-not $this.loadNowList.isEmpty_0()))) {
            $this.loadImageForAnimations_0()
            $this.loadNextImage_0()
        }
    }
    [void] loadImageForAnimations_0() {
        while ((-not $this.loadNowList.isEmpty_0())) {
            $this.loadImageForAnimation_0()
        }
    }
    [void] loadRemainingAnimations_0() {
        while (((-not $this.loadAfterList.isEmpty_0()) -or (-not $this.loadNowList.isEmpty_0()))) {
            while ((-not $this.loadNowList.isEmpty_0())) {
                $this.loadImageForAnimation_0()
            }
            $lazyImageRotationAnimation = $null
            if ($true) {
                if ((-not $this.loadAfterList.isEmpty_0())) {
                    $lazyImageRotationAnimation = $this.loadAfterList.removeAt_1(0)
                }
            }
            if ((-not [JR]::isNull($lazyImageRotationAnimation))) {
                $this.loadImageForLazyAnimation_1($lazyImageRotationAnimation)
            }
        }
    }
    [object] loadImageForLazyAnimation_1($lazyImageRotationAnimation) {
        $image = $lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage_0()
        if ($this.loadImage_1($image)) {
            $lazyImageRotationAnimation.setRealAnimation_0()
            return $true
        }
        return $false
        return $null
    }
    [void] loadNextImage_0() {
        $image = $null
        if ($true) {
            if (($this.loadList.size_0() -eq 0)) {
                return
            }
            $image = $this.loadList.removeAt_1(0)
        }
        $this.loadImage_1($image)
    }
    [object] loadImage_1($image) {
        if ($image.isReady_0()) {
            return $true
        } else {
            if ((-not [JR]::isNull($image.getImage_0()))) {
                if ($image.setReady_0()) {
                    if ($image.isReady_0()) {
                        $this.totalLoaded++
                        return $true
                    }
                }
            } else {
                $key = $image.getName_0()
                $image2 = $this.creatImage_1($key)
                if ($image2.isReady_0()) {
                    $this.init_2($image, $image2)
                    return $true
                } else {
                    $image.setImage_1($image2.getImage_0())
                }
            }
        }
        return $false
        return $null
    }
    [void] init_2($image, $image2) {
        $image.init_1($image2.getImage_0())
    }
    [object] creatImage_1($key) {
        $inputStream = $this.resourceUtil.getResourceAsStream_1($key)
        $image = [ImageFactory]::getInstance_0().createImageFromInputStream_1($inputStream)
        $image.setName_1($key)
        return $image
        return $null
    }
    [object] get_3($caller, $width, $height) {
        $foundIndex = $this.getIndexWH_2($width, $height)
        $image = $this.getFromAvailable_3($foundIndex, $width, $height)
        if (([JR]::eq($image, [NullImage]::NULL_IMAGE))) {
            $this.volume = ($this.volume + [JR]::imul($width, $height))
            if (($this.volume -gt 32000)) {
                $this.tsUtil.gc_0()
                $this.volume = 0
            }
            $image = $this.createImage_3($caller, $width, $height)
            if (($this.nextIndex -gt [JR]::i32($this.widths.Length - 1))) {
                if (($foundIndex -eq [JR]::i32(-1))) {
                    $foundIndex = $this.nextIndex
                    $this.widths[$this.nextIndex] = $width
                    $this.heights[$this.nextIndex] = $height
                    $this.nextIndex++
                }
                $this.listOfList[$foundIndex].add_1($image)
            }
        }
        return $image
        return $null
    }
    [object] getWithKey_1($key) {
        $image = $this.getImage_1($key)
        if (([JR]::eq($image, [NullImage]::NULL_IMAGE))) {
            $inputStream = $null
            try {
                $image = $this.createImageFromInputStream_2($key, $inputStream)
            } catch {
                $jcaughtN98566 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN98566, [Exception])) {
                    $e = $jcaughtN98566
                $this.logUtil.put_4('Exception: Trying Again After GC', $this, $this.commonStrings.GET, $e)
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('InputStream: ').append_1([StringUtil]::getInstance_0().toString_1($inputStream)).toString_0(), $this, $this.commonStrings.GET)
                $this.tsUtil.gc_0()
                $this.tsUtil.gc_0()
                $this.logUtil.putF_3([Memory]::getInfo_0(), $this, $this.commonStrings.GET)
                [Thread]::sleep_1(100)
                $image = $this.createImageFromInputStream_2($key, $inputStream)
                } else {
                    throw $jcaughtN98566
                }
            }
            $this.hashtable.put_2($key, $image)
        }
        return $image
        return $null
    }
    [object] getIndex_1($key) {
        $gdResources_l = [GDResources]::getInstance_0()
        $resourceStringArray = $gdResources_l.resourceStringArray
        $size_l = $resourceStringArray.Length
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            if (([JR]::eq($resourceStringArray[$index], $key))) {
                return $index
            }
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('unable to find key: ').append_1([StringUtil]::getInstance_0().toString_1($key)).toString_0(), $this, $this.commonStrings.RUN)
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] createImageFromInputStream_2($key, $inputStream) {
        $gdLazyResources = [GDLazyResources]::getInstance_0()
        $resourceStringArray = $gdLazyResources.requiredResourcesBeforeLoadingArray
        $size_l = $resourceStringArray.Length
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            if (([JR]::eq($key, $resourceStringArray[$index]))) {
                return $this.creatImage_1($key)
            }
        }
        $this.runTask_0()
        $index = $this.getIndex_1($key)
        $width = $gdLazyResources.imageResourceWidthArray[$index]
        $height = $gdLazyResources.imageResourceHeightArray[$index]
        $image = $this.createImageLater_3($key, $width, $height)
        if ($true) {
            $this.loadList.add_1($image)
        }
        return $image
        return $null
    }
    [object] createImageLater_3($key, $width, $height) {
        return [Image]::createImageLater_3($key, $width, $height)
        return $null
    }
    [object] getAssociated_1($lazyImageRotationAnimation) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if ($true) {
            $lazyImageRotationAnimation2 = $null
            $size_l = $this.loadAfterList.size_0()
            $index = 0
            for (; ($index -lt $size_l); $index++) {
                $lazyImageRotationAnimation2 = $this.loadAfterList.get_1($index)
                if (($lazyImageRotationAnimation2.instanceId -eq $lazyImageRotationAnimation.instanceId)) {
                    $list.add_1($lazyImageRotationAnimation2)
                }
            }
            $size2 = $list.size_0()
            $index = 0
            for (; ($index -lt $size2); $index++) {
                $this.loadAfterList.remove_1($list.get_1($index))
            }
        }
        return $list
        return $null
    }
    [void] add_1($lazyImageRotationAnimation) {
        if ($true) {
            $this.loadAfterList.add_1($lazyImageRotationAnimation)
        }
    }
    [void] insertFirst_1($lazyImageRotationAnimation) {
        if ($this.loadNowList.contains_1($lazyImageRotationAnimation)) {
        } else {
            if ($true) {
                $this.loadNowList.add_1($lazyImageRotationAnimation)
                $this.loadAfterList.remove_1($lazyImageRotationAnimation)
            }
        }
        $this.runTask_0()
    }
    [void] progressEnded_0() {
        $this.progressEnded = $true
    }
    [void] runTask_0() {
        $this.processor.process_0()
    }
    [void] initProgress_0() {
        if ($this.firstTime) {
            $this.firstTime = $false
        }
    }
    [object] isLazy_0() {
        return $true
        return $null
    }
}

class ImageCache_NotHTMLProcessor : Processor {

    [void] initFields_ImageCache_NotHTMLProcessor() {
    }

    [object] jinit_ImageCache_NotHTMLProcessor_0() {
        $this.jinit_Processor_0()
        $this.initFields_ImageCache_NotHTMLProcessor()
        return $this
    }
        [void] process_0() {
            $this.concurrentImageLoadingProcessor.runTask_0()
        }
}

class ImageCache_NotHTMLEndProcessor : Processor {

    [void] initFields_ImageCache_NotHTMLEndProcessor() {
    }

    [object] jinit_ImageCache_NotHTMLEndProcessor_0() {
        $this.jinit_Processor_0()
        $this.initFields_ImageCache_NotHTMLEndProcessor()
        return $this
    }
        [void] process_0() {
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $progressCanvas.endIfPaintedSinceStart_0()
        }
}

class ImageCache_HTMLEndProcessor : Processor {

    [void] initFields_ImageCache_HTMLEndProcessor() {
    }

    [object] jinit_ImageCache_HTMLEndProcessor_0() {
        $this.jinit_Processor_0()
        $this.initFields_ImageCache_HTMLEndProcessor()
        return $this
    }
        [void] process_0() {
            $size = $this.gdResources.currentLayoutRequiredTotal
            if (($size -eq 0)) {
                $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
                $progressCanvas.endIfPaintedSinceStart_0()
            } elseif (($this.totalLoaded -gt [JR]::idiv($size, 12))) {
                $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
                $progressCanvas.endIfPaintedSinceStart_0()
                $this.endProcessor = [ImageCache_NotHTMLEndProcessor]::new().jinit_ImageCache_NotHTMLEndProcessor_0()
            }
        }
}

class ImageCache_FirstProcessor : Processor {

    [void] initFields_ImageCache_FirstProcessor() {
    }

    [object] jinit_ImageCache_FirstProcessor_0() {
        $this.jinit_Processor_0()
        $this.initFields_ImageCache_FirstProcessor()
        return $this
    }
        [void] process_0() {
            $this.firstProcess_0()
        }
}


