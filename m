Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2746B606A337
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 10:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZzoJruip
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A096A3E6AC6
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 11:14:43 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 13E3B3C008D
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 11:14:29 +0100 (CET)
Received: from mta1.migadu.com (out-82.mta1.migadu.com
 [IPv6:2001:41d0:203:375::52])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id B2B14200225
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 11:14:28 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=6fVU9xcNOGKWHLqG5nGeCC1e2CeqKkT2D29U0j6AWCE=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797848067; v=1; x=1798452867;
 b=ZzoJruip8NHmOUKaxXtWJu5lmDAFORj/uJhubNciB2d4tFSlCiP/t4jmwNVBwTNan850T/cF
 J8zzCaXR3ekA4fWAuPDWzyJJCPLiGFz0MNGFH4CHsdqOZsJTz/0OoUNwF7A3uzYtRfyzt98FNae
 tv/4+2X7EBWpu8UrbpT/Hl8M=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 22a1d65294335748;
 Mon, 21 Dec 2026 10:14:27 +0000
X-Mizu-Trace-ID: 22a1d65294335748
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 18:14:18 +0800
From: Li Wang <li.wang@linux.dev>
To: Wei-chung Hsu <weihsu@google.com>
Message-ID: <ayj7-hzbBX6ioN-9@linux.dev>
Mail-Followup-To: Wei-chung Hsu <weihsu@google.com>, ltp@lists.linux.it,
 Petr Vorel <pvorel@suse.cz>, Cyril Hrubis <chrubis@suse.cz>,
 Wake Liu <wakel@google.com>
References: <20261113190202.1446153-1-weihsu@google.com>
 <20261219005800.4165805-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219005800.4165805-1-weihsu@google.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] lapi/syscalls: Add tst_syscall_nobrk() and use
 it in tst_fd
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Reviewed-by: Li Wang (Hieco) <li.wang@linux.dev>

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
