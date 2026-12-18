Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF43606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 16:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iueZhwMM;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MgLxkHlK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=pLX0Tdbt;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=61jqDmtG
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 31AD33E8DF8
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 17:31:32 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id AF32A3C85A4
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:31:02 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id A11F710009EB
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:31:01 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 5E50722380
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 16:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797611461; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cMnxGobF0M/1srIL6CGvBTmlE9LMyJ49plbONDZ+ruM=;
 b=iueZhwMMqdyaKj+A2LvlWAI44URt0F+wVi0oMv10cfM78+MwEoEgIh+fv/fdEA99w0S7WR
 laU4JpyudEBLd8FHsMRH9PmTLtCWM97bVb0BcF7bfs0qKuf9nGIyDIhGdRdb1hCYobY1Mc
 y4dY30jC5rOz+UAQf1Ck0SC2KH6niHI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797611461;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cMnxGobF0M/1srIL6CGvBTmlE9LMyJ49plbONDZ+ruM=;
 b=MgLxkHlKTAObxboZ3GBmN3c1IbuAOaSExbSyIb8y27QGXwSdW4M1IwQGY8qMjuwmLt/34b
 lnc9J6MYIrwPBpDg==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=pLX0Tdbt;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=61jqDmtG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797611460; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cMnxGobF0M/1srIL6CGvBTmlE9LMyJ49plbONDZ+ruM=;
 b=pLX0Tdbt/lXqUxLW7YOUySCjgC0eqispJN7xWOs5Z4hP7MP6121oiiGSku00dMuZ/3oLV3
 Z6N61EdaZm38feYFUt/yUTF0bnth/HOyYeQ40huUt14Vi+F4whycvbyKBI7RITNtqKfY2O
 QtNpoF7FWD2Bkx6I78m3bMMWLU+ayv0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797611460;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cMnxGobF0M/1srIL6CGvBTmlE9LMyJ49plbONDZ+ruM=;
 b=61jqDmtGq06sTh/Z4+GgfAxk6bf4BFt/ANVlX/bXr2SHTzY866RUu820+5KsaEK+vMjrts
 OaPjPnvfmfNhouDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BAB1213510
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 16:30:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id XSNCI8NfJWsEeQAAD6G6ig:T3
 (envelope-from <mdoucha@suse.cz>)
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 16:30:59 +0000
From: Martin Doucha <mdoucha@suse.cz>
To: ltp@lists.linux.it
Date: Fri, 18 Dec 2026 17:30:57 +0100
Message-ID: <20261218163059.71893-3-mdoucha@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218163059.71893-1-mdoucha@suse.cz>
References: <20261218163059.71893-1-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 5E50722380
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCPT_COUNT_ONE(0.00)[1]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 MIME_TRACE(0.00)[0:+];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 DKIM_TRACE(0.00)[suse.cz:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[]; TO_DN_NONE(0.00)[];
 PREVIOUSLY_DELIVERED(0.00)[ltp@lists.linux.it];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim, imap1.dmz-prg2.suse.org:helo,
 imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.01
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 3/3] memcg_test_3: Add runtime limit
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

Set maximum runtime, exit the main loop if it expires and print a warning
if the test executed less than half the expected race iterations.
Otherwise the test behavior stays identical.
---
 .../controllers/memcg/regression/memcg_test_3.c       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/controllers/memcg/regression/memcg_test_3.c b/testcases/kernel/controllers/memcg/regression/memcg_test_3.c
index 121442d53..a89ce8b1f 100644
--- a/testcases/kernel/controllers/memcg/regression/memcg_test_3.c
+++ b/testcases/kernel/controllers/memcg/regression/memcg_test_3.c
@@ -20,6 +20,8 @@
 #include "tst_test.h"
 #include "tst_cgroup.h"
 
+#define MIN_SIGCOUNT 25000
+
 static volatile int sigcounter;
 static struct tst_cg_group *test_cg;
 static pid_t ppid;
@@ -50,13 +52,19 @@ static void do_test(void)
 
 	sigcounter = 0;
 
-	while (sigcounter < 50000) {
+	while (sigcounter < 2 * MIN_SIGCOUNT) {
+		if (!tst_remaining_runtime())
+			break;
+
 		test_cg = tst_cg_group_mk(tst_cg, "test");
 
 		if (test_cg)
 			test_cg = tst_cg_group_rm(test_cg);
 	}
 
+	if (sigcounter < MIN_SIGCOUNT)
+		tst_res(TWARN, "Test exited too early");
+
 	SAFE_KILL(cpid, SIGKILL);
 	SAFE_WAIT(NULL);
 
@@ -90,4 +98,5 @@ static struct tst_test test = {
 	.cleanup = cleanup,
 	.test_all = do_test,
 	.min_cpus = 2,
+	.runtime = 30,
 };
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
