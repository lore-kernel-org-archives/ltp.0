Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5D0606A321
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 14:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=VazHp3Jg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IBctAkdh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797345111; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=p0gvOW3px1bNfTpQz1jezM/daJOoY5Nti5Lzg4b+C34=;
 b=VazHp3JgQwJag9JV+FZZfd3La/j1HEqMRLdFxPMLY+Mh9XXU9TQCJcIGHbnyt3dl0sIvz
 1MC+/K0jONN8gjuvIHfkgPjIHcNHVrU1OHxlGMUl130cc2tdxGERvUfsKrbmitEBq387B57
 KsJCCrhAI4j0FWMzSgUD92VcrVKMwNs=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B3CD83EA4A1
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 15:31:51 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E0ECD3E8E8E
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:31:32 +0100 (CET)
Received: from mail-oo1-xc46.google.com (mail-oo1-xc46.google.com
 [IPv6:2607:f8b0:4864:20::c46])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 78F9E6001E0
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:31:32 +0100 (CET)
Received: by mail-oo1-xc46.google.com with SMTP id
 006d021491bc7-71addb06a78so1032580eaf.3
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 06:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797345091; x=1797949891; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i1Bvhb+tvmKecef47GpUFuo1pnJuD6uUyVjKkxLe3qU=;
 b=IBctAkdhmIpwpJbk9UixrEZTMnT/yZoOashHvDCKyrzgHjHVvwhQKoO628SiBOZ9Xt
 7x4LmkijVSvWXtTlHfGOyANVwRZ4Ybov4AyUAbAE8wfPIroEyuWR+W7L+Li+1Xh9unVd
 l2OX567tJS7u4TxVQPOLUm+mWMylBYv7OD6zCuvvpkw+AxxVrKyepwYatC3t9cnlffj6
 /0LHAuvvJqKK1rGulZ+vOKTnEXk6DlgdjQMDtiIOaZLN0OSLVp/MsozWchz6LSRmC+NH
 Ler4e9DefsaeVEXfhWD9+NFQcZF6shu471DNGdiF8687rAg7wyl5PRtjN9edn/qVsLIn
 0e6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345091; x=1797949891;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i1Bvhb+tvmKecef47GpUFuo1pnJuD6uUyVjKkxLe3qU=;
 b=CB2c2YCJKtTq+Js3sy7sThNMJ+8PflMX4KtGqOE1D5BykDCXTtyY3qT2MQXV3jI+JG
 vwETE3KWAzI7P+xmTHPe3ULBJwa59Xb/aOlyNO+VWZxsp5/5oQalh5DoCDyp2dZPhFY3
 PlUSNSmzVaPcqWFtFZrVIfgIEwtiYnOur0iaCjxolOnHF1/6XTV2Xb+ucciWWK6mv100
 CQOEvBueuSl1n4E7GC/Oo7P+/MdeL6InNEyGyCtAXbU7prp7r5BiGsvAn874tEg+xU0k
 n+M/vLUc2iUiU6zOQK98bHQ8Flruba5/aVAuNE+QG8LtGoLKSPy4kSJv9rRZPLjpGwBX
 KvlA==
X-Gm-Message-State: APuU4Z/MAOcBz1EirGW8P0R440SJ1X+PQPVesgKPxKavfH4o0Rs46hSH
 i4iqdj8I8kQDBTBdqFhiYamkyyg/4Sf8r7zL+8ORB9uTxx7DwqvP7UwNZ5lLSVLld+2PPvN7QJs
 ixKl2waRZzVWtKz2QsMqUI6Tgb8xNXs7SEeZvM3S76QcncnuYuzSQPciSi5QnIhZAtDLsbykEh9
 tt79JrX7Da9PW6mStfabkaph5uAQ==
X-Received: from jajj24-n2.prod.google.com
 ([2002:a05:6639:198:20b0:624:7c64:5767])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f032:b0:71b:7e03:9d25
 with SMTP id 006d021491bc7-71dfa176d49mr2055126eaf.43.1797345090765; Tue, 15
 Dec 2026 06:31:30 -0800 (PST)
Date: Tue, 15 Dec 2026 14:31:25 +0000
In-Reply-To: <20261116063153.2343830-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261116063153.2343830-1-wakel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215143125.2949036-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] clock_gettime04: Retry on transient preemption
 delays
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
Cc: Li Wang <liwang@redhat.com>, Wake Liu <wakel@google.com>,
 Viresh Kumar <viresh.kumar@linaro.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi all,

A gentle ping on this patch. It has been about four weeks without
review comments, and all 18 Patchwork CI checks are green.

Could someone please take a look when convenient? Thanks!

Best regards,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
