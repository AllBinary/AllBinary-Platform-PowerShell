# Generated Code Do Not Modify
# package org.allbinary.configuration

class ApplicationConfiguration : JObject {
    [object] $logUtil = $null
    [object] $fullscreen = $false
    [object] $showTitleBar = $false
    [object] $progressBarView = $false
    [object] $FILE = $null
    static [object] $instance = $null

    static ApplicationConfiguration() {
        [ApplicationConfiguration]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ApplicationConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.fullscreen = $true
        $this.showTitleBar = $false
        $this.progressBarView = $false
        $this.FILE = 'ReloadConfiguration.dat'
    }
    static [object] getInstance_0() {
        if (([JR]::eq([ApplicationConfiguration]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ApplicationConfiguration]::instance = [ApplicationConfiguration]::new().jinit_ApplicationConfiguration_0()
        }
        return [ApplicationConfiguration]::instance
        return $null
    }
    [object] jinit_ApplicationConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_ApplicationConfiguration()
        try {
            if ([FileFactory]::getInstance_0().isFile_1($this.FILE)) {
                $this.read_0()
            } else {
                $this.write_0()
            }
        } catch {
            $jcaughtN71955 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71955, [Exception])) {
                $e = $jcaughtN71955
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN71955
            }
        }
        return $this
    }
    [void] read_0() {
        $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
        $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
        $dataInputStream = [AbDataInputStream]::new().jinit_AbDataInputStream_1($fileInputStream)
        $fullScreen_l = $dataInputStream.readInt_0()
        if (($fullScreen_l -eq 0)) {
            $this.setFullscreen_1($false)
        } elseif (($fullScreen_l -eq 1)) {
            $this.setFullscreen_1($true)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Invalid FullScreen ActivityConfiguration'))
        }
        $progressBarView_l = $dataInputStream.readInt_0()
        if (($progressBarView_l -eq 0)) {
            $this.setProgressBarView_1($false)
        } elseif (($progressBarView_l -eq 1)) {
            $this.setProgressBarView_1($true)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Invalid ProgressBarView ActivityConfiguration'))
        }
        $showTitleBar_l = $dataInputStream.readInt_0()
        if (($showTitleBar_l -eq 0)) {
            $this.setShowTitleBar_1($false)
        } elseif (($showTitleBar_l -eq 1)) {
            $this.setShowTitleBar_1($true)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Invalid ShowTitleBar ActivityConfiguration'))
        }
        $this.logUtil.putF_3(('Read Configuration: ' + $this.toString_0()), $this, 'read')
    }
    [void] write_0() {
        $closeable = [NullCloseable]::NULL_CLOSEABLE
        try {
            $this.logUtil.putF_3(('Write Configuration: ' + $this.toString_0()), $this, 'write')
            $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
            $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
            $dataOutputStream = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($fileOutputStream)
            $closeable = $dataOutputStream
            if ($this.isFullscreen_0()) {
                $dataOutputStream.writeInt_1(1)
            } else {
                $dataOutputStream.writeInt_1(0)
            }
            if ($this.isProgressBarView_0()) {
                $dataOutputStream.writeInt_1(1)
            } else {
                $dataOutputStream.writeInt_1(0)
            }
            if ($this.isShowTitleBar_0()) {
                $dataOutputStream.writeInt_1(1)
            } else {
                $dataOutputStream.writeInt_1(0)
            }
            $dataOutputStream.flush_0()
        } catch {
            $jcaughtN73076 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73076, [Exception])) {
                $e = $jcaughtN73076
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73076
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($closeable)
        }
    }
    [void] update_1($gameFeature) {
        if (([JR]::eq($gameFeature, [MainFeatureFactory]::getInstance_0().FULL_SCREEN))) {
            $features = [Features]::getInstance_0()
            if ($features.isFeature_1($gameFeature)) {
                if ((-not $this.isFullscreen_0())) {
                    $this.setFullscreen_1($true)
                    $this.write_0()
                }
            } else {
                if ($this.isFullscreen_0()) {
                    $this.setFullscreen_1($false)
                    $this.write_0()
                }
            }
        }
    }
    [void] setFullscreen_1($fullscreen_l) {
        $this.fullscreen = $fullscreen_l
    }
    [object] isFullscreen_0() {
        return $this.fullscreen
        return $null
    }
    [void] setShowTitleBar_1($showTitleBar_l) {
        $this.showTitleBar = $showTitleBar_l
    }
    [object] isShowTitleBar_0() {
        return $this.showTitleBar
        return $null
    }
    [void] setProgressBarView_1($progressBarView_l) {
        $this.progressBarView = $progressBarView_l
    }
    [object] isProgressBarView_0() {
        return $this.progressBarView
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('isFullscreen: ')
        $stringBuffer.appendboolean_1($this.isFullscreen_0())
        $stringBuffer.append_1(' isProgressBarView: ')
        $stringBuffer.appendboolean_1($this.isProgressBarView_0())
        $stringBuffer.append_1(' isShowTitleBar: ')
        $stringBuffer.appendboolean_1($this.isShowTitleBar_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


