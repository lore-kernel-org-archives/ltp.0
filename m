Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78690606A32E
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N6spXxtr
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 328263E8DFF
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 20:38:48 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 118C23C2ABE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:07 +0100 (CET)
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 7E5571400763
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:06 +0100 (CET)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6aa77d4d968so425289a12.0
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797622686; x=1798227486; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BTZjirhK5VCyq6ZuFSEuvSaXzdLVTMUHxEzovfzo1dA=;
 b=N6spXxtr5D3JvalzQ4qVVau2P5pMjDcDYhocBrlKWPPqhqSH36AZr+Lmame5R8zP5j
 jMmE+bi3wIiuNiFHh9pYNJ2b6dc5qNn+CTpBzGhIArUkiK5jpskELWMyCgAPZY2in/Xs
 JGFwXFatgTkcbMlXRK1sSW8WyR0UXjJKRMl/xOqRkbnrDK96Eae1PIem7lf4r2TCZFJb
 s17Rn9sQbU5KHjRsilaJpS6Hrrxlm8H51AKlb3MhU6nsJ8vIaWET0Pn4wMp1ChwFU+3v
 XCxCBm5bRnymXVKUI6NAz8sbhShOM1vn0H34Qc/RjjVCVkhbszpbMRtjc66WLWurd5ru
 UdpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797622686; x=1798227486;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BTZjirhK5VCyq6ZuFSEuvSaXzdLVTMUHxEzovfzo1dA=;
 b=Oc4ZbGYo3K49F6zapw2ybpw8sSOJDsb90lmagYLlQCZ+RrlNd6N79erW8eTKjTO0Uu
 ZLRdV8pcTqEVx3d521Y4CPO2cc3o42jkWH25xj+jlcsPRYcRE7J2j4vItsBYD6L6+F+U
 K1TTXeQfk5HIf6nbgKNSrcxKGZHf+fHXhDQwTRC4kRCkYnCGwItPob4DhAVSNe5pLq12
 IMkuq0ZdiwVxGrokt6dk2bM15PnNIlprjHn3pEHQAld1VsVzG9TTRuw6M1SxXBlx7FKs
 btEhk+ydeYNJ+sSaakDt1BKCDAb2E+m1L0o6fuNjxRhS0NZDdfso6DlP11PXqK3UUGw+
 j71A==
X-Gm-Message-State: AB4q+uFTuD6Z0haSLwZQH2iGOj/esMHkOxNKZHYsBGTat8eaebURAWH0
 sFJR5UBtIU/Xa4yQMw4gAsT/qdSgnRr1Ga7RibHqtJAhCMToRmJCGsa1uNAB9Nv86jDIA25FRks
 G8bCi
X-Gm-Gg: AZFdTZeCnKTJ1cEDMqGZACmAHYHGBy8b0Jvr9D+87t20LwAQA3zH7uVOUAX3w7T5i+w
 96K+gR1YUSic8LMa+gZDz2jdsveB1SzKpL+tzDabRGuUPhVXV/kyRYLMJ7tLt8wBzIBL3IL05wU
 dhdTzPCRWNQCzscWmkMyoA6BJPF4tKYBNFoUoCDJ554o4EwAuLk2DjPNi+f8J7vt8BsNBKtMuk2
 UsCyOv2Tb1a2xp/6j+Dfu3oyA2XyC6/CMLTMLWK5B1GVy8fRpu9/gCxr9p90wTBSzFFIMjaxuYk
 zVk2Yi4CA7rwm67nWoyL1DFm+58jHjyJ1Hf665PAjWzj6Qw1yKymFn1GN3mtfO8TxbCqbDtyp31
 NIVuMj4oy51WLVF7sN/lRhLUqHcYmjubDeR5/gVaM6sSPUpF9pHy0jlrR9GxEY4+ujwhnS3zu8I
 M1EQMY/QlPDKVUCyK1M4ezU+1SDiSp8wviCIfaoQSJirIfs1nVus9zTK9Hvi3cYXlhOpKvANitp
 0MBdKU/jsXz7gFy0PaRzsNp5w1DgScqmt7H9bRn9OrwhCJSC5NgtsfS2e7ymhZXdQSVW7Mdu9tU
 EJAGWJf+6KhTpsq7yudYGciXpvRBo8mn5KTwn3infCfaPzjEv3k/6e3ChtWcJYm0FtlJleuWuNn
 7V+8cFdaeeg==
X-Received: by 2002:a05:6402:c51c:20b0:6b4:28d7:7b63 with SMTP id
 4fb4d7f45d1cf-6cb2ed46742mr4267947a12.0.1797622685859; 
 Fri, 18 Dec 2026 11:38:05 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c9b89630bcsm2912166a12.23.2026.12.18.11.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:38:05 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: ltp@lists.linux.it,
	pvorel@suse.cz,
	chrubis@suse.cz
Date: Fri, 18 Dec 2026 20:37:58 +0100
Message-ID: <20261218193800.277497-3-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218193800.277497-1-anders.roxell@linaro.org>
References: <20261218193800.277497-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v4 2/4] openposix: Remove the .args files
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

Only the two mqueues_multi_send_rev tests used them, and they now use
one thread by default. Remove the files and the code in run-tests.sh
that reads them.

Suggested-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
---
 testcases/open_posix_testsuite/bin/run-tests.sh                 | 2 +-
 .../stress/mqueues/mqueues_multi_send_rev_1.args                | 1 -
 .../stress/mqueues/mqueues_multi_send_rev_2.args                | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)
 delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args
 delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args

diff --git a/testcases/open_posix_testsuite/bin/run-tests.sh b/testcases/open_posix_testsuite/bin/run-tests.sh
index c2fddcf53733..a2b628273120 100755
--- a/testcases/open_posix_testsuite/bin/run-tests.sh
+++ b/testcases/open_posix_testsuite/bin/run-tests.sh
@@ -46,7 +46,7 @@ run_test() {
 
 	complog=$(basename $testname).log.$$
 
-	sh -c "$SCRIPT_DIR/t0 $TIMEOUT_VAL ./$1 $(cat ./$(echo "$1" | sed 's,\.[^\.]*,,').args 2>/dev/null)" > $complog 2>&1
+	sh -c "$SCRIPT_DIR/t0 $TIMEOUT_VAL ./$1" > $complog 2>&1
 
 	ret_code=$?
 
diff --git a/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args b/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args
deleted file mode 100644
index d00491fd7e5b..000000000000
--- a/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args
+++ /dev/null
@@ -1 +0,0 @@
-1
diff --git a/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args b/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args
deleted file mode 100644
index d00491fd7e5b..000000000000
--- a/testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args
+++ /dev/null
@@ -1 +0,0 @@
-1
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
