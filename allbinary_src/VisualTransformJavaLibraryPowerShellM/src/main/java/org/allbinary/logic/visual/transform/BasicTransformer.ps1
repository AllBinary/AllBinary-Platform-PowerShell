# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class BasicTransformer : AbTransformer {
    [object] $logUtil = $null
    [object] $streamUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_BasicTransformer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.streamUtil = [StreamUtil]::getInstance_0()
    }
    [object] jinit_BasicTransformer_2($abeClientInformation_l, $transformInfoInterface_l) {
        $this.jinit_AbTransformer_1($transformInfoInterface_l)
        $this.initFields_BasicTransformer()
        $this.abeClientInformation = $abeClientInformation_l
        $this.setTemplateAsInputStream_0()
        return $this
    }
    [void] setEncryptedTemplateFileAsInputStream_1($file) {
        $outputStream = $null
        $inputStream_l = $null
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $inputStream_l = [AbFileInputStream]::createFromAbFile_1($file)
            $outputStream = $this.streamUtil.get_3($inputStream_l, $outputStream, [sbyte[]]::new(16384))
            $abCrypt = [AbCrypt]::new().jinit_AbCrypt_2([KeySpecFactory]::DESEDE, [AbKeys]::getInstance_0().getKey_2($this.abeClientInformation, $file.getAbsolutePath_0()))
            $decrypted = $abCrypt.decrypt_1($outputStream.toByteArray_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(("Decrypted Template: `n" + [JR]::str([JString]::newString_1($decrypted))), $this, 'setEncryptedTemplateFileAsInputStream(file)')
            }
            $this.setInputStream_1([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($decrypted))
            $this.setURIResolver_1([BasicUriResolver]::new().jinit_BasicUriResolver_1([TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION))
        } catch {
            $jcaughtN73428 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73428, [Exception])) {
                $e = $jcaughtN73428
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Failed to get Encrypted File: ')
                $stringBuffer.append_1($file.getPath_0())
                $stringBuffer.append_1(" `nName:")
                $stringBuffer.append_1($file.getName_0())
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, 'setEncryptedTemplateFileAsInputStream()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73428
            }
        } finally {
            $this.streamUtil.close_1($outputStream)
            $this.streamUtil.close_1($inputStream_l)
        }
    }
    [void] setEncryptedTemplateAsInputStream_0() {
        $outputStream = $null
        $inputStream_l = $null
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $inputStream_l = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($this.getTransformInfoInterface_0().getTemplate_0().getBytes_0())
            $outputStream = $this.streamUtil.get_3($inputStream_l, $outputStream, [sbyte[]]::new(16384))
            $abCrypt = [AbCrypt]::new().jinit_AbCrypt_2([KeySpecFactory]::DESEDE, [AbKeys]::getInstance_0().getKey_2($this.abeClientInformation, $this.getTransformInfoInterface_0().getName_0()))
            $decrypted = $abCrypt.decrypt_1($outputStream.toByteArray_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(("Decrypted Template: `n" + $decrypted.toString_0()), $this, 'setEncryptedTemplateAsInputStream()')
            }
            $this.setInputStream_1([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($decrypted))
            $this.setURIResolver_1([BasicUriResolver]::new().jinit_BasicUriResolver_1([TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION))
        } catch {
            $jcaughtN74571 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74571, [Exception])) {
                $e = $jcaughtN74571
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4(('Failed to set with template: ' + [JR]::str($this.getTransformInfoInterface_0().getTemplateFilePath_0())), $this, 'setEncryptedTemplateFileAsInputStream()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74571
            }
        } finally {
            $this.streamUtil.close_1($outputStream)
            $this.streamUtil.close_1($inputStream_l)
        }
    }
    [void] setTemplateAsInputStream_0() {
        $inputStream_l = $null
        $outputStream = $null
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3($this.getTransformInfoInterface_0().log_0(), $this, 'setTemplateAsInputStream()')
            }
            $transformInfoTemplateData = [TransformInfoTemplateData]::getInstance_0()
            $pathUtil = [PathUtil]::getInstance_0()
            if ((-not [JR]::isNull($this.getTransformInfoInterface_0().getTemplateFilePath_0()))) {
                $extension = $pathUtil.getExtensionWithAbPath_1($this.getTransformInfoInterface_0().getTemplateFilePath_0())
                $filePath = $pathUtil.getWithoutExtensionWithAbPath_1($this.getTransformInfoInterface_0().getTemplateFilePath_0())
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                    $this.logUtil.putF_3($this.getTransformInfoInterface_0().log_0(), $this, 'setTemplateAsInputStream()')
                }
                if (($extension.compareTo_1($transformInfoTemplateData.UNCRYPTED_EXTENSION) -eq 0)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($filePath)
                    $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
                    $stringBuffer.append_1($transformInfoTemplateData.ENCRYPTED_EXTENSION)
                    $encFile = [AbFile]::createAbFile_1($stringBuffer.toString_0())
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                        $this.logUtil.putF_3($this.getTransformInfoInterface_0().log_0(), $this, 'setTemplateAsInputStream()')
                    }
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Encrypted Template File isFile=')
                        $stringBuffer.appendboolean_1($encFile.isFile_0())
                        $stringBuffer.append_1("`nEncTemplateFilePath: ")
                        $stringBuffer.append_1($encFile.getPath_0())
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'setTemplateAsInputStream()')
                    }
                    if ($encFile.isFile_0()) {
                        $this.setEncryptedTemplateFileAsInputStream_1($encFile)
                        return
                    } else {
                        $file = [AbFile]::createAbFileFromAbPath_1($this.getTransformInfoInterface_0().getTemplateFilePath_0())
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                            $this.logUtil.putF_3($this.getTransformInfoInterface_0().log_0(), $this, 'setTemplateAsInputStream()')
                        }
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                            $this.logUtil.putF_3(('Template File isFile=' + [JR]::str($file.isFile_0())), $this, 'setTemplateAsInputStream()')
                        }
                        if ($file.isFile_0()) {
                            $inputStream_l = [AbFileInputStream]::createFromAbFile_1($file)
                            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
                            $outputStream = $this.streamUtil.get_3($inputStream_l, $outputStream, [sbyte[]]::new(16384))
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                                $this.logUtil.putF_3(('Template: ' + $outputStream.toString_0()), $this, 'getTemplateAsInputStream()')
                            }
                            $this.setInputStream_1([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($outputStream.toByteArray_0()))
                            $this.setURIResolver_1([BasicUriResolver]::new().jinit_BasicUriResolver_1($transformInfoTemplateData.UNCRYPTED_EXTENSION))
                            return
                        }
                    }
                } elseif (($extension.compareTo_1($transformInfoTemplateData.ENCRYPTED_EXTENSION) -eq 0)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($filePath)
                    $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
                    $stringBuffer.append_1($transformInfoTemplateData.ENCRYPTED_EXTENSION)
                    $file = [AbFile]::createAbFile_1($stringBuffer.toString_0())
                    if ($file.isFile_0()) {
                        $this.setEncryptedTemplateFileAsInputStream_1($file)
                    }
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('View Template File Type Is Not Recognized: ' + [JR]::str($this.getTransformInfoInterface_0().getTemplateFilePath_0()))))
                }
            } else {
                $this.setEncryptedTemplateAsInputStream_0()
            }
        } catch {
            $jcaughtN75535 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75535, [Exception])) {
                $e = $jcaughtN75535
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4('Failed to get Template Data', $this, 'setTemplateAsInputStream()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75535
            }
        } finally {
            $this.streamUtil.close_1($outputStream)
            $this.streamUtil.close_1($inputStream_l)
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Error setTemplateAsInputStream()'))
    }
}


