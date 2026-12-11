Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C50606A325
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 21:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQ+rNwq+
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A9C0D3E9E07
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 22:35:47 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E599D3E6E5E
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 22:35:30 +0100 (CET)
Received: from mail-pj2-x00.google.com (mail-pj2-x00.google.com
 [IPv6:2607:f8b0:4864:39::])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 9047B100035A
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 22:35:30 +0100 (CET)
Received: by mail-pj2-x00.google.com with SMTP id
 98e67ed59e1d1-3b8af9b3a7eso539849a91.0
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797024929; x=1797629729; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1GetOPO6o6TmrtE4FmbF8kBDu/16JWuLuH5weXSSwU8=;
 b=UQ+rNwq+WvPVh1ocFtk/Frl5AVrG2zK/MMqQAzeoZIOxF/BcZz1UL/JporqyBbyRPi
 vZkcU8eANYflx4oM2Ifaud8MkZyQhFwE4w92XDJNnXG3RstxAXIUHc6R6rw5+HolzjON
 Q+FlDoJZ1jxZW6Y74Mp28lq/QJfQTJsN9DVs01yj7WfSzGca3zevkoR+66W4LeYq71lD
 OnDCyFZMwRfy3JZivNv0/srX1eFyUS3ljqD25IipYOBy422XN/NqfnS4+7uJXqGS9lY7
 HhfEVke9k2j98H01XBqytxopeqeenak29SGD2HLLIm5RoWtYzqF9eN4BEVzpGzX3kkVM
 28Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797024929; x=1797629729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1GetOPO6o6TmrtE4FmbF8kBDu/16JWuLuH5weXSSwU8=;
 b=DMcoGFAuVpiYG/6uH4vGfA+x60iH/3aE8kbBEVf+zmjhKPFKsUOEQJ91KGKoo0GBIw
 /zoESmTCE1F4T5NzYuUq8YSC4R8dN2pFX8PURkYjYu0nlbD1PhwDTSsJ3NJjg/GvXUYq
 VJI8rxoh4H5u/UFk6KG+fjq9ZOPk8Olm91ozidY8UC+zi3qtSorG3J33f5XOuqqmFd3v
 7SPtyxsvFm83SeoMB4ya2CXUrVJKm1zoDxDExwRcTQMS+10bXeM9hXCYYGh6GsniUuTs
 eELe7Q9cpIafgDVx23fHXH38Am2thylvpInr3D1mXZsMwxGglTv3IEq8z2BHt6Lkc7Jl
 dAHw==
X-Gm-Message-State: AB4q+uHM41ZgZhbyj6hYmhOasE97/KpZ1mQpYtVqV1u7yjedzifI6Jdb
 Q9xjsZYGwgIzT8j1U3ADiVWYrYpk/M3MAYOvEshZDhgQm+0DvJQBDnMg
X-Gm-Gg: AZFdTZeh8zDh886HllS6NqGG10qOUaeXoWsjLYAV4kNnAtIY7Oo+3b2+Yc8OaLyF6Kt
 cdKlvz0cOU9mBsfTkeldorFVEqJMTGrZF+kO+Z2HLUT6EFjbu16XgoFnFa39GM5Uxwl1VAgeOZ2
 l+L3bKd+dY5XcOvd8K2dQcecf/ba/QyOSU3ubLqbFhLmJ7REs0uCpGfKH+NPIE85jyA7LTpoSpF
 t/c7HMZer8eKS9vh9I+LISAPb9xOOBlAwAgaL5kDgUYyyrm6wHcMTgx2SYJEI+dxOdQrwYV/Jeu
 8EmrZoJLBMBR0rDeShmhXODLfhv37YaVKgQkopsETKmGQiN+/NhhmkKazRjclXffInZWGga4efw
 jkTvSO+TEt9iW37Z51mInaceWYlnnCWNA/PClgifcIFqbXttFwY8FK8Qc82nIt+NC64IqWzLAWe
 1Tw0ERhkVLMZTL9j7wO/A7ViBOKbmoTxV2ft2s5xf9AGVIUE268qVp/JI3gjirv80UW3kqScpFP
 U0xB+m4IT42+3EHE7OX7Bw+cBdxESm5Ue4VWq5eSit1GC3e2+TdK8hna4IDtY1YrE9AqxhgEz+x
 tuhMDHkWZtlF8tknjRAZcx5FFXuEN+bgV9yflbGer4fEDEjV3ryT8xGt3HBixhPF2RHXVTJFw4s
 L6kPdBqJNgJIrG9rPQxZ0Cw0IO6EWfIkF5SUMywYx0JsspK95QVPKqc0JgUVZ73A=
X-Received: by 2002:a17:90b:4d8e:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b8ba69510fmr3121031a91.19.1797024928829; 
 Fri, 11 Dec 2026 13:35:28 -0800 (PST)
Received: from
 runnervm5g69j.glrq1rdqa5xe1ouxzfqpnlwu5c.xx.internal.cloudapp.net
 ([20.64.157.187]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm5469302a91.6.2026.12.11.13.35.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:35:28 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Stephen Bertram <sbertram@redhat.com>
Date: Fri, 11 Dec 2026 21:35:27 +0000
Message-ID: <20261211213527.4864-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211193817.1350186-1-sbertram@redhat.com>
References: <20261211193817.1350186-1-sbertram@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] memfd_create01: Reject F_SEAL_EXEC over a writable mapping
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

Hi Stephen,

On Fri Dec 11, 2026, Stephen Bertram wrote:
> memfd_create01: Reject F_SEAL_EXEC over a writable mapping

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
