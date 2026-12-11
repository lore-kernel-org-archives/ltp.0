Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730CB606A325
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 04:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIWrhUGL
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 41F8D3EA672
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 05:00:34 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C6FA93E6B82
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 05:00:18 +0100 (CET)
Received: from mail-oi2-x08.google.com (mail-oi2-x08.google.com
 [IPv6:2607:f8b0:4864:32::8])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 27F401A0024E
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 05:00:18 +0100 (CET)
Received: by mail-oi2-x08.google.com with SMTP id
 5614622812f47-4b94bb43008so71524b6e.0
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 20:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796961616; x=1797566416; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pas+yuBZTrZdL9nxSxHxsnZsj5QBvtf9QPKwFrRpPqI=;
 b=NIWrhUGLBdVZjJmWX1gioGBP1cFohRwRT4Pd/2aRxqc3n7O9ihpKbRtFESPSIwx54r
 Kzgc72X4zx21C1dlnHosvVthivXe+T/tMW/wD6QCaVQ4I1qjrlMHqoLBzM2UQv2UtMon
 IU+BK6MFXy5IY/nOMLSdzzydMiOSazCcqEKRo/uThAfi66W4/PpFHMJ3xj4Yw6JbOPnD
 /1UDPsalfSWr/VaV5gxYBwN+72hDKQApp3W5MgKVhizXuoPqRE/PgscaiE0yRTGIX1zY
 ctSZfQ8i8kaiVEvLZTRqpjB9OqsO2v/GgAvcO+iTrmmZQOzVf/DFHMVLJ7EMOwZEo87n
 I/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961616; x=1797566416;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pas+yuBZTrZdL9nxSxHxsnZsj5QBvtf9QPKwFrRpPqI=;
 b=HLgXKeA4P6CQtXLuwD4S7G3QoMl8dZwzGWrdy8GXhySnnlonfxRovIuPZskwFvWqqk
 rM7va32Jl7XeehKpet/Y2HgPwpTCDyqnnXjt7ERqVHtVuvlgHOuQ4HC3VpkvnFQ3dzho
 obdha5zQqqF2GFioXDB2IkMUa9DOBvMcU0KvHNdRsbk8zQ9QlCcvHp6TfWAeJGcfo7Qi
 VcfvDFhPsAHGzqOswH6ke8B6hwYpO7Z0H159NCohOGG41e6Cdy3l3/aQXprGqIRj6Wla
 +OyR2b78tgc/AMhouF9uJPNbdoxHgsT+7g16WGSFjdasNScwnLCoAvtxwikFa2kjUbyK
 P2lw==
X-Gm-Message-State: AB4q+uG1TtFscHGE1pJReTblrjs5fg8rm8CwNPr5H71wYMAaOCHY/BnP
 fJTeFwpUzG3FwHr0m3ig3MOLQO9l08O98xq7xWP/4x9R+5xcojxNGrNL
X-Gm-Gg: AZFdTZfGvszLg+qWrqXGlTOVKUj8+0dnRZTRy057fSiIMaXiHNIGFsxDzRMPupuO+Id
 SWIsxrLHtMdk7URKVj7856bbuPUJpHVmk0+mBkOJJW+bdwHwAnSsr4dpVJawt0OSBomA2Sxe51v
 +WmnSbXdLooFjWYFlvBD9xYGAKKbAE15cgupA9Vvt89oEm/wbQR6W8nKWyoj+ftguTPsWPK7bqp
 gCdxGl5sYNmRslobI+T4Rb0f04sw325a63bQ+cx6ItsGqw/W7tQPE18GEWH6KH3KF/58ga/fQa2
 0w/OnFI40qhdt2hm6AlAQ6/HM3jzQid4XcFff2PiRs+D+eGmUXPihtCQ9S1llW8C9DrM+PZbzwe
 BQMgmlytc7Ejgkz+5HLa/MaR+ROZzPu6MErTWAOZ72duLr5QdSYv2eWKfYcHJKMrQ9Mt5y5WikY
 p/OfOMK89Hyghtu/cIrteuRMMhznEiIpSdNvlq4dzKCdjfok4uaCTK57HacIXDt6S97FzcuheET
 AohinCIfKdnvQYxTNhMBfmkLiawh7FrRTzzaDrvM0QGtNxA2KXuq1SLyhzZGVE4yEzKZW66Ah5O
 8bGJFFY+WbR/YObhXBZrrZ2Fnt2ZueqU0AiL7Y4NTkb+GxLmSNbiJI+o8ldZv3q7rXXEn8Oxpq9
 NjGhAspNppK1KH+hZOXDxzf6vK2i7h35CpWmoNBGm5dYNc/WKCzFWogJce0JWfAH/
