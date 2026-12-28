Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE51606A695
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 05:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=Uz9bKJxq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SE/g79WL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798434830; h=date : to :
 message-id : references : mime-version : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=YjFs2OCaww68//NZ5e/JVhfbRAH0a7NYYBACMo5+73M=;
 b=Uz9bKJxqhbJXjO9vTtbiwEhiczgDtN92yxtGW6WSFjyFEw4X0gDIss/BW2Xd7jYqqqia4
 t+kwnZNJ9CmbMBIW1fmj0t+o+8uSQ3f5nBcGLvWZKqZDW1v4ShrX8g1fii+YGPiLb9ShLOs
 2VmtWT6E0Zn032BwWq9yW49ostKMZDw=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6516B3D3E98
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 06:13:50 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3A38E3CAE08
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 06:13:30 +0100 (CET)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 9CDD66001E8
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 06:13:29 +0100 (CET)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso41534255e9.0
 for <ltp@lists.linux.it>; Sun, 27 Dec 2026 21:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798434809; x=1799039609; darn=lists.linux.it;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:to:from:date:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ZdvyAzcP0bP7nWvbnK6YTVG/TEgyW38ZfkvoO3wWAc=;
 b=SE/g79WLMBhp5ooHI2xDPFJrh43z2ppCMSzZSSbCicoWxBNZ/Lb27Wy/NvZjBtr5gz
 BJiynipPMo/fs97s5FL4cXZIeRBxWlCrtvqCrsxKvXY8GoaY99hd9zKfPm9mRK2JBu2a
 WbmvqgmlBwKfUyfulH1mlDfQYs81SIqqDYIZiQZYtFfWB4kKr3vNYCBLKbQNZfGjaCFG
 vxg3sLmglatxSzDXxd8KOSwtYli/DNGPOX+L08ehp0cfWmCZKTmNGCjDqk76JufaS6Gu
 GEZbZJxxiBUNnsrDqrM95cbhr+GPTVlQH+N6AeWb6vJyh2O6d+QmQ9lJWWtEak2QaMk7
 B3JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798434809; x=1799039609;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7ZdvyAzcP0bP7nWvbnK6YTVG/TEgyW38ZfkvoO3wWAc=;
 b=M1kNN6uoOwrQRcWjlQALfL8yks7m0bRot8Mbn9S8tcgRl5Pr3ZjspIj/jOSv84s/4k
 fYupQWudj4h5UG4jWOWdI6a/3xRZ1B4aCbqu29f+1PUL0zod9KO/vs5K1idh7FP9nASF
 JQYIFrj6PlXXKSf50HaxAVUidjsjUu6ZfxaY9pxKKg3O4TJUh6NmmOkoFYut0aBMDvs3
 3BM8nu6g06olS6juh838HVO3R5f287suw98NrmSqY2CgwOKmic9RKpM3CFW0VI2w0k3H
 hJNn2hht/R2jpag0UBhMTsoZJUANZLYsq28SiozRxEGwr/IkdxzTXoIUB3H/ITDKGIJd
 lM4Q==
X-Gm-Message-State: AB4q+uEByJLgf303Q/DB+yXngOZPDbkSu87itptypZLQe9T7mfZePtLJ
 5PtV0yOUQFBMXW2mkSxsgASFPDNROOEYqHuDMWVuZVRaRHqoS3MEVgSvj4hW8rJ8hsZUBHeHVEw
 e3ayFRA==
X-Gm-Gg: AZFdTZfsf8xWP5ln1qArXLfirNViHLKcAZ/deSpGST5utEQikqasIArMwj64hDzcg9o
 8kNCPtCI7zoun/kaPgxfznm7+KuWAjQQoI4s9BMtQouVz0pQoLFVhQzGs0fPXggs7hLOd9FK44v
 id3JWOirxrblNOQ07kfEFQhmQbITtR2jxOBIb4UgZRwxH0w20A2Ul11NCoHO1ZLje/4BX4EmC0n
 KLexggmKk8ulkxFkeanRbTKLLiTterUm0lmYHCBWiax5Hv5oT1Cim06/ECmjq7BbJasf/29oq9K
 7+uT04cW0IXz7NWXVBlRD1gNR4/M/AikIzbtwAM8cLDH19tjugcE5pWaofif9NOci1cQhPncRO2
 9tv9GpGO859u77Zw99tglYaIchQ+o5inIoysDvJj2k2DwfNA4Izqfblp8cGMRwe/pkD022IxWE+
 9GxAXZn7ePExD6HzzGtxcbbNZMm2J2zNEfD9ehcixDYfX8rtm03ZrOaVYqRNpwP7KYyt2XC84yp
 0yHMXZR3O5EgpNiG3OEZLLiJCRE3ADBQuIdFVPzkPADIg8jIT4Qe6KhuVzrPMkErbZIepYy5PbA
 1U9/kjv48lKE+iJsBdxDlMhPMem8Cc/2icWp51ySFJOt7UDhyIcXRMCehw7lC7elvVyStFbTbFp
 EEW3PFUEtZmIhtdl8taUfCcZEQucsGTTn6v05wVBsFOKl2L2MYz1oCnCp+QQNVCG+uZ0ZzyTcR7
 Y7tnD33YK0
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id
 5b1f17b1804b1-4bdcf8b5e12mr278316925e9.17.1798434809039; 
 Sun, 27 Dec 2026 21:13:29 -0800 (PST)
Received: from autotest-wegao.qe.prg2.suse.org
 ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm665331255e9.3.2026.12.27.21.13.28
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:13:28 -0800 (PST)
Date: Mon, 28 Dec 2026 05:13:27 +0000
To: ltp@lists.linux.it
Message-ID: <azHv91eYxaSEtymr@autotest-wegao.qe.prg2.suse.org>
References: <20261224022759.2726-1-wegao@suse.com>
 <20261228023502.14437-1-wegao@suse.com>
 <azHaoCA-Us6xCjr3@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <azHaoCA-Us6xCjr3@linux.dev>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] tst_mkfs: Retry mkfs when device is busy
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

On Mon, Dec 28, 2026 at 11:42:24AM +0800, Li Wang wrote:
> Patch applied with below diff:
Appreciate your help on this!
> 
> --- a/lib/tst_mkfs.c
> +++ b/lib/tst_mkfs.c
> @@ -100,7 +100,7 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
>                 "Formatting %s with %s opts='%s' extra opts='%s'",
>                 dev, fs_type, fs_opts_str, extra_opts_str);
> 
> -       useconds_t delay = 10000;
> +       unsigned int delay = 10000;
> 
>         for (i = 0; i < 8; i++) {
>                 ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL,
> @@ -115,7 +115,7 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
>                 }
> 
>                 usleep(delay);
> -               delay = MIN(delay * 2, (useconds_t)500000);
> +               delay = MIN(delay * 2, 500000);
>         }
> 
>         switch (ret) {
> 
> 
> -- 
> Regards,
> Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
