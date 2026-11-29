# Generated Code Do Not Modify
# package servlet.request

class RequestHandler : HttpServlet {
    [object] $logUtil = $null

    [void] initFields_RequestHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_RequestHandler_0() {
        $this.jinit_HttpServlet_0()
        $this.initFields_RequestHandler()
        return $this
    }
    [void] init_1($config) {
        ([HttpServlet]$this).init_1($config)
    }
    [void] destroy_0() {
    }
    [void] processRequest_2($request, $response) {
        try {
            $response.setContentType_1('text/html')
            $out = $response.getWriter_0()
            $workflowInterface = [RequestWorkFlowFactory]::getInstance_4($request, $response, $this.getServletConfig_0(), $this.getServletContext_0())
            if ((-not [JR]::isNull($workflowInterface))) {
                $out.print_1($workflowInterface.process_0())
            }
            $out.flush_0()
            $out.close_0()
        } catch {
            $jcaughtN68419 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68419, [LicensingException])) {
                $e = $jcaughtN68419
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SERVLETERROR)) {
                $this.logUtil.put_4('Servlet LicensingException', $this, 'processRequest()', $e)
            }
            $response.sendRedirect_1($this.abcs.globals.URLGLOBALS.LICENSEERRORPAGE)
            } elseif ([JR]::instanceOf($jcaughtN68419, [Exception])) {
                $e = $jcaughtN68419
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SERVLETERROR)) {
                $this.logUtil.put_4('Servlet Exception', $this, 'processRequest()', $e)
            }
            $response.sendRedirect_1($this.abcs.globals.URLGLOBALS.ERRORPAGE)
            } else {
                throw $jcaughtN68419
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
        return 'WorkFlow Request Handler'
        return $null
    }
}


