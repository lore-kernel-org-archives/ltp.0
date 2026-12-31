Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8471B606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 13:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=QY+LApLZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=CLTenXfm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798722592; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=da3ySKvmI/qC2bcnUBWS4jemt4Uu/WZgCC9jjcGF+Wo=;
 b=QY+LApLZCLhNA8HgCs04IdHPZevqVs1SWLucVGTCPA6lj+Ct487rs4FqvrslXxxD5EMSC
 1yxuRdRmatXxg6USeNbOPbyDDKxsoQOCjvrLUsTOUwd1X8S54GNXrpwnrTffOvRo0USfX1K
 P3k7uTXu5TgBpXU441RJg9Y/KJRXf5o=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 1FA223EB5C8
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:09:52 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 8FF663ECCF8
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:21 +0100 (CET)
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id BA189660DF3
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=einfochips.com; i=@einfochips.com; l=1236; q=dns/txt;
 s=NAESA-Selector1; t=1798714701; x=1830250701;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TFINYnMzWjWQmU1HGsFLVWEC8E3K0pGLpCZFOhSibtQ=;
 b=CLTenXfm/XWlEM1gxyL8+U2bSQppLUwo1Z0XKOdZoX/PfCQEaNOzji4q
 TtQc+JVIEghki9yJ0Br+0b8B3sLIGIWJUN7e3MloOSSF8FrVlKYZTtKtb
 ZlTFYr1fOuUWAZEzz2QPfg2bVM5WsxxrzeFBqnxiQUdRezqBxjNGjlOn6
 ot/F0Ufon/AlHflpqjjAmuOp1GkF3leMvEhQc9Ns1UJfQ6Kk3FBm+bFVi
 ZVflXmFrFZqiGbVRrjoJ8FUDeGBgnmvAkABa7h6DrA2DZr+xmy+nBgb4W
 7E11sAq02rdLbuyick6GUJ4IhkAJa1pLhm/esbWpHiFvRt1T4jsG8+qm8 g==;
X-CSE-ConnectionGUID: FxF1fvs5Tb+teqKA4FPw5Q==
X-CSE-MsgGUID: x1/j/6aRSJyXwu8U8vMmdA==
X-IronPort-AV: E=Sophos;i="6.29,138,1794898800"; d="scan'208";a="72788377"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
 by naesa06out.arrow.com with ESMTP; 31 Dec 2026 03:58:18 -0700
Received: from AHMCPU1888.localdomain ([172.25.5.100]) by
 eicahmirelay01.einfochips.com with Microsoft SMTPSVC(10.0.20348.1); 
 Thu, 31 Dec 2026 16:28:15 +0530
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 16:28:14 +0530
Message-Id: <20261231105815.2949013-2-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
References: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginalArrivalTime: 31 Dec 2026 10:58:15.0855 (UTC)
 FILETIME=[D63B33F0:01DD9915]
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 31 Dec 2026 14:08:57 +0100
Subject: [LTP] [PATCH 1/2] tst_test.sh: Use mkfs.ntfs for ntfs3 in tst_mkfs()
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Pinkesh Vaghela via ltp <ltp@lists.linux.it>
Reply-To: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Cc: Pritesh Patel <pritesh.patel@einfochips.com>,
 Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Since commit 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
tst_supported_fs reports ntfs3 as supported when the kernel has ntfs3
and mkfs.ntfs exists, because has_mkfs() maps ntfs3 to mkfs.ntfs.
The C tst_mkfs_() does the same mapping, but the shell tst_mkfs() still
looks for mkfs.$fs_type, i.e. the non-existent mkfs.ntfs3. As a result
TST_ALL_FILESYSTEMS=1 shell tests such as df01.sh exit with TCONF when
they reach ntfs3, skipping ntfs3 as well as any filesystem that follows
it (tmpfs):

df01 73 TINFO: === Testing on ntfs3 ===
df01 73 TCONF: 'mkfs.ntfs3' not found

Map ntfs3 to mkfs.ntfs in the shell tst_mkfs() too.

Fixes: 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 testcases/lib/tst_test.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/testcases/lib/tst_test.sh b/testcases/lib/tst_test.sh
index f83b096a2..47458a93b 100644
--- a/testcases/lib/tst_test.sh
+++ b/testcases/lib/tst_test.sh
@@ -382,6 +382,8 @@ tst_mkfs()
 		opts="$TST_DEVICE"
 	fi
 
+	[ "$fs_type" = ntfs3 ] && fs_type=ntfs
+
 	tst_require_cmds mkfs.$fs_type
 
 	tst_res TINFO "Formatting $fs_type with opts='$opts'"
-- 
2.34.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
