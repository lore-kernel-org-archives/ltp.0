Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB7F606A323
	for <ltp@archiver.kernel.org>; Sun, 29 Nov 2026 20:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=g/XqhFxC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ozk4achv25hh7hbjymai3jc57e.protonmail2 header.b=DtV8jtbo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1795982742; h=date : to :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=jg6F8EUId7LLtHS3sb5hPsEx+VAUKHXn+aF4Ee0iFaw=;
 b=g/XqhFxCr5nWT+SohOabZntwTyDX/qEKkv9YC3Gy6w6HxosxZws8uvXDl3z9e0EzH6kBL
 8NlhMGFedNM2PVMDSpn+fC1qlqCa7NjU01O6fz8KTE3Vg4bYOxMhS2BapXwANZiKBPERj2J
 l9iJ0plJdDKzvPknTX+Y0cuq5HiLWh4=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 553063EA7DA
	for <ltp@archiver.kernel.org>; Sun, 29 Nov 2026 21:05:42 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 5A3A33E618B
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 21:05:19 +0100 (CET)
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch
 [109.224.244.25])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id E0BDE140013A
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 21:05:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=ozk4achv25hh7hbjymai3jc57e.protonmail2; t=1795982716;
 x=1796241916; bh=OL69ONORGz70yTUwVp9+0Boh4UteCVpERONPo9BI7/M=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=DtV8jtboOcaWd+7wPHsyFHJb9unhXw3p67SwtUHTgD3e7Fa31yy7jKknsjt0q4YVy
 0J0P/aRP60mIX7EozKkP85GPCEbtu20+NCHx8p/OxeSBQqUYOrfcmeydutGjWENvoM
 2ocOe5mxdcs4P/sA7m9kF/OkqefrE0MnLPEoUs8RP5gIqpE2FUo4gZwv4m8TODCtGK
 yJ3gGu7V7HF0wX4NqLjlcgjxLf8CG/lD1FgNXk0/dAzv1DLO7CUm1+HeWF2a5RrvNa
 fkIilRDwDxDGvgyHcKxt305DAmz790X2mOQUFIjh9ql0J3ScpR94bLCGYkj3fjYgPr
 k+GVWdWs1xJNw==
Date: Sun, 29 Nov 2026 20:05:12 +0000
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Message-ID: <2Z_DdJA7Z-lEtZYh3a8WvCgJjvjO5ZHivMPAu0cMmospfpUBZtkVtxJ7uovx9F46F2WS-t1FxvjzjMOYnep1CrOvvGL__1YLyLhKa6NTk_4=@proton.me>
Feedback-ID: 215551648:user:proton
X-Pm-Message-ID: 522dcb9d1b636b5993c6026cb839876f14c2332f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] lib: tst_cgroup: Fix NULL pointer dereference
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Yorrison via ltp <ltp@lists.linux.it>
Reply-To: Harrisoonn@proton.me
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>


tst_cg_require() dereferences ctrl->ctrl_name before checking whether
ctrl is NULL.

Move the initialization of base and the cgroup v2 validation after the
NULL check to prevent a NULL pointer dereference when the controller is
unknown.

Signed-off-by: Yorrison <Harrisoonn@proton.me>
---
 lib/tst_cgroup.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/tst_cgroup.c b/lib/tst_cgroup.c
index 3ee9d32a4..9e185f734 100644
--- a/lib/tst_cgroup.c
+++ b/lib/tst_cgroup.c
@@ -853,10 +853,7 @@ void tst_cg_require(const char *const ctrl_name,
 	const char *const cgsc = "cgroup.subtree_control";
 	struct cgroup_ctrl *const ctrl = cgroup_find_ctrl(ctrl_name, 1);
 	struct cgroup_root *root;
-	int base = !strcmp(ctrl->ctrl_name, "base");
-
-	if (base && options->needs_ver != TST_CG_V2)
-		tst_brk(TCONF, "Base control only support needs_ver TST_CG_V2!");
+	int base;
 
 	if (!ctrl) {
 		tst_brk(TBROK, "'%s' controller is unknown to LTP", ctrl_name);
@@ -864,6 +861,11 @@ void tst_cg_require(const char *const ctrl_name,
 		return;
 	}
 
+	base = !strcmp(ctrl->ctrl_name, "base");
+
+	if (base && options->needs_ver != TST_CG_V2)
+		tst_brk(TCONF, "Base control only support needs_ver TST_CG_V2!");
+
 	if (ctrl->we_require_it)
 		tst_res(TWARN, "Duplicate %s(%s, )", __func__, ctrl->ctrl_name);
 
-- 
2.53.0



-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
