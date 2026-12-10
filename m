Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B3F606A31A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 16:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=SHmBNgc1;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qr016gct;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=SHmBNgc1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qr016gct
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AA96C3E6B78
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 17:40:17 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 31FE73CB738
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 17:40:00 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 8AA4D1A002C5
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 17:39:59 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id C1C1F1FDD1;
 Thu, 10 Dec 2026 16:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796920797; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wdJb853ZQDvyVr5+RfUW0P5V0v3tUblsk8ubYFMmezs=;
 b=SHmBNgc1/oVDK+Wp3fpVBSerbkSm8yegG5zTM6sIrpUgwEGjjIJzKJnRlYnJpaMpAaV4mi
 5JacnUMm6tBaIw/7YqO1P85d70o9q9ASRv7ClIuGsOe3yYeG5XK7h2YKoh+2lsJZW7ThpG
 y3PXT5GNR5DbEWAIOS+tu4Tlnc4snGg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796920797;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wdJb853ZQDvyVr5+RfUW0P5V0v3tUblsk8ubYFMmezs=;
 b=qr016gct2Nrj4znMGaY497PMEGMIEGnPcAY+jx9ybggnq3+Q4kTjOW+coSKIlvgrdd091r
 AILsGdoqn1kq4oAA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=SHmBNgc1;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=qr016gct
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796920797; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wdJb853ZQDvyVr5+RfUW0P5V0v3tUblsk8ubYFMmezs=;
 b=SHmBNgc1/oVDK+Wp3fpVBSerbkSm8yegG5zTM6sIrpUgwEGjjIJzKJnRlYnJpaMpAaV4mi
 5JacnUMm6tBaIw/7YqO1P85d70o9q9ASRv7ClIuGsOe3yYeG5XK7h2YKoh+2lsJZW7ThpG
 y3PXT5GNR5DbEWAIOS+tu4Tlnc4snGg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796920797;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wdJb853ZQDvyVr5+RfUW0P5V0v3tUblsk8ubYFMmezs=;
 b=qr016gct2Nrj4znMGaY497PMEGMIEGnPcAY+jx9ybggnq3+Q4kTjOW+coSKIlvgrdd091r
 AILsGdoqn1kq4oAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9822C13527;
 Thu, 10 Dec 2026 16:39:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 1HcFH93VGmvAdQAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Thu, 10 Dec 2026 16:39:57 +0000
