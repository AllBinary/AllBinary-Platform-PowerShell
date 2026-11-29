# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class RequestWorkFlowFactory : JObject {

    [void] initFields_RequestWorkFlowFactory() {
    }
    [object] jinit_RequestWorkFlowFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RequestWorkFlowFactory()
        return $this
    }
    static [object] getInstance_4($request, $response, $servletConfig, $servletContext) {
        $httpRequest = $request
        $requestCommand = $httpRequest.getPathInfo_0()
        $index = $requestCommand.indexOf_1([AbPathData]::getInstance_0().SEPARATOR)
        $storeName = $requestCommand.substring_2(0, $index)
        $requestName = $requestCommand.substring_2($index, $requestCommand.length_0())
        return [WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($requestName, $storeName)
        return $null
    }
    static [object] getInstance_2($hashMap, $pageContext) {
        $workFlowName = $pageContext.getRequest_0().getParameter_1([WorkFlowData]::getInstance_0().NAME)
        $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $storeName = $weblisketSession.getStoreName_0()
        return [WorkFlowEntityFactory]::getInstance_0().create2_0().get_2($workFlowName, $storeName)
        return $null
    }
}


