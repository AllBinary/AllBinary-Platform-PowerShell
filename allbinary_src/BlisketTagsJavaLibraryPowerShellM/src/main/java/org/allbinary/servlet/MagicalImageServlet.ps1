# Generated Code Do Not Modify
# package org.allbinary.servlet

class MagicalImageServlet : HttpServlet {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_MagicalImageServlet() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_MagicalImageServlet_0() {
        $this.jinit_HttpServlet_0()
        $this.initFields_MagicalImageServlet()
        return $this
    }
    [void] processRequest_2($request, $response) {
        $inputStream = $null
        try {
            [BlisketServletUtil]::getInstance_0().init_1($request)
            $requestURI = $request.getRequestURI_0()
            $file = [AbFile]::createAbFile_1(([URLGLOBALS]::getWebappPath_0() + $requestURI))
            $inputStream = [CloudStreamUtil]::getInstance_0().getFileAnyWhere_1($file)
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_1(8000)
            $byteArray = [StreamUtil]::getInstance_0().getByteArray_3($inputStream, $outputStream, [sbyte[]]::new(16384))
            $response.setContentType_1('image/jpeg;charset=utf-8')
            $response.getOutputStream_0().write_1($byteArray)
        } catch {
            $jcaughtN71279 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71279, [Exception])) {
                $e = $jcaughtN71279
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processRequest()', $e)
            }
            } else {
                throw $jcaughtN71279
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($response.getOutputStream_0())
            if ((-not [StreamUtil]::getInstance_0().close_1($inputStream))) {
                $response.sendError_1([HttpServletResponse]::SC_NOT_FOUND)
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
        return 'Serves Up Image From Local or Cloud'
        return $null
    }
}


