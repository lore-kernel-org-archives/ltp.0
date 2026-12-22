Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4782A606A33C
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=W6aIMjD0;
	dkim=fail reason="signature verification failed" header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=obJSC+7m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=W6aIMjD0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=obJSC+7m
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CDF443EAB1A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 11:35:39 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id A6A733E6AB2
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 11:35:22 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 2F372600212
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 11:35:21 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 84A451FB24;
 Tue, 22 Dec 2026 10:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797935721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=pAV4LH6OCbmzwM/s4UUawIKaFBNlzOyjRqjmhSYhjfc=;
 b=W6aIMjD0THGZTlUTKv7xwL5edozitNaxF6QJDsHYyL12DYFA4mNUh6kUxMzERAz3JV7Fxy
 q7vDAlxV1HiiH/+4MQusxXK0Tg4S1/7DDU6j6ytmFGTvAKtYEMXwLrgv7EoGAMHecalswA
 uA1XQVg+0Ry6qkMcgqH4TDaChcRXyI0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797935721;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=pAV4LH6OCbmzwM/s4UUawIKaFBNlzOyjRqjmhSYhjfc=;
 b=obJSC+7mXLkmRPl44EEdhrKkcwcjsi0AEPEvSvNuJCQB66K1fQnVA38L3aGKZgZGLyRPpD
 0Bmkgbl/LuFHs0DA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=W6aIMjD0;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=obJSC+7m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797935721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=pAV4LH6OCbmzwM/s4UUawIKaFBNlzOyjRqjmhSYhjfc=;
 b=W6aIMjD0THGZTlUTKv7xwL5edozitNaxF6QJDsHYyL12DYFA4mNUh6kUxMzERAz3JV7Fxy
 q7vDAlxV1HiiH/+4MQusxXK0Tg4S1/7DDU6j6ytmFGTvAKtYEMXwLrgv7EoGAMHecalswA
 uA1XQVg+0Ry6qkMcgqH4TDaChcRXyI0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797935721;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=pAV4LH6OCbmzwM/s4UUawIKaFBNlzOyjRqjmhSYhjfc=;
 b=obJSC+7mXLkmRPl44EEdhrKkcwcjsi0AEPEvSvNuJCQB66K1fQnVA38L3aGKZgZGLyRPpD
 0Bmkgbl/LuFHs0DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 581161363A;
 Tue, 22 Dec 2026 10:35:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id j1ZfEWlSKmuOWgAAD6G6ig
 (envelope-from <mmoese@suse.de>); Tue, 22 Dec 2026 10:35:21 +0000
From: Michael Moese <mmoese@suse.de>
To: ltp@lists.linux.it
Date: Tue, 22 Dec 2026 11:35:20 +0100
Message-ID: <20261222103520.354068-1-mmoese@suse.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 ARC_NA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
 FROM_EQ_ENVFROM(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 RCVD_TLS_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 84A451FB24
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] cve/sctphantom: rely on SCTP autoload instead of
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

The test listed CONFIG_IP_SCTP in .needs_kconfigs, which makes
tst_kconfig run "modprobe sctp" before setup(). On systems where SCTP
is built as a module but disabled by the administrator, e.g. with
"install sctp /bin/false" in modprobe.d, the explicit modprobe fails
and the test breaks instead of being skipped:

    modprobe: ERROR: Error running install command '/bin/false' for module sctp: retcode 1
    modprobe: ERROR: could not insert 'sctp': Invalid argument
    tst_cmd.c:112: TBROK: 'modprobe' exited with a non-zero code 1

An explicit modprobe also overrides a plain "blacklist sctp", loading a
module the administrator chose to keep out.

Drop CONFIG_IP_SCTP from .needs_kconfigs and let the kernel autoload
the module when the first SCTP socket is created, which respects the
modprobe configuration. Create that socket before saving the sysctls,
as /proc/sys/net/sctp only exists once the module is loaded, and also
treat ENOPROTOOPT as SCTP being unavailable.

Fixes: 567528e2f809 ("cve/sctphantom: Add reproducer for CVE-2026-64564")
Signed-off-by: Michael Moese <mmoese@suse.de>
---
Tested in a rapido VM:
- sctp autoloadable (7.3.8):              TPASS, module autoloaded
- "install sctp /bin/false":              TCONF (was TBROK)
- "blacklist sctp":                       TCONF (was TPASS, module force-loaded)
- CONFIG_IP_SCTP=n (7.4.0+):              TCONF

 testcases/cve/sctphantom.c | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/testcases/cve/sctphantom.c b/testcases/cve/sctphantom.c
index bdbe40286..b243f9fd5 100644
--- a/testcases/cve/sctphantom.c
+++ b/testcases/cve/sctphantom.c
@@ -44,9 +44,10 @@
  *
  * The test needs root to create raw sockets and to enable the
  * net.sctp.addip_enable and net.sctp.addip_noauth_enable sysctls, which
- * are restored after the run. The sysctls exist only while the sctp
- * module is loaded, so the test reports TCONF if it is not (run
- * ``modprobe sctp`` first). A vulnerable system may taint or crash.
+ * are restored after the run. The sctp module is loaded on demand when
+ * the first SCTP socket is created; the test reports TCONF if SCTP is
+ * unavailable, e.g. because the module is blacklisted. A vulnerable
+ * system may taint or crash.
  */
 
 #include "tst_test.h"
@@ -204,17 +205,19 @@ static void setup(void)
 	};
 	const struct tst_path_val *sysctl;
 
-	for (sysctl = sysctls; sysctl->path; sysctl++)
-		tst_sys_conf_save(sysctl);
-
+	/* Opening the first SCTP socket autoloads the sctp module */
 	fd = socket(AF_INET, SOCK_STREAM, IPPROTO_SCTP);
 	if (fd == -1) {
-		if (errno == EPROTONOSUPPORT || errno == ESOCKTNOSUPPORT)
-			tst_brk(TCONF, "SCTP is not supported by the kernel");
+		if (errno == EPROTONOSUPPORT || errno == ESOCKTNOSUPPORT ||
+		    errno == ENOPROTOOPT)
+			tst_brk(TCONF | TERRNO, "SCTP is not available");
 		tst_brk(TBROK | TERRNO, "socket(IPPROTO_SCTP) failed");
 	}
 	SAFE_CLOSE(fd);
 
+	for (sysctl = sysctls; sysctl->path; sysctl++)
+		tst_sys_conf_save(sysctl);
+
 	cap_fd = SAFE_SOCKET(AF_INET, SOCK_RAW, IPPROTO_SCTP);
 	raw_fd = SAFE_SOCKET(AF_INET, SOCK_RAW, IPPROTO_RAW);
 }
@@ -581,10 +584,6 @@ static struct tst_test test = {
 	.needs_root = 1,
 	.timeout = 60,
 	.taint_check = TST_TAINT_W | TST_TAINT_D,
-	.needs_kconfigs = (const char *const []) {
-		"CONFIG_IP_SCTP",
-		NULL
-	},
 	.tags = (const struct tst_tag[]) {
 		{"linux-git", "9b2854f86f0b56e9027d68e7a3fc909d1a9b566f"},
 		{"CVE", "2026-64564"},
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
