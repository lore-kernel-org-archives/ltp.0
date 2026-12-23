Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8C1606A333
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 07:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=Cz4ye4bA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fzJl6DDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798011297; h=message-id :
 date : mime-version : to : references : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-transfer-encoding :
 content-type : sender : from;
 bh=SaLGfXzQzMfIb+Y8lqrCd/tqbIJ+MQAKtCHhwiBWETk=;
 b=Cz4ye4bALt7mBU5UBmKD9yhQP7ZrrMdOtXD8E1QYromJRFdSJdTEXqcOyuMSE0zeQKeFs
 rbTPe/A99sGNwdBDpgWO9gIxOfMccX0OZeisp034VKnvDZOfeC52CWmyNTLNhQjd4P3st29
 aI+LPooXvIkP2IEOjIm4l4n5oNWUxUE=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4EE243E5C9F
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 08:34:57 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 255F43C2AF4
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 08:34:36 +0100 (CET)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 6638420004D
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 08:34:35 +0100 (CET)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso796889f8f.1
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 23:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798011275; x=1798616075; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:in-reply-to:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ee/cFPgKNnudqe2u7i+WlifUkZGe3JEip/CC7pXalUQ=;
 b=fzJl6DDcFocv2uArS3vwiBtCjx4CY3ghX7Ile8IOlavIo8QjPOmTjj6nfQ41KbhkPT
 OnxGHxF/ikBdyhVevzOZnxxkYceApPPbVyL355Sr4pdsqnsIQJsDCoAn/C57JVc78iEB
 BcnHfuN4b7OQ0sGsZYCBh5qR7qxh/Bt6GKGlKEL4rlpXb5LdUjStJj3Payqb76wYWZwq
 R+Abgrslve38TVxXOwToGEsRzHkrqwvzBiXgmQOBXZN6MObICMeGK/tfS/BxupcEsUt6
 ajd2v/LvQYehmr/z3Xan0PM2tQxajpEy2Ip6bFiBr1QsqlqFnW0fx/wlbsFM2CJB7HVk
 YjQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011275; x=1798616075;
 h=content-transfer-encoding:content-type:in-reply-to:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ee/cFPgKNnudqe2u7i+WlifUkZGe3JEip/CC7pXalUQ=;
 b=UMV47uJ+RJ8NOK8AxbyS6pDJnSQmzWuBUdlh4fMJ6JTLsvuq2Q0UhAFc5RpB9d9Zvt
 0eiAnvD5mB6ImOpmYwjDiYiBhpjXzwTkJGXf2ga1mdcYIMnEuau+iErYCdugcyp5Lf/S
 X+Be6jxIdDiC5FBjJGH1hJgP+jGwo0PCOpan/J7zIT5Pb3bXRgqqAr+pVhdHsog0Yhex
 uANKUMyVilkyTO08cq8s6zZg3Z8A2CbgsWXQtZs+7t2kgYUrfHCiPqwjDoHIcEItkusz
 NRbDB/K4dH0oS4JHa3hlZ//ud8bXXbWraNYlYz2nO64+fCdtlUgPrfsY1SAdJeeWFaj/
 nPdA==
X-Gm-Message-State: AB4q+uHOgquuvvtSW6mivta6XGt/ePXvQYvnXZhUvmxjXsIAB+QoLaOy
 lq343imQPnB3h+tVJgWp5soTUC9EAIaHSWqWHFykNiyytLyCqG8WakK68+Q8eeB2ANNTLUtEdCi
 P0h8lkss=
X-Gm-Gg: AZFdTZebxTLtSE8tAup2VQ1wYvIsvQFRHtqQuBr/qSorpgzP16OTESULUX3WxBHH4vC
 DkxO7W5uwWNHm1QmA1HnQ+tgWcmuoOOz//dNYrgXtFBdjq6vmm1hnjWvOFitWk03Xl/O3nBezTq
 vtmEtzvAuAbi1fnt5mipQf1T6CLpvPaHLWgee/BtdeqeFWN5CWaZPT4IC4HUO3THKCTcxfRwY2+
 wZOV6LTBMmKlMpLZiwYi9WoprWOOctm8ZMEWlD5SS9GQagvBIBQerf3uZ/MftGToo7FRNMh7sdU
 YZ1Y6bSIQ0yqNbv2PLCWVGRRY2etJRj7INLVAF/GHfZty/HJCuwcJSdugzdgmX/NG0eD0c0WgjR
 JuiaAe/8p5tE1AD4Cs2lMhxSrhihM/w8QGHH3AM7qoJJxv59DOyfe6KlfkDu0P0ITohS2Kbi75s
 pq74/Df7aqlcbS9IlbrbXtVhVmsC+tN+XB53VOTODxtivy5JtnUCeTw20azAwweDB7eQM13qzDj
 qaGZUz83an8EJqljlBhUwdR11dVK807DD1TlHrUEkTua/89Y3M2Z9LiZYca2SsqpWHYDJpMy28g
 F3+doeXO1G0D0qmBpMyvZ/heExrTI34v3X8Ebj+FWfKQVkEPNG2ojaUn+w==
X-Received: by 2002:a5d:5846:0:b0:4e4:13d5:d8b6 with SMTP id
 ffacd0b85a97d-4f00dc045a3mr9113108f8f.28.1798011274780; 
 Tue, 22 Dec 2026 23:34:34 -0800 (PST)
Received: from [192.168.1.109] ([176.114.240.8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm2239399f8f.35.2026.12.22.23.34.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 23:34:34 -0800 (PST)
Message-ID: <160b1a13-4202-4c1a-ae20-2c9e7d6a8131@suse.com>
Date: Wed, 23 Dec 2026 08:34:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: ltp@lists.linux.it, Li Wang <li.wang@linux.dev>
References: <20261218165004.GA242343@pevik>
 <20261218172216.820407-1-avinesh.kumar@suse.com> <ayo607FJC9L2KCPi@linux.dev>
 <20261222164829.GB103694@pevik> <aysWqsCVNSRn0T8_@linux.dev>
Content-Language: en-US
In-Reply-To: <aysWqsCVNSRn0T8_@linux.dev>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] cve: Add Dirty Wrap kTLS page-cache corruption
 test
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi,

On 12/23/26 1:32 AM, Li Wang wrote:
>> Hi Li, Avinesh,
>>
>>> Hi Avinesh,
>>
>>> First, I think this test code is timely. But to be honest,
>>> this test is over-engineered and has a strong AI flavor :),
>>> especially because test framework management, thread lifecycle
>>> management, runtime policy selection, and test logic are
>>> all mixed together, which increases the cost of reviewing
>>> and subsequent maintenance.
>>
>>> Also, considering this is only one CVE-2026-145930, I'm
>>> not sure whether we need to split this test into two:
>>> one race-version and one deterministic-trigger version.
>>
>> I'm not sure if I understand. Do you suggest to have 2 tests
>> dirtywrap_race.c and dirtywrap_deterministic.c?
> 
> Right, I had thought of splitting it into two parts for different
> kernels, that would make maintenance simpler and each code slice
> more readable. But it depends on whether you guys are in a rush
> to merge this CVE test.
> 
> Like:
> 
>    cve-2026-145930_01 dirtywrap_race
>    cve-2026-145930_02 dirtywrap_deterministic
> 
Currently the trigger is selected by a runtime probe of the record-open
behaviour of splice(), as we cannot use the kernel v6.5 check due to
backports in older kernels also. So I think splitting will be slightly
more complicated than the current single test as both tests will need to
keep the probe and one of them will have to TCONF always.

Regards,
Avinesh


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
