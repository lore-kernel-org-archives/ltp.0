Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816D7606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 14:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=aLkqdBBK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxQdT8xT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797344586; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=3FlMa4D8ZxSGGQL8QWCH0Yl+rOh/tpuPJoj+XsbuQRk=;
 b=aLkqdBBKr/n95j9IuZVmpK8tzAzi01j7G4MCVTyUrHR9xmOZlsYYwU71Jvh0WBMWNzRzn
 xrIcAfrinrQ3Z5KLqfrS3y7uyFLvF300XjgLmuawjm3j1julYhvITgISffCgxP8hjRH7UxS
 AZAnABirxQ0fPpMdKJe5j/cCq+qESRw=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DA2C43EA4A1
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 15:23:06 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 55A083E8E8E
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:22:45 +0100 (CET)
Received: from mail-oi1-x248.google.com (mail-oi1-x248.google.com
 [IPv6:2607:f8b0:4864:20::248])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id F21B960025F
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:22:44 +0100 (CET)
Received: by mail-oi1-x248.google.com with SMTP id
 5614622812f47-5804a635d4eso496682b6e.2
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 06:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797344563; x=1797949363; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=chB0N1XajPk5GKoeiD0vXabgDby+2JYALhseNNXY4c4=;
 b=FxQdT8xTy9S9eMvBjAnxM3GUL5WP3tlJPJhpJJtZ4vUCRBrQ5didADcFdyy8q64R8h
 RO06hn9o806BgjK2YQ9VPhcZOBJEPQC0SdBGkJKwjTcThZ7hTeQUeufSCbhgYYeQHz9K
 +4JFZzme6I/0bj3LXf6gqUTKBvuFj+E+Q5uICHLOTbcffxpj088wXpfTjgbdL53x5G4I
 yrcR6L/pNxKGy3qTLmrBcZ74eA9sGC6/K3+KwOC/GAIDrl8tgcPSkdunZWD2jlyVganX
 HAqwpzDs+RwCTnnv5K8Cxn6H1eKM5h+kPa7PTcMlMHIR1HcPjczDFdihi4UipJnRaL3Q
 3uFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344563; x=1797949363;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=chB0N1XajPk5GKoeiD0vXabgDby+2JYALhseNNXY4c4=;
 b=mj3F40mlelHMwLRfOOxVbTvhf/fXD/hRt0g45SCckDd+t33LLstYrcjzJHRSziyhwR
 tJjfUwCYJUGgpLsOOx8Ygz2FCrTrzuEaVhm4lb9tUnmzA4WgiHBXVB/8RB+3v9LvYXi7
 e6eChp9aoqoedzucyZjvgTuctbiUKjyj2zs2TEiwHkS15E+QU/HjstB1SPeU4h9KZjTw
 iBT3LKJ1o7ec0SLNGqrXQEfzYrTZxRRJHFoJFuXIPffYAg0/KXVwFOuzo9Ct+FuAgwNa
 PLcMWsBhcab6OVrWGIJk2n2s5kWIVGdS78h11zPsuew1w6eb2hrzkczQJODdU4vrcufo
 MeoA==
X-Gm-Message-State: APuU4Z//KoqUbXj7QFX4i5jVmoLWWgeDvN9Zw9w+YFFkNMedO/LrKSeW
 WK0ven2SnP8JQFtlGCv9mLXc0xFB7wWyEiCtdWjETGxTS0fFAJskrsi4YGOeS6Xi7Zq9Kax2Z66
 DhaFbrTdJWJ2yJ4hJF2SGe1UhfpwIY46G+/9GwE741iDx3XRzeR9WF+B6hrKbLAK1EkzpV54n2t
 7dObpczNRdCRKFuAPBRCHmZQtvLg==
X-Received: from oicuj16-n1.prod.google.com
 ([2002:a05:6809:22d0:10b0:57e:8f1c:d9c])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a14:b0:53a:88c6:96c8
 with SMTP id 5614622812f47-580407f8205mr1855253b6e.55.1797344563079; Tue, 15
 Dec 2026 06:22:43 -0800 (PST)
Date: Tue, 15 Dec 2026 14:22:35 +0000
In-Reply-To: <20261116142206.3151308-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261116142206.3151308-1-wakel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215142235.2911764-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2 0/4] Don't derive kernel granularities from
 getpagesize()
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
Cc: Wake Liu <wakel@google.com>, Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril, Petr, Li,

Gentle ping on this v2 series before the year-end break:
https://patchwork.kernel.org/project/ltp/list/?series=1212845

Please let me know if you have any feedback or questions.

Thanks,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
