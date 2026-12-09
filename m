Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8855606A31D
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=sA4sGefI;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gGL/Y9Lv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NaFH14v0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xYRFCC1K
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 236D03E9E34
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:04 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 34D9F3C21B9
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 17:24:48 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 901171400B88
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 17:24:47 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 423461FDA6;
 Wed,  9 Dec 2026 16:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796833487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yvl2iNajXii7UkiFRUHMkOoWPjHVgFA8xwegQQEwtoM=;
 b=sA4sGefIu8CTd2fpzlfnouvaQsTpB3p2ZuXARToaOUlS7+tttoECnk7WNiWGWNCuApv2N9
 mMdax9gbdtbLJERWW4gJ4oitAz+TB5GoFRwXAmTHEoSR3GzxvASPzaBYn/yHjuhFqx3uOL
 4N4aZJ2Y5wstAVYMgic5bi3+9/DT7bk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796833487;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yvl2iNajXii7UkiFRUHMkOoWPjHVgFA8xwegQQEwtoM=;
 b=gGL/Y9LvcZD8jA5l/5RXbtjH187JI2ALGy7jJ3doXDhcTHweb6JH9pmuRg2rMjBoZ+H4bM
 eEkXSDP7lwCtgzBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796833486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yvl2iNajXii7UkiFRUHMkOoWPjHVgFA8xwegQQEwtoM=;
 b=NaFH14v08CeIAXsU6DqQC6Vnx1s4EVwHSLIzWgrQW/HF/TimMAUtwOpVvo7rtOvTZBUl9C
 K29bs7kWdlf42OXux73yKFUEOnqEIE1qNUUNKEm5AGSjIoHcvd81tdgvNQaU62+2grvrWE
 yQNc29ck/MVW2lDfMeRcy5crIPqarFs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796833486;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yvl2iNajXii7UkiFRUHMkOoWPjHVgFA8xwegQQEwtoM=;
 b=xYRFCC1K9eWYHIDWpd1a33I96PGcJjhaIGtg3QHIk3UjMyjIp0UYbcUHzffhDCaFzGKodd
 2ihNWMtpGjBd/hDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 128C113694;
 Wed,  9 Dec 2026 16:24:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id EO5WMs2AGWsDOwAAD6G6ig:T2
 (envelope-from <mdoucha@suse.cz>); Wed, 09 Dec 2026 16:24:46 +0000
From: Martin Doucha <mdoucha@suse.cz>
To: chrubis@suse.cz,
	avinesh.kumar@suse.com,
	ltp@lists.linux.it
Date: Wed,  9 Dec 2026 17:24:40 +0100
Message-ID: <20261209162445.40887-2-mdoucha@suse.cz>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209162445.40887-1-mdoucha@suse.cz>
References: <20261209162445.40887-1-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-0.996]; MIME_GOOD(-0.10)[text/plain];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 ARC_NA(0.00)[]; TO_DN_NONE(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 RCPT_COUNT_THREE(0.00)[3]; RCVD_COUNT_TWO(0.00)[2];
 RCVD_TLS_ALL(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MIME_TRACE(0.00)[0:+];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] pids.sh: Fix cleanup race condition
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Fix a race condition between child processes exiting after being killed
and deleting cgroup directories where the children were assigned.
If the main test script tries to delete a cgroup directory before
all children in it have finished exiting, cleanup will fail
on the corresponding cgroup being busy. Wait for all children to exit.

Signed-off-by: Martin Doucha <mdoucha@suse.cz>
---

Alternative version of the race fix which sets both killall commands to wait
for the killed processes to exit. This is simpler and works fine in test runs
but the killall manpage says there is a risk of deadlock if any of the killed
processes stays in zombie state. Pick either patch, I recommend this one.

 testcases/kernel/controllers/pids/pids.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/testcases/kernel/controllers/pids/pids.sh b/testcases/kernel/controllers/pids/pids.sh
index dd27b5616..9aa6280bf 100755
--- a/testcases/kernel/controllers/pids/pids.sh
+++ b/testcases/kernel/controllers/pids/pids.sh
@@ -34,8 +34,8 @@ EOF
 
 cleanup()
 {
-	killall -9 pids_task2 >/dev/null 2>&1
-	killall -9 pids_task1 >/dev/null 2>&1
+	killall -9 -w pids_task2 >/dev/null 2>&1
+	killall -9 -w pids_task1 >/dev/null 2>&1
 
 	cgroup_cleanup
 }
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
