Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF65606A31D
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 08:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lH3bEk7g
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id D20533E9AEA
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 09:21:04 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 45D1B3E2A41
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 09:20:48 +0100 (CET)
Received: from mail-qk2-x0b.google.com (mail-qk2-x0b.google.com
 [IPv6:2607:f8b0:4864:34::b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id E7E621400C6C
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 09:20:47 +0100 (CET)
Received: by mail-qk2-x0b.google.com with SMTP id
 af79cd13be357-93f1c16a058so198856685a.1
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 00:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797236447; x=1797841247; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3c8YinkawUjRp4m/LM/Hx9dNnUrZaNgt4z3954GW+CY=;
 b=lH3bEk7g/Ozh0Q3FOD21eLHFLsxTY+q/+7sEISM16yXqD9pAv5dkrvkdPZV9iZCK7T
 ruB29uFFjICh0OJS25rhjluEX9WSQyqwuTP+6s+PZI4rhf26tfTGXWb0wCmwiBzN/cOL
 9n0KANraXZT5/92TSVXrzz2uqmNtSpiBCmW2HI+CFvM5K067qa+TLBtAwpbCaZp4xykL
 JDemOlRXwFs+DD13DcUO6GWlCbrk/USX0XpQdGRc9xz/3yIDSNv/LKObni3QniOlZiia
 2TDPV4PnrnRjuPMcYDR6fOC1B/xtLJoicBLZKr40yM4IR95al/7OEf/QuizNkzIvE+8a
 tdTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797236447; x=1797841247;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3c8YinkawUjRp4m/LM/Hx9dNnUrZaNgt4z3954GW+CY=;
 b=J4+t9PU5F26vE4QFUoYK4EWXoEJktg39d+LohJJ5Bu9/sDE00Jmc5Q/LjXlluYy0Wb
 mE8lWxcpeOy7nsJyhiGT4njnfGH+c3XG9e/opUXdtpflMtDkKJGnIZnA+UNBHbk3lW9Z
 ZD2kMU64JcfY59nMgtL8G8h9q3JnzguUZuhHtWSnCcX/ViiEO/ybVBrlIImW8UA8WGxw
 7g9C+f1LWHnUX9u3Y4nyqV8uaTXyXUax4WXuYfpXhjlyswCNxk9rIhw90jhqmwYM9I3b
 v8Yv+IRgIcwqRelt1c4bps9MvcM0ieKNpzvSGFeGXJgP8zsJgt6YzP4uIyH35ZjssHC0
 iYMQ==
X-Gm-Message-State: APuU4Z/ssqPCFDDWL59QI6m4ujwE+9uBqoTC72q2CVNfIY3OYkidt5w3
 fIcdUCk8UDU8RpMwq8jKId04VJ7Ou3qbTjfejy3+jwtMzXQzLs8j/CBs
X-Gm-Gg: AZFdTZeNO1HVoO9MPPo3hM30Z6xIZmMisR+JadG/CQcXiPFlA2UmU2w9fD8RrRQ1BZv
 Lkq21eIJ3evIa78N+J8YLRk7Y6FPnIAp7hDe96kDtQKY97E7D3YsWq1MZNjS96jonUcnxbmGQog
 gcx3Ps2J2WRrAdEpFhzMaP6DIigH5UB6V8ZfrmpKMipnw/vH9v0JTCReFhZYZmHVJlPbHnUI6VA
 Q3lMDbnVDB5yu+Ft9VJLC+oDr9T0D4fhJ8+b7tQJVOD1Ro2KVpBkg0SBbVEgR2q52YzDjrofphp
 MhrvphFAnUdgeeLxfR66VyBdcn5CdmFFD1VvttFxF/AWsD6nICFfzpUhknd8GA1M32wEyV5qBd/
 Zb2i0BVwmVYzQCm2PlGxUITyGifpMxyAO/XsVdJrxkCzSSUFvH0H+Od484zKIRgD4eJksDtmiBC
 2aSEbWDg2NWWl+r2me5vo0ghIddgLxtbUA0v3VwAFKRg86b9NKSm0x1P1uj7f3ZVfClEn6o/XUe
 hR9NRJuOpsq+PFwkfaR9Y5NouzpUPTBH7Kd4juY1FljpfQNUMxTqtbQvBMykoB1gw9zDGGb5O9Z
 KQfZM4WpwuVW6KjM7IJ3sLailntgUya29ZCe92W/Jw2lo+fiQnrB033YmDQTGqBTCj5BK/0A/yz
 RtsXJHopHiOR6cT1Yn44zB9kv6sI56GRrIK3NdTmTfsKM+zowdoixZIfWbzaKwfSwezwb4xwyWv
 ZPHFhQH/LN
X-Received: by 2002:a05:620a:25cd:b0:949:5e26:e92c with SMTP id
 af79cd13be357-94afdf4e24dmr1227219785a.72.1797236446704; 
 Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from
 runnervm5g69j.hk4rerhorxlebcqzusea32m0le.cx.internal.cloudapp.net
 ([20.161.85.130]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407c64a28sm30758586d6.34.2026.12.14.00.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 00:20:46 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wei Gao <wegao@suse.com>
Date: Mon, 14 Dec 2026 08:20:45 +0000
Message-ID: <20261214082045.4275-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214015120.14848-1-wegao@suse.com>
References: <20261214015120.14848-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] landlock08: Fix sporadic EADDRINUSE failures and port
 endianness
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

Hi Wei,

On Mon Dec 14, 2026, Wei Gao wrote:
> landlock08: Fix sporadic EADDRINUSE failures and port endianness

Verdict - Reviewed

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
