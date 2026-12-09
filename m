Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED39606A320
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 01:31:27 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3D9063EA6F8
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 02:31:25 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E2C0B3E1343
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 02:31:08 +0100 (CET)
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com
 [115.124.28.122])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 28F601400060
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 02:31:03 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0705609-0.00630877-0.92313;
 FP=16231735334577881465|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037006180; MF=yehuaisheng@open-hieco.net; NM=1;
 PH=DS; RN=3; RT=3; SR=0; TI=SMTPD_---.kJXMako_1796779858; 
Received: from 172.18.25.140(mailfrom:yehuaisheng@open-hieco.net
 fp:SMTPD_---.kJXMako_1796779858 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 09 Dec 2026 09:30:59 +0800
Message-ID: <8807cc61-5563-414b-b0d5-2b07115e495f@open-hieco.net>
Date: Wed, 9 Dec 2026 09:30:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Petr Vorel <pvorel@suse.cz>, ltp@lists.linux.it
References: <20261207152210.417149-1-pvorel@suse.cz>
 <20261207152210.417149-4-pvorel@suse.cz>
Content-Language: en-US
From: Huaisheng Ye <yehuaisheng@open-hieco.net>
In-Reply-To: <20261207152210.417149-4-pvorel@suse.cz>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 3/3] Rename lapi/name_to_handle_at.h ->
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
Cc: Amir Goldstein <amir73il@gmail.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>


On 12/7/2026 11:22 PM, Petr Vorel wrote:
> Reflect the reality file does not contain fallbacks any more:
> * Move header out of lapi/.
> * Rename header by function name.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
> I'd prefer if there was some common header where it could be added.
> But I haven't found one, let's postpone cleanup for later.
>
> Kind regards,
> Petr
>
>   .../name_to_handle_at.h => tst_allocate_file_handle.h}      | 6 +++---
>   testcases/kernel/syscalls/fanotify/fanotify.h               | 2 +-
>   testcases/kernel/syscalls/fanotify/fanotify13.c             | 2 +-
>   testcases/kernel/syscalls/fanotify/fanotify15.c             | 2 +-
>   testcases/kernel/syscalls/fanotify/fanotify16.c             | 2 +-
>   testcases/kernel/syscalls/fanotify/fanotify22.c             | 2 +-
>   testcases/kernel/syscalls/fanotify/fanotify27.c             | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at01.c | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at02.c | 2 +-
>   .../kernel/syscalls/name_to_handle_at/name_to_handle_at03.c | 2 +-
>   .../kernel/syscalls/open_by_handle_at/open_by_handle_at01.c | 2 +-
>   .../kernel/syscalls/open_by_handle_at/open_by_handle_at02.c | 2 +-
>   12 files changed, 14 insertions(+), 14 deletions(-)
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
>   
>   static inline int safe_fanotify_init(const char *file, const int lineno,
>   	unsigned int flags, unsigned int event_f_flags)
> diff --git a/testcases/kernel/syscalls/fanotify/fanotify13.c b/testcases/kernel/syscalls/fanotify/fanotify13.c
> index da8f99591d..2e193acc94 100644
> --- a/testcases/kernel/syscalls/fanotify/fanotify13.c
> +++ b/testcases/kernel/syscalls/fanotify/fanotify13.c
> @@ -38,7 +38,7 @@
>   #include <errno.h>
>   #include <unistd.h>
>   #include "tst_test.h"
> -#include "lapi/name_to_handle_at.h"
> +#include "tst_allocate_file_handle.h"

Hi Petr,

Could we drop this unconditional include of 
"tst_allocate_file_handle.h"? When HAVE_SYS_FANOTIFY_H is
defined, fanotify.h already includes it; otherwise, the 
fanotify-specific code that needs it is
excluded. So this direct include appears redundant.

Thanks,
Huaisheng Ye

>   
>   #ifdef HAVE_SYS_FANOTIFY_H
>   #include "fanotify.h"
>


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
