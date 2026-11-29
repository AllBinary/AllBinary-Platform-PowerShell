# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLConfiguration : JObject {
    [object] $logUtil = $null
    [object] $FILE = $null
    [object] $commonStrings = $null
    [object] $tsUtil = $null
    [object] $opengl = $false
    [object] $type = $null
    [object] $imageColor = $null
    [object] $color = $null
    [object] $versionSelector = $null
    static [object] $instance = $null

    static OpenGLConfiguration() {
        [OpenGLConfiguration]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_OpenGLConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.FILE = 'OpenGLConfiguration.dat'
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.opengl = $false
        $this.type = [OpenGLFeatureFactory]::getInstance_0().OPENGL_AS_GAME_THREAD
        $this.imageColor = [OpenGLFeatureFactory]::getInstance_0().IMAGE_COLOR_DEPTH_4444
        $this.color = [OpenGLFeatureFactory]::getInstance_0().IMAGE_COLOR_DEPTH_4444
        $this.versionSelector = [OpenGLFeatureFactory]::getInstance_0().OPENGL_AUTO_SELECT
    }
    static [object] getInstance_0() {
        if (([JR]::eq([OpenGLConfiguration]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [OpenGLConfiguration]::instance = [OpenGLConfiguration]::new().jinit_OpenGLConfiguration_0()
        }
        return [OpenGLConfiguration]::instance
        return $null
    }
    [object] jinit_OpenGLConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLConfiguration()
        try {
            if ([FileFactory]::getInstance_0().isFile_1($this.FILE)) {
                $this.read_0()
            } else {
                $this.write_0()
            }
        } catch {
            $jcaughtN72859 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72859, [Exception])) {
                $e = $jcaughtN72859
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN72859
            }
        }
        return $this
    }
    [void] read_0() {
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
        $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
        $dataInputStream = [DataInputStream]::new().jinit_DataInputStream_1($fileInputStream)
        $openGLValue = $dataInputStream.readInt_0()
        if (($openGLValue -eq 0)) {
            $this.setOpenGL_1($false)
        } elseif (($openGLValue -eq 1)) {
            $this.setOpenGL_1($true)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Invalid OpenGL Setting'))
        }
        $version = $dataInputStream.readUTF_0()
        if (($this.tsUtil.compareTo_2($version, $openGLFeatureFactory.OPENGL_AUTO_SELECT.getName_0()) -eq 0)) {
            $this.setVersionSelector_1($openGLFeatureFactory.OPENGL_AUTO_SELECT)
        } elseif (($this.tsUtil.compareTo_2($version, $openGLFeatureFactory.OPENGL_MINIMUM.getName_0()) -eq 0)) {
            $this.setVersionSelector_1($openGLFeatureFactory.OPENGL_MINIMUM)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('OpenGLConfiguration: Error reading version selector: ' + $version)))
        }
        $type_l = $dataInputStream.readUTF_0()
        if (($this.tsUtil.compareTo_2($type_l, $openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName_0()) -eq 0)) {
            $this.setType_1($openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        } elseif (($this.tsUtil.compareTo_2($type_l, $openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0()) -eq 0)) {
            $this.setType_1($openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('OpenGLConfiguration: Error reading image color'))
        }
        $imageColor_l = $dataInputStream.readUTF_0()
        if (($this.tsUtil.compareTo_2($imageColor_l, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) -eq 0)) {
            $this.setImageColor_1($openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } elseif (($this.tsUtil.compareTo_2($imageColor_l, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) -eq 0)) {
            $this.setImageColor_1($openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } elseif (($this.tsUtil.compareTo_2($imageColor_l, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) -eq 0)) {
            $this.setImageColor_1($openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('OpenGLConfiguration: Error reading image color: ' + $imageColor_l)))
        }
        $color_l = $dataInputStream.readUTF_0()
        if (($this.tsUtil.compareTo_2($color_l, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName_0()) -eq 0)) {
            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
        } elseif (($this.tsUtil.compareTo_2($color_l, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName_0()) -eq 0)) {
            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
        } elseif (($this.tsUtil.compareTo_2($color_l, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName_0()) -eq 0)) {
            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('OpenGLConfiguration: Error reading color: ' + $color_l)))
        }
        [PreLogUtil]::put_3(('Read Configuration: ' + $this.toString_0()), $this, 'read')
    }
    [void] write_0() {
        $closeable = [NullCloseable]::NULL_CLOSEABLE
        try {
            [PreLogUtil]::put_3(('Write Configuration: ' + $this.toString_0()), $this, 'write')
            $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
            $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
            $dataOutputStream = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($fileOutputStream)
            $closeable = $dataOutputStream
            if ($this.isOpenGL_0()) {
                $dataOutputStream.writeInt_1(1)
            } else {
                $dataOutputStream.writeInt_1(0)
            }
            $dataOutputStream.writeUTF_1($this.getVersionSelector_0().getName_0())
            $dataOutputStream.writeUTF_1($this.getType_0().getName_0())
            $dataOutputStream.writeUTF_1($this.getImageColor_0().getName_0())
            $dataOutputStream.writeUTF_1($this.getColor_0().getName_0())
            $dataOutputStream.flush_0()
        } catch {
            $jcaughtN75077 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75077, [Exception])) {
                $e = $jcaughtN75077
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75077
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($closeable)
        }
    }
    [void] init_0() {
        $features = [Features]::getInstance_0()
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1([MainFeatureFactory]::getInstance_0().STATIC)) {
            $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
            if ($this.isOpenGL_0()) {
                if ((($features.isFeature_1($openGLFeatureFactory.OPENGL_2D) -or $features.isFeature_1($openGLFeatureFactory.OPENGL_3D)) -or $features.isFeature_1($openGLFeatureFactory.OPENGL_2D_AND_3D))) {
                    if ((-not $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL))) {
                        $this.logUtil.putF_3('Turning on OpenGL as Default', $this, $this.commonStrings.INIT)
                        $features.addDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)
                        $this.logUtil.putF_3(('Using OpenGL Type Feature: ' + [JR]::str($this.getType_0())), $this, $this.commonStrings.INIT)
                        $features.addDefault_1($this.getType_0())
                        $this.logUtil.putF_3(('Using OpenGL ImageColor Feature: ' + [JR]::str($this.getImageColor_0())), $this, $this.commonStrings.INIT)
                        $features.addDefault_1($this.getImageColor_0())
                        $this.logUtil.putF_3(('Using OpenGL Color Feature: ' + [JR]::str($this.getColor_0())), $this, $this.commonStrings.INIT)
                        $features.addDefault_1($this.getColor_0())
                        $this.logUtil.putF_3(('Using OpenGL Version Selector Feature: ' + [JR]::str($this.getVersionSelector_0())), $this, $this.commonStrings.INIT)
                        $features.addDefault_1($this.getVersionSelector_0())
                    }
                } else {
                    $this.logUtil.putF_3('OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)', $this, $this.commonStrings.INIT)
                }
            } else {
                $this.logUtil.putF_3('OpenGL is Off', $this, $this.commonStrings.INIT)
            }
        } else {
            if (($this.isOpenGL_0() -and (-not $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)))) {
                [PreLogUtil]::put_3('OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)', $this, $this.commonStrings.INIT)
            }
        }
        [PreLogUtil]::put_3($this.toString_0(), $this, $this.commonStrings.INIT)
    }
    [void] update_2($gameFeature, $colorLocked) {
        $features = [Features]::getInstance_0()
        $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
        $modified = $false
        if (([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((-not $this.isOpenGL_0())) {
                    $this.setOpenGL_1($true)
                    $modified = $true
                }
            } else {
                if ($this.isOpenGL_0()) {
                    $this.setOpenGL_1($false)
                    $modified = $true
                }
            }
        }
        if ((([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_AS_GAME_THREAD)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((-not [JR]::eq($gameFeature, $this.getType_0()))) {
                    $this.setType_1($gameFeature)
                    $modified = $true
                }
            }
        }
        if (((([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_565))) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((-not [JR]::eq($this.getImageColor_0(), $gameFeature))) {
                    $this.setImageColor_1($gameFeature)
                    if ($colorLocked) {
                        if (([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444))) {
                            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                        } elseif (([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_565))) {
                            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                        } elseif (([JR]::eq($gameFeature, $openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))) {
                            $this.setColor_1($openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                        }
                    }
                    $modified = $true
                }
            }
        }
        if (((([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_565))) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)))) {
            if ($features.isFeature_1($gameFeature)) {
                if ((-not [JR]::eq($this.getColor_0(), $gameFeature))) {
                    $this.setColor_1($gameFeature)
                    $modified = $true
                }
            }
        }
        if ((([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_AUTO_SELECT)) -or ([JR]::eq($gameFeature, $openGLFeatureFactory.OPENGL_MINIMUM)))) {
            if ($features.isFeature_1($gameFeature)) {
                $this.setVersionSelector_1($gameFeature)
            }
            $modified = $true
        }
        if ($modified) {
            $this.write_0()
        }
    }
    [void] setOpenGL_1($opengl_l) {
        $this.opengl = $opengl_l
    }
    [object] isOpenGL_0() {
        return $this.opengl
        return $null
    }
    [void] setImageColor_1($imageColor_l) {
        $this.imageColor = $imageColor_l
    }
    [object] getImageColor_0() {
        return $this.imageColor
        return $null
    }
    [void] setColor_1($color_l) {
        $this.color = $color_l
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [void] setVersionSelector_1($versionSelector_l) {
        $this.versionSelector = $versionSelector_l
    }
    [object] getVersionSelector_0() {
        return $this.versionSelector
        return $null
    }
    [void] setType_1($type_l) {
        $this.type = $type_l
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $stringBuffer.append_1(' isOpenGL: ')
        $stringBuffer.appendboolean_1($this.isOpenGL_0())
        $stringBuffer.append_1(' VersionSelector: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.getVersionSelector_0()))
        $stringBuffer.append_1(' Type: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.getType_0()))
        $stringBuffer.append_1(' Image Color: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.getImageColor_0()))
        $stringBuffer.append_1(' Color: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.getColor_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


