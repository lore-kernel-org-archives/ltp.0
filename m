Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00CC606A31F
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 03:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VXTAwZ22
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 23C693E55FD
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 04:42:45 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6A9FF3CA61C
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 04:42:29 +0100 (CET)
Received: from out-181.mta1.migadu.com (out-181.mta1.migadu.com
 [IPv6:2001:41d0:203:375::b5])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 82D6810001FC
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 04:42:27 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=1EoA9hE0PAfV08GGhIim97irCPY8GJx768vw8Vlijfw=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798429347; v=1; x=1799034147;
 b=VXTAwZ22bky8VosXjglpfors5B5almf5CD/aDpwzICegbZ6r4aMVfR4M8iJG3ugD2EQgcGH7
 nVkPmakqZBn0qPoSaoEntZIh3ytbXqYMuXOuR2XFf5vs+NnwdZKfp/YY3b1z5R1cgs1ZAVZWuca
 XX7bIrv3wZPFw0Zu8ByaUrlI=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 47ba52683662ccd5;
 Mon, 28 Dec 2026 03:42:27 +0000
X-Mizu-Trace-ID: 47ba52683662ccd5
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 11:42:24 +0800
From: Li Wang <li.wang@linux.dev>
To: Wei Gao <wegao@suse.com>
Message-ID: <azHaoCA-Us6xCjr3@linux.dev>
Mail-Followup-To: Wei Gao <wegao@suse.com>, ltp@lists.linux.it
References: <20261224022759.2726-1-wegao@suse.com>
 <20261228023502.14437-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228023502.14437-1-wegao@suse.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] tst_mkfs: Retry mkfs when device is busy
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

Patch applied with below diff:

--- a/lib/tst_mkfs.c
+++ b/lib/tst_mkfs.c
@@ -100,7 +100,7 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
                "Formatting %s with %s opts='%s' extra opts='%s'",
                dev, fs_type, fs_opts_str, extra_opts_str);

-       useconds_t delay = 10000;
+       unsigned int delay = 10000;

        for (i = 0; i < 8; i++) {
                ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL,
@@ -115,7 +115,7 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
                }

                usleep(delay);
-               delay = MIN(delay * 2, (useconds_t)500000);
+               delay = MIN(delay * 2, 500000);
        }

        switch (ret) {


-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