Date: Thu, 10 Dec 2026 17:40:34 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Stephen Bertram <sbertram@redhat.com>
Message-ID: <axrWAolMZ6_R2EkJ@yuki.lan>
References: <20261105215504.803025-1-sbertram@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261105215504.803025-1-sbertram@redhat.com>
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 TO_DN_SOME(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MIME_TRACE(0.00)[0:+];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 MISSING_XM_UA(0.00)[]; ARC_NA(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,cursor.com:email];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: C1C1F1FDD1
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v1] memfd_create01: Reject F_SEAL_EXEC over a
 writable mapping
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Cursor <cursoragent@cursor.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi!
> On an executable memfd, F_SEAL_EXEC implies the write and size seals.
> Adding it while a writable shared mapping exists must fail with EBUSY.
> With no mapping held, the implied seals must be set.
> 
> Assisted-by: Cursor <cursoragent@cursor.com>
> Signed-off-by: Stephen Bertram <sbertram@redhat.com>
> ---
>  include/lapi/fcntl.h                          |   6 +
>  .../syscalls/memfd_create/memfd_create01.c    | 107 +++++++++++++++++-
>  2 files changed, 111 insertions(+), 2 deletions(-)
> 
> diff --git a/include/lapi/fcntl.h b/include/lapi/fcntl.h
> index d70954ea7..d826acba5 100644
> --- a/include/lapi/fcntl.h
> +++ b/include/lapi/fcntl.h
> @@ -65,6 +65,12 @@
>  #ifndef F_SEAL_WRITE
>  # define F_SEAL_WRITE    0x0008  /* prevent writes */
>  #endif
> +#ifndef F_SEAL_FUTURE_WRITE
> +# define F_SEAL_FUTURE_WRITE 0x0010  /* prevent future writes while mapped */
> +#endif
> +#ifndef F_SEAL_EXEC
> +# define F_SEAL_EXEC     0x0020  /* prevent chmod modifying exec bits */
> +#endif
>  
>  #ifndef F_OWNER_PGRP
>  # define F_OWNER_PGRP 2
> diff --git a/testcases/kernel/syscalls/memfd_create/memfd_create01.c b/testcases/kernel/syscalls/memfd_create/memfd_create01.c
> index 28ad04a86..64e9daa77 100644
> --- a/testcases/kernel/syscalls/memfd_create/memfd_create01.c
> +++ b/testcases/kernel/syscalls/memfd_create/memfd_create01.c
> @@ -1,12 +1,16 @@
>  // SPDX-License-Identifier: GPL-2.0-or-later
>  /*
> - * Copyright (c) Linux Test Project, 2017-2020
> + * Copyright (c) Linux Test Project, 2017-2026
>   * Copyright (C) 2017  Red Hat, Inc.
>   * Port to LTP <jracek@redhat.com>
>   */
>  
>  /*\
>   * Test based on :kselftest:`memfd/memfd_test.c`.
> + *
> + * On an executable memfd, F_SEAL_EXEC implies F_SEAL_WRITE,
> + * F_SEAL_FUTURE_WRITE, F_SEAL_SHRINK and F_SEAL_GROW. F_SEAL_EXEC is
> + * rejected with EBUSY while a writable shared mapping exists.
>   */
>  
>  #define _GNU_SOURCE
> @@ -15,6 +19,9 @@
>  #include "tst_test.h"
>  #include "memfd_create_common.h"
>  
> +#define SEAL_EXEC_IMPLIED (F_SEAL_EXEC | F_SEAL_SHRINK | F_SEAL_GROW | \
> +			   F_SEAL_WRITE | F_SEAL_FUTURE_WRITE)
> +
>  /*
>   * Do few basic sealing tests to see whether setting/retrieving seals works.
>   */
> @@ -68,6 +75,75 @@ static void test_seal_write(int fd)
>  	CHECK_MFD_NON_GROWABLE_BY_WRITE(fd);
>  }
>  
> +/*
> + * F_SEAL_EXEC is only meaningful once the kernel knows the flag. Probe a
> + * separate memfd so a missing flag does not seal the caller's fd.
> + * Returns 1 when F_ADD_SEALS accepts F_SEAL_EXEC, 0 when the kernel rejects
> + * the flag with EINVAL.
> + */
> +static int seal_exec_supported(void)
> +{
> +	static int supported = -1;
> +	int fd;
> +
> +	if (supported >= 0)
> +		return supported;
> +
> +	fd = sys_memfd_create("ltp_memfd_seal_exec", MFD_ALLOW_SEALING);
> +	if (fd < 0)
> +		tst_brk(TBROK | TERRNO, "memfd_create() for F_SEAL_EXEC probe");
> +
> +	TEST(fcntl(fd, F_ADD_SEALS, F_SEAL_EXEC));
> +	SAFE_CLOSE(fd);
> +
> +	if (TST_RET == 0)
> +		supported = 1;
> +	else if (TST_ERR == EINVAL)
> +		supported = 0;
> +	else
> +		tst_brk(TBROK | TTERRNO, "fcntl(F_ADD_SEALS, F_SEAL_EXEC)");
> +
> +	return supported;
> +}

We usually do these checks in test setup and set a global variable that
is then used in the tests.

