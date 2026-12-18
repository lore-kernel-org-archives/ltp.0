Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A0B606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 18:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sbn5CNvZ
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 2AE513E9AD7
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:46:55 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 146C03D3A86
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 19:46:39 +0100 (CET)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 6E9EB2002DE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 19:46:39 +0100 (CET)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so19986535e9.2
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 10:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797619599; x=1798224399; darn=lists.linux.it;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qfR/zs7U3DWUOQy5YXvAHcKeoquRuQEZ3bp4DE5XAv4=;
 b=Sbn5CNvZaxppMZIS1Zaim7NQO+HfOVja8T9i1QryjnFbgWjPw3P+Y7DcpKZ/1tufns
 xmAtnpKZ9QqSdgbCv+8K7+1lImtBtOxB4WOqIPPqCAMwb+LJACdQ01fIuZw7dhmTuCSj
 +BtyxmKYDyEq/YFUSTTZZ/DedZCheMt71lq9tTfb/hGK0jAfTqO4elkuOaDq3qzdc/5z
 Zr/xGjx6hJ0Nwwur0mgS0cHn8AFf+SLWwzxCAxZj7E/yeYG2W9JCYknkhy7bXAiMthKW
 Sx3zFOEAp3cFXqfGVi4CnXpLoO2VS07IgIGkubPBhUEUanVvaSV4Ey9i+tn1xSYjP/Th
 +6Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797619599; x=1798224399;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qfR/zs7U3DWUOQy5YXvAHcKeoquRuQEZ3bp4DE5XAv4=;
 b=IiiaTyTtA3JAe2mOVAXHsScIcG54ero7vxMXAtGx66jgptGNAYfmsIhExWj1s9IRK2
 Fi3BhLMdkBSzkBqFYsiChpQA3aXCm6spOGpBXSOv7F4jPE9dIZXIVB9z07pFSvHSy7cK
 I8rPVI4rU97dmTBuwkURz02CGenBd89g3iK8ycmPBoihorVia8kuNDiOv+/1lqaLVCQn
 nZ8opVWdLmjNobP0shh8ck+58p2HIjwyslwuHGgRy2dow28eXptqBotPQmpJRxo5SHbf
 N3rFu8FRiq3+vCrUjVRTP2uXqllkm5FdaIK+VEX/ydpJpa2odLaPLPi0ZGgWx15cixTM
 6v9A==
X-Forwarded-Encrypted: i=1;
 AL+hErG43VaIi3BgowbnisJmb5QyVw/v+PwhJrOnFdIPexC0w7eRW9egDPS+gJdTsAmAJV6rfk4=@lists.linux.it
X-Gm-Message-State: AB4q+uFy+KHa4oSQX6bBpHaVhE6chI5qXtdxipIBKFMEbQSwBaPPbJAk
 FSSiwOSNau5WJBfE97w/3iS9bOtLMpi38WY8UDU3x5uA7pQTlgFynS3A
X-Gm-Gg: AZFdTZedl9Z6hms3Jre1qRKkfqgUmU4FtUPxZB5XOKzD8wjopHrznDIFurdUyJ8truI
 6hJUQnwLmmzCHUv2BuDgP/JPFWpsUC0ZrgsLWaARF5eelUsh/GMooCszc0+mmyitpRQIpwfVITv
 QgKRC4RzIa/RTPr85/VO+p/S6Lc+IuaUlIK28YKT5xtjhj3buB77ypdTVheH9oZ/0p1nxGgwpAm
 NPqTOK/uwz5lRy+D6IzgG4ul/lbP4WK6GVW1w+KHvC1cTfB6Ntszfef508/4VMtW3n5cIHMNpo8
 VjAQ3/3tZq+JhRkJH4Zp3hk2FYPVbtaKctYmlfB102GM4t4CItAIk6MxjA7xwKVZGlk6iz2TUkp
 qS+8StpqrM3c1lUf8PRKhcOsgt49y7JJwC5ZXQ+m7fduypSotyK/TZTEzN690+tKxhmmfF5cGj0
 pTLpe/rjJp2htVvAA150QQi41IhUg6j8XV9SlUDDzTjvAmTaal0g7jVqKgrcZoCLl9JqX8IfepO
 XazhIQFZUqKQFF4uhv+aKOApVZbfOBltS2eWASkduNDS9iJQmTHoPHOeaLE9hvgxkusCgBtr+o+
 CZDo+wf+qq/qf6e8GXeiEwA1p5n603G8M7OmBLBQcfDB1BD+sYPcBh5PqrcKLfGYTMZ2396LSvA
 IuGNKiUpnXyqcrOjpoqYkTnVVDRjS7dUl
X-Received: by 2002:a05:600d:18:b0:4bd:94ff:c1e3 with SMTP id
 5b1f17b1804b1-4bd9e0cfbb1mr95121475e9.32.1797619598707; 
 Fri, 18 Dec 2026 10:46:38 -0800 (PST)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm12305135e9.15.2026.12.18.10.46.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:46:38 -0800 (PST)
Date: Fri, 18 Dec 2026 19:46:35 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <20261218184635.GA12718@pevik>
References: <20261210102239.194330-1-pvorel@suse.cz>
 <20261210102239.194330-4-pvorel@suse.cz>
 <f364af02-cfcb-4ebf-8cdf-cee9dac87dd1@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f364af02-cfcb-4ebf-8cdf-cee9dac87dd1@suse.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2 3/3] Rename lapi/name_to_handle_at.h ->
 tst_allocate_file_handle.h
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Avinesh, all,

> Hi Petr,
...
> > +++ b/testcases/kernel/syscalls/fanotify/fanotify.h
> > @@ -13,7 +13,7 @@
> >   #include <errno.h>
> >   #include "lapi/fanotify.h"
> >   #include "lapi/fcntl.h"
> > -#include "lapi/name_to_handle_at.h"
> > +#include "tst_allocate_file_handle.h"
> nit:
> Can this include be dropped based on patch2 ?

> Reviewed-by: Avinesh Kumar <avinesh.kumar@suse.com>
> for all three patches.

Thank you. Yes, I fixed this + other complains reported by agent [1] and merged.
Unfortunately 2 more fixes were then needed to fix build failures:

* f566de263b ("tst_allocate_file_handle.h: Define _GNU_SOURCE") [2]
* 49b93e956e ("name_to_handle_at03.c: Include lapi/fcntl.h to fix build") [3]

I'm sorry for the noise (yes, I need to repeat the advice I give the others,
always do push to github to see CI builds, specially when doing last minute
changes).

Kind regards,
Petr

[1] https://lore.kernel.org/ltp/20261211040014.4990-1-linuxtestproject.agent@gmail.com/
[2] https://github.com/linux-test-project/ltp/commit/f566de263b15971dccf176d30a3fcd979ab6afb0
[3] https://github.com/linux-test-project/ltp/commit/49b93e956e3a6fe4d894c7267e07e8b41f509304

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
