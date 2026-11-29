# Generated Code Do Not Modify
# package org.allbinary.servlet.file

class UploadFileServlet : HttpServlet {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $requestHashMap = $null
    [object] $fileName = $null

    [void] initFields_UploadFileServlet() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_UploadFileServlet_0() {
        $this.jinit_HttpServlet_0()
        $this.initFields_UploadFileServlet()
        return $this
    }
    [void] processRequest_2($request, $response) {
        $isError = $false
        $inputStream = $null
        try {
            [BlisketServletUtil]::getInstance_0().init_1($request)
            $this.requestHashMap = [MultipartRequestParams]::new().jinit_MultipartRequestParams_1($request).toHashMap_0()
            $filePath = $this.requestHashMap.get_1([FileUploadData]::getInstance_0().UPLOAD_TO_FILE_PATH)
            if (([JR]::isNull($filePath))) {
                $isError = $true
                $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
                return
            }
            $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $authenticationHelper = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($hashMap, $request)
            if ($authenticationHelper.isAuthenticated_0()) {
                if ([AuthenticationHelperUtil]::getInstance_0().isAuthorized_2($authenticationHelper, $filePath)) {
                    $this.saveFile_1($filePath)
                    $response.setContentType_1('text/plain')
                    $response.getOutputStream_0().write_1('OK!'.getBytes_0())
                } else {
                    $isError = $true
                    $response.sendError_2([HttpServletResponse]::SC_UNAUTHORIZED, 'You are not Authorized')
                }
            } else {
                $isError = $true
                $response.sendError_2([HttpServletResponse]::SC_UNAUTHORIZED, 'Please Login')
            }
        } catch {
            $jcaughtN73397 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73397, [Exception])) {
                $e = $jcaughtN73397
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processRequest()', $e)
            }
            $isError = $true
            $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
            } else {
                throw $jcaughtN73397
            }
        } finally {
            if ((-not $isError)) {
                [StreamUtil]::getInstance_0().close_1($response.getOutputStream_0())
            }
            if ((-not [StreamUtil]::getInstance_0().close_1($inputStream))) {
            }
        }
    }
    [void] saveFile_1($filePath) {
        $fileOutputStream = $null
        try {
            $fileItem = $this.requestHashMap.get_1([FileUploadData]::getInstance_0().FILE_DATA)
            if (((-not [JR]::isNull($fileItem)) -and ($fileItem.getSize_0() -gt 1))) {
                $this.fileName = [HttpRequestUtil]::getInstance_0().generateFileName_1($fileItem.getName_0())
                if (($filePath.endsWith_1('/') -or $filePath.endsWith_1("\"))) {
                    $filePath = ($filePath + $this.fileName)
                }
                $file = [AbFile]::createAbFile_1(([URLGLOBALS]::getWebappPath_0() + $filePath))
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Uploaded File: ')
                    $stringBuffer.append_1($this.fileName)
                    $stringBuffer.append_1(' New File: ')
                    $stringBuffer.append_1($file.getPath_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'saveFile()')
                }
                [HttpFileUploadUtil]::log_1($fileItem)
                $byteArray = $fileItem.get_0()
                if ($file.isFile_0()) {
                    $file.delete_0()
                    $file.createNewFile_0()
                }
                $fileOutputStream = [AbFileOutputStream]::createFromAbFile_1($file)
                $fileOutputStream.write_1($byteArray)
            }
        } finally {
            if ((-not [JR]::isNull($fileOutputStream))) {
                $fileOutputStream.close_0()
            }
        }
    }
    [void] doGet_2($request, $response) {
        $this.processRequest_2($request, $response)
    }
    [void] doPost_2($request, $response) {
        $this.processRequest_2($request, $response)
    }
    [object] getServletInfo_0() {
        return 'Upload Cloud Files'
        return $null
    }
}


