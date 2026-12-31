Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D6A606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 15:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shZWRIAq
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8AF333EE43D
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 16:46:49 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 166473EE405
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 16:46:34 +0100 (CET)
Received: from mail-dl2-x0a.google.com (mail-dl2-x0a.google.com
 [IPv6:2607:f8b0:4864:38::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id BAECE2000F0
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 16:46:33 +0100 (CET)
Received: by mail-dl2-x0a.google.com with SMTP id
 a92af1059eb24-1b56273f6d0so2782738c88.1
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798731992; x=1799336792; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=afuu8hnw4ujU8eagJg2vTWnehRMvx6LDhf1hQvTDIR4=;
 b=shZWRIAqqFCQ+qPOhhu4tLonHK+huNqZSrSLmEiA2be/syufQIXZ+EiXDDwV0OLI/e
 Ucu55qQCnQf090jaWSY0yQJmqY0ZrVXTjInR3UyEwq1bu0FicZhws1sm9O6zTGBcF4+w
 BCkU958ZB5ZUDyhbSR/vwKptZxUKiT1d1MiQb0iI+UsccBkG2MocQLv06sCKhdOT602v
 wZF7kANAL5hBQ5oMphTOoBaLgRHvHJCMmYE8c2YppE0jOEwntzCjcOHpQ9p+Z/YvNLsP
 gq19jlENE+AFgLtUbYQwYEpbWH48Avyh+CgTVd/HM2swbehk4ZMtMSv7VcT1LPK2f29V
 7+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798731992; x=1799336792;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=afuu8hnw4ujU8eagJg2vTWnehRMvx6LDhf1hQvTDIR4=;
 b=YeRx6ignotIabzWcb9RNk3PYaYgBfG1pAUBewHaidqwPOzJR4+q0p5R6gxYThyZLh6
 KFNwgCAl/ek9yO9QR1OXhGheRqetRcicu8ovPQaa21w4Iu0pGsE4sssO0NJ2De8Gfwb6
 QVZ50PuESD31kekuwL0DzsyUR8RsnrcQ6THe+rsDSgPCV+3e5MPlDWXpV+x6s3d2OMyY
 n5W6QI89PcJGbJxH1BsSA6wlbrkR3AEISlZ3DObkQg7AOrvBgWAHr7EsmUpsACIfwDXq
 9m63FY+jujC6ryK27iL5l7zryI8rVji1ZSylGMhAGkCUU5QI6cxTnt0m7IJvrMScModi
 2oJg==
X-Gm-Message-State: AB4q+uEWihlzJHJVJTst14bihi99ioGPKDUqdiXMnyycLDB3ArvHD3lD
 j53yDrwKSPs9OOPtrgotKs61Fzvkt2cL+g+BsE4apZYhq7H926AmSx1f
X-Gm-Gg: AZFdTZcTYnfU3hrOt0z11XS6f9UGACbpkD3QJHwX9ZIPBCbz/Ex6CAcDndNsAAGwyg2
 S5krTgxlLlvLfwLH9bIpW/nRja5KzBar5bFct0+FVmH4gubgt/FSqOrR94ZAzwHg1OZMIWepF4S
 lYxt/yT+LXCRBI6iu/ZUfB0G4S6FawtrD5b/yoGpW3YIkammWngKivWzRa+RRrHFkJhhOanIeqq
 v8CYH05VJIHxeMmBLEsUzlQG5kBOuDPSaYvQZpdYSmQsxSLZXdJFbyyho3RgJ04w4SQAeHy7aGA
 bRPkZfPJLN+dGaDRnIGu+fEZxMqpqPm5IBKNeUv6poA76Be4ktv+hnrJCHLgdVOYpg18/Fc8dhp
 Gw2rDOPZFE00cXJ2MgXjG/PdnXxSOcP4MiWOyeSC3nF/Seu8BIZFNGFE8KuoQgpqvD/PfiZWnK2
 7yTe2LcHhUUHN7T8dKYAuw8ywgUnuTQWuuYhPdMnx6ByPon6YxmaCNsKTmtsCfB4hfm/8nncDa+
 OLVhl6DJtv6ZGJ7/+XUqImHCvSXcvnVSff8REYAf53Ysdvp0pIj4977Gs/IwX1rjf/NPrAcXOQj
 oxzjik13EZxvD0kkkpxfb2k9c21Qv/pZGmaGe7WcIFeYoiCzdDSOfIYej0+4VUPHqQC/iBdp15s
 TOciYWTnSEyFQCUjMPHgnz8mjVCC/TIHLXD5QvpJgR2Qy4WbLEWQHfw2Jic0laUxqI+q9WjuiLd
 cxiIjFkrGLZw==
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id
 5a478bee46e88-38b182e1c50mr39834800eec.21.1798731991850; 
 Thu, 31 Dec 2026 07:46:31 -0800 (PST)
Received: from
 runnervmtxfie.xeizgeblymvupmn5gxzc0awlzh.phxx.internal.cloudapp.net
 ([20.169.62.235]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d153e04ddsm90091554eec.1.2026.12.31.07.46.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:46:31 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Avinesh Kumar <avinesh.kumar@suse.com>
Date: Thu, 31 Dec 2026 15:46:30 +0000
Message-ID: <20261231154630.4230-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231141426.300448-1-avinesh.kumar@suse.com>
References: <20261231141426.300448-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] openposix: Remove tests which join or detach detached
 threads
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Avinesh,

On Thu, 31 Dec 2026, Avinesh Kumar wrote:
> openposix: Remove tests which join or detach detached threads

--- [PATCH 1/2] ---

> --- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt
> +++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt
[...]
> -2		YES
> +2		NO ** Behavior is undefined, cannot be tested.

pthread_attr_setdetachstate/assertions.xml is not updated. Assertion 2 still
says that pthread_detach() or pthread_join() on a detached thread "will
producer an error", which contradicts this line and the commit message.
Please drop that claim or state that the behavior is undefined.

Verdict - Needs revision

Pre-existing issues:

- pthread_join/5-1.c accepts EINVAL, ESRCH and EDEADLK from joining a valid
  joinable thread, so the test passes even though the call failed. Only 0
  should pass.

- pthread_detach/3-1.c: "(ret != ESRCH) || (ret != EINVAL)" is always true,
  so the PTS_UNRESOLVED path below it is unreachable.

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
