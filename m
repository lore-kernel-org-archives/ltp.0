Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AAF606A335
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=kwyM0ryQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UL/FOlEg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796911716; h=message-id :
 date : mime-version : to : references : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-transfer-encoding :
 content-type : sender : from;
 bh=VFIlqRPYElv/mcqEy9aMTgk40HoztzvzravbXTBFSO4=;
 b=kwyM0ryQpEn/A5XBuVl7mMnlnUGjz5PN2iviaq7OzXFQIbqYNcjKw3QSrOX+0W7tYb6Bp
 qHqxdtfJuNWPuiDRqqCWH9uHZaP6kKdujLtUDzEmptJye9c8GvwDHD8VMbyXy2bLZGkqicd
 JM88pN5EcIEPvPVOsBBzJdP9gmIwBF0=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id BB2623E9E06
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 15:08:36 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 723363E6A87
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 15:08:15 +0100 (CET)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 231D960087A
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 15:08:15 +0100 (CET)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so1250635f8f.0
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 06:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796911694; x=1797516494; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zUjwErCY1RfYa3FeFnuXcSPOTGxHgjt8kt5RQ+mZWj4=;
 b=UL/FOlEgZ3kTuG9lfIkir33UQazc1WVwAHECFFI2Z79k/A2Tdb3y2wFhaEMlbofTZy
 0Rq18/+ItkN35E99K5akmiOUgS+Zt9xPfxpFqy5M/tQvKiZt9I/YezEcLyzeXcyeS3Tj
 arBund3Ujwx2Tn8OVGb2wPNKIvAAOWRkC86m93X/SMOONo9CwxJEk6queL4zDx/06nxD
 ec/aE2nm5wFXELHiBJzSgfKs11UguZso2M5HLt95iMPOXvSRM0WSMqqcaIOiKfrEnqX/
 fyQXfONC798MFYtzgTpDVliiA9WmQpX1kIyxqAkooPF2+B4x72mrsaiMg0KKW6Amifj+
 MPLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911694; x=1797516494;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zUjwErCY1RfYa3FeFnuXcSPOTGxHgjt8kt5RQ+mZWj4=;
 b=qteho6ceLYxvGVDfOP1lxsVN3wFBf/8Jhysokmx/iAHz+6OUbZcbody8khyGKR5e6y
 /4NidkMNyg6uL1qdrl2Sp7wi5MaVvdpB5oks88eXPm1BuLbA/yv4/5KH0k/txpEhZjOp
 DKCreAX85RX4+aT52loVc/H0jvoadQsJ7WCQtawOK18GJq30VOHDR/L7vH/9vSRGaHhJ
 Vinh/U4RZkvXZSsAzyEbqFv4ofaIOMqL9a6yTph0zyxAlr7GhjsHCeM3l9e5gP6R2QTm
 wo0uuDnNypaSKdAvuJWG80zrIz6yN4ZOAvFERSsf5pczK7abyzeWJuy/Z4/vcMrZTwLx
 u16w==
X-Forwarded-Encrypted: i=1;
 AL+hErGuAdPETAj0i93nxvMXyu5nM6i7XLIjdBonFoUJL+3pzgrxLQgIMIFWJbgBMsIJ7ZGFhNM=@lists.linux.it
X-Gm-Message-State: AB4q+uH6Jjy9PDnVOx7JEGTmGC9g/8oTlanW6hqNEgIYCrkqFYM4nn2/
 VgLrYkeGKehfjQP1jkbOXojH3oNibSCSDFQCiVQD9hP3pGBSdmt/DE6xwFmHqBAHQbE=
X-Gm-Gg: AZFdTZf8Uy+k8cpsueSmRPZ6PURyj6RLp/8spZN/nF4pSncOi6DeMsUow/wOelNEzf0
 m8cK5pxO/X0SXKwAun1YdJk3l8bK5mLCQwww43LuH8is2Eerauc8aEWSclEGfsb3LuZcdwTR8Tt
 Ms2e8eJ3Jeobse3SJ91rhU0dgcLN40azbWJ/IpELWc80MqhequXadzvZkiB2phZNuTxqGTiO8hf
 ZIcA/jSrebJvnB+jCv7E5ymW+CnwK/ix8OPGUCjIEXJq8SlZpjGVxXvigLPWViefZqxLBMap3XF
 8PYZueXBwGzQEDP3F2RyPUa+FkXrCLhf+txtNTMC7V1RWCU2x9NY1X3zAWeR3aTYHMzM93OkUcY
 u6+qQ0rGQ/Pwz/UQ5Ysteo0jRwNXRf5aVctUdqxp8OuHeKfc/hH9kO/aYXQpYsoHM+CJKOyN+jB
 DoIS0LN6stXQOcAqjz8IY+SbYiUQ9xF6HxPPIRfZnwgpn3StCa+yykBuVzIwDodRxJ7PqCl+b8s
 vPQSwu68mRtuT8EK/ONCMk97vB0QRXbF5KDOJORkYN1Nq7yKGYhRv/uHY9Cqs4QmLTfHjFivoFn
 CbRVJVP5F85PSEE3e4h7uM715hfC0Y64C04k
