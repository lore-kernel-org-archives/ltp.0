Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC9C606A333
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HZjMoxhW
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C80AC3E9AD7
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 20:38:21 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 95B5D3C2ABE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:05 +0100 (CET)
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id CE404200AC8
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:04 +0100 (CET)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6c3c3003d22so335723a12.3
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797622684; x=1798227484; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ggW4OHsS9q2RkcFufwugnTvQXFRneJO/w1yxLXDTsso=;
 b=HZjMoxhWnVHzNFpRe7qfS0nwzfGHPXLCUiG9JNIGUY2Nt4dA2fFPHA3+97CPhZozS0
 gOV4qnP6WwhAWm1yKCeftofq17xfuWC/h+0z2jlqurIUw9L0E0Ujtc2oDMYp8OlvWuoh
 5WU3j9yELcqY8b49dHxH8v2cNFriLQpS/EBXpCkgVW63ub8JiU9wQZLdJqLVwtsNSgd4
 RY59g9bYrOG/GAL6nvffjPGrVkG0siwK2PfDr8VMnWsBcanl+EB83BmPApDQu36BD38q
 VFf8C8DupwD+OtCSAtGWXwfzXmMG4TtRZK+CNw/wv3M9OhxNB+mB45jOqmxe3u4vAgmo
 5lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797622684; x=1798227484;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ggW4OHsS9q2RkcFufwugnTvQXFRneJO/w1yxLXDTsso=;
 b=Gr6Gxsp2+vxns6PVyAfjEX4fq2qcINNB7foWvqd4UlhAba2dqNlGJ60qWdw1EyPJCn
 D7ZVVetyocOpbx0vd2gQzuckTvEvXMWDg8ZJfNaUxlMgzJplXGUDKsL+m9Ob1aJICTI7
 Ze4GJCSq2BH8et6cPO7IMDJQTUvLwG9ycxUHG/MsWUU/LZnYOfIiYy/ZXkB2tnMQFj73
 FKlpQQE6aRlcGV7B2IF+knSSahOjaFSdAHAUo6o48sSoFxry4gIU8VIhCWD2t6zMsSHK
 FafkViFa3hEP4+6ccJeLSg5uYUjRIOCiV7Ql6HKrMEdGNUmNjDSv7XpxYZDu9FrIOXpe
 LoRA==
X-Gm-Message-State: AB4q+uHT2e821TiFtEaxqnOxM+0IRV0YEEzD7D/O1VxLqUkoyZVxCmmk
 vc7si0uOt9pfwgXUgmZCKqr1dQVXNhe/feZGi6tYH1CuyjG0Sz41Re8m43HbSeTlf5SQaSsEX6T
 6DMGf
X-Gm-Gg: AZFdTZfCiTF+b6vWpIb5vLNl7v47bkmhR71CTG3XWOfRHoQbABtI4T+oPQOX3XdMmRK
 iWZAHvsTxeZ402F2Mo5Z/o/ZCGQ5LoFy6CIcBmeom/04YmKjydHMAke88EcBNwx+Fw+Qu7xMu6N
 CAvVMhs0RoxGnFVoqA7Db5GftAityTpmCkGK/LsAajOycVc2e94wR2pjzrcisSUdUYBqNu6r0lG
 laHELTnBD/zC/+2dvrbZJSXOC5K6S6j2+y++Lcb5+GMnRaVecN+f7K1k/0Ad8rDhghlL/wwAQ4f
 su13O3YeK2tLBzgrjP19HqzFd/bDR8VOq4FL91P7WYsNcgVZDZkNSf9RxpP5Z3XbkUGXEpRc6ER
 ENv2s25NOIQTPmEX4oXlgjk/QncCOFOGqT+Vr0NxUF0Qbs8Xp5ryKgTNXJqnGwrwklZuMllu4lQ
 2fzJIu6+5O1Mozdk1/GEAs7GkolB9g7aMfa5vpB3nBNl3J8XZvw63vbdiT5gd3hnE4qixazD4yP
 OAqfQJvOvVjF2JTFfHY4FA19AZ44264c/ObcBFDKtu1n+ZRLZ1iqxTEF4TZvaCdgDnvVEDzkxw2
 BNfztVkATeNGGv7sshwZG5jUVIOO6NGiZDyp7OqZ5L8KYCWn092GSnkI7vqG/3zXiWyWQndyTGw
 J7LnSVRstBA==
