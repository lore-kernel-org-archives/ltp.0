Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C278606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 13:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ertoLiFM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=HRsXBWkm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798722573; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : cc : content-type : content-transfer-encoding : sender :
 from; bh=tmPOSlNxOwRMxCAAMGJJ0+HTTEkUO7J0Ptcx24P6iSE=;
 b=ertoLiFMnVc46FTIvQzpqpWhmRPytu59orAw0U7r1XZEIiUkCVBRFmvWO4939DF6NPxnB
 R0da7s0Y7HODmRapf1Ko5IPccUNQzBuq3Ygcm43egaHV/i0+IGcRpkJPMdfw5zpLonuu+zr
 b6IDaPPq8myunp6JOIPeSwfFfLRP4do=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4E4E43EDD32
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:09:33 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C2B003ECCF8
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:20 +0100 (CET)
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 9DB67660DF1
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=einfochips.com; i=@einfochips.com; l=1221; q=dns/txt;
 s=NAESA-Selector1; t=1798714700; x=1830250700;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ZY9ymmQIaLmAuFnYVkSSuVC65/4bFX/uKnax0KUCZOw=;
 b=HRsXBWkmqszKOpRJVW5W1tCKyzDz8nALcm/KaclXEdGP0hmxrKaMgPDK
 KSyVVGbe/nkuUpBiFk3IJMmODPlwCtfsfSxm32yB6sHBaVrpyItQXotuJ
 S6wJ8gp+rbBoSJFYlR7FVMywCOBcdZsqZgebM6oDNw8808a81tfYhMtkk
 maNoE1ZS+O+fK5NgBnMkdlrdbP2JnxzOby5lXiKgxhAozn5yELl8lkUoz
 YFJwmJFH8EA3qnepUNtrv0BvKLLNDK97spOqFDq4dGvlCCNCJDJXg4Jb5
 AsKYnT+XBlsYvHsJTcKEQ4UK5PqLqC68e8494YngKhT4yPi+K/PtNxweO g==;
X-CSE-ConnectionGUID: +H4OUroYTt+tFwAoWGT40A==
X-CSE-MsgGUID: 4pGe8Va7S8iNILif0rYjwg==
X-IronPort-AV: E=Sophos;i="6.29,138,1794898800"; d="scan'208";a="72788376"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
 by naesa06out.arrow.com with ESMTP; 31 Dec 2026 03:58:16 -0700
Received: from AHMCPU1888.localdomain ([172.25.5.100]) by
 eicahmirelay01.einfochips.com with Microsoft SMTPSVC(10.0.20348.1); 
 Thu, 31 Dec 2026 16:28:15 +0530
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 16:28:13 +0530
Message-Id: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginalArrivalTime: 31 Dec 2026 10:58:15.0823 (UTC)
 FILETIME=[D63651F0:01DD9915]
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 31 Dec 2026 14:08:57 +0100
Subject: [LTP] [PATCH 0/2] shell: Use mkfs.ntfs for ntfs3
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
tst_supported_fs lists ntfs3 when the kernel supports it and mkfs.ntfs
exists, because the C library maps ntfs3 to mkfs.ntfs both in the
has_mkfs() check and in tst_mkfs_(). The shell code was not updated and
still runs mkfs.ntfs3, which does not exist.

This breaks shell tests on systems with CONFIG_NTFS3_FS and ntfs-3g
installed:

- TST_ALL_FILESYSTEMS=1 shell tests (e.g. df01.sh) exit with TCONF
  "'mkfs.ntfs3' not found" when they reach ntfs3, which also skips
  the filesystems after it (tmpfs).
- zram01.sh calls mkfs.$fs directly and fails with TFAIL/TBROK in
  zram_makefs().

Patch 1 maps ntfs3 to mkfs.ntfs in the shell tst_mkfs(), mirroring the
C tst_mkfs_(). Patch 2 does the same in zram01.sh, keeping ntfs3 in the
log messages. In both cases the filesystem is still mounted with
"-t ntfs3", so the kernel ntfs3 driver is what gets tested.

Pinkesh Vaghela (2):
  tst_test.sh: Use mkfs.ntfs for ntfs3 in tst_mkfs()
  zram01.sh: Use mkfs.ntfs for ntfs3

 testcases/kernel/device-drivers/zram/zram01.sh | 7 +++++--
 testcases/lib/tst_test.sh                      | 2 ++
 2 files changed, 7 insertions(+), 2 deletions(-)

-- 
2.34.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
