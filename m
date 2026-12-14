Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A31606A31D
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 19:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MrS5ysOz;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OTmoU+ym;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NjW05NJf;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/66yXMC0
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 060FC3E9F48
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 20:19:51 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E62B03E9BA6
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 20:19:35 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 7C9652001D2
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 20:19:35 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id BF6941FFA8;
 Mon, 14 Dec 2026 19:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797275974; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ElRjODkNNB0jrwZ6KFu2WiWPsANTFcr/zS1EqCY3VQ8=;
 b=MrS5ysOz/5MToEnX5PoizohtgJN9Zu3cHnftrxnCsVjJXD8/KCYEYQ2gCuXk2g2nCZKKc/
 ZyyYH5tcWqfDGXQGLsFXmuWDVKuPQQZV4ba9edMB31Aejp+timF47DJf3/zrrTlCrYDXO/
 J6PIVEqmMYq4Ot0oruGMq7hBmuFw8es=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797275974;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ElRjODkNNB0jrwZ6KFu2WiWPsANTFcr/zS1EqCY3VQ8=;
 b=OTmoU+ymdH5i5eT6dwdvTwkybOpsVUZCbyDBloMqk32zNZsMuOKfMayHJgPcIy5NiAgZMO
 ecgdCv6aNgWIB7Bw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=NjW05NJf;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="/66yXMC0"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797275972; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ElRjODkNNB0jrwZ6KFu2WiWPsANTFcr/zS1EqCY3VQ8=;
 b=NjW05NJfkXF5Tz1g+dL97yP8FEkHzrV5esncNax+eBrvmQCDsSsETs0XmHfO50chJ1wS7i
 Z4+jADD59hZbfGjWy0Vljgx2KKQfwVT9Q5xFVEXelOoeLMYhfc69DGo8nLoqDFq9tNTy09
 JqCybk5hAF96O65ALf3/mVjLe2hhQM0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797275972;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ElRjODkNNB0jrwZ6KFu2WiWPsANTFcr/zS1EqCY3VQ8=;
 b=/66yXMC0Ffobi7iLswdQDXLKpCIoVDyeRZ8vq5+JhAou88r1np2KmwXbjxBJKkA3e1oyKp
 X6ZssvigU4zWJQDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8C8A913353;
 Mon, 14 Dec 2026 19:19:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id UBi1GURBIGu8XAAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Mon, 14 Dec 2026 19:19:32 +0000
Date: Mon, 14 Dec 2026 20:20:10 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Xuewen Wang <wangxuewen_ky@163.com>
Message-ID: <ayBBalntASPONuXT@yuki.lan>
References: <20261106032929.63222-1-wangxuewen_ky@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106032929.63222-1-wangxuewen_ky@163.com>
X-Rspamd-Queue-Id: BF6941FFA8
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 TO_DN_SOME(0.00)[]; FREEMAIL_TO(0.00)[163.com];
 FREEMAIL_ENVRCPT(0.00)[163.com];
 DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim]; RCVD_TLS_ALL(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCPT_COUNT_FIVE(0.00)[5]; RCVD_COUNT_TWO(0.00)[2];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.51
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] syscalls/cachestat05: Add test for permission
 checks
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Xuewen Wang <wangxuewen@kylinos.cn>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi!
> +static void setup(void)
> +{
> +	int fd;
> +
> +	uid = tst_get_free_uid(0);
> +	gid = tst_get_free_gid(0);
> +
> +	umask(0);
> +
> +	/* len == 0 queries the whole file */
> +	cs_range->off = 0;
> +	cs_range->len = 0;
> +
> +	if (cachestat(-1, cs_range, cs, 0) != -1)
> +		tst_brk(TBROK, "cachestat(-1) unexpectedly succeeded");

What is the purpose of this check? We already have invalid fd checks in
chachestat03.c.

> +	fd = SAFE_OPEN(FILE_RDWR, O_CREAT | O_RDWR, 0666);
> +	SAFE_CLOSE(fd);
> +
> +	fd = SAFE_OPEN(FILE_OWNED, O_CREAT | O_RDWR, 0400);
> +	SAFE_CLOSE(fd);
> +	SAFE_CHOWN(FILE_OWNED, uid, -1);
> +
> +	fd = SAFE_OPEN(FILE_RDONLY, O_CREAT | O_RDONLY, 0444);
> +	SAFE_CLOSE(fd);
> +}

The rest of the test looks fine.

-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
