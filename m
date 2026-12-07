Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E57606A31F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 02:43:14 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CCEBA3EA70A
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 03:43:12 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 15B8C3CFD9B
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 03:42:56 +0100 (CET)
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com
 [115.124.28.221])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 814B21A001CE
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 03:42:51 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436259|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_regular_dialog|0.0120053-0.00190938-0.986085;
 FP=5089401994507042985|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033068002237;
 MF=yehuaisheng@open-hieco.net; NM=1; PH=DS; RN=2; RT=2; SR=0;
 TI=SMTPD_---.kHwpWHJ_1796611366; 
Received: from 172.18.25.140(mailfrom:yehuaisheng@open-hieco.net
 fp:SMTPD_---.kHwpWHJ_1796611366 cluster:ay29) by smtp.aliyun-inc.com;
 Mon, 07 Dec 2026 10:42:46 +0800
Message-ID: <461bde1c-57eb-4528-b28d-e15c1fd4e3f1@open-hieco.net>
Date: Mon, 7 Dec 2026 10:42:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Huaisheng Ye <yehuaisheng@open-hieco.net>
To: Pradeep Susarla <pradeep.susarla@gmail.com>, ltp@lists.linux.it
References: <20261124131237.53712-1-pradeep.susarla@gmail.com>
Content-Language: en-US
In-Reply-To: <20261124131237.53712-1-pradeep.susarla@gmail.com>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] migrate_pages01: Convert to new API
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>



