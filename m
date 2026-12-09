Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B1F606A31D
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 16:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EIlYpt6R;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C6RLWfAu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=R8x0NOwB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bZMata62
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C937D3E6CE6
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:17 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 31B3B3C21B9
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 17:24:49 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 9913160072C
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 17:24:48 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 331A31FD6D;
 Wed,  9 Dec 2026 16:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796833487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FMTihm05gv5hUz/l8GffhHkXINI+UfcgPyXECmoOiug=;
 b=EIlYpt6R4JwC14J7CahxYSku9LKf3Bfvkkx1mN5jydRAm+ow0fH0L0SENjbc8Rb8Umwjk3
 gpbVkjIGzXX4m0rvILRPeAH3VXH9yO0NkbZUgI9AIXkzCdFu7tzAiR9VKPiSBDLI6WIQZF
 zhKhmfJTTL/1UQ5KlLomaB4GYl5hqdY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796833487;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FMTihm05gv5hUz/l8GffhHkXINI+UfcgPyXECmoOiug=;
 b=C6RLWfAuDcjJFlX9av9EaKjU81hSSmRJMQV9ywO108SOKzd5/FtXeEqnuulBWOb86WmwVd
 0dwxtd04Xkp/2iAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796833486; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FMTihm05gv5hUz/l8GffhHkXINI+UfcgPyXECmoOiug=;
 b=R8x0NOwBT3I64WaSpaUijTqeBSwQxEsZ2Vf4aHskHlgeHEekDTIxOJlQXZ+WADMFnvdUk6
 Q3XP+BaGYbYOA+FLIzkCEW2tJV83ONLwNAiKUvrOhbAtgYBoGIwCSDZYpOAfULwPofq0Xp
 FPcvRm6NR5j/GTKBRYKMJAmcApiK3pA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796833486;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=FMTihm05gv5hUz/l8GffhHkXINI+UfcgPyXECmoOiug=;
 b=bZMata62UzrMzACxtgFprvOZqmo779YysG8oggN8J78BN+MSyBGBu5ipLSnrqJ3fS1G+un
 4yrlGw5EK+hWJhDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F114D134C6;
 Wed,  9 Dec 2026 16:24:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id EO5WMs2AGWsDOwAAD6G6ig
 (envelope-from <mdoucha@suse.cz>); Wed, 09 Dec 2026 16:24:45 +0000
From: Martin Doucha <mdoucha@suse.cz>
To: chrubis@suse.cz,
	avinesh.kumar@suse.com,
	ltp@lists.linux.it
Date: Wed,  9 Dec 2026 17:24:39 +0100
Message-ID: <20261209162445.40887-1-mdoucha@suse.cz>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Level: 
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] pids.sh: Fix cleanup race condition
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

The main problem is that the test creates children in multiple subgroups
but only waits for children in the top level test cgroup. The other
children get killed by killall and the main script doesn't wait()
for them to exit.

The LTP library cleanup through tst_cgctl currently doesn't handle
subgroups and even if it did, it'd complain that some children exited
during task drain.

This is the safer variant which will kill and wait for all processes
assigned to cgroups one by one. I've kept the killall commands just
in case the test fails while one of the subprocesses runs outside
the test cgroups.

 testcases/kernel/controllers/pids/pids.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/testcases/kernel/controllers/pids/pids.sh b/testcases/kernel/controllers/pids/pids.sh
index dd27b5616..0c042e3cf 100755
--- a/testcases/kernel/controllers/pids/pids.sh
+++ b/testcases/kernel/controllers/pids/pids.sh
@@ -34,6 +34,10 @@ EOF
 
 cleanup()
 {
+	for path in $(find "$testpath" -type d); do
+		stop_pids_tasks_path "$path"
+	done
+
 	killall -9 pids_task2 >/dev/null 2>&1
 	killall -9 pids_task1 >/dev/null 2>&1
 
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
