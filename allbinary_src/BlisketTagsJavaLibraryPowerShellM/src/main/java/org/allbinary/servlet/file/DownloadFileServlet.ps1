# Generated Code Do Not Modify
# package org.allbinary.servlet.file

class DownloadFileServlet : HttpServlet {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $DOWNLOAD = $null
    [object] $DEFAULT_BUFFER_SIZE = 0

    [void] initFields_DownloadFileServlet() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.DOWNLOAD = 'download'
        $this.DEFAULT_BUFFER_SIZE = 16384
    }

    [object] jinit_DownloadFileServlet_0() {
        $this.jinit_HttpServlet_0()
        $this.initFields_DownloadFileServlet()
        return $this
    }
    [void] processRequest_2($request, $response) {
        $inputStream = $null
        try {
            [BlisketServletUtil]::getInstance_0().init_1($request)
            $requestPath = $request.getRequestURI_0()
            if (([JR]::isNull($requestPath))) {
                $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
                return
            }
            $beginIndex = $requestPath.indexOf_1($this.DOWNLOAD)
            $filePath = [StringUtil]::getInstance_0().EMPTY_STRING
            if (($beginIndex -ge 0)) {
                $filePath = $requestPath.substring_1([JR]::i32($beginIndex + $this.DOWNLOAD.length_0()))
            } else {
                $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
            }
            $file = [AbFile]::createAbFile_1(([URLGLOBALS]::getWebappPath_0() + $filePath))
            if ((-not $file.exists_0())) {
                $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
                return
            }
            $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $authenticationHelper = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($hashMap, $request)
            if ($authenticationHelper.isAuthenticated_0()) {
                if ([AuthenticationHelperUtil]::getInstance_0().isAuthorized_2($authenticationHelper, $filePath)) {
                    $inputStream = [CloudStreamUtil]::getInstance_0().getFile_1($file)
                    $contentType = $this.getServletContext_0().getMimeType_1($file.getName_0())
                    if (([JR]::isNull($contentType))) {
                        $contentType = 'application/octet-stream'
                    }
                    $response.reset_0()
                    $response.setBufferSize_1($this.DEFAULT_BUFFER_SIZE)
                    $response.setContentType_1($contentType)
                    $response.setHeader_2('Content-Length', [JString]::valueOf_1($file.length_0()))
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1("attachment; filename=`"")
                    $stringBuffer.append_1($file.getName_0())
                    $stringBuffer.append_1([CommonSeps]::getInstance_0().QUOTE)
                    $response.setHeader_2('Content-Disposition', $stringBuffer.toString_0())
                    [StreamUtil]::getInstance_0().get_3($inputStream, $response.getOutputStream_0(), [sbyte[]]::new(16348))
                } else {
                    $response.sendError_2([HttpServletResponse]::SC_UNAUTHORIZED, 'You are not Authorized')
                }
            } else {
                $response.sendError_2([HttpServletResponse]::SC_UNAUTHORIZED, 'Please Login')
            }
        } catch {
            $jcaughtN72801 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72801, [Exception])) {
                $e = $jcaughtN72801
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processRequest()', $e)
            }
            $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
            } else {
                throw $jcaughtN72801
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($response.getOutputStream_0())
            if ((-not [StreamUtil]::getInstance_0().close_1($inputStream))) {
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
        return 'Serves Up Cloud Files'
        return $null
    }
}