On 11/24/2026 9:12 PM, Pradeep Susarla wrote:
> Rewrite the test using the new test API:
>
> - Use TST_EXP_PASS() and TST_EXP_FAIL() instead of the legacy
>    check_ret() and check_errno() helpers. Nothing else uses them, so
>    remove them from migrate_pages_common.c, which then no longer needs
>    test.h.
> - Look up the allowed nodes once in setup() with get_allowed_nodes_arr()
>    instead of calling is_numa() and get_allowed_nodes().
> - Run the EPERM check in a SAFE_FORK() child and reap it with
>    tst_reap_children().
> - Replace tst_require_root() with .needs_root.
> - Add a description of what is tested.
>
> The tested cases are unchanged.
>
> Signed-off-by: Pradeep Susarla<pradeep.susarla@gmail.com>
> ---
>
> Notes:
>      Tested on a single-node x86_64 VM (kernel 6.18): all 9 checks pass, also with -i 3.
>      migrate_pages02 and migrate_pages03 still build against the trimmed
>      migrate_pages_common.c. make check-migrate_pages01 is clean.
>
>   .../syscalls/migrate_pages/migrate_pages01.c  | 313 +++++++-----------
>   .../migrate_pages/migrate_pages_common.c      |  28 --
>   .../migrate_pages/migrate_pages_common.h      |   2 -
>   3 files changed, 128 insertions(+), 215 deletions(-)
>
> diff --git a/testcases/kernel/syscalls/migrate_pages/migrate_pages01.c b/testcases/kernel/syscalls/migrate_pages/migrate_pages01.c
> index 428ca9a4..5112d6d6 100644
> --- a/testcases/kernel/syscalls/migrate_pages/migrate_pages01.c
> +++ b/testcases/kernel/syscalls/migrate_pages/migrate_pages01.c
> @@ -1,252 +1,195 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
>   /*
>    * Copyright (C) 2012 Linux Test Project, Inc.
> + * Copyright (c) 2026 Pradeep Susarla<pradeep.susarla@gmail.com>
> + */
> +
> +/*\
> + * Verify the errors returned by :manpage:`migrate_pages(2)`:
>    *
> - * This program is free software; you can redistribute it and/or
> - * modify it under the terms of version 2 of the GNU General Public
> - * License as published by the Free Software Foundation.
> - *
> - * This program is distributed in the hope that it would be useful,
> - * but WITHOUT ANY WARRANTY; without even the implied warranty of
> - * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
> - *
> - * Further, this software is distributed without any warranty that it
> - * is free of the rightful claim of any third person regarding
> - * infringement or the like.  Any license provided herein, whether
> - * implied or otherwise, applies only to this software file.  Patent
> - * licenses, if any, provided herein do not apply to combinations of
> - * this program with other software, or any other product whatsoever.
> + * - ESRCH when pid is -1 or no process with that pid exists
> + * - EINVAL when maxnode is invalid
> + * - EFAULT when old_nodes and new_nodes point to an invalid address,
> + *   a PROT_NONE mapping or an unmapped page
> + * - EINVAL when new_nodes contains a node that is not allowed
> + * - EPERM when an unprivileged process tries to migrate the pages of a
> + *   process owned by another user
>    *
> - * You should have received a copy of the GNU General Public License
> - * along with this program; if not, write the Free Software
> - * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA
> - * 02110-1301, USA.
> + * Also verify that migrating the pages of the calling process from a node
> + * to the same node succeeds.
>    */
>   
> -/*
> - * errno tests for migrate_pages() syscall
> - */
> -#include <sys/types.h>
> -#include <sys/syscall.h>
> -#include <sys/wait.h>
> -#include <sys/mman.h>
>   #include <errno.h>
> -#include <stdio.h>
> +#include <pwd.h>
>   #include <stdlib.h>
>   #include <string.h>
>   #include <unistd.h>
> -#include <pwd.h>
> +#include <sys/mman.h>
>   
> -#include "test.h"
> -#include "tso_safe_macros.h"
> +#include "tst_test.h"
>   #include "lapi/syscalls.h"
>   #include "numa_helper.h"
>   #include "migrate_pages_common.h"
>   
> -char *TCID = "migrate_pages01";
> -int TST_TOTAL = 1;
> -
> -option_t options[] = {
> -	{NULL, NULL, NULL}
> -};
> -
>   #ifdef HAVE_NUMA_V2
>   
>   static unsigned long *sane_old_nodes;
>   static unsigned long *sane_new_nodes;
> -static int sane_nodemask_size;
> -static int sane_max_node;
> -
> -static void setup(void);
> -static void cleanup(void);
> +static unsigned long *invalid_new_nodes;
> +static unsigned long sane_max_node;
> +static size_t sane_nodemask_size;
> +static int invalid_node = -1;
> +static int *nodes;
> +static int num_nodes;
> +static struct passwd *ltpuser;
> +
> +static long sys_migrate_pages(pid_t pid, unsigned long maxnode,
> +			      const unsigned long *old_nodes,
> +			      const unsigned long *new_nodes)
> +{
> +	return tst_syscall(__NR_migrate_pages, pid, maxnode, old_nodes,
> +			   new_nodes);
> +}
>   
> -static void test_sane_nodes(void)
> +static void verify_sane_nodes(void)
>   {
> -	tst_resm(TINFO, "test_empty_mask");
> -	TEST(tst_syscall(__NR_migrate_pages, 0, sane_max_node,
> -		     sane_old_nodes, sane_new_nodes));
> -	check_ret(0);
> +	TST_EXP_PASS(sys_migrate_pages(0, sane_max_node, sane_old_nodes,
> +				       sane_new_nodes),
> +		     "migrate_pages() from node %d to node %d",
> +		     nodes[0], nodes[0]);
>   }
>   
> -static void test_invalid_pid(void)
> +static void verify_invalid_pid(void)
>   {
> -	pid_t invalid_pid = -1;
> -
> -	tst_resm(TINFO, "test_invalid_pid -1");
> -	TEST(tst_syscall(__NR_migrate_pages, invalid_pid, sane_max_node,
> -		     sane_old_nodes, sane_new_nodes));
> -	check_ret(-1);
> -	check_errno(ESRCH);
> -
> -	tst_resm(TINFO, "test_invalid_pid unused pid");
> -	invalid_pid = tst_get_unused_pid(cleanup);
> -	TEST(tst_syscall(__NR_migrate_pages, invalid_pid, sane_max_node,
> -		     sane_old_nodes, sane_new_nodes));
> -	check_ret(-1);
> -	check_errno(ESRCH);
> +	pid_t unused_pid = tst_get_unused_pid();
> +
> +	TST_EXP_FAIL(sys_migrate_pages(-1, sane_max_node, sane_old_nodes,
> +				       sane_new_nodes),
> +		     ESRCH, "migrate_pages() with pid -1");
> +
> +	TST_EXP_FAIL(sys_migrate_pages(unused_pid, sane_max_node,
> +				       sane_old_nodes, sane_new_nodes),
> +		     ESRCH, "migrate_pages() with unused pid %d", unused_pid);
>   }
>   
> -static void test_invalid_masksize(void)
> +static void verify_invalid_masksize(void)
>   {
> -	tst_resm(TINFO, "test_invalid_masksize");
> -	TEST(tst_syscall(__NR_migrate_pages, 0, -1, sane_old_nodes,
> -		     sane_new_nodes));
> -	check_ret(-1);
> -	check_errno(EINVAL);
> +	TST_EXP_FAIL(sys_migrate_pages(0, -1, sane_old_nodes, sane_new_nodes),
> +		     EINVAL, "migrate_pages() with maxnode -1");
>   }

Hi Pradeep,

I have tested your patch on an eight-node x86-64 platform, and it works 
as expected.

There is one suggestion.
Could you consider replacing TST_EXP_FAIL() with TST_EXP_FAIL2() for the 
migrate_pages() failure test cases?

migrate_pages() may return a positive value on success (the number of 
pages that could not be migrated), rather than always returning 0.
Therefore, TST_EXP_FAIL2() is more appropriate and better reflects the 
syscall's return-value semantics.

This would make the test code more consistent with the LTP API conventions.

Thanks,
Huaisheng Ye



-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
