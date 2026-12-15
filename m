Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F012606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 07:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=hPStZYOW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Gs9XoY5g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797320899; h=date : to :
 message-id : references : mime-version : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=Blah3RRa2dDyyw5r2eQDEjSnzW3xflkrNlAjWCAYCvg=;
 b=hPStZYOW85gyqkk0mrZNaEFfq9bMpik0+x3orR3hu5H42OLRaqAs9E2uDjH+RWsk1SCXp
 DoxRVn21GBVd7EwhalApkM1ncA69hVYxcX5EK78z6/jAWvY3mJ6sAm/bWRN14/D3iUFbrE8
 B4dU12KCNluziJeCpHMvC4csP9zW/Pk=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 7D6573E8E88
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 08:48:19 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C19623E8E6E
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 08:47:58 +0100 (CET)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 85077200347
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 08:47:57 +0100 (CET)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so3557475e9.2
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 23:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797320877; x=1797925677; darn=lists.linux.it;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rj6ZJE6wtKN/2PGw0tK3cAnLkNob/jIsfzMup+DEvh4=;
 b=Gs9XoY5gsKY0hQw+FltPmRgC4i7mp/8sXn/Kg+B7DJebTzTteNCg+YH00RYJ+PfMQ1
 J9LHvq6VtIeRKZ90qeLq+QRTblZdIvjnVKQVznSY8WEROjeusAl+OKxf3AXSstLDSK0c
 scrqCymWoEpYkITBu1ep8T01UHcNRGz2DEKEQUWxTkTJ7jFhordTUC3EhnKb7Hl40pKE
 A98xIDjIQk3IUBcDiWBEND55XllfOQfiOzOQSopAOMNwGOvDOUPe64gb+oQnFQjsqpAw
 G68jzkNQEnNUZzwWoXmtuspZkSkHBcN57efOAvl2jyjODFkAoVhZi4/97cep0BdtvjaI
 IQ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320877; x=1797925677;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rj6ZJE6wtKN/2PGw0tK3cAnLkNob/jIsfzMup+DEvh4=;
 b=dPyTPLv7ty4WgxG1/jNSlco3bwM/W+UnvOj+nz3ndy37vWQQtC1uH2SoQQWqjrMKPt
 YezDsN/mE+mLAk114D8Q2cO02qLV89qkLbyc2VNKnm9ACj9XN0lcMzwzdVmZ8mcwVtid
 EdxPbYQTurg2fOLzL+hpQF90+Zk3VrgCU7PP/a0GaLzrbL18PSvbvnFkQP29hssESddR
 ypSNewymJZ4dwUrCEA1vaNsfFe50YQPFJsJbCxunQdDaVPLTkM51Ex03T+eA6I8lnrrf
 JKhMUgLZSKOHCGNVVB/htYiaCF5OGRIfvI1/+qmaFcxMPyljiE3Z3/bqLhlBAQh0hymq
 5u3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGuDMRBGzqIqgTWOlkztOd/mIyO8+qJs+dMdfqnFTjZLSfVfFpXs1mB1QKkjiDc8OlWen0=@lists.linux.it
X-Gm-Message-State: APuU4Z8+2WPUkFZqrvmmxT5wwaUE9CGZMumAq5TEWF1jiRDyW77x+glY
 uJbX7s0ZoLXXNgEEr2FE7rMXdDa+CS17yGUCHJqOcbDw0DnuV5JwZFZXwuscJO37ug==