X-Received: by 2002:a05:6808:c177:b0:573:1dfa:f0c6 with SMTP id
 5614622812f47-57fc63dec01mr1469421b6e.68.1796961616403; 
 Thu, 10 Dec 2026 20:00:16 -0800 (PST)
Received: from
 runnervm5g69j.a00aycfqsj5u3g4yafhyiwmeje.gx.internal.cloudapp.net
 ([52.165.101.197]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fce08d321sm289223b6e.3.2026.12.10.20.00.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:00:15 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Petr Vorel <pvorel@suse.cz>
Date: Fri, 11 Dec 2026 04:00:14 +0000
Message-ID: <20261211040014.4990-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210102239.194330-2-pvorel@suse.cz>
References: <20261210102239.194330-2-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] fanotify: Use name_to_handle_at() fallback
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

Hi Petr,

On Thu, Dec 10, 2026 at 11:22:37AM +0100, Petr Vorel wrote:
> fanotify: Use name_to_handle_at() fallback

--- [PATCH 1/3] ---

> fanotify: Use name_to_handle_at() fallback
>
> Helps when LTP built with older headers than kernel support.
...
> --- a/testcases/kernel/syscalls/fanotify/fanotify.h
> +++ b/testcases/kernel/syscalls/fanotify/fanotify.h
> @@ -13,6 +13,7 @@
>  #include <errno.h>
>  #include "lapi/fanotify.h"
>  #include "lapi/fcntl.h"
> +#include "lapi/name_to_handle_at.h"

Patch 2 immediately removes the name_to_handle_at() fallback from
include/lapi/name_to_handle_at.h and the configure check because all
supported C libraries already provide name_to_handle_at() in <fcntl.h>.
Since fanotify.h already includes "lapi/fcntl.h" and never calls
allocate_file_handle(), drop this #include and update the commit message
to state that it removes obsolete HAVE_NAME_TO_HANDLE_AT guards.

--- [PATCH 2/3] ---

> --- a/include/lapi/name_to_handle_at.h
> +++ b/include/lapi/name_to_handle_at.h
> @@ -14,22 +14,6 @@
>  #include "lapi/fcntl.h"
>  #include "tst_buffers.h"
>  
> -#ifndef HAVE_NAME_TO_HANDLE_AT

With the fallback block removed, <sys/syscall.h>, "config.h", and
"lapi/syscalls.h" at the top of this header are no longer needed and can
be removed as well.

--- [PATCH 3/3] ---

> --- a/include/lapi/name_to_handle_at.h
> +++ b/include/tst_allocate_file_handle.h
> @@ -4,8 +4,8 @@
>   * Author: Viresh Kumar <viresh.kumar@linaro.org>
>   */
>  
> -#ifndef LAPI_NAME_TO_HANDLE_AT_H__
> -#define LAPI_NAME_TO_HANDLE_AT_H__
> +#ifndef TST_ALLOCATE_FILE_HANDLE_H__
> +#define TST_ALLOCATE_FILE_HANDLE_H__

Since the header is moved out of lapi/ and renamed to
tst_allocate_file_handle.h, allocate_file_handle() should also be renamed
to tst_allocate_file_handle() to match the header name and the tst_ prefix
convention in include/tst_*.h.

> --- a/testcases/kernel/syscalls/fanotify/fanotify.h
> +++ b/testcases/kernel/syscalls/fanotify/fanotify.h
> @@ -13,7 +13,7 @@
>  #include <errno.h>
>  #include "lapi/fanotify.h"
>  #include "lapi/fcntl.h"
> -#include "lapi/name_to_handle_at.h"
> +#include "tst_allocate_file_handle.h"

fanotify.h and the fanotify tests do not use allocate_file_handle(), and
fanotify.h already includes "lapi/fcntl.h", so this include is unnecessary.

> --- a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c
> +++ b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c
> @@ -8,7 +8,7 @@
>   */
>  
>  #define _GNU_SOURCE
> -#include "lapi/name_to_handle_at.h"
> +#include "tst_allocate_file_handle.h"
...
> --- a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c
> +++ b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c
> @@ -5,7 +5,7 @@
>  
>  #define _GNU_SOURCE
>  #include <sys/stat.h>
> -#include "lapi/name_to_handle_at.h"
> +#include "tst_allocate_file_handle.h"

Neither name_to_handle_at02.c nor name_to_handle_at03.c calls
allocate_file_handle(). Include "tst_test.h" and "lapi/fcntl.h" directly
instead of "tst_allocate_file_handle.h".

Verdict - Needs revision

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
