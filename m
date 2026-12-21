Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F010606A31A
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 19:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=frs9PnTj;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gbTqfKVK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WLiCKJSK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=li6kWr29
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 081F43E8DE3
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 20:31:00 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id BAF763E1387
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 20:30:42 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id AE211140050E
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 20:30:41 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E5B451FD9C;
 Mon, 21 Dec 2026 19:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797881435;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1JJmjw+qIdr2eere0QAfa4nwQGD1viQXD8YUWqRWxD0=;
 b=frs9PnTjDobqGurKp8OASFJmJop2EqaRTL1UB/CBuEZMfCb8oGa+ZyELMzmJXlKA0kLmG4
 vM0/2mHfhML6V9Ef6Jgc2IS8xJu6fI0HcHfanSqwCUBUuXZw6roio3wD5bu8usKcGOMvxj
 xDjUMNDXO2TWuKgotA1t0lM5qIskSlg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797881435;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1JJmjw+qIdr2eere0QAfa4nwQGD1viQXD8YUWqRWxD0=;
 b=gbTqfKVKrjeoEmM/rytMTMR8cz0ZSihUDcFtpAaaAqveEuqSfKj4udKehmYvNrKTc7HdTS
 p7S3khwyYaS0JsBg==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=WLiCKJSK;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=li6kWr29
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797881433;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1JJmjw+qIdr2eere0QAfa4nwQGD1viQXD8YUWqRWxD0=;
 b=WLiCKJSKzugMfW5wd2eVHOn0n0GrezKuz8AFk4hCwUcErJ8QcZOvu6sxyfhmDS+S+ro/Yk
 rzX9MIbC49OktPWF/QobasJknfb93mr0+EuzNGgHi4X7QJohHmVzjvD8Ql9POEChAqnhxg
 DajxgRApWkN647ZiSMB71LoZWcJ7DNw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797881433;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1JJmjw+qIdr2eere0QAfa4nwQGD1viQXD8YUWqRWxD0=;
 b=li6kWr29RuU45xH9SFTzYbbAL5iA1f7zHd57GnqBSEeaBpnVpSR3EDbQtiIliJwJxhMdsM
 wKgGTpSAq0K54EDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B13FB134B1;
 Mon, 21 Dec 2026 19:30:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Nt+PH1l+KWvQJQAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 21 Dec 2026 19:30:33 +0000
Date: Mon, 21 Dec 2026 20:30:28 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Harrisoonn@proton.me
Message-ID: <20261221193028.GC425611@pevik>
References: <RsPPafmrY6t7nTQSIqhZKjifoniPx9iW6GCznZ9sDrkTjLdRXxtg82v_D8al3ZKrY4b1hfYZPMbBkaw8NixeIc6fblDjY1IQwWAcHJ3_KFI=@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <RsPPafmrY6t7nTQSIqhZKjifoniPx9iW6GCznZ9sDrkTjLdRXxtg82v_D8al3ZKrY4b1hfYZPMbBkaw8NixeIc6fblDjY1IQwWAcHJ3_KFI=@proton.me>
X-Rspamd-Queue-Id: E5B451FD9C
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCPT_COUNT_TWO(0.00)[2]; TO_DN_EQ_ADDR_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:email,suse.cz:dkim,proton.me:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 RCVD_TLS_ALL(0.00)[]; DKIM_TRACE(0.00)[suse.cz:+];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 MISSING_XM_UA(0.00)[]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Score: -12.71
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] preadv203: fix data race on stop variable
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Reply-To: Petr Vorel <pvorel@suse.cz>
Cc: "ltp@lists.linux.it" <ltp@lists.linux.it>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Felipe,

> From 0a28c4af9f55ef40a3541f543c17318bfdf68d0e Mon Sep 17 00:00:00 2001
> From: Felipe Yorrison <Harrisoonn@proton.me>
> Date: Sun, 20 Dec 2026 18:30:32 -0300
> Subject: [PATCH] preadv203: fix data race on stop variable

> The stop variable is shared between multiple threads and the main
> test thread. It is accessed concurrently by nowait_reader(),
> writer_thread(), cache_dropper() and verify_preadv2().

> Previously, stop was declared as volatile int. However, volatile
> does not provide atomicity or synchronization between threads.
> Concurrent reads and writes to this variable therefore constitute
> a data race and result in undefined behavior under the C memory
> model.

> While reviewing the thread synchronization in preadv203, the
> unsynchronized accesses to stop were identified.

> Replace volatile int with tst_atomic_t and use
> tst_atomic_load() and tst_atomic_store() for all accesses to
> the shared variable.

> This ensures that concurrent accesses to stop use the atomic
> operations provided by the LTP framework.

LGTM.
Reviewed-by: Petr Vorel <pvorel@suse.cz>

Out of curiosity, have you managed to reproduce a problem or is it just result
of a research?

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
