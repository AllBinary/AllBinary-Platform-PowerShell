# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document

class DomDocumentFileHelper : JObject {

    [void] initFields_DomDocumentFileHelper() {
    }
    [object] jinit_DomDocumentFileHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomDocumentFileHelper()
        return $this
    }
    static [object] createDocument_1($xmlFile) {
        try {
            return [DomDocumentHelper]::create_1([AbFileInputStream]::createFromAbFile_1($xmlFile))
        } catch {
            $jcaughtN69965 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69965, [Exception])) {
                $e = $jcaughtN69965
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69965
            }
        }
        return $null
    }
    static [void] save_2($file, $document) {
        $dataOutputStream = $null
        try {
            $copyTransformerFactory = [TransformerFactory]::newInstance_0()
            $copyTransformer = $copyTransformerFactory.newTransformer_0()
            $domSource = [DOMSource]::new().jinit_DOMSource_1($document)
            if ($file.isFile_0()) {
                $file.delete_0()
            }
            $file.createNewFile_0()
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($file)
            $streamResult = [StreamResult]::new().jinit_StreamResult_1($dataOutputStream)
            $copyTransformer.transform_2($domSource, $streamResult)
            $dataOutputStream.flush_0()
        } catch {
            $jcaughtN70172 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70172, [Exception])) {
                $e = $jcaughtN70172
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70172
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
        }
    }
}


