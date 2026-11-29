# Generated Code Do Not Modify
# package org.allbinary.thread

class ConcurrentImageLoadingProcessor : BaseImageLoadingProcessor {
    [object] $logUtil = $null
    [object] $runnable = $null

    [void] initFields_ConcurrentImageLoadingProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ConcurrentImageLoadingProcessor_1($imageCache) {
        $this.jinit_BaseImageLoadingProcessor_0()
        $this.initFields_ConcurrentImageLoadingProcessor()
        $this.runnable = [ConcurrentImageLoadingProcessor_ImageCacheRunnable]::new().jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1($imageCache)
        return $this
    }
    [void] runTask_0() {
        if ((-not $this.runnable.isRunning_0())) {
            [ImageThreadPool]::getInstance_0().runTask_1($this.runnable)
        }
    }
}

class ConcurrentImageLoadingProcessor_ImageCacheRunnable : ABRunnable {
    [object] $imageCache = $null

    [void] initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable() {
    }
        [object] jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1($imageCache_l) {
            $this.jinit_ABRunnable_0()
            $this.initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable()
            $this.imageCache = $imageCache_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $this.setRunning_1($true)
                $this.imageCache.waitForLoadNow_0()
                $this.imageCache.loadImages_0()
                $this.imageCache.loadRemainingAnimations_0()
                $this.setRunning_1($false)
                $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
                if ((-not $progressCanvas.inProgress)) {
                    $progressCanvas.endFromInitialLazyLoadingComplete_0()
                }
            } catch {
                $jcaughtN81483 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN81483, [Exception])) {
                    $e = $jcaughtN81483
                $this.setRunning_1($false)
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN81483
                }
            }
        }
}