X-Gm-Gg: AZFdTZcItfuRhzsmQvE2Wmo4TQZThvMYsLuNGqlXOolupeB4Xk8tOY0nn/A5obZCeW6
 o+vtLAP3Rg2Kxk1esQ0Uj88nigQljyCMKx8K7vjYg50/Qb6NaKgbRpRBgJgiZyqDsGkqu1fvr7D
 g6kxN0KTLISY0jYBlXGgRUbavpDpWpKkhVU3CQKGz6llS2lrpLHJbjGfSj87SDVlpu8kKl1sQ4E
 3d9DYiXx0PAqQGedIL9S6n/KkT063TTim5F46HzP42rJpcdTGcuvqsf+0Ky/mIaG4eva8BHsc1x
 TRrSZtFwJn9wXx8Zy+9JNVo2dBmEHsvFpuTnG355epWY9J481gr875Cbpv6CWWLiz+bTgykzt31
 Ax16WHdcudD4NbFV/1ZLa757M7rjrwrZuv/huIJBs4I87mFgMu901kFGnyZ08CDDNiiHG1tersl
 hf4/9DN07MkHxMyBS9W5427oRAEw8DA7pFagEwxIQ5Hi2XBcgPgRpmONNZfpLIL1lzV6EohyzZA
 k6SmmuG6fYH2rs1hmSL0zpoR9zRQoWmZ402vwZUSu3MQKdg5BpKI3BnY93NH+7yyybAkRcqb0o0
 VL3qayrd2xlRPO5GLwQK42vxpQ1/1c5597Nqf7/B2AEENru7n4uUmeD1xckChpdqRFZ+ukZI5Ws
 Lds1qNkphOPcDGzikO8LmtCqqU4/8Mv9PdTvfSufN7PBtYQdwl0FzNyeXLaiAeVM=
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id
 5b1f17b1804b1-4bc368b7d77mr161124835e9.26.1797320876874; 
 Mon, 14 Dec 2026 23:47:56 -0800 (PST)
Received: from autotest-wegao.qe.prg2.suse.org
 ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm47607875e9.2.2026.12.14.23.47.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:47:56 -0800 (PST)
Date: Tue, 15 Dec 2026 07:47:55 +0000
To: Cyril Hrubis <chrubis@suse.cz>
Message-ID: <ayDwq4_AgzwD8qsf@autotest-wegao.qe.prg2.suse.org>
References: <20261121003653.179935-1-bmak@nvidia.com>
 <20261121003653.179935-3-bmak@nvidia.com>
 <awQuj0rKcuvA5ro9@yuki.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <awQuj0rKcuvA5ro9@yuki.lan>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 2/2] tse_swap: Fill swapfile with zeroes on ntfs3
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Cc: Brian Mak <bmak@nvidia.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

On Mon, Nov 23, 2026 at 01:16:15PM +0100, Cyril Hrubis wrote:
> Hi!
> > On ntfs3, fallocate() allocates clusters but does not change the valid
> > data length.
> > 
> > ntfs3 has no ->swap_activate(), so swapon() maps the file with
> > generic_swapfile_activate() and ->bmap(). Since ntfs3 was converted to
> > iomap in v7.0, ntfs_bmap() calls iomap_bmap(), which only returns a
> > block number for IOMAP_MAPPED extents, while ntfs3 reports the range
> > beyond the valid data length as IOMAP_UNWRITTEN. swapon() therefore
> > rejects the file, and swapon01-03 and swapoff01-02 fail on ntfs3 with:
> 
> We had similar bug introduced in exfat code and it was fixed in kernel:
> 
> commit 03a43677ca91e3997355a13b1da6e47329b025e1
> Author: Jan Polensky <japo@linux.ibm.com>
> Date:   Tue Jun 9 18:21:49 2026 +0900
> 
>     exfat: add swap_activate support
> 
>     Commit 07d67f3e9083 ("exfat: add iomap buffered I/O support")
>     converted exfat buffered I/O to iomap, but did not add a
>     .swap_activate handler to the address_space_operations.
> 
> Hence I assume this is a kernel bug.
Sent kernel patch:
https://lore.kernel.org/all/20261215072904.15855-1-wegao@suse.com/
> 
> -- 
> Cyril Hrubis
> chrubis@suse.cz
> 
> -- 
> Mailing list info: https://lists.linux.it/listinfo/ltp

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
