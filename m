Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272DB606A32C
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 07:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=g5v7ZRaO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QWxDVMXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797232826; h=in-reply-to :
 references : mime-version : date : message-id : to : subject : list-id
 : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=Intpgy1XjYHzFBJrQWaYfPxIr8zdHP/3NmzdmOOmjvE=;
 b=g5v7ZRaOWntSJgkh9QvUIpCKgYHu7Urk+peI2RsXwH6D2AkaberlIv4IqI6zDXdxl2D+c
 4e+nTE3o5sij6oon1lXtCcETS4otmVeY1IVb2clErowvFSbKaA8EbjzI1UCYhCBLXLA5bjR
 H/l1WuFSEyNAFcJ0i6dHN53D4MMNJ/4=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6F3DC3E9AC1
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 08:20:26 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 11DAD3CADE8
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 08:20:06 +0100 (CET)
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 99E761000248
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 08:20:06 +0100 (CET)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-6804a308d57so2371906d50.3
 for <ltp@lists.linux.it>; Sun, 13 Dec 2026 23:20:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232805; cv=none;
 d=google.com; s=arc-20260327;
 b=cZQUr9RGa84eWs4OATaRJ5E8SnGUVdEwQcJmdDrfushQdu8lCntzzudydXsUcl5geD
 5kMJiaxdfZyqqLsCFbBbEVxUGLVUGNUlRUm4P6soWi0ypaawOLX2hLLdznQzc5tkzhcv
 7sqy7o4g4DUFEa0xzy9k9ugnegBkdReQ7S1pE57lg95zh8R23BDxXDR4AWQJhk6SlOuI
 9OwsAxWT6GHwna5OksZhqXnlPexrapZhxq+1Ksuvv21uV1v8LfDuCg49573ebqzBQTr1
 tbn4glemFSEqVnrOSNLoASQSuE+puQ7SwLJ7IE0IzYNClVp+uOt/nFAeoKt7smXn0Dak
 YWkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=4LAMCIw9osWR3Stj6war66FwROjABw16a+TGkOGle4w=;
 fh=N9bUlhF3ThpKYITf0XF/maeL4tEEMgTPBOdm0GXjzqI=;
 b=BAKMT+SOuH5Vtb7R9GS77JCYlDgWa1jvn8grhUHFGbcRVXBEbb2sLwcWbbAsfNhLdD
 Kcr8lbr8Y8TjJl4jVMKdlQLk4OuRIBr+PDXthYee3ci8Gz3FW4Dia1CqJJZaNWLN5eja
 mREBnFlc9R16xUnEuDcmMDKJ4cIKj7WIxVRTFuI7aXM0pXNbkXCIqGXAjCaRLBWPbiTr
 B4YxhngtoRjf3bwr7tfQMNDkzDNnI/5N+P/fiC9+4bR5FK1pkEWLOgzXPVECUrJ0cfhc
 I5UiOM/t9+lyPpO1PTM3+L+cQilQBITP5BSdvQ2oSIQ/n4Rd5a3RmdwntTud7DYEgk/o
 O9AQ==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797232805; x=1797837605; darn=lists.linux.it;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4LAMCIw9osWR3Stj6war66FwROjABw16a+TGkOGle4w=;
 b=QWxDVMXsBPgYAIDlDLfte8mMGjG+CQOxpIyJan/uMjJAXMOKphCMKNayGa3vs+enmt
 mA/e0h++IkVGb6FA9Q8hrUn+fah/R9HwjkItmwbe+IE1tW2KH3LBtbMBSDfBcIbUim+H
 z3RFIUGhG1dYB4XBFDSVcTOlHHOKoidmEToHmv5zRoWYLLGfmoAZDSdQdyiXazSEeEeF
 VE/Fhi1I5VRp8p3R/vMZ80/iSmhmXOinHl16+Goz1H+eOKl19Nj2b8em/gjS6nzH+Tdb
 mb2BAeMBd0LLjj6tD0woWo0VqCh7MolbEEpfiV90YFOIHEROYZmuAxcdPEWZ/M6jZOrC
 wXow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797232805; x=1797837605;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4LAMCIw9osWR3Stj6war66FwROjABw16a+TGkOGle4w=;
 b=YcD17f/dWk/6yFbyaqLWfC/ScWGoGn8hp8KLlEXxVNr3vFi/hmsJ5rWKtqUQ+ZX7k8
 2FBBw6xOhcXhccFsjscQ4wNm11YI0GbVlJHoqEbdf8R8qrhlZTpCTh19PAhd0aM5GOSl
 sfDiD6WwRhpBC8oudIybeS5sZBpwSY8eEyDkHnvveZMzFM45E0fKbJJhJbcBCJbAjg0H
 v+ws9eZNltGAN476sdJt0aDdpeUavUcniyBNIt2S9YAQE3OnRqd1d2eaFshENPXegbgt
 AG717UVoylYboJeflkiVA9YISJdPOiDaXRD2+Z/mPpuceCeaTU4UnCC+wiRpc93Ff64a
 ppCA==