X-Received: by 2002:a05:6402:c295:b0:6bc:ab23:7000 with SMTP id
 4fb4d7f45d1cf-6cb31bef9b9mr3402923a12.1.1797622684139; 
 Fri, 18 Dec 2026 11:38:04 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805c1d950sm4246942a12.21.2026.12.18.11.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:38:03 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: ltp@lists.linux.it,
	pvorel@suse.cz,
	chrubis@suse.cz
Date: Fri, 18 Dec 2026 20:37:56 +0100
Message-ID: <20261218193800.277497-1-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v4 0/4] openposix: Run the Open POSIX tests with kirk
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

Hi,

There are no runtest files for the Open POSIX tests, so kirk can not
run them.

Patch 1 and 2 make the mqueues_multi_send_rev tests use one thread by
default and remove the .args files. Patch 3 rebuilds run.sh when the
Makefile changes. Patch 4 adds the runtest files and a small wrapper
that maps the Open POSIX exit codes to the LTP ones.

Changes in v4:
- generate-makefiles.sh writes the runtest files, so drop
  generate-runtest.sh. (Cyril)
- A test that failed to build is now in the runtest file and shows as
  broken in kirk. Before, it was left out.
- Add Petr's Reviewed-by to patch 1-3.

Changes in v3:
- Use one thread by default and remove the .args files, instead of
  installing them. (Petr)
- New patch: rebuild run.sh when the Makefile changes.

Changes in v2:
- Take the list of tests from the installed run.sh files. (LTP AI
  Reviewer)

The wrapper does not use t0 like run-tests.sh, so a hung test is
stopped by the kirk timeout and not after 300 seconds.

Tested with kirk on qemu-arm64: 1735 tests, 1694 pass, 40 TCONF and
1 fail (pthread_rwlock_unlock_3-1). Same as in v3.

v3: https://lore.kernel.org/ltp/20261125210933.2913177-1-anders.roxell@linaro.org/
v2: https://lore.kernel.org/ltp/20261104225051.402911-1-anders.roxell@linaro.org/
v1: https://lore.kernel.org/ltp/20261023123436.1274448-1-anders.roxell@linaro.org/

Cheers,
Anders

Anders Roxell (4):
  openposix: mqueues: Use one thread by default
  openposix: Remove the .args files
  openposix: Rebuild run.sh when the Makefile changes
  openposix: Add runtest files for kirk

 testcases/open_posix_testsuite/.gitignore     |  1 +
 testcases/open_posix_testsuite/Makefile       |  8 ++++-
 testcases/open_posix_testsuite/bin/Makefile   |  7 ++++-
 .../open_posix_testsuite/bin/openposix_run.sh | 30 +++++++++++++++++++
 .../open_posix_testsuite/bin/run-tests.sh     |  2 +-
 .../include/mk/config.mk.in                   |  3 ++
 .../scripts/generate-makefiles.sh             | 11 ++++++-
 .../mqueues/mqueues_multi_send_rev_1.args     |  1 -
 .../mqueues/mqueues_multi_send_rev_2.args     |  1 -
 .../stress/mqueues/multi_send_rev_1.c         |  8 +++--
 .../stress/mqueues/multi_send_rev_2.c         |  8 +++--
 11 files changed, 68 insertions(+), 12 deletions(-)
 create mode 100755 testcases/open_posix_testsuite/bin/openposix_run.sh
 delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args
 delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args


base-commit: 49b93e956e3a6fe4d894c7267e07e8b41f509304
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