X-Received: by 2002:a05:6000:2382:b0:48e:bf0:30f with SMTP id
 ffacd0b85a97d-4e0467043abmr12405289f8f.34.1796911694367; 
 Thu, 10 Dec 2026 06:08:14 -0800 (PST)
Received: from [192.168.1.109] ([176.114.240.8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e16a450786sm7944800f8f.32.2026.12.10.06.08.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:08:14 -0800 (PST)
Message-ID: <f364af02-cfcb-4ebf-8cdf-cee9dac87dd1@suse.com>
Date: Thu, 10 Dec 2026 15:08:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Petr Vorel <pvorel@suse.cz>, ltp@lists.linux.it
References: <20261210102239.194330-1-pvorel@suse.cz>
 <20261210102239.194330-4-pvorel@suse.cz>
Content-Language: en-US
In-Reply-To: <20261210102239.194330-4-pvorel@suse.cz>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2 3/3] Rename lapi/name_to_handle_at.h ->
 tst_allocate_file_handle.h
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
Cc: Amir Goldstein <amir73il@gmail.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

On 12/10/26 11:22 AM, Petr Vorel wrote:
> Reflect the reality file does not contain fallbacks any more:
> * Move header out of lapi/.
> * Rename header by function name.
> 
> Acked-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
> ---
>   .../name_to_handle_at.h => tst_allocate_file_handle.h}      | 6 +++---
>   testcases/kernel/syscalls/fanotify/fanotify.h               | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at01.c | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at02.c | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at03.c | 2 +-
>   .../kernel/syscalls/open_by_handle_at/open_by_handle_at01.c | 2 +-
>   .../kernel/syscalls/open_by_handle_at/open_by_handle_at02.c | 2 +-
>   7 files changed, 9 insertions(+), 9 deletions(-)
>   rename include/{lapi/name_to_handle_at.h => tst_allocate_file_handle.h} (89%)
> 
> diff --git a/include/lapi/name_to_handle_at.h b/include/tst_allocate_file_handle.h
> similarity index 89%
> rename from include/lapi/name_to_handle_at.h
> rename to include/tst_allocate_file_handle.h
> index e5e29011bf..106a0aa4b5 100644
> --- a/include/lapi/name_to_handle_at.h
> +++ b/include/tst_allocate_file_handle.h
> @@ -4,8 +4,8 @@
>    * Author: Viresh Kumar <viresh.kumar@linaro.org>
>    */
>   
> -#ifndef LAPI_NAME_TO_HANDLE_AT_H__
> -#define LAPI_NAME_TO_HANDLE_AT_H__
> +#ifndef TST_ALLOCATE_FILE_HANDLE_H__
> +#define TST_ALLOCATE_FILE_HANDLE_H__
>   
>   #include <sys/syscall.h>
>   #include "config.h"
> @@ -41,4 +41,4 @@ allocate_file_handle(int dfd, const char *pathname)
>   	return fhp;
>   }
>   
> -#endif /* LAPI_NAME_TO_HANDLE_AT_H__ */
> +#endif /* TST_ALLOCATE_FILE_HANDLE_H__ */
> diff --git a/testcases/kernel/syscalls/fanotify/fanotify.h b/testcases/kernel/syscalls/fanotify/fanotify.h
> index 9eca183941..9f2e261ddd 100644
> --- a/testcases/kernel/syscalls/fanotify/fanotify.h
> +++ b/testcases/kernel/syscalls/fanotify/fanotify.h
> @@ -13,7 +13,7 @@
>   #include <errno.h>
>   #include "lapi/fanotify.h"
>   #include "lapi/fcntl.h"
> -#include "lapi/name_to_handle_at.h"
> +#include "tst_allocate_file_handle.h"
nit:
Can this include be dropped based on patch2 ?

Reviewed-by: Avinesh Kumar <avinesh.kumar@suse.com>
for all three patches.

--
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
