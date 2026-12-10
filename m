Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D78606A31D
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=f0fbflI2;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+tRPfTph;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vfrj8QiQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vI3OA8Fe
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id D2D6B3E9DB9
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 13:41:14 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4D2253C1A8E
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 13:40:59 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id AD47720033A
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 13:40:58 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 6256A1F829;
 Thu, 10 Dec 2026 12:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796906457;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QkxtHngCMjIZjL81PTLlKbtmyDGBOHdtrjLLIF8eQAE=;
 b=f0fbflI2GMVDemXZE8E79yYWCjZu1uUZ207d5gzJoawvlT4UayoTrkKHTYzyiEFge5qQ6H
 sQfuqtT9gPC4GtoHaa5qBSZHcqLnq3ZJaA6FzAGlV1LZROOXAHq13JET7ASJtEOi7H+ti1
 qxkJ1uiRX2QtTZEb1KvYPUI+DzdbyMs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796906457;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QkxtHngCMjIZjL81PTLlKbtmyDGBOHdtrjLLIF8eQAE=;
 b=+tRPfTph3Licm812mz4Jo/+lTkvaEwJL4fz9pBtb2IDXZuV/l7BrMFAGf06kuVFPUP64nx
 g6ZH0AsJ5c2hIlAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796906456;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QkxtHngCMjIZjL81PTLlKbtmyDGBOHdtrjLLIF8eQAE=;
 b=vfrj8QiQLjioowsepGRwI/+Oc47IDvCMyZj3edZ5LWtICVJweW/dJ/dIRjKpyBzQCCrjf0
 YrDucHQfWEVKcXRpUSANXdGBFw8xtXoVYt/gQKIdT4f+qgQe4S0740YnxUAzwZ8+YHeAuK
 VcCpgNXEDglWL+ID0kYuJ/12wm75eFc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796906456;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QkxtHngCMjIZjL81PTLlKbtmyDGBOHdtrjLLIF8eQAE=;
 b=vI3OA8FeohkeFiRq+zC5SZpC+Wt82pbnt6ODSSOL1U9QUeisGOld2HHphiCUwZ8xVMEKvp
 2NQmdunCiJzP+BBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E829513682;
 Thu, 10 Dec 2026 12:40:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 8T+0NNadGmv8BQAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 12:40:55 +0000
Date: Thu, 10 Dec 2026 13:40:53 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Martin Doucha <mdoucha@suse.cz>
Message-ID: <20261210124053.GA204573@pevik>
References: <20261209162445.40887-1-mdoucha@suse.cz>
 <20261209162445.40887-2-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209162445.40887-2-mdoucha@suse.cz>
X-Spam-Score: -16.50
X-Spamd-Result: default: False [-16.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 REPLY(-4.00)[]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_RHS_NOT_FQDN(0.50)[];
 HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:replyto];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] pids.sh: Fix cleanup race condition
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

Hi Martin,

> Fix a race condition between child processes exiting after being killed
> and deleting cgroup directories where the children were assigned.
> If the main test script tries to delete a cgroup directory before
> all children in it have finished exiting, cleanup will fail
> on the corresponding cgroup being busy. Wait for all children to exit.

> Signed-off-by: Martin Doucha <mdoucha@suse.cz>
> ---

> Alternative version of the race fix which sets both killall commands to wait
> for the killed processes to exit. This is simpler and works fine in test runs
> but the killall manpage says there is a risk of deadlock if any of the killed
> processes stays in zombie state. Pick either patch, I recommend this one.

>  testcases/kernel/controllers/pids/pids.sh | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

> diff --git a/testcases/kernel/controllers/pids/pids.sh b/testcases/kernel/controllers/pids/pids.sh
> index dd27b5616..9aa6280bf 100755
> --- a/testcases/kernel/controllers/pids/pids.sh
> +++ b/testcases/kernel/controllers/pids/pids.sh
> @@ -34,8 +34,8 @@ EOF

>  cleanup()
>  {
> -	killall -9 pids_task2 >/dev/null 2>&1
> -	killall -9 pids_task1 >/dev/null 2>&1
> +	killall -9 -w pids_task2 >/dev/null 2>&1
> +	killall -9 -w pids_task1 >/dev/null 2>&1

FYI I prefer v1, which does not use -w missing in BusyBox.

Kind regards,
Petr


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
