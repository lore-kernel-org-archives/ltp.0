Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8567F606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FzTvLpB+
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 1A6AB3E9222
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 20:39:01 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2FF073E8E2B
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:08 +0100 (CET)
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 6C40B1400763
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:07 +0100 (CET)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6c413d32a29so365116a12.1
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797622687; x=1798227487; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7FPjan0SQjwI1T0LGKnj48vHsy4gW3ShLCPs0EOWCPk=;
 b=FzTvLpB+Rm9eEfMENLPTzBz3zFkDQWmGPr9YfdnFmMX+jL6/inSnTMqIqF5P2WPxz8
 RkASAeRWH7v3Q6RV2rycoSjdtzqhTJYp+OaJJSPuK50+dcfe/i3INZyqwX8F4Sn8bK6F
 OVtixOjxdY41P5rPJpthG81YlIm11ZmsA+LUNvQA5QSXfGJ6liitVd9PKnECZ1Y5AamF
 YhPKNKCygPEs+ghIZGzo31Hqzn09cZTSn2aJWeNLjgllNqaj3ihVUEkrgyf3+FbVDHKJ
 mgFgXd8lPyCntqPP2xcShDQwxpB+xgPEC4H+wnMB0kIk54tmtUPdOrVKoS47CzxN26xD
 SWlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797622687; x=1798227487;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7FPjan0SQjwI1T0LGKnj48vHsy4gW3ShLCPs0EOWCPk=;
 b=CBOHZ5094IeH5/iz/SZfSBzQdMB4z1tRzAcFAndqa+mjjLp36FzHp0YY9n7082+1MC
 sA9Mqu712vEmGrZizx9VLfR8U6kOgYYF1s4PZyfRyhegaW31q8khfygxIoZW6ephMLRQ
 tHh/6UcMuSrok5mp1o4GHE5ia1W95CP3CpMWfB6/K63U+fOY0JSeVtme9SKCu4fGOT/C
 eiA98ainUc9HSzbo/cRoNbQDgWAHQpXZvK9yFamRvB6La6bmeg/QEPDkDyR9Yj2fwUHa
 9ibFj+IRf4vRD9hOjWHtZ2FYOGbSk2vtCfU4HFKaEqw1OYHalgXytvApCW98U8N+sQz7
 OSIw==
X-Gm-Message-State: AB4q+uFMD1dzhv9wVYnchSv0lOwr9I+BdiauCGmvnTyEvGrHuj6YvDD2
 Aoc5ziD+KnyBzzyeNpLZseJddfVO7HKDEjb+RMg20DTezFcyfVYrv3JqdSY+HNuAOGnx/wu3PAd
 5mwts
X-Gm-Gg: AZFdTZdG3JjJRqs+fDAJlb3rb6hmZtzoRFuv18e5bl7Cx8yBwFhZXzH5lXuxjj09Poz
 NlxzsSwY3bKHo1r1NBHc7FmJ2pMIqvaC40z0CGAnNp3z+TmerPaFcBSByZGdeZUIkMdn+G98ntp
 3EOXteI6Juc3nY5UGZxJQoHiNxsITNyALqaOiGDvSvSQMYNioY+5MsIvrylUKoHcdq54x9Vx5XF
 bD7sl3dJ01cPFBYNPv5VvDXrXSmCXrlEBCJBdvsNAYkjRr4FD+YygAXrNHpz7y//gijGVnji/zC
 9nhgx17qJSKhkpF6TFIAWrpVpg2du7oMELkl4njHLbRKY7VtamvIZBb38ZRkTjILxTNC4ZQCwKX
 soHvV9qeXc+8utDKm/l9EYSnT21uhUoaDdLsnAMVytp+bwkmfPCCVUWHpvq2x9px/bpPR8VZPbD
 8/XSQgrOtHk+BbBp5mFJ/hLeljR2Mbe9i2XsmzlKZsED4lTX9lC8BRBqmj5sxhqCQHDDq5BZG+N
 FnPXWF0YW9unKJoxwaRjcr7zS3DHPdN0ZOJMW3Y/hG8vjfau/urT0Wj/zeiN53Wf9YHfa1UJeE7
 /P+lMSvol/bShk36MDkbHhaXBhVu9+9jk6fVCv/YUcIZA3zRu/d0Ci7j+fu2dEUGGRaUSWSCDgF
 G7lZbQ6fjCg==
X-Received: by 2002:a17:907:1044:b0:c56:2fc8:4fd0 with SMTP id
 a640c23a62f3a-c56a36e3480mr531531066b.4.1797622686751; 
 Fri, 18 Dec 2026 11:38:06 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ecf3ccsm289149466b.56.2026.12.18.11.38.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:38:06 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: ltp@lists.linux.it,
	pvorel@suse.cz,
	chrubis@suse.cz
Date: Fri, 18 Dec 2026 20:37:59 +0100
Message-ID: <20261218193800.277497-4-anders.roxell@linaro.org>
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
Subject: [LTP] [PATCH v4 3/4] openposix: Rebuild run.sh when the Makefile
 changes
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

run.sh has no prerequisites, so it keeps an old list of tests after
tests are added or removed. Only make clean fixes it.

Make run.sh depend on the Makefile that lists the tests.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
---
 testcases/open_posix_testsuite/scripts/generate-makefiles.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
index 1c12a456cc41..b9df91e14b62 100755
--- a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
+++ b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
@@ -200,7 +200,7 @@ EOF
 
 	if ! grep -q '^run.sh' "$makefile.3"; then
 		cat >> "$makefile.3" <<EOF
-run.sh:
+run.sh: Makefile
 	@echo '#!/bin/sh' > \$@
 	@echo "\$(top_srcdir)/bin/run-tests.sh \$(subdir) \$(INSTALL_TARGETS)" >> \$@
 	@chmod +x run.sh
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
