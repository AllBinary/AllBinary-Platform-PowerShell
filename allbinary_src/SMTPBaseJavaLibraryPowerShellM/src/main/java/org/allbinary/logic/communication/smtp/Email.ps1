# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp

class Email : JObject {
    static [string] $jinterfaces = ' EmailInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $msg = $null
    [object] $properties = $null
    [object] $bs = $null
    [object] $isDebug = $false
    static [object] $DEBUG = 'mail.debug'
    static [object] $SMTP_HOST = 'mail.smtp.host'
    static [object] $SMTP_PORT = 'mail.smtp.port'
    static [object] $SMTP_USER = 'mail.smtp.user'
    static [object] $SMTP_RETURN_ADDRESS = 'mail.from'
    static [object] $SMTP_LOCAL_HOST = 'mail.smtp.localhost'

    [void] initFields_Email() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_Email_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase) {
        $this.jinit_JObject_0()
        $this.initFields_Email()
        $this.isDebug = $false
        $this.init_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase)
        return $this
    }
    [object] jinit_Email_8($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, $isDebug_l) {
        $this.jinit_JObject_0()
        $this.initFields_Email()
        $this.isDebug = $isDebug_l
        $this.init_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase)
        return $this
    }
    [void] init_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase) {
        try {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            $mimeBodyParts = [object[]]::new($(if ((-not $stringValidationUtil.isEmpty_1($htmlAttachment))) { ,(2) } else { ,(1) }))
            $mimeBodyParts[0] = [MimeBodyPart]::new().jinit_MimeBodyPart_0()
            $mimeBodyParts[0].setText_1($textBody)
            if ((-not $stringValidationUtil.isEmpty_1($htmlAttachment))) {
                $internetHeaders = [InternetHeaders]::new().jinit_InternetHeaders_0()
                $internetHeaders.addHeader_2('Content-Type', 'text/html')
                if ((-not $stringValidationUtil.isEmpty_1($contentBase))) {
                    $internetHeaders.addHeader_2('Content-Base', $contentBase)
                }
                $mimeBodyParts[1] = [MimeBodyPart]::new().jinit_MimeBodyPart_2($internetHeaders, $htmlAttachment.getBytes_0())
            }
            $this.init_8($server, $null, [object[]]@(,([InternetAddress]::new().jinit_InternetAddress_1($from))), [object[]]@(,([InternetAddress]::new().jinit_InternetAddress_1($to))), $null, $null, $subject, $mimeBodyParts)
        } catch {
            $jcaughtN73847 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73847, [Exception])) {
                $e = $jcaughtN73847
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $commonStrings_l = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings_l.EXCEPTION, $this, 'emailConstructor', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73847
            }
        }
    }
    [void] init_8($server, $authenticator, $addresses_from, $addresses_to, $addresses_cc, $addresses_bcc, $subject, $mimeBodyParts) {
        $this.properties = [Properties]::new().jinit_Properties_0()
        $this.properties.put_2([Email]::SMTP_HOST, $server)
        try {
            $hostName = [StringUtil]::getInstance_0().EMPTY_STRING
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($hostName)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                    $this.logUtil.putF_3('Unable to get HostName so using fake', $this, 'init()')
                }
                $this.properties.put_2([Email]::SMTP_LOCAL_HOST, 'FakeHostName')
            }
        } catch {
            $jcaughtN74972 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74972, [Exception])) {
                $e = $jcaughtN74972
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4('Continuing on Exception: Unable to get HostName', $this, 'init()', $e)
            }
            $this.properties.put_2([Email]::SMTP_LOCAL_HOST, 'FakeHostName')
            } else {
                throw $jcaughtN74972
            }
        }
        if ($this.isDebug) {
            $this.properties.put_2([Email]::DEBUG, 'true')
        }
        $session = [Session]::getInstance_2($this.properties, $authenticator)
        if ($this.isDebug) {
            $session.setDebug_1($true)
            $this.bs = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $printStream = [PrintStream]::new().jinit_PrintStream_1($this.bs)
            $session.setDebugOut_1($printStream)
        }
        $this.msg = [MimeMessage]::new().jinit_MimeMessage_1($session)
        $this.msg.addFrom_1($addresses_from)
        $this.msg.setRecipients_2([Message]::RecipientType.TO, $addresses_to)
        $this.msg.setRecipients_2([Message]::RecipientType.CC, $addresses_cc)
        $this.msg.setRecipients_2([Message]::RecipientType.BCC, $addresses_bcc)
        $this.msg.setSubject_1($subject)
        $mimeMultipart = [MimeMultipart]::new().jinit_MimeMultipart_0()
        $i = 0
        for (; ($i -lt $mimeBodyParts.Length); $i++) {
            $mimeMultipart.addBodyPart_1($mimeBodyParts[$i])
        }
        $this.msg.setContent_1($mimeMultipart)
    }
    [object] getMimeMessage_0() {
        return $this.msg
        return $null
    }
    [object] getDebugInfo_0() {
        if ($this.isDebug) {
            return ('More Logging Before This To Standard Out: ' + [JR]::str([JString]::newString_1($this.bs.toString_0())))
        } else {
            return 'Debugging Is Off'
        }
        return $null
    }
    [object] log_0() {
        return ("`nHashMap: " + $this.toHashMap_0().toString_0())
        return $null
    }
    [object] toHashMap_0() {
        try {
            $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $hashMap.put_2([EmailData]::SERVER, $this.properties.get_1([Email]::SMTP_HOST))
            $addresses = $this.msg.getFrom_0()
            if ((-not [JR]::isNull($addresses))) {
                $index = 0
                for (; ($index -lt $addresses.Length); $index++) {
                    $hashMap.put_2([EmailData]::FROM, $addresses[$index].toString_0())
                }
            }
            $addresses = $this.msg.getRecipients_1([Message]::RecipientType.TO)
            if ((-not [JR]::isNull($addresses))) {
                $index = 0
                for (; ($index -lt $addresses.Length); $index++) {
                    $hashMap.put_2([EmailData]::TO, $addresses[$index].toString_0())
                }
            }
            $addresses = $this.msg.getRecipients_1([Message]::RecipientType.CC)
            if ((-not [JR]::isNull($addresses))) {
                $index = 0
                for (; ($index -lt $addresses.Length); $index++) {
                    $hashMap.put_2([EmailData]::CC, $addresses[$index].toString_0())
                }
            }
            $addresses = $this.msg.getRecipients_1([Message]::RecipientType.BCC)
            if ((-not [JR]::isNull($addresses))) {
                $index = 0
                for (; ($index -lt $addresses.Length); $index++) {
                    $hashMap.put_2([EmailData]::BCC, $addresses[$index].toString_0())
                }
            }
            $hashMap.put_2([EmailData]::SUBJECT, $this.msg.getSubject_0())
            $mimeMultipart = $this.msg.getContent_0()
            if ((-not [JR]::isNull($mimeMultipart))) {
                $index = 0
                for (; ($index -lt $mimeMultipart.getCount_0()); $index++) {
                    $content = $mimeMultipart.getBodyPart_1($index).getContent_0()
                    $hashMap.put_2([EmailData]::CONTENT, $content)
                }
            }
            return $hashMap
        } catch {
            $jcaughtN76630 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76630, [Exception])) {
                $e = $jcaughtN76630
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toHashMap()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76630
            }
        }
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNameValueNodes_3($document, [EmailData]::NAME, $this.toHashMap_0())
        return $node
        return $null
    }
    [object] toXmlDoc_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $null
    }
}


