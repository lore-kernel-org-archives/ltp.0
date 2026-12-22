Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3327606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 20:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=mg48lnHL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W+lFzF4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797969755; h=message-id :
 date : mime-version : to : references : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-transfer-encoding :
 content-type : sender : from;
 bh=dEsZMs5aKjtM6jweAkg/cTUt5k66Z08Kl4SYYHzDVr0=;
 b=mg48lnHLahcRaSEz359s2XWQSRjmiYFZhM9vM68+t1S2zioUZ7Zc2zW2MnAAYfsRTvoQJ
 UZZxr7qpLrd5LsmZH9pfaI4yB0XEK3Q4jHYYNVJZ/kj7IrPfhW5GEWkOP+35AExDP0Nygm7
 Gyk/0XCS0nnspHJMn5miHEbjK09P7aA=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 47B9E3E7215
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 21:02:35 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B522D3E6AB0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 21:02:13 +0100 (CET)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 2F3921400332
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 21:02:13 +0100 (CET)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so9551585e9.2
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 12:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797969732; x=1798574532; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:in-reply-to:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JHcxfQ2x5gpr24sZQFxELsa6FqVx8MP1K85+pwe/Eaw=;
 b=W+lFzF4ALRfEwL5+DysGp/uBL1O+qgB2RBgDnp5yzYyf8qXlXCU2AokhMH9zYwmhby
 AicL07qSy3idEnvHHJbQFZNl4O36ieLg/Nk9UGG3mQBUQkyuSQa8q6sf1fxjDaqAE2VV
 qdLURuKcKO9NYaQbmWSCsFJgkCRJuMO1izKSyE4jXmp7ggCOGKGVJzMUV2p2NjrdOLn0
 hFjPTa9ZITIXdtJrIvsP6VprQNb0XMkxcXRCmhYNlpt6P5n4M2XKQdDSuJ0jNCki6c8i
 wRXBGpaFoeI7I9CDPrW4WSVY7WdujQPFHLs0SHPeOeUT8fcp15UtjrgvqqicinIX1KJm
 EJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969732; x=1798574532;
 h=content-transfer-encoding:content-type:in-reply-to:from:cc
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JHcxfQ2x5gpr24sZQFxELsa6FqVx8MP1K85+pwe/Eaw=;
 b=p3mUhw6f9zz28mYCyNa8MHcDRJ+dUAd2riIgIgOUJ5xxQZdVcnHqDgdjPYzeFgbU7i
 e/bp9wkRiio9bNettZsYC95lo73Os72avBl4Znirr5e0JzdhpAED+O4ExdR+Tnz8MI/+
 5QFQiEK6AEqgSDqwKvHNEmHEaHdlnsTARaGYBllNH/bLah5/qvq0fX8Ss1UfCxClm6Vz
 gmCjCHqGysHhz1W4PJoOa+nN7D217PfadO/2iygJkX6TaSRrozkJbz+/lMlOOxPV3lJ0
 nt+HZYq/lBRUj6JKS+S/Dm+0Axeb8A0kIYvjhrCKmXgjlZn3G5fqohIwFOoP1zIdbH2+
 8ELg==
X-Gm-Message-State: AB4q+uEET/JPHaQX8j9yitQC7ZXDpQ6Yv9ZTqxNkrvqApy2LPYp62mFQ
 iY5MRl9TE/Z+vbheCiVbkhMAdg0r4Gu7PRY/Y8alPyS71gYB6gXlGiug2odpx0a18O1DY1+4V6a
 6oBzUpkU=
X-Gm-Gg: AZFdTZepmEr2Ce3xbsSFoypj6smswITVyb/wk6mZ1zZvIEmJPBvGDEoOhLkE695IMaW
 vwi0SN59U0duWFYYV16PhNGMvE0DznuzPOcJQLs/2aLjzCgE+ztzc6yGH5f9rG2FlLWQTZHboDn
 sglOelSL6GkxFMx05++xBNbEobpY0r+xNZzWBUtJYlammFkMJNlOkOuQvMA/tveywhZbxqZRQI7
 GT1QtSBse4wPQAEys3keocBmTx+oDpoe9lsYrowseFmuKiagxOmYK+crLEXBW1+CotAGk/BbQDF
 w0WvjVvDfGPg8B8zPQlBkF6V1oSjQyBO9IZ4AT+VHeNOQujH279s+1scDkEmMXCNlAu8fYJxwig
 ImIp75jLaVVGcRpk8KwnvW+ucdXQOi6jr5jwacqaSkYQVN/EoWBbdSOQz0ZaZLtckUiMhms/AVS
 jI/WSXiuJoDWftE1P4ba/TiBqMbnQvocfrhHXQf+Lvo/puDgnkBdgtb6/QegzdJ/P8Os7jYgV1G
 2fCmwoYO1u7ajuyyjcRfZYdUT3+IKupJehuKN3y+W622EXdGJmwwOkYWoaAyxx7+/BJnUOgBJNi
 KjoM2n8zn5pi1TM7w6epsK7SIyV+OgCGVWTLzqPm0yKoJNGC+nfPNFeGtZ0q1NVUEDJDGtMXdoO
 FirY=
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bdcf8d6685mr58541295e9.23.1797969732395; 
 Tue, 22 Dec 2026 12:02:12 -0800 (PST)
Received: from [192.168.1.109] ([176.114.240.8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3635415sm173672195e9.0.2026.12.22.12.02.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 12:02:12 -0800 (PST)
Message-ID: <f5c3f118-3c93-4b02-bd94-08b0651cc3ea@suse.com>
Date: Tue, 22 Dec 2026 21:02:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Li Wang <li.wang@linux.dev>
References: <20261218165004.GA242343@pevik>
 <20261218172216.820407-1-avinesh.kumar@suse.com> <ayo607FJC9L2KCPi@linux.dev>
Content-Language: en-US
In-Reply-To: <ayo607FJC9L2KCPi@linux.dev>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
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
Cc: ltp@lists.linux.it
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hello Li,

Thanks for the review and suggestions.

On 12/22/26 9:54 AM, Li Wang wrote:
> Hi Avinesh,
> 
> First, I think this test code is timely. But to be honest,
> this test is over-engineered and has a strong AI flavor :),
> especially because test framework management, thread lifecycle
> management, runtime policy selection, and test logic are
> all mixed together, which increases the cost of reviewing
> and subsequent maintenance.
> 
> Also, considering this is only one CVE-2026-145930, I'm
> not sure whether we need to split this test into two:
> one race-version and one deterministic-trigger version.

Splitting it into two separate tests might also be good.
But I will let you and Petr decide on that.

> 
> However, those lines could be deleted IMO:

I removed some of the commentary in v3.

> -static void pin_to_cpu(int cpu)
> -{
> -       cpu_set_t set;
> -
> -       if (cpu < 0)
> -               return;
> -
> -       CPU_ZERO(&set);
> -       CPU_SET(cpu, &set);
> -
> -       /* Failure only means a worse chance of winning the race. */
> -       sched_setaffinity(0, sizeof(set), &set);
> -}
> -
> -/*

> @@ -340,7 +314,7 @@ static void *race_sender(void *arg)
>   {
>          (void)arg;
> 
> -       pin_to_cpu(helper_cpu);
> +       tst_bind_to_cpu(helper_cpu);

I got rid of pin_to_cpu() routine and used tst_bind_to_cpu() in setup_race() itself
to avoid possibility of a TBROK inside the helper.


Thanks,
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