X-Gm-Message-State: AB4q+uEmqvMTRGUOvbehsOv8xy1+FXViiXWlqIdTjp8+0R5ZqfMU+nY2
 Lh6eogDcwunyttzPR2yID7gQn2t6W+8o1XfTRswrQUbF5fs0Lj7I4Hjytf166UgXqPpKBmUFnHl
 ZNXL+Dbbve5mQfFFWuTaAgkPFPBHH9POAc1Q/xzg0
X-Gm-Gg: AZFdTZep7llPH9U7YmP3p7ln61IeNYx5JFNH9Ypc0UUNWEQDE/9gyNTmQimYiRHwhGf
 JfnGsCSaCIUr/xIqblhcqjEaiC3GC45m9jWZpU9P39dzQEr9TqIU5NvLnA3/u5Tkf1LCKIUzhH3
 jXP6NKFei+BrT1RFp6gfxogJn701igFsfLZPA3GGQdPu0TtOYijtU/shWLQnPrp+ioMkBiv2U6K
 c0Roxnkq2ysf1hK4484zz8guBl3Ziuj/emiBtrNwMs5AGlc5uPKf2VWRuXPs+0u234sfCkrvwpU
 /hE68VDMCreqMHKzU8aryPCeZpLb8BpaBRvsQW6KduYmSHDrar5c7mTb/s5Ie5+X9KvT56Sl6nH
 8HAloaQJ/EUEcrsjzTmcSF/Mi8/lGbu7izk71J48SWCa1OzbQWrCVr0fw1o4GsE4JXN7xCVH7zY
 ul76xXpu2GImX07h+zQbVMh3Rd1F4KbiFGx0h1BfJ1b2uf+LGL/iNK4IYq8o5QxTlpCwGOLahvM
 IqyvRFi99nLxXjesxKRpJONlh5N/UxitLG1AnQ=
X-Received: by 2002:a05:690e:43d3:b0:680:6420:773e with SMTP id
 956f58d0204a3-68067e3f8a3mr1328951d50.71.1797232804833; Sun, 13 Dec 2026
 23:20:04 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 07:20:03 +0000
In-Reply-To: <20261211120548.GA582810@pevik>
References: <20261211065850.736362-1-wakel@google.com>
 <20261211120548.GA582810@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:20:03 +0000
X-Gm-Features: Aa3M54qHwCfsCnm8jU0Q_n4WeZtIUcYmwLWR_LuzWfF8OnVX-YNj7mQrTzCELbY
Message-ID: <CAOcRiAEu58zcFABRvt_NPYtii1k4HwV-R=Yqz6+c0BORhogyeQ@mail.gmail.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] connect02: Report TCONF when IPV6_ADDRFORM or
 re-listen is rejected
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

Thanks for reviewing and merging the patch!

Sorry for missing the earlier patch -- I'll make sure to check the
mailing list and Patchwork before sending patches next time.

Thanks,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