> +/* F_SEAL_EXEC implies F_SEAL_WRITE only when the file mode is executable. */
> +static int memfd_is_executable(int fd)
> +{
> +	struct stat st;
> +
> +	SAFE_FSTAT(fd, &st);
> +
> +	return !!(st.st_mode & 0111);
> +}
> +
> +/*
> + * Test SEAL_EXEC
> + * On an executable memfd, F_SEAL_EXEC implies the write and size seals.
> + */
> +static void test_seal_exec(int fd)
> +{
> +	if (!memfd_is_executable(fd)) {
> +		tst_res(TCONF,
> +			"no execute bit, F_SEAL_EXEC does not imply F_SEAL_WRITE");
> +		return;
> +	}

Instead of checking it here, shouldn't we just fchmod() here?

> +	if (!seal_exec_supported()) {
> +		tst_res(TCONF, "F_SEAL_EXEC is not supported");
> +		return;
> +	}
> +
> +	CHECK_MFD_HAS_SEALS(fd, 0);
> +	CHECK_MFD_ADD_SEALS(fd, F_SEAL_EXEC);
> +	CHECK_MFD_HAS_SEALS(fd, SEAL_EXEC_IMPLIED);
> +
> +	CHECK_MFD_READABLE(fd);
> +	CHECK_MFD_NON_WRITEABLE(fd);
> +	CHECK_MFD_NON_SHRINKABLE(fd);
> +	CHECK_MFD_NON_GROWABLE(fd);
> +	CHECK_MFD_NON_GROWABLE_BY_WRITE(fd);
> +}
> +
>  /*
>   * Test SEAL_SHRINK
>   * Test whether SEAL_SHRINK actually prevents shrinking
> @@ -164,12 +240,34 @@ static void test_share_mmap(int fd)
>  
>  	CHECK_MFD_HAS_SEALS(fd, 0);
>  
> -	/* shared/writable ref prevents sealing WRITE, but allows others */
> +	/*
> +	 * A shared writable mapping blocks F_SEAL_WRITE. F_SEAL_EXEC is
> +	 * blocked too when it would imply F_SEAL_WRITE. Other seals, such
> +	 * as F_SEAL_SHRINK, are still allowed.
> +	 */
>  	p = SAFE_MMAP(NULL, MFD_DEF_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED,
>  		fd, 0);
>  
>  	CHECK_MFD_FAIL_ADD_SEALS(fd, F_SEAL_WRITE);
>  	CHECK_MFD_HAS_SEALS(fd, 0);
> +
> +	if (memfd_is_executable(fd) && seal_exec_supported()) {
> +		TST_EXP_FAIL(fcntl(fd, F_ADD_SEALS, F_SEAL_EXEC), EBUSY,
> +			"F_SEAL_EXEC while a writable mapping exists");
> +		if (!TST_PASS) {
> +			SAFE_MUNMAP(p, MFD_DEF_SIZE);
> +			return;
> +		}
> +
> +		CHECK_MFD_HAS_SEALS(fd, 0);
> +
> +		*(volatile char *)p = 'x';
> +		if (*(volatile char *)p != 'x')
> +			tst_res(TFAIL, "writable mapping did not retain the write");
> +		else
> +			tst_res(TPASS, "writable mapping remained writable");
> +	}

Shouldn't this be in a separate subtest? Again with the fchmod() to make
sure the test can run?

>  	CHECK_MFD_ADD_SEALS(fd, F_SEAL_SHRINK);
>  	CHECK_MFD_HAS_SEALS(fd, F_SEAL_SHRINK);
>  	SAFE_MUNMAP(p, MFD_DEF_SIZE);
> @@ -221,6 +319,7 @@ static const struct tcase {
>  	{0,                 &test_no_sealing_without_flag, "Disabled sealing"},
>  
>  	{MFD_ALLOW_SEALING, &test_seal_write, "Write seal"},
> +	{MFD_ALLOW_SEALING, &test_seal_exec, "Exec seal implies write seals"},
>  	{MFD_ALLOW_SEALING, &test_seal_shrink, "Shrink seal"},
>  	{MFD_ALLOW_SEALING, &test_seal_grow, "Grow seal"},
>  	{MFD_ALLOW_SEALING, &test_seal_resize, "Resize seal"},
> @@ -264,4 +363,8 @@ static struct tst_test test = {
>  	.test = verify_memfd_create,
>  	.tcnt = ARRAY_SIZE(tcases),
>  	.setup = setup,
> +	.tags = (const struct tst_tag[]) {
> +		{"linux-git", "3b041514cb6e"},

Tags with commits are added only for regression tests and point to
commits that fixed the regression. We currently do not track patches
that have added a certain features, that would require different tag.

-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
