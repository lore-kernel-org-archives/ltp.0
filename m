Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711CD606A320
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 07:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=Qsn6jWMS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bHCSvikG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796024410; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : cc : content-type : content-transfer-encoding : sender :
 from; bh=o84r+4QlrLcLu/DfBpSJuv5VfBLRCd2kq9oHp7jorM8=;
 b=Qsn6jWMSyLqXaZ8ta9w/LmjdJ0uqzfDF1oEF9GA0YbeZJQ2NuJgsAo48rUnOY0QJUnP3H
 qcDWcavvw3/FpGq/t0urFYUqcDilBm3bV1rqOlnUxivU0CNvS4TYOPU5VJT7PZUFVvna3B2
 zNQK6prTWTpCuyaPQHVNFUv142EuNpk=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 9560F3C7FB2
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 08:40:10 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id AE7163C7FB2
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 08:39:49 +0100 (CET)
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 048FF10001AF
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 08:39:48 +0100 (CET)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so6799859f8f.3
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 23:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796024388; x=1796629188; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VhP/raMwQj2EV2zmEt29px55gj97IyB+gpGaXBgN6+8=;
 b=bHCSvikGSeDSPxsJsP3jugV3lYaG8P0kaUEQpiSEJN3zxzIbJO2v8dSGJ0mkEgAiFU
 lkQ0XgHGCMwSIVVF4yLeRaL6ISP1yzYLu1d90A4yLPCh4d2k/RKByYJMSe6vWiCbt2Ne
 MvgVnFwnwkS3x2biBMHBPq11j3pyFjFZpjfskFW7d8rko3CGNLNLt1M+Exo+ctC2OzZX
 L2L7G8HFwVttrdj04l4mTDJMbxpU7ZFgHhvkTmCPU1TN3+AjupKB7sRaXhMwBKy42dk/
 /Jx4u1UETA1kqtDOmKIMWHsWj8K3MgXq/0nee0J7HaMEo5VxApmTqRKvQ30fQbONdfOc
 VMFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024388; x=1796629188;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VhP/raMwQj2EV2zmEt29px55gj97IyB+gpGaXBgN6+8=;
 b=Bkoof1rioFeusV+NmHnHezLZ03KJQaJV3r3sURs/l8gLhMD4GCqgBzCdIAaRUPasaG
 z/n583//MZ7HKCiQstOsLUof/6orBF2AEyzbidfvDWhO6QyK+vLCVXNBq4cIDC1zciUe
 qMKgrbdCjG1W9KTsXTOsszZA3Eu06zoMDbezNFzEq7NYAsi2uED3FEB+wffgz9EZMSVK
 oS50VNo5AyTl3mvThR4p4j66Ui5gR2Amlm/dZSb61bv4sswFrlK+lMaRYlWBaLqij3ZL
 g+aJ3HRndTpn9bFUcDNDP3sN3Nvkdsmx201z9dd3cf+bm6ZlVyoDQR4+cYFahZU+qEgz
 DDXA==
X-Gm-Message-State: APuU4Z8AqaRxupGF4FnY5Aq9JJZGtrX+FPgBApKpQ3B43cBnYIFsws0w
 y+g9vH+/8dgFCkrQoJi/eELKhmqdPBYevJ9iVkv6CuJGg07Ra07HtQeG3rLLMn2C7LiwbTFKSvt
 T3hOutA==
X-Gm-Gg: AZFdTZeTIr9o2C0pTnNWr/gNtB094V/ILPCyAFXGq8CQkZeqYhvaf9yc8LyZrjDN8LS
 gcm3rLQpEoGQrm2MahdaqFU+fFmvLqdGurXnc7H44As9pCJtkZDaVybiXkDd1+5mxsOd6znVUYP
 8946QmWxV125PMK3XlrOBC5vyPEb1GxpMu9164F65HII+B/3TVJpK8HUxZlVMo3JPwq+1Ag4CBi
 VZonrMaEYPLjPJKw+w5n4LQv5XPd6va6q1F37xAeKVzxKSwC6ck6CQonKTedLJ0+fdWaZPW5F9t
 EdOON2QLhe1fEAcctJ4+JD78gHZWMW1kfLRIJgF+hlqRtsMf1nfbwmEQTJbwRVZfGmzk9J12Jjh
 pEQt2Ba6ha3XTysH7OLv3mNDMsldEBQGCV6AYJRPOmLOVsOByuu1aLcuCaaebp4TL0N3HqISP+k
 fzrPjNQuZr6PmrbT8+oS3oi59wRD8OENI4lT68d5vd2/U5XjHV5VuBOe66ebdj9Fh9NC1MjPKwp
 1fqPiV4ddfkmuIPRNarmdjtIGrnouq3AvHsAuNQUalLJu9GtMhWvVr0iwl2N+cz0rDRf5tn4Ooy
 wZ5Nzo6JNn8++dbCTdWqmMlr0Wjv+YgNUkDv+DzP8kqI1DmIqmAsyRDT+sIg7+AtZX/2NhfomGP
 dJP8UjEGLMEEOy8ZkX98uJEvuPpI6rRBPeA==
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id
 ffacd0b85a97d-4abb400bb25mr47746894f8f.36.1796024388343; 
 Sun, 29 Nov 2026 23:39:48 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4b70c05b9desm38360775f8f.54.2026.11.29.23.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:39:48 -0800 (PST)
