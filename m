Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD12C606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=droMNNwn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bicB718A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960491; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=pFjT7XapvNg153Tkk0BC2KFcyQjXsmzMRB74k8ozWE0=;
 b=droMNNwne0K6Jk3/v2IB3gsRRSjHwoV2dqJfm285V7et+P/l0+7LidVJu0JP7sOR/W68Y
 A3hehwJQyJ+8CZs+4FGUUHdA7H4Jxo0DAPMcItTEfEfZ4QULhRnqzeApcvI51yF27KM/OOJ
 QFNJ/46q447K+1bFYZhgILDIt3tbCR4=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 95DE03EC6F4
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:28:11 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 798F23EAB21
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:42 +0100 (CET)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com
 [IPv6:2607:f8b0:4864:20::1345])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 1DF7610007C0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:42 +0100 (CET)
Received: by mail-dy1-x1345.google.com with SMTP id
 5a478bee46e88-33713e5e6daso998737eec.0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943240; x=1798548040; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=90EiDy9j6FjXeRug3KuW5nmLZzUKtAn19pydr3jjXks=;
 b=bicB718A5rPIX2XIsOO5uge9TKCH9ugNGxCuOr6njslJdFBg75Tn8IWGJQdeHfw8HN
 zN/211nc8IeLOX0sWre3ljnOR41tW2vqgtIkkWNp3UjGNZg4be1XlChasFUKbkZF7Ggf
 P2xe8yXe7UV4X0U9l4WdZ06fgT8kcLCpnzSEbZT66MGQ9brHdiM8KRYOwrNi9BZQ6oSa
 6RBjs1jAkxXdn1n1nGdeCbXJSGinxm36nF3GyVKor5syy91+ZAM4VnutOAaLLwWiYCwo
 pHoUcXsK/02s9b89t75XJrPs8VnPzimxksULK1phsbkeKg/uHr4Qcng+5IMYrqGnuatX
 BNUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943240; x=1798548040;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=90EiDy9j6FjXeRug3KuW5nmLZzUKtAn19pydr3jjXks=;
 b=Sg4ni0Thih89vMHCn9AqwIbxqoGyOyUZtJujT8Ku30oxAkcqy00lhjiML1yP8rtBdW
 L2uPEGU8+rIGMMjRH6Ezkd7AGAa0m+XHTijiLOnN/PcDWkrKGr+r3D8C/NyXF7NTT2sl
 2iCYSDmTRBjb3j1R8xKL01w6jdIibrYRr69rTh5XwAUMzDOItlz+xHVFJxJc5WhbZdwD
 E5xBoWIBxC2IE/fYq/oHgMIAMz0KPokBuPKTKuuTdy3ij8PInBXWdkfiQR8nP7XHCZI1
 Ywu8Rd8rFd8O0TRTeRpXjuZ5vD6fofwaza64FI3ADVIC0xmQbLWnBHZ/gwh9qIiwrV0s
 YcnQ==
X-Gm-Message-State: AB4q+uEPF8ncJzFJZqgrm2e8JR1CgQc6GdNjbAXxHVMBL9/PTUO0Svbm
 aIJ+0mWMDJ9khpzbc+zB/XrGgGMoLnarKPEb8ig46g7Qsqa3l7oG9+Al5hB3doIukWJR2xhXl92
 0+9PweYD2jmDolflvbJEvZLz4ZokMiHiq90+ybP3zfaLFrfyOB0avojUnignQ8NLiHvvlrGrnm6
 3Ah4Mj6DLXAnLj9su+y768UAjP4H5WGgsbOvOPPx8FNK6TUJLpux8bOFYEJA==
X-Received: from dycam3.prod.google.com ([2002:a05:7300:fc03:b0:38a:4f11:169b])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id
 5a478bee46e88-38b145b529amr2362516eec.0.1797943239898; 
 Tue, 22 Dec 2026 04:40:39 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:32 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-7-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 6/8] lsm_set_self_attr01: Fix E2BIG bound and ctx_size
 calculation
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Kalesh Singh via ltp <ltp@lists.linux.it>
Reply-To: Kalesh Singh <kaleshsingh@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Wake Liu <wakel@google.com>,
 Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

