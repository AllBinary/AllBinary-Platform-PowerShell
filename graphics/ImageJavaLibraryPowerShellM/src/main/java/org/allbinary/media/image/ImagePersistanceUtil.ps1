# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImagePersistanceUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static ImagePersistanceUtil() {
        [ImagePersistanceUtil]::instance = [ImagePersistanceUtil]::new().jinit_ImagePersistanceUtil_0()
    }

    [void] initFields_ImagePersistanceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_ImagePersistanceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImagePersistanceUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ImagePersistanceUtil]::instance
        return $null
    }
    [void] saveWithBatik_2($file, $bufferedImage) {
        $batikPNGImageWriter = [PNGImageWriter]::new().jinit_PNGImageWriter_0()
        $fileOutputStream = [AbFileOutputStream]::createFromAbFile_1($file)
        try {
            $batikPNGImageWriter.writeImage_2($bufferedImage, $fileOutputStream)
        } finally {
            $fileOutputStream.flush_0()
            [StreamUtil]::getInstance_0().close_1($fileOutputStream)
        }
        $this.logUtil.putF_3(('Wrote Image: ' + $file.getAbsolutePath_0()), $this, $this.commonStrings.SAVE)
    }
    [void] saveWithImageIO_2([string]$filePath, [object]$bufferedImage) {
        $this.saveWithImageIO_2([File]::new().jinit_File_1($filePath), $bufferedImage)
    }
    [void] saveWithImageIO_2([object]$file, [object]$bufferedImage) {
        $writer = $null
        $ios = $null
        try {
            $iter = [ImageIO]::getImageWritersByFormatName_1('jpeg')
            if ((-not $iter.hasNext_0())) {
                $this.logUtil.putF_3('Unable to save image to jpeg file type.', $this, $this.commonStrings.SAVE)
                return
            }
            $writer = $iter.next_0()
            $ios = [ImageIO]::createImageOutputStream_1($file)
            $writer.setOutput_1($ios)
            $iwp = $writer.getDefaultWriteParam_0()
            $iwp.setCompressionMode_1([ImageWriteParam]::MODE_EXPLICIT)
            $iwp.setCompressionQuality_1([JR]::f32(0.95))
            $writer.write_3($null, [IIOImage]::new().jinit_IIOImage_3($bufferedImage, $null, $null), $iwp)
            $this.logUtil.putF_3(('Wrote Image: ' + $file.getAbsolutePath_0()), $this, $this.commonStrings.SAVE)
        } catch {
            $jcaughtN69786 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69786, [Exception])) {
                $e = $jcaughtN69786
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.SAVE, $e)
            } else {
                throw $jcaughtN69786
            }
        } finally {
            try {
                if ((-not [JR]::isNull($ios))) {
                    $ios.flush_0()
                    try {
                        if ((-not [JR]::isNull($ios))) {
                            $this.logUtil.putF_3($ios.toString_0(), $ios, $this.commonStrings.CLOSE)
                            $ios.close_0()
                        }
                    } catch {
                        $jcaughtN69846 = [JR]::caught($_)
                        if ([JR]::instanceOf($jcaughtN69846, [Exception])) {
                            $e = $jcaughtN69846
                        $this.logUtil.put_4($this.commonStrings.EXCEPTION, $ios, $this.commonStrings.CLOSE, $e)
                        } else {
                            throw $jcaughtN69846
                        }
                    }
                }
                if ((-not [JR]::isNull($writer))) {
                    $writer.dispose_0()
                }
            } catch {
                $jcaughtN69794 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN69794, [IOException])) {
                    $e2 = $jcaughtN69794
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.SAVE, $e2)
                } else {
                    throw $jcaughtN69794
                }
            }
        }
    }
}