To: ltp@lists.linux.it
Date: Mon, 30 Nov 2026 07:39:40 +0000
Message-ID: <20261130073943.1827-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v1] swapon04: Verify discarded block delta instead of
 absolute block count
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Cc: Dave Chinner <dgc@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

On filesystems with dynamic speculative preallocation (such as XFS),
writing sequentially to a file causes the filesystem to preallocate
blocks beyond EOF (e.g. allocating 32 MiB / 65408 blocks for a 16 MiB
file) to prevent fragmentation. Since Linux 6.12 commit f1204d96450f
("xfs: only free posteof blocks on first close"), XFS only trims
speculative post-EOF blocks on the first close; subsequent closes
preserve them to avoid fragmentation in repeated open/write/close
workloads unless the file was truncated down (tracked by XFS_ITRUNCATED).

During test execution, if background writeback (kworker flush) runs
while tst_fill_file() writes the 16 MiB data, xfs_vm_writepages()
clears XFS_ITRUNCATED before close() is called. As a result,
xfs_file_release() sees XFS_ITRUNCATED is 0, treats the close as a
subsequent close, and skips removing the post-EOF blocks.

When swapon(SWAP_FLAG_DISCARD) is subsequently invoked, the kernel
discards the 16 MiB swap area, but leaves the extra post-EOF blocks
untouched. Checking an absolute remaining block count
(blocks_after <= max_header_blocks) causes the test to fail
sporadically:

  swapon04.c:170: TFAIL: blocks_after (32648) > max_header_blocks (16)

Neither POSIX nor Linux guarantees that st_blocks matches the written
file size without speculative preallocations or metadata. Asserting an
absolute remaining block count is an invalid filesystem assumption.

Fix this by verifying that the expected swap area was discarded
(blocks_before - blocks_after >= min_discard_blocks), rather than checking
an absolute block count.

Link: https://lore.kernel.org/all/awtR1hscpbpeydnU@dread/
Signed-off-by: Wei Gao <wegao@suse.com>
---
 testcases/kernel/syscalls/swapon/swapon04.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/testcases/kernel/syscalls/swapon/swapon04.c b/testcases/kernel/syscalls/swapon/swapon04.c
index e0d59d042..7d38f2476 100644
--- a/testcases/kernel/syscalls/swapon/swapon04.c
+++ b/testcases/kernel/syscalls/swapon/swapon04.c
@@ -45,7 +45,7 @@ static char loop_dev[PATH_MAX];
 static int loop_dev_id = -1;
 static int loop_attached;
 static int swap_active;
-static size_t max_header_blocks;
+static size_t min_discard_blocks;
 
 static struct tcase {
 	int flags;
@@ -127,8 +127,8 @@ static void setup(void)
 	blk_size = st.st_blksize;
 	alloc_units = page_size > blk_size ? page_size : blk_size;
 
-	/* Minimum 512-byte blocks for 1 page + small tolerance for filesystem metadata */
-	max_header_blocks = (alloc_units / 512) * 2;
+	/* Discard everything except the swap header page and metadata tolerance */
+	min_discard_blocks = (SWAP_SIZE_MB * TST_MB - alloc_units * 2) / 512;
 }
 
 static void verify_swapon(unsigned int n)
@@ -166,10 +166,13 @@ static void verify_swapon(unsigned int n)
 	SAFE_STAT(BACKING_FILE, &st);
 	blocks_after = st.st_blocks;
 
-	if (tc->exp_discard)
-		TST_EXP_LE_LU(blocks_after, max_header_blocks);
-	else
+	if (tc->exp_discard) {
+		blkcnt_t discarded = blocks_before > blocks_after ?
+			blocks_before - blocks_after : 0;
+		TST_EXP_LE_LU(min_discard_blocks, discarded);
+	} else {
 		TST_EXP_EQ_LI(blocks_after, blocks_before);
+	}
 
 	if (swapoff(loop_dev) != 0)
 		tst_brk(TBROK | TERRNO, "swapoff(%s) failed", loop_dev);
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
