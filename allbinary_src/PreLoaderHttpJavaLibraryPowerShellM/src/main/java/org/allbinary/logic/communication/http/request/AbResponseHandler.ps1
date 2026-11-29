# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class AbResponseHandler : JObject {
    [object] $logUtil = $null

    [void] initFields_AbResponseHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AbResponseHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbResponseHandler()
        return $this
    }
    static [void] sendJspTagRedirect_2($pageContext, $e) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $logUtil_l.put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e)
            }
            [AbResponseHandler]::sendRedirect_2($pageContext, [FREEBLISKET_PATH_GLOBALS]::getInstance_0().ERRORPAGE)
        } catch {
            $jcaughtN68171 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68171, [Exception])) {
                $e2 = $jcaughtN68171
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                $logUtil_l.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e)
            }
            throw [JR]::throwable([JspTagException]::new().jinit_JspTagException_0())
            } else {
                throw $jcaughtN68171
            }
        }
    }
    static [void] sendServletRedirect_2($pageContext, $e) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $logUtil_l.put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e)
            }
            [AbResponseHandler]::sendRedirect_2($pageContext, [FREEBLISKET_PATH_GLOBALS]::getInstance_0().ERRORPAGE)
        } catch {
            $jcaughtN68635 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68635, [Exception])) {
                $e2 = $jcaughtN68635
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                $logUtil_l.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e)
            }
            throw [JR]::throwable([ServletException]::new().jinit_ServletException_0())
            } else {
                throw $jcaughtN68635
            }
        }
    }
    static [void] sendJspTagLicensingRedirect_2($pageContext, $e) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $logUtil_l.put_4('Licensing Exception', 'AbResponseHandler', 'sendJspTagLicensingRedirect()', $e)
            }
            [AbResponseHandler]::sendRedirect_2($pageContext, [FREEBLISKET_PATH_GLOBALS]::getInstance_0().LICENSEERRORPAGE)
        } catch {
            $jcaughtN69099 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69099, [Exception])) {
                $e2 = $jcaughtN69099
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                $logUtil_l.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspTagLicensingRedirect', $e)
            }
            throw [JR]::throwable([JspTagException]::new().jinit_JspTagException_0())
            } else {
                throw $jcaughtN69099
            }
        }
    }
    static [void] sendServletLicensingRedirect_2($pageContext, $e) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $logUtil_l.put_4('Licensing Exception', 'AbResponseHandler', 'sendServletLicensingRedirect()', $e)
            }
            [AbResponseHandler]::sendRedirect_2($pageContext, [FREEBLISKET_PATH_GLOBALS]::getInstance_0().LICENSEERRORPAGE)
        } catch {
            $jcaughtN69563 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69563, [Exception])) {
                $e2 = $jcaughtN69563
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                $logUtil_l.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendServletLicensingRedirect', $e)
            }
            throw [JR]::throwable([ServletException]::new().jinit_ServletException_0())
            } else {
                throw $jcaughtN69563
            }
        }
    }
    static [void] sendRedirect_2($pageContext, $page) {
        $request = $pageContext.getRequest_0()
        $response = $pageContext.getResponse_0()
        $requestDispatcher = $request.getRequestDispatcher_1($page)
        if ($response.isCommitted_0()) {
            $response.sendRedirect_1($page)
        } else {
            try {
                $requestDispatcher.forward_2($request, $response)
            } catch {
                $jcaughtN70186 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70186, [Exception])) {
                    $e = $jcaughtN70186
                $pageContext.getOut_0().print_1(('Error: ' + $page))
                } else {
                    throw $jcaughtN70186
                }
            }
        }
    }
}


