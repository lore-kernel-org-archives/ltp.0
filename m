Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B6606A31A
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 21:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIaCeo/E
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A9D7C3E6055
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 22:53:11 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 129F93CBDC4
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:52:56 +0100 (CET)
Received: from mail-pj2-x06.google.com (mail-pj2-x06.google.com
 [IPv6:2607:f8b0:4864:39::6])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id A20B7600684
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:52:55 +0100 (CET)
Received: by mail-pj2-x06.google.com with SMTP id
 98e67ed59e1d1-3b56fd1ac34so80389a91.1
 for <ltp@lists.linux.it>; Wed, 09 Dec 2026 13:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853174; x=1797457974; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=po39gfyyRCITe0tFx4LREKpvF5uSjwZCuC3lJtTJsDY=;
 b=wIaCeo/EGEW67dU7WXSqBSvb2PS5DUEKyg1fxr+cT97m/uZ6CBj6ti8E40I5Gg8pgQ
 KIJ2ZcxVD2Nh0rM2mZ1qWOENajSHidE6y95M1VoAixKttnPU4yFvzz6fALCRXHqNB7s1
 MEKLKZ2CEPbfiaRvxIp9aEPU++fkAdmXNy8+3fcykeeOUj93hXPDQS03F7yKMTV019ml
 nXFA9aleLhGT9v4rUKxBHaaCexCpdrGfjUcOhfL1vyId1WBYUJ0DHb/lGimoOHqK9L7t
 Xuntm6KXSrlBHqHF6ixV7paYlmyZ6b0jhjRRMHSuTGLRF/CfFDzSKwO9pPqhxLrafwwK
 48FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853174; x=1797457974;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=po39gfyyRCITe0tFx4LREKpvF5uSjwZCuC3lJtTJsDY=;
 b=Gec/7UE/HqqzPgyUt/80vqZYpBaMsWZ/c0RzAomfl7+s2PSzN+RklvBHufJf7sHrKY
 xgOtPC0OMrSvgr2EzRnxyW2tISdGExL17vQkq16T9SlDHMTxAb4jfI9OWPei0x2ykozO
 CwXp1aBMDsl6FfULVTfwTLEFb6O02JrFCIsujOTh6dITk6t5/x0KZqQBayye5640ufgs
 qQ3lSVOyBA1uBuP4G+0blKPHZmjWTgZEl/PjL4a7sc6MWheggYn5mwtyg3VVqEOizBLC
 w7lDsi+HBcIsMgQbRZxQ5q8txxrbzhlOBn2N3YvN/Ytr6mozRRq99mel1CkpZbG2J0U6
 shrg==
X-Gm-Message-State: AB4q+uHwZQxwkMV/mqutGw2/23EEQ/lPN/ogp1pnlCUGYzKjD+QL+eAQ
 TpkmY6G2oU1STnTqVQyfKhNF9kmqng5tkIus81ce32G47G7+MJfHdV/3
X-Gm-Gg: AZFdTZerxRY3Fq3tSjRR+NMjt2ilqWuvYLCm0tiSXee1+Y16YcZ0jB+/FIGjtwU5K4N
 xFmS2NnHz/Wu8IIeVg/s+5GneDFqrvS8e8SYzBBM97TYUov1DU3fjvdp4T5DZnJzMvllTQAnFbx
 LFSnVKxt3tz/5tcLXVmxpLFk5NkA9Ng8ffSOVGKHmTAAPVhMrSPSnexSNWOZJ/wxqoiMDKGtPr6
 2jEOBWlK76dw/ywJeWCLWWfwSm7xMxwVxCW00ZPuMoLOWMKXyKXdmJs84sctMjs8Wvh20W4pqbm
 9TNIUZS2iJtODGF5Ezh3iYc7/LoL9Ils/uIfQhig423HKrD7sJmVqUyC3w3a8RxdoT9ehXQDPUI
 ZUg2rQXflxg7BAT/n8ASs9aXPTM+2kjGCu4nO8LSzG0kFR3v9qI/Qe/60IPTEjF1nRgUiwN0dSz
 vpnFMb+uy+Ovt3rnLywTvmrGkSNcCHINmMwZMPPoGN5IesXWHVXqhThaLNpWqwvm1ZEFZiNsbIC
 hdruhlcCJTWaroIQI0yu6d2PUpxC2Qycb+mgDPyomsrrOB7QVUgcTJMz5ncjMzqtMoBh/LlUN8q
 GXoWOen3LGCX5Lv2ou0MDt+EpgWPVIwIZ0v3JqdHNlcGrtP8C4RiYaG+Wd/ZQeshbpanbEw9sKh
 cihnAN807f3gQ1lKywXDtzEAbKkkr3mlu4FuXN6KZ
X-Received: by 2002:a17:90b:3d4e:b0:3b0:a757:e370 with SMTP id
 98e67ed59e1d1-3b89d162276mr377192a91.42.1796853173966; 
 Wed, 09 Dec 2026 13:52:53 -0800 (PST)
Received: from
 runnervm5g69j.4ig13sp5bzye1ikfdjg1o52cqa.xx.internal.cloudapp.net
 ([4.246.94.172]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a0558614sm284176a91.12.2026.12.09.13.52.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:52:53 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Martin Doucha <mdoucha@suse.cz>
Date: Wed,  9 Dec 2026 21:52:52 +0000
Message-ID: <20261209215252.4219-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209162445.40887-2-mdoucha@suse.cz>
References: <20261209162445.40887-2-mdoucha@suse.cz>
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
Subject: Re: [LTP] pids.sh: Fix cleanup race condition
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

On Wed Dec 9 17:24:40 2026 +0100, Martin Doucha <mdoucha@suse.cz> wrote:
> pids.sh: Fix cleanup race condition

>  cleanup()
>  {
> -	killall -9 pids_task2 >/dev/null 2>&1
> -	killall -9 pids_task1 >/dev/null 2>&1
> +	killall -9 -w pids_task2 >/dev/null 2>&1
> +	killall -9 -w pids_task1 >/dev/null 2>&1
>  
>  	cgroup_cleanup
>  }

In case9(), pids_task1 "$testpath/child1/$task_list" forks an orphaned child
that is not a child of the test shell, so "wait $i" in stop_pids_tasks_path()
returns immediately and "rmdir $testpath/child$i" still races with the
exiting process before cleanup() runs. If that rmdir fails (or if case7,
case8, or case9 exits early), "$testpath"/child* is left behind and
cgroup_cleanup still fails because child cgroups remain. Run
"killall -9 -w pids_task1 >/dev/null 2>&1" in stop_pids_tasks_path() as
well, and remove "$testpath"/child* in cleanup() before cgroup_cleanup.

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
