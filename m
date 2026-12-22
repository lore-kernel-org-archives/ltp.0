Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87533606A333
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L3tEeRXi
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 110663EA01B
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 02:04:21 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6A3153C01A9
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 02:04:04 +0100 (CET)
Received: from mta1.migadu.com (out-72.mta1.migadu.com
 [IPv6:2001:41d0:203:375::48])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id AAAAE2000C6
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 02:04:00 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=PnUPHDAUNtW7lSFICr5wAKbaBHHdq9GfmWCaHNPE+bE=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797901440; v=1; x=1798506240;
 b=L3tEeRXi7jEEGdrp4NyXWVkriR3JETJMjL9Xbjow/FzhUkt4NpKbywn2u09DEVCHXJhazK2h
 0+kT4aD9bg2dyYSUmop67bQVPuJVdxfLKIb+Rrmyn0zUTqlweKMbPIZdurKlt1TeuXjldpa0luh
 qdNZqvZUJywnuQxA3o9OBJiU=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 6158861c3d4145a1;
 Tue, 22 Dec 2026 01:04:00 +0000
X-Mizu-Trace-ID: 6158861c3d4145a1
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 09:03:58 +0800
From: Li Wang <li.wang@linux.dev>
To: Wei-chung Hsu <weihsu@google.com>
Message-ID: <aynMWKwf7JpY9FY7@linux.dev>
Mail-Followup-To: Wei-chung Hsu <weihsu@google.com>,
 Petr Vorel <pvorel@suse.cz>, ltp@lists.linux.it,
 Cyril Hrubis <chrubis@suse.cz>, Wake Liu <wakel@google.com>
References: <20261113190202.1446153-1-weihsu@google.com>
 <20261219005800.4165805-1-weihsu@google.com>
 <20261221104639.GA122139@pevik>
 <CAAaw+0VJ2yfdmZ8rEmu_6J5dR7dX_LsrEjbd+fBZeZk=wsA9Mg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAaw+0VJ2yfdmZ8rEmu_6J5dR7dX_LsrEjbd+fBZeZk=wsA9Mg@mail.gmail.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

> The only reason for tst_ret_nobrk is that tst_syscall() declares
> "intptr_t tst_ret = tst_syscall_nobrk(...)", so reusing tst_ret inside
> tst_syscall_nobrk() triggers -Wshadow under GCC and Clang. Happy to
> adjust if you prefer a different name (e.g. renaming the outer variable
> in tst_syscall() instead).

Thanks for the info, patch merged!

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
