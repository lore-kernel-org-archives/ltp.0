Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9050D606A31D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 00:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tkZ2/6mv
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A88D43D03A1
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 01:18:43 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4DEBC3C9A21
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 01:18:26 +0100 (CET)
Received: from mta0.migadu.com (out-171.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::ab])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 4306B1400BD2
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 01:18:23 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=NPuEePkUBvdHn7Un6z9K6SfvjGE4AkZSr+19LRXWQew=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797553103; v=1; x=1798157903;
 b=tkZ2/6mvL2VCXwU2fmazONBlLA+Q7PhH1aZC0Rzm8+NmAzgDWOY8vymRWSucTruxlLTmMJgw
 Yv9DAv9fW9oQOheEM6xVuXfpe+dIE9hQA0uoerACGjb6PPrTeC8yZbTRpCrknHBSftpKvsgfq1r
 MNZz0W7qk5PyCUMr+R7cdCLs=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 6e0e2fdc1ff887cf;
 Fri, 18 Dec 2026 00:18:22 +0000
X-Mizu-Trace-ID: 6e0e2fdc1ff887cf
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 08:18:19 +0800
From: Li Wang <li.wang@linux.dev>
To: Wei-Chung Hsu <weihsu@google.com>
Message-ID: <ayR7ywGdwOcHWFr1@linux.dev>
Mail-Followup-To: Wei-Chung Hsu <weihsu@google.com>, ltp@lists.linux.it
References: <20261113190202.1446153-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261113190202.1446153-1-weihsu@google.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] lib/tst_fd: Check for __LTP__NR_INVALID_SYSCALL
 before raw syscall()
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

Wei-Chung Hsu via ltp wrote:

> +#define tst_fd_syscall(NR, ...) ({ \
> +	intptr_t tst_ret; \
> +	if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
> +		errno = ENOSYS; \
> +		tst_ret = -1; \
> +	} else { \
> +		tst_ret = syscall((NR), ##__VA_ARGS__); \
> +	} \
> +	tst_ret; \
> +})

Rather than redefining a nearly identical macro in lib/tst_fd.c,
I would recommend splitting the existing tst_syscall() into
two layers:

  tst_syscall_nobrk(): handles invalid syscall numbers without
                       terminating the test.

  tst_syscall(): reuses tst_syscall_nobrk() and preserves the
                 original ENOSYS termination logic.

Something maybe like:

#define tst_syscall_nobrk(NR, ...) ({ \
        intptr_t tst_ret; \
        if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
                errno = ENOSYS; \
                tst_ret = -1; \
        } else { \
                tst_ret = syscall((NR), ##__VA_ARGS__); \
        } \
        tst_ret; \
})

#define tst_syscall(NR, ...) ({ \
        intptr_t tst_ret = tst_syscall_nobrk(NR, ##__VA_ARGS__); \
        if (tst_ret == -1 && errno == ENOSYS) { \
                TST_SYSCALL_BRK__(NR, #NR); \
        } \
        tst_ret; \
})

then you can:

-       fd->fd = syscall(__NR_pidfd_open, getpid(), 0);
+       fd->fd = tst_syscall_nobrk(__NR_pidfd_open, getpid(), 0);

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
