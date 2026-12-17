Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70953606A323
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 15:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=NNprJEq5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuBb73Rv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797519634; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=yGXWB7qbBmC3jYJMhdQhGXLD86Lse7IhddllkE4m4KA=;
 b=NNprJEq5ynNmM8/uX/9cKyB1MjQGMolzJjQnqd7FAWKZzViLQIRVCctAhIZcbkDI51F2Z
 moub6l+Cep32ShrUGbr9hPXUAd29XOdON44IYZ4U6sYLaDvTeIMIxo0QksgUt23dFnFm+pJ
 7anJZqUw2c7DICj6qMWd0ciGd6DpeU8=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E9E263E9C7C
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 16:00:33 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 53AC73EA31E
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:52 +0100 (CET)
Received: from mail-pj1-x1047.google.com (mail-pj1-x1047.google.com
 [IPv6:2607:f8b0:4864:20::1047])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id F26F5200761
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:51 +0100 (CET)
Received: by mail-pj1-x1047.google.com with SMTP id
 98e67ed59e1d1-3b966ac19f5so800964a91.1
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 06:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797519590; x=1798124390; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ksig8yAR0czMYFwxlQLKgemFaAYGZJXvQcqgJO9ok0Q=;
 b=LuBb73RvE72QZBTklrnb4SIRjJ9V9o/bx45l50kL4fc5uuO87dleMD1CZp6d/mBNrw
 zuqJqP1ZG5mNIL2ixdl4TlV2PIVMFyjy1mrixjRZk3lDiSK389+/I6I2kv7k+dM6G33t
 vtpthVwd8TtkDT6t7EAIKAOc8WRETmqBZV/KVcQuG8YpsDaU+TajodfUUezjUC6hPXnp
 iL+6Hsv/kR5uOLn68+a5lEvB3etjw9US78qAmRi9ZDPk2HCXQB7bZhHmc4VWtJXl5kGJ
 ztMhQMpsArBzLcjxN9mFOa1FMJRGkftqqazXfKQ9gObV19k+E6bP/M0gfVCAWjKt478X
 +n5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519590; x=1798124390;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ksig8yAR0czMYFwxlQLKgemFaAYGZJXvQcqgJO9ok0Q=;
 b=AhffGVKi6ABwtkrHoPDleSJsWmuCAP+m+mkL5eN+nGKbMdTj5wkdA2i83nrOyADXOH
 aK422F3B6W47lrZcmpH2UCD+6WDfHpwHZtlhO6RFTQiuF5/HPTlXqIs9X1CQ1frNIfRj
 mbfOGERYDlHCRJ7amlX/ep/ESA6jmHnGl55zr3a3U6049m2NKMeERLUQPN63p9IuT2KD
 Yr2K/u8uQa2x7Dd5YEN0+no6HSozwa09VMHAlEBc13kSvYE6uPju2D3W1aULPNERG7An
 ZbT/CSuchh4/vEX9DBpkYBVrWbtKNgSzBIl6uxgAWnnWPdSBwcotMK+gveTPqUnvO715
 Bb3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGr+CKk6WnJcH4nlLDWcFJN//rgupi5YP/qc6NeL1FPMaslUaItvp/3vUWl3aim6O8LrWs=@lists.linux.it
X-Gm-Message-State: AB4q+uE5DSf6HbG1Dr22mU+bAgAn9c3zyEq4Lfi/u2cVovnpb/My7ylo
 rMnJKKM4tpg4LAzehlHxOsPdaXDgikGwBQV4BqBKJefSVNBWk4wo0cIV/BgG6kUT9AIRRg5fpdH
 yOQ==
X-Received: from pjblb6.prod.google.com ([2002:a17:90b:4a46:b0:3b4:f698:72c4])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3952:b0:3b4:fcba:8c50
 with SMTP id 98e67ed59e1d1-3b97013dd72mr1026461a91.23.1797519590242; Thu, 17
 Dec 2026 06:59:50 -0800 (PST)
Date: Thu, 17 Dec 2026 14:59:46 +0000
In-Reply-To: <20261216124254.76970-2-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216124254.76970-1-pvorel@suse.cz>
 <20261216124254.76970-2-pvorel@suse.cz>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217145947.1774872-1-wakel@google.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 2/2] inode01: Use nr_blocks=8192 for tmpfs
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wake Liu via ltp <ltp@lists.linux.it>
Reply-To: Wake Liu <wakel@google.com>
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

On Wed, Dec 16, 2026 at 01:42:54PM +0100, Petr Vorel wrote:
> Fixes: 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size requirement")
> Reported-by: Wake Liu <wakel@google.com>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

Thanks! Minor: Avinesh was the first to report the 64KB failure after
3c212bef5d11 [1], so you may want to credit him with a Reported-by as
well.

[1] https://lore.kernel.org/ltp/CAGp7zX6g1F04g50OcY9L9JVt0jH7NdtcSPtNXjtYSCs98=y2fA@mail.gmail.com/

Reviewed-by: Wake Liu <wakel@google.com>

Regards,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
