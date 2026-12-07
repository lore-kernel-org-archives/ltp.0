Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90F2606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 16:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UguL9c/r;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oKF6OOi9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UguL9c/r;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oKF6OOi9
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 58C3B3EA64F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 17:28:36 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 482113C0461
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 17:28:22 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id A74C4200065
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 17:28:21 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 9CF761F80F;
 Mon,  7 Dec 2026 16:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796660900; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3xN7wdShXQailjQn2JvVwG/gWay3Kc8GbAfoyMR5Omk=;
 b=UguL9c/rgkNPgZe8kQPE5ZDy1O1sZcpo9zGjFAx8bpSoz23XMmsXyKSCQFocY3cPC4QCX3
 SeJQm8DC5yGq4p8F2zxqJh2U/VTh8gAl76wISFT3r2Y4p2osxVNNVEAJaCk9amKO022htf
 1SOMU8aE//Zcs/WfU42imP4m/QEHdAQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796660900;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3xN7wdShXQailjQn2JvVwG/gWay3Kc8GbAfoyMR5Omk=;
 b=oKF6OOi94++vRrzRULeOAE8zqCCd5tBwCjBeO1LKKhVqMJzELvnpXcBY9LgpRVQYFvuX8/
 lX8SvSNLv/qAajAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796660900; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3xN7wdShXQailjQn2JvVwG/gWay3Kc8GbAfoyMR5Omk=;
 b=UguL9c/rgkNPgZe8kQPE5ZDy1O1sZcpo9zGjFAx8bpSoz23XMmsXyKSCQFocY3cPC4QCX3
 SeJQm8DC5yGq4p8F2zxqJh2U/VTh8gAl76wISFT3r2Y4p2osxVNNVEAJaCk9amKO022htf
 1SOMU8aE//Zcs/WfU42imP4m/QEHdAQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796660900;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3xN7wdShXQailjQn2JvVwG/gWay3Kc8GbAfoyMR5Omk=;
 b=oKF6OOi94++vRrzRULeOAE8zqCCd5tBwCjBeO1LKKhVqMJzELvnpXcBY9LgpRVQYFvuX8/
 lX8SvSNLv/qAajAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 61E7C134C6;
 Mon,  7 Dec 2026 16:28:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id oVS0D6TeFmsBYwAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Mon, 07 Dec 2026 16:28:20 +0000
Date: Mon, 7 Dec 2026 17:28:55 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Sebastian Chlad <sebastianchlad@gmail.com>
Message-ID: <axbex2SMqdSrHb7e@yuki.lan>
References: <20261027130351.26537-1-sebastianchlad@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261027130351.26537-1-sebastianchlad@gmail.com>
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 FREEMAIL_TO(0.00)[gmail.com]; MIME_TRACE(0.00)[0:+];
 ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Score: -13.30
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3] openposix: Fix aio_suspend/1-1 completion race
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

Hi!
> -int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
> +static void *drain_socket(void *arg PTS_ATTRIBUTE_UNUSED)
>  {
> -	char tmpfname[PATH_MAX];
> -	int fd;
> -
> -	struct aiocb **aiocbs;
> -	struct aiocb *plist[2];
> -	char *bufs;
> -	struct sigaction action;
> -	struct sigevent event;
> -	int errors = 0;
> -	int ret;
> -	int err;
> +	char buf;
>  	int i;
> +	ssize_t ret;
>  
> -	if (sysconf(_SC_ASYNCHRONOUS_IO) < 200112L)
> -		return PTS_UNSUPPORTED;
> +	while (sem_wait(&start) == -1) {
> +		if (errno == EINTR)
> +			continue;
> +		perror(TNAME " sem_wait()");
> +		exit(PTS_UNRESOLVED);
> +	}
>  
> -	PTS_GET_TMP_FILENAME(tmpfname, "pts_aio_suspend_1_1");
> -	unlink(tmpfname);
> +	/* getpid() identifies the main thread, not this draining thread. */
> +	if (tst_process_state_wait3(getpid(), 'S', 10))
> +		drain_result = PTS_UNRESOLVED;
>  
> -	fd = open(tmpfname, O_CREAT | O_RDWR | O_EXCL, S_IRUSR | S_IWUSR);
> +	/* Leave one datagram for cleanup_aio(); discard the other payloads. */

Why?

Also I suppose that we can actually call the cleanup_aio() here since
that will read the buffers and the code would look like (on the top of
this patch):

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/aio_suspend/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/aio_suspend/1-1.c
index ec75c151d..b384f632d 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/aio_suspend/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/aio_suspend/1-1.c
@@ -53,10 +53,6 @@ static int drain_result;

 static void *drain_socket(void *arg PTS_ATTRIBUTE_UNUSED)
 {
-       char buf;
-       int i;
-       ssize_t ret;
-
        while (sem_wait(&start) == -1) {
                if (errno == EINTR)
                        continue;
@@ -68,18 +64,7 @@ static void *drain_socket(void *arg PTS_ATTRIBUTE_UNUSED)
        if (tst_process_state_wait3(getpid(), 'S', 10))
                drain_result = PTS_UNRESOLVED;

-       /* Leave one datagram for cleanup_aio(); discard the other payloads. */
-       for (i = 0; i < WRITE_COUNT - 1; i++) {
-               do {
-                       ret = read(fds[1], &buf, sizeof(buf));
-               } while (ret == -1 && errno == EINTR);
-
-               if (ret != sizeof(buf)) {
-                       printf(TNAME " Error reading socket: %zd (%s)\n",
-                              ret, ret == -1 ? strerror(errno) : "short read");
-                       exit(PTS_UNRESOLVED);
-               }
-       }
+       cleanup_aio(fds, aiocbs, WRITE_COUNT);

        return NULL;
 }
@@ -166,8 +151,6 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
                }
        }

-       /* Only one datagram remains; the helper frees its buffer and sockets. */
-       cleanup_aio(fds, &aiocbs[WAIT_FOR_AIOCB], 1);
        for (i = 0; i < WRITE_COUNT; i++) {
                len = aio_return(&aiocbs[i]);
                if (len != (ssize_t)aiocbs[i].aio_nbytes) {
@@ -175,8 +158,6 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
                               i, len, aiocbs[i].aio_nbytes);
                        result = PTS_FAIL;
                }
-               if (i != WAIT_FOR_AIOCB)
-                       free((void *)aiocbs[i].aio_buf);
        }

        if (sem_destroy(&start) == -1) {


-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
