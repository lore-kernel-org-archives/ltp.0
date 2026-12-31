Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CC3606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mLd2qfUR;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8wkY/Uav;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mLd2qfUR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8wkY/Uav
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id BEA293EDF00
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:05 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 1286E3ED89D
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:15:49 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 74BB71000348
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:15:49 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2735122377;
 Thu, 31 Dec 2026 14:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798726548;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IRrOtivJRRf65JHy4/PKeoWktqMttJNQplgRuZhPAu0=;
 b=mLd2qfURbwrpX3xYuR5NUVfRTbvpR+5Rctip88BZuMVF4K9X9A0SKKYDOOQZzSlPWLt1GR
 j/gzQaXqfarTJn5wzsNvUs5/Z7hJvtKikgjgurNpr1VP77yHweNnRHGwbf/I25m9ncStIi
 XbtFJzjXdXmhBtpKIKN3rpM9mCwFsaQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798726548;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IRrOtivJRRf65JHy4/PKeoWktqMttJNQplgRuZhPAu0=;
 b=8wkY/Uavgw1TvgKqR/yrxVifBxj7cfRoZHcpGTXgMsG8o/OV1xuCf3z3ee2rWU76MB3T+q
 aS+7slI4Gz3iByDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798726548;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IRrOtivJRRf65JHy4/PKeoWktqMttJNQplgRuZhPAu0=;
 b=mLd2qfURbwrpX3xYuR5NUVfRTbvpR+5Rctip88BZuMVF4K9X9A0SKKYDOOQZzSlPWLt1GR
 j/gzQaXqfarTJn5wzsNvUs5/Z7hJvtKikgjgurNpr1VP77yHweNnRHGwbf/I25m9ncStIi
 XbtFJzjXdXmhBtpKIKN3rpM9mCwFsaQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798726548;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IRrOtivJRRf65JHy4/PKeoWktqMttJNQplgRuZhPAu0=;
 b=8wkY/Uavgw1TvgKqR/yrxVifBxj7cfRoZHcpGTXgMsG8o/OV1xuCf3z3ee2rWU76MB3T+q
 aS+7slI4Gz3iByDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C68E5134A7;
 Thu, 31 Dec 2026 14:15:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id qH4QLpNjNmutSQAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 31 Dec 2026 14:15:47 +0000
Date: Thu, 31 Dec 2026 15:15:46 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Michael Moese <mmoese@suse.de>
Message-ID: <20261231141546.GC29211@pevik>
References: <20261222103520.354068-1-mmoese@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222103520.354068-1-mmoese@suse.de>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:email,imap1.dmz-prg2.suse.org:helo,suse.de:email];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] cve/sctphantom: rely on SCTP autoload instead of
 explicit modprobe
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
Cc: Martin Doucha <martin.doucha@suse.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Michael,

> The test listed CONFIG_IP_SCTP in .needs_kconfigs, which makes
> tst_kconfig run "modprobe sctp" before setup(). On systems where SCTP
> is built as a module but disabled by the administrator, e.g. with
> "install sctp /bin/false" in modprobe.d, the explicit modprobe fails
> and the test breaks instead of being skipped:

>     modprobe: ERROR: Error running install command '/bin/false' for module sctp: retcode 1
>     modprobe: ERROR: could not insert 'sctp': Invalid argument
>     tst_cmd.c:112: TBROK: 'modprobe' exited with a non-zero code 1

> An explicit modprobe also overrides a plain "blacklist sctp", loading a
> module the administrator chose to keep out.

> Drop CONFIG_IP_SCTP from .needs_kconfigs and let the kernel autoload
> the module when the first SCTP socket is created, which respects the
> modprobe configuration. Create that socket before saving the sysctls,
> as /proc/sys/net/sctp only exists once the module is loaded, and also
> treat ENOPROTOOPT as SCTP being unavailable.

It looks to me ENOPROTOOPT is unrelated to the rest of the changes, it could be
separated in it's own commit (unless running socket() first require it). But I'm
ok to keep it as is.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

> Fixes: 567528e2f809 ("cve/sctphantom: Add reproducer for CVE-2026-64564")
> Signed-off-by: Michael Moese <mmoese@suse.de>
> ---
> Tested in a rapido VM:
> - sctp autoloadable (7.3.8):              TPASS, module autoloaded
> - "install sctp /bin/false":              TCONF (was TBROK)
For non-SUSE developers: this is the setup one of our products uses.

> - "blacklist sctp":                       TCONF (was TPASS, module force-loaded)
> - CONFIG_IP_SCTP=n (7.4.0+):              TCONF
+1

Thanks!
Petr

>  testcases/cve/sctphantom.c | 23 +++++++++++------------
>  1 file changed, 11 insertions(+), 12 deletions(-)

> diff --git a/testcases/cve/sctphantom.c b/testcases/cve/sctphantom.c
> index bdbe40286..b243f9fd5 100644
> --- a/testcases/cve/sctphantom.c
> +++ b/testcases/cve/sctphantom.c
> @@ -44,9 +44,10 @@
>   *
>   * The test needs root to create raw sockets and to enable the
>   * net.sctp.addip_enable and net.sctp.addip_noauth_enable sysctls, which
> - * are restored after the run. The sysctls exist only while the sctp
> - * module is loaded, so the test reports TCONF if it is not (run
> - * ``modprobe sctp`` first). A vulnerable system may taint or crash.
> + * are restored after the run. The sctp module is loaded on demand when
> + * the first SCTP socket is created; the test reports TCONF if SCTP is
> + * unavailable, e.g. because the module is blacklisted. A vulnerable
> + * system may taint or crash.
>   */

>  #include "tst_test.h"
> @@ -204,17 +205,19 @@ static void setup(void)
>  	};
>  	const struct tst_path_val *sysctl;

> -	for (sysctl = sysctls; sysctl->path; sysctl++)
> -		tst_sys_conf_save(sysctl);
> -
> +	/* Opening the first SCTP socket autoloads the sctp module */
>  	fd = socket(AF_INET, SOCK_STREAM, IPPROTO_SCTP);
>  	if (fd == -1) {
> -		if (errno == EPROTONOSUPPORT || errno == ESOCKTNOSUPPORT)
> -			tst_brk(TCONF, "SCTP is not supported by the kernel");
> +		if (errno == EPROTONOSUPPORT || errno == ESOCKTNOSUPPORT ||
> +		    errno == ENOPROTOOPT)
> +			tst_brk(TCONF | TERRNO, "SCTP is not available");
>  		tst_brk(TBROK | TERRNO, "socket(IPPROTO_SCTP) failed");
>  	}
>  	SAFE_CLOSE(fd);

> +	for (sysctl = sysctls; sysctl->path; sysctl++)
> +		tst_sys_conf_save(sysctl);
> +
>  	cap_fd = SAFE_SOCKET(AF_INET, SOCK_RAW, IPPROTO_SCTP);
>  	raw_fd = SAFE_SOCKET(AF_INET, SOCK_RAW, IPPROTO_RAW);
>  }
> @@ -581,10 +584,6 @@ static struct tst_test test = {
>  	.needs_root = 1,
>  	.timeout = 60,
>  	.taint_check = TST_TAINT_W | TST_TAINT_D,
> -	.needs_kconfigs = (const char *const []) {
> -		"CONFIG_IP_SCTP",
> -		NULL
> -	},
>  	.tags = (const struct tst_tag[]) {
>  		{"linux-git", "9b2854f86f0b56e9027d68e7a3fc909d1a9b566f"},
>  		{"CVE", "2026-64564"},

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