lsm_set_self_attr01 derives both ctx_size and ctx_size_big from
sysconf(_SC_PAGESIZE), which breaks under mismatched or large page
sizes. When kernel PAGE_SIZE exceeds _SC_PAGESIZE, _SC_PAGESIZE + 1
bypasses the E2BIG check in security_setselfattr(); conversely, when
_SC_PAGESIZE exceeds LSM_CTX_SIZE_DEFAULT (4128 bytes, such as on 16K
or 64K kernels), passing ctx_size = _SC_PAGESIZE overruns the guarded
ctx buffer and fails with EFAULT instead of exercising the intended
error path. In addition, setup() only checks ret < 0 after
lsm_get_self_attr(), which leaves ctx_size zero if no context is
returned, and run() only checks == -1 so an EFAULT on the oversized
case would pass even if E2BIG were broken.

Read the current LSM context into ctx_orig with size
LSM_CTX_SIZE_DEFAULT, fail setup() when ret <= 0 or ctx_orig->len is
smaller than struct lsm_ctx, and set ctx_size to ctx_orig->len. Set
ctx_size_big to tst_kernel_page_size() + 1 and assert E2BIG explicitly
for that test case with TST_EXP_FAIL().

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 .../kernel/syscalls/lsm/lsm_set_self_attr01.c | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/testcases/kernel/syscalls/lsm/lsm_set_self_attr01.c b/testcases/kernel/syscalls/lsm/lsm_set_self_attr01.c
index cde9c2e70..e33ef1955 100644
--- a/testcases/kernel/syscalls/lsm/lsm_set_self_attr01.c
+++ b/testcases/kernel/syscalls/lsm/lsm_set_self_attr01.c
@@ -16,13 +16,13 @@ static struct lsm_ctx *ctx_null;
 static uint32_t ctx_size;
 static uint32_t ctx_size_small;
 static uint32_t ctx_size_big;
-static uint32_t page_size;
 
 static struct tcase {
 	uint32_t attr;
 	struct lsm_ctx **ctx;
 	uint32_t *size;
 	uint32_t flags;
+	int exp_errno;
 	char *msg;
 } tcases[] = {
 	{
@@ -41,6 +41,7 @@ static struct tcase {
 		.attr = LSM_ATTR_CURRENT,
 		.ctx = &ctx,
 		.size = &ctx_size_big,
+		.exp_errno = E2BIG,
 		.msg = "size is too big",
 	},
 	{
@@ -67,28 +68,32 @@ static void run(unsigned int n)
 	 */
 	memcpy(ctx, ctx_orig, LSM_CTX_SIZE_DEFAULT);
 
-	ctx_size = page_size;
-	ctx_size_small = 1;
-	ctx_size_big = ctx_size + 1;
-
-	TST_EXP_EXPR(lsm_set_self_attr(
-		tc->attr, *tc->ctx, *tc->size, tc->flags) == -1,
-		"%s", tc->msg);
+	if (tc->exp_errno) {
+		TST_EXP_FAIL(lsm_set_self_attr(
+			tc->attr, *tc->ctx, *tc->size, tc->flags),
+			tc->exp_errno, "%s", tc->msg);
+	} else {
+		TST_EXP_EXPR(lsm_set_self_attr(
+			tc->attr, *tc->ctx, *tc->size, tc->flags) == -1,
+			"%s", tc->msg);
+	}
 }
 
 static void setup(void)
 {
+	uint32_t size = LSM_CTX_SIZE_DEFAULT;
 	int ret;
-	uint32_t size;
 
 	verify_supported_attr_current();
 
-	page_size = SAFE_SYSCONF(_SC_PAGESIZE);
-	size = page_size;
+	ctx_size_small = 1;
+	ctx_size_big = tst_kernel_page_size() + 1;
 
 	ret = lsm_get_self_attr(LSM_ATTR_CURRENT, ctx_orig, &size, 0);
-	if (ret < 0)
+	if (ret <= 0 || ctx_orig->len < sizeof(*ctx_orig))
 		tst_brk(TBROK, "Can't read LSM current attribute");
+
+	ctx_size = ctx_orig->len;
 }
 
 static struct tst_test test = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
