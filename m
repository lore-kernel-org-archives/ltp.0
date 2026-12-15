Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDC1606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 14:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=qi+ael7A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gleckPpS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797344604; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=LZWzCUaq08//CapUixCzvyAW3y1ruwDlvtSHUxQzq7U=;
 b=qi+ael7A+SSqTZebKvC8hbtzzmogLKr7TpPSSC1hViYjpW4KXwjti3+ryeiA64ucVUDNm
 R9Yoa9WDldVL88wp685Djen8+CkDnb3NBmwohn2yZ9Dz00INBWKewEbyDJHK8fNbfTPGjNT
 N/nowcUT6DlPiTxBvfLQYFzdgf2QY2o=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6E8CE3EA4A6
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 15:23:24 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B81A23EA4A1
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:22:48 +0100 (CET)
Received: from mail-oa1-x46.google.com (mail-oa1-x46.google.com
 [IPv6:2001:4860:4864:20::46])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 7452510001DE
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:22:48 +0100 (CET)
Received: by mail-oa1-x46.google.com with SMTP id
 586e51a60fabf-4ba0e4ca606so522407fac.2
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 06:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797344567; x=1797949367; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xirfiCkqm+FoV0dH9fXHBaEImnTioTimEqfhedbG+DA=;
 b=gleckPpSHcEjKmlfrVeS+bXfkp6KicHV6zUU620yatCMMMXf+qeR6MIzabL5mjiGP4
 7/XZxiZdx1uEUWsJD68rc1V6+oLGKYfWZCFGUq8wVz7rXOK/26xyixkqDzG0GkcChLGb
 sZvjaJkBswzFhGyYYA2tnf9oK/j1gXI9uw/ZWwP2HH63avZ2MuVC7/uy1d3iL2Ya5DAz
 cjb2XvqLlhl6At8q+0kLUVpX4VB5SPJLi/cxLzgJYZ4yMJkYENBYKlkIEzZE1TNsAv1+
 kGgrADax+pNHTIok9cjc4/W4cCc31wxFhalU54MFaAZ/pbGy6Cv1nW1iV1P9drbPnbb2
 LIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344567; x=1797949367;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xirfiCkqm+FoV0dH9fXHBaEImnTioTimEqfhedbG+DA=;
 b=gmm3h4cfmTkzZ3E3fUOrh1oj3J/6G6gp4X6n+46SHsXIqKoVH0yiXT2fyvLDSqRqin
 ZceJuInLLkD+L29BrgoBNMIZSDYDRgCGOxp8Uf1HmQK7ADZmGG/87jpG15QiAa0XEXsf
 qd7tvQHsXAl43G7EYydakgCZe5Jpms/YZ2LKcuFawk5t3i9tuEh2j/mzUPYrG13GTueU
 7N1xivtCAJOW9R2CeS+fU2HKSIfCT/mc1vL8l7TUzkyTvE+ROUL2jBmqAJlnxr2f/G9Q
 m8FxGRhTzQABUE4AP6kl8cIQ6vRjF0SgA1ur2GRJRR5XKpsokjxpsPukJoht+QW2eviZ
 A8MA==
X-Gm-Message-State: APuU4Z/lbrCKxP35xnj0773pnXqX6kYgBf3Tr3P+1Jna5Eu4sJb9ZSCh
 g78tmEpNuzRw+MEsSeQhbCoXAG+STW6BBeZls4ehvn3nUJh1u5BaiCzs/r9eJ1xsTfUbN/sXSAV
 IErV8npyxvMRAC4TUaHz1zuEWtcuuYXC6S8izcd/DhsVX/J1ogwKpM5yeT5rnaoSJHQp3dvGZDr
 HSwJIN4osr6+NQw9p0gA+mAJ91GA==
X-Received: from jabda20.prod.google.com
 ([2002:a05:6638:4a54:b0:624:2147:95b0])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1381:b0:71b:817f:63ac
 with SMTP id 006d021491bc7-71c621cbf14mr8283148eaf.6.1797344566638; Tue, 15
 Dec 2026 06:22:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:22:43 +0000
In-Reply-To: <20261116142240.3153725-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261116142240.3153725-1-wakel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215142243.2912465-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2 0/2] msync04,
 pipe2_04: Support kernel/userspace page size mismatch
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

Gentle ping on this follow-up v2 series before the year-end break:
https://patchwork.kernel.org/project/ltp/list/?series=1212846

Please let me know if you have any feedback or questions.

Thanks,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
