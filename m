Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D182C606A68F
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 16:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ukRKRrbV;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Lxx5Du6v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ukRKRrbV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Lxx5Du6v
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 462DA3E8DF6
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:23 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 059E03C85A4
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:50:07 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 757FF600687
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:50:07 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2B32A22446;
 Fri, 18 Dec 2026 16:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797612606;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=viVRneeBqjtQmgpGHzFWwkCD+g5jcsc6/bbLcBK5mkQ=;
 b=ukRKRrbVjosgM5emDVBCDuYiVLJ5lNqcHzADZ/DnaRt6pZVVhiFE+nTm6Lco6DtRIVs5Ty
 SgcNRrSVCRnz68DPaAWtBEX+g8wM0gWKLY6kKXdhxug5yl7RFDNHLH1tyjaiv2qVkHbETN
 UVJ3hlB1p6glR9EvC1aEsv6bYaWN4u4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797612606;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=viVRneeBqjtQmgpGHzFWwkCD+g5jcsc6/bbLcBK5mkQ=;
 b=Lxx5Du6vXCi8tR6dzmmiWaJzidJfBgLlTuvfoxwnWiaOgOEe4Hm03Zo11GZzuTmUGFgUoZ
 Im52ZH800oCZqzAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797612606;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=viVRneeBqjtQmgpGHzFWwkCD+g5jcsc6/bbLcBK5mkQ=;
 b=ukRKRrbVjosgM5emDVBCDuYiVLJ5lNqcHzADZ/DnaRt6pZVVhiFE+nTm6Lco6DtRIVs5Ty
 SgcNRrSVCRnz68DPaAWtBEX+g8wM0gWKLY6kKXdhxug5yl7RFDNHLH1tyjaiv2qVkHbETN
 UVJ3hlB1p6glR9EvC1aEsv6bYaWN4u4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797612606;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=viVRneeBqjtQmgpGHzFWwkCD+g5jcsc6/bbLcBK5mkQ=;
 b=Lxx5Du6vXCi8tR6dzmmiWaJzidJfBgLlTuvfoxwnWiaOgOEe4Hm03Zo11GZzuTmUGFgUoZ
 Im52ZH800oCZqzAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BB2E6134F4;
 Fri, 18 Dec 2026 16:50:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Ja4uKT1kJWtgDAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 18 Dec 2026 16:50:05 +0000
Date: Fri, 18 Dec 2026 17:50:04 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <20261218165004.GA242343@pevik>
References: <20261218145044.786915-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218145044.786915-1-avinesh.kumar@suse.com>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCPT_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
 RCVD_COUNT_TWO(0.00)[2]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] cve: Add Dirty Wrap kTLS page-cache corruption
 test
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Avinesh,

thank you for this reproducer!

...
>  create mode 100644 testcases/cve/dirtywrap.c
...
> +static void pin_to_cpu(int cpu)
> +{
> +	cpu_set_t set;
> +
> +	if (cpu < 0)
> +		return;
> +
> +	CPU_ZERO(&set);
> +	CPU_SET(cpu, &set);
> +
> +	/* Failure only means a worse chance of winning the race. */
I see that is the reason why tst_bind_to_cpu() from lib/tst_cpu.c is not used
here.  (It's used later on in setup_race().)
> +	sched_setaffinity(0, sizeof(set), &set);

> +}
> +
> +/*
> + * The send() of the helper must run at the same time as the page feeds of
> + * the main thread, so give the two threads a CPU each when possible.
> + */
> +static int pick_cpus(void)
> +{
> +	cpu_set_t set;
> +	int cpu;
> +	int found = 0;
> +
> +	CPU_ZERO(&set);
> +
> +	if (sched_getaffinity(0, sizeof(set), &set) < 0)
> +		return -1;
> +
> +	for (cpu = 0; cpu < CPU_SETSIZE && found < 2; cpu++) {
> +		if (!CPU_ISSET(cpu, &set))
> +			continue;
> +
> +		if (!found)
> +			main_cpu = cpu;
> +		else
> +			helper_cpu = cpu;
> +
> +		found++;
> +	}
> +
> +	return found == 2 ? 0 : -1;
> +}
> +
> +/*
> + * Runs in the helper thread, where tst_brk() must not be used. Record the
> + * error and let the main thread report it or treat the attempt as lost.
> + */
> +static void helper_send(const void *buf, size_t len)
> +{
> +	ssize_t ret;
> +
> +	do {
> +		ret = send(tls_fd, buf, len, MSG_MORE);
> +	} while (ret == -1 && errno == EINTR);
> +
> +	if (ret == -1)
> +		helper_send_error = errno;
> +	else if ((size_t)ret != len)
> +		helper_send_error = -1;
> +}
> +
> +static void *race_sender(void *arg)
> +{
> +	(void)arg;
> +
> +	pin_to_cpu(helper_cpu);
> +	tst_atomic_store(1, &helper_ready);
> +
> +	for (;;) {
> +		/*
> +		 * A flag separate from the step, so that a STEP_SENT or
> +		 * STEP_OPENED store can never overwrite the stop request
> +		 * published by cleanup().
> +		 */
> +		if (tst_atomic_load(&helper_stop))
> +			return NULL;
> +
> +		switch (tst_atomic_load(&helper_step)) {
> +		case STEP_OPEN:
> +			helper_send(helper_payload, 1);
> +			tst_atomic_store(STEP_OPENED, &helper_step);
> +			break;
> +		case STEP_SEND:
> +			helper_send(helper_payload, helper_payload_len);
> +			tst_atomic_store(STEP_SENT, &helper_step);
> +			break;
> +		default:
> +			sched_yield();
> +			break;
> +		}
> +	}
> +}
> +
> +/*
> + * ENOSPC and short sends mean that the helper's message did not fit in the
> + * record ring because the race was lost, not that the test is broken.
> + */
> +static void check_helper_send(void)
> +{
> +	if (!helper_send_error)
> +		return;
> +
> +	if (helper_send_error == ENOSPC || helper_send_error < 0) {
> +		helper_send_error = 0;
> +		return;
> +	}
> +
> +	tst_brk(TBROK, "helper thread send() failed: %s",
> +		strerror(helper_send_error));
> +}

I don't see much value in factoring this out.

> +
> +static void wait_helper(int step)
> +{
> +	while (tst_atomic_load(&helper_step) != step)
> +		sched_yield();
> +
> +	check_helper_send();
> +}
> +
> +static void drain_tls_socket(void)
> +{
> +	unsigned char buf[4096];
> +	ssize_t ret;
> +
> +	for (;;) {
> +		ret = recv(tls_fd, buf, sizeof(buf), MSG_DONTWAIT);
> +
> +		if (ret > 0)
> +			continue;
> +
> +		if (ret == -1 && errno == EINTR)
> +			continue;
> +
> +		break;
> +	}

nit: testcases/cve/pwnescape.c and testcases/cve/sctphantom.c have
drain_capture() (the same code) which IMHO does the same (with a different code
than your). You don't have to bother with it, but the function could be moved to
lib/tst_net.c and all use it.

> +
> +	if (ret == -1 && errno != EAGAIN && errno != EWOULDBLOCK)
> +		tst_brk(TBROK | TERRNO, "recv() failed");
> +}

The rest LGTM.
Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
