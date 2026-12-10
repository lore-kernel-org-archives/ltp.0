Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B32606A33A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 15:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GJC8WJmc;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UKt4o49T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YtDI2zBY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qJ5n9U2l
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 5A15A3E9E0C
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:23 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D4CFB3E9E0A
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 16:52:56 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 868E61A00A2F
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 16:52:54 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id A40D91F44F;
 Thu, 10 Dec 2026 15:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796917972; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hceR5IAVJHiALzOv8r6Ef507zIQUbRh1D6AAQX1v8Y0=;
 b=GJC8WJmc6Fy++LV+9Ja9rt99YxsdjxnLpDWwxeR7uRUAU3laR+LoQ/Gfvjxev36+3uU11A
 7y4tcEC+qd6D2mptpMJ5lWJqzMJSm1yqsp+yRAoahNopLCDuSjwZgWiBD4OalB6UIAFOcX
 VwIJvVMo6Ck9yFiUrYXtO3WgSEMj4b4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796917972;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hceR5IAVJHiALzOv8r6Ef507zIQUbRh1D6AAQX1v8Y0=;
 b=UKt4o49TfbIpxZZCYi5HvrKoiEBds8jV/kcOkbjzf5zeRLwgB3DYkmCP3U+12hC/OTBMga
 TfyOZs3TTJ/yw5Dg==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=YtDI2zBY;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=qJ5n9U2l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796917971; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hceR5IAVJHiALzOv8r6Ef507zIQUbRh1D6AAQX1v8Y0=;
 b=YtDI2zBYuSqfrnxp+ZRGn1BjjrIPMJFupffhtAa5+N/oGdd04lBC55DYYk5kE3+Q9qhtZm
 rDgmLHUoKaLiF0ccDdmcSuMOH7ThBxR10DyY8L8mizo1Js2sUZnPLFiRjcjf4mG65JWpK2
 2p9cQlgfq+C1gmxUxw/2mzvKBCmyKPM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796917971;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hceR5IAVJHiALzOv8r6Ef507zIQUbRh1D6AAQX1v8Y0=;
 b=qJ5n9U2lTiZri1HBaH5mkm9W1WZyqsd16ekeCagKWdwIxgB5E2LN66W/nu6YAj45lrTx+V
 b3jqD9Ea/bC4HQDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 518AE13506;
 Thu, 10 Dec 2026 15:52:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id ztqgCdPKGmuPRwAAD6G6ig:T2
 (envelope-from <mdoucha@suse.cz>); Thu, 10 Dec 2026 15:52:51 +0000
From: Martin Doucha <mdoucha@suse.cz>
To: chrubis@suse.cz,
	ltp@lists.linux.it
Date: Thu, 10 Dec 2026 16:52:22 +0100
Message-ID: <20261210155250.47587-2-mdoucha@suse.cz>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210155250.47587-1-mdoucha@suse.cz>
References: <20261210155250.47587-1-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: A40D91F44F
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_TLS_ALL(0.00)[]; ARC_NA(0.00)[];
 MIME_TRACE(0.00)[0:+]; FROM_HAS_DN(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_NONE(0.00)[];
 DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim]; RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:email,suse.cz:dkim];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCPT_COUNT_TWO(0.00)[2];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -12.01
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v3 2/2] pids.sh: Fix cleanup race condition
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

Changes since v1: None (added another commit)

Unrelated to v2

 testcases/kernel/controllers/pids/pids.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/testcases/kernel/controllers/pids/pids.sh b/testcases/kernel/controllers/pids/pids.sh
index 08b69f90f..69544edca 100755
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
