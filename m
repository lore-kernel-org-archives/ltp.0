Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EAB606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 04:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x59xiZYt
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A27AA3E9E18
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 05:02:59 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4B9433E6B82
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 05:02:44 +0100 (CET)
Received: from mail-dy2-x08.google.com (mail-dy2-x08.google.com
 [IPv6:2607:f8b0:4864:36::8])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id DFE0A6008B8
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 05:02:43 +0100 (CET)
Received: by mail-dy2-x08.google.com with SMTP id
 5a478bee46e88-3678f64d078so415179eec.1
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 20:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796961762; x=1797566562; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rQHiP5EErC+rxB8lEaPGffy0tR/D4GztBHWXoqV/bM8=;
 b=x59xiZYtQR3OAi4n5spSp//qGIrxL3+lgsFkest9B7eAKxN8F6ntLeqQaKpwju/9t5
 lLpO6NAmpUWHKFMWKzeNWWpUDh0+c6vBpHlJIIpS7Qs3rnHz4GmmB9LSEl64sQP4mEQy
 7ANRHD0FtL6r3NVv7UhkjXKcsD+1nx0abchcErCvZ/0u0MhndKoTl3WW+cHuczZYHrr1
 5eXTqLk7we2lVqvragjEBdWpRmNs/nIcMu4kYUE9qEUO75Gtocvzd35sKAslM8Eo0fTX
 9hACzYR9tJe+XjTRXxjkjzMtt4Yagg+Nk/iLTbbMlWu8bBsG17TML0lCJFJgrckftK//
 RSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961762; x=1797566562;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQHiP5EErC+rxB8lEaPGffy0tR/D4GztBHWXoqV/bM8=;
 b=oTj/QSzS83QNIghQvWwqgwrpS+TervXK5gzgqsp4/q2/v1hm5eED+u4aLr/3s7n+KW
 sM1KJ3gpZ8TFvuaiiFAV2BFMH52dNjx7i6xrluJ4JykQGJRcmZJdpbUdaFcOkxURr1eV
 4zaeSN56hiwIf7FeZsA0YyMkDb2JNgkLkJRG2sEPMotP0qlfC6t05F9O7RPqaUJ2FKjt
 3+CA+j+Sh4W3xHS9otVb0JOKwHASz3ryx8x4vObS0VImrZsx2Wws5/fGld7SVIrSvdOH
 TSqP1E9Ig+qZyf74NeJb9Dmi8zvtptZQvBbz0lpFw7zlnvI3SIgGRDXbt1FkLmTXcYJl
 bw+w==
X-Gm-Message-State: APuU4Z+V9Lpg42N7YoRnBBkNoWskebxlHuE3bm8mfZWCKINdpXY+xIY2
 N0vvei2zg06J9G2/1NJcJIcjWIZcWHW69hiK20k8d0zrzZS84Q/9ax4u
X-Gm-Gg: AZFdTZeNIhjs+VkGIOLwEjYymxAM8Ywq9DdmfAGzg1vcN/vPnkv2bMZEwxFxIE6ap7U
 jkr3VZQFEe595tuimWOGvoZRb7EgJCm/Xg+YFUFLTsl2HzbZSztHPGAPLNwLCc94Bs/BSCw+Abx
 qLdJjPGID6mBqzi202/mEoVg+lHTH2kU7Iu293o5zxaL5abH/Vg8W8fPHKaLqPyvkLmgMWoJ3J8
 UY/apcWC58Ok9E25HZe+5AwDWthHTuuv/O40d8LghT28nbxQYsRWp6w0FV4ui7oBb+NFR25nw5t
 1Fqwaat++5tRSivjLYKf1E6dkMWNp1sKvHPrL4UvibBLk0uPhNmdWn3VFzbq9Xgq90WErGhvTwB
 8oadw9BqQWmb/ScEqoPfgtQMknRUYlDvlLMis3k/zWFjFoIRdFEqkzmDxGZSLtGpqiCWPHocf+G
 iTzteyhJ4Juz08RbdcXXfCJQIOsuWcMWc8vclwULjX9sZ5Zm4rHkcLtzSoGZ4Y6uHTMffRJalwN
 7tWmI2FdWkef//uowAOAEAQGP9A2f3cDKOVNd6l1ipuHGFlR3LhTcdveSdSK6SuM51ekPNFxinz
 dMCd812gWT9PJrWhJ9dZs8i1rumVvoTgq6P3ggPS+I+RjvOpfvZwR+rQQZt1OrMEh/TTB4Foljv
 f48RLM1aDxaTCk2biOtgZ8o2q700sBgwS1KUL3VZuajJ2suG9QoIXcPoOuTkxAqbCk9Jn5kuZTW
 3AtTdvQw==
X-Received: by 2002:a05:7300:8ba9:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-389e35a6591mr1436274eec.8.1796961762059; 
 Thu, 10 Dec 2026 20:02:42 -0800 (PST)
Received: from
 runnervm5g69j.mmyymna3gsrefchfnzjluokthe.dx.internal.cloudapp.net
 ([68.220.63.2]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77f760asm1285145eec.29.2026.12.10.20.02.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:02:41 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Martin Doucha <mdoucha@suse.cz>
Date: Fri, 11 Dec 2026 04:02:39 +0000
Message-ID: <20261211040239.5277-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210155250.47587-1-mdoucha@suse.cz>
References: <20261210155250.47587-1-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] pids.sh: Use waitpid to wait for detached subprocesses
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Martin,

On Thu Dec 10 16:52:21 2026 +0100, Martin Doucha <mdoucha@suse.cz> wrote:
> pids.sh: Use waitpid to wait for detached subprocesses

--- [PATCH 2/2] ---

>  cleanup()
>  {
> +	for path in $(find "$testpath" -type d); do
> +		stop_pids_tasks_path "$path"
> +	done
> +
>  	killall -9 pids_task2 >/dev/null 2>&1
>  	killall -9 pids_task1 >/dev/null 2>&1

If setup() exits early in cgroup_require before testpath is initialized,
find "$testpath" -type d runs with an empty path and prints an error. Also,
tst_cgctl cleanup only removes $testpath itself, so if case7, case8, or
case9 exits early after creating $testpath/child*, cgroup_cleanup will still
fail unless those subdirectories are removed first. Guard the loop with
[ -d "$testpath" ] and rmdir the child directories after stopping their
tasks.

Verdict - Needs revision

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
