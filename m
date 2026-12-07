Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BC0606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 09:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQz7o/85
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 210763EA5C4
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 10:04:26 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B99863C270D
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:04:11 +0100 (CET)
Received: from mail-dl2-x08.google.com (mail-dl2-x08.google.com
 [IPv6:2607:f8b0:4864:38::8])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 45EC06005FF
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:04:11 +0100 (CET)
Received: by mail-dl2-x08.google.com with SMTP id
 a92af1059eb24-1379d236149so669167c88.1
 for <ltp@lists.linux.it>; Mon, 07 Dec 2026 01:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796634249; x=1797239049; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8K5/loEWlC2J2cHwuSTFlGNLM4mIp97ljlTBQVaR7m0=;
 b=FQz7o/858zpUaRd0Ywl2PkoG3EYPEU6bphxuQ9vSbG7B0YW5CdmnyDeZjYCRM6wZZu
 2zDr1BGZLDYJdlx5/UoHSWKkm4pL9HPbAoHiPts0+i6NT7aRjJ7Q/xiF/K+LwXVqNVcD
 42fzCiATXY8Vx1V05P5H08PJpMxgbm9TcOuTP72wa4akKWAiKkHcDHkmtj+eRmwO9xsi
 EFgvusZNXBIXoKXqrFxay4GFGRhF6KNYgqMAuEewvwumymLn1sXrR82/420BQkKTp60a
 jAXVVwF7oc8OzPh6ZMl6LzSLRqGAJn5sHP4kDNt5E6nGuzfImaQoQ8wszig4dRIETzQH
 VrYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634249; x=1797239049;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8K5/loEWlC2J2cHwuSTFlGNLM4mIp97ljlTBQVaR7m0=;
 b=PrL6ZBzS2uC2BT2yJ1+E6kvSZAPXjWKQ9yV2APqQ0CZXpQofzZNtJ8IF3pxYdeNrzL
 yHH2hcfTDMKcS9KvJ5D97ZWCarpNvjSknUosKFllGxMnujJvQXMuB2vK5dOly0PpEcNs
 0ylQtcWUVHpjfa8ZtrFGqNAep5rebGbFJEVuMbt3DZ2gsVGo8A8HA0by0y6+Cr4OMXo8
 TLZkABgyhs4lGjotXPC0KWBospim2JCH/4o89HO+PKBVaF7B5/K/kZawdF+tTlhz2t84
 5ZbIJ/IQWdXWgE94folk4mXVjIsOHxiEmXnl9rgVhKdWc2QHxUJ9pGP75nOl4US6Q7p5
 xm/Q==
X-Gm-Message-State: AB4q+uHxKbvgbOKxgTqvLHEy5+Po6Tdq1CvRhyjgYUv5dzqrYPcXI06V
 7Kqd3mkUjBCCUWHurVeZrfhOBInyrKYRWew0azAHGZc9+fJ7aJcazoj3
X-Gm-Gg: AZFdTZf8Lzt4HfY7U4OGPLoi8MbCsR3Oi8hVjoxpc6FOqFsRdzibuOWSPkCGv/jaMwy
 xoO1WGfLeRuGYdnivPf+DzK+3CdqM8Daa10ID4N6X/Mbp221swSCfhLRzm4IIMctUq8JgKHUXwF
 37D6ATLs8YcVCSskLAQKLAKq8IwkynksEkQMfXm99lp9S1UTlYVhB/E26BPSJEkLkPipjrcTDta
 +wfsrivfjP7dg/1EKsRUSoVnquNa6S8O2LS8vGjwqOcRpS8ztsEzVlHQYyeZQdsopDhvCS/ICg8
 va7iW4ACdqJjmOhz8tOWthVeahwc8ecyRrwmQ85WPcvegxHPVXWsYRNAlgc71H5OIH1r5h+E7OL
 bP0mz9RzoHqJkmbG8CzaW/vOUdLc+ckqClxI8HXCRckFIhE/yagjw9NfKTmsHxNXG5zIMb4v0SU
 DoWGkSphCESAfQ6IC5I1LhjIvB4cccQNvmt88orZlCZI0GeX3xaUt58zUvrzClQoOI4Ejz9qNlE
 0V2MdNv/i84WMVRZk8s4UCalH4Evmn6KNczMHzr8bFW2EWWSm2CnvZJINLbcOcHJOHzPwEzYdYe
 p1/rd9sSpxzbdE5h/VOF0ACBdroJCmaDvgdoZN5M6E8eJxCJY5NkvDxQ2sBqqq17JLnDDPvIkcS
 DjmdtDlmVMPOIswoEK6SA3CsCivtkeEvzIxuRvt8c/sMkb89ZEJ60J4NynXr6TAFf
X-Received: by 2002:a05:7300:3119:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-3875213a1f7mr11095438eec.13.1796634249263; 
 Mon, 07 Dec 2026 01:04:09 -0800 (PST)
Received: from
 runnervm5g69j.i3usmqhibm1eljp2oaytz3rkbh.dx.internal.cloudapp.net
 ([172.184.211.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm43924654eec.11.2026.12.07.01.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:04:08 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Hongli Li <hongli.li@intel.com>
Date: Mon,  7 Dec 2026 09:04:07 +0000
Message-ID: <20261207090407.3991-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207054618.1311803-1-hongli.li@intel.com>
References: <20261207054618.1311803-1-hongli.li@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] statx08: Skip FS_COMPR_FL if it can't be set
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

Hi Hongli,

On Mon Dec 7 13:46:18 2026 +0800, Hongli Li <hongli.li@intel.com> wrote:
> statx08: Skip FS_COMPR_FL if it can't be set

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
