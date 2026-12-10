Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9B8606A31A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=iTbd7o1Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EdFsi4RU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796908921; h=message-id :
 date : mime-version : to : references : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-transfer-encoding :
 content-type : sender : from;
 bh=wrtV3ib/qYwl8+hhDxJAe7+CFC87gNKx1tKqEATCumQ=;
 b=iTbd7o1Y8JOpeqnmS81wlDFe0ta+SckbMufARwSnxFyWVZN/UjwAOyAOsSSvyRj1MGcnn
 AvliCOKUM19EZGkGIZOG3BXl4FQmej6FiAjTyWzsz7I/iGtBoTdAnWVEhLMe8zL5YELk10G
 cyq1AqpKwiMwf+j3LTkdEanGIXekmJY=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 05E4F3E9DFF
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:01 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 540F73C143B
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 14:21:41 +0100 (CET)
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 8393A2009A1
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 14:21:40 +0100 (CET)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1995464f8f.3
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 05:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796908900; x=1797513700; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DrobbVZmPa0t92T6kbH4SIFKdw638fwv3okPeaVxpk8=;
 b=EdFsi4RUIIK4TFPlo+FMqDX0XY7ipR9aDKQXMB36OledcLYVTW2kjv9SCsljZkqDLT
 +gOz16K3IvcEXe41OzsXF+jSMSS/WSdDgg5P3V8Rq5V2pTYT+6SnVs7siEP1UO+yyJOO
 8XJ7qZpUc8+Fc/Yj+WltPppDLNBcPkysJDK9ppCxg2+jw5ph5IQDB7iokwosmi6mLZnB
 IDCzW1qAHuNf851EiujdfU0Cak5Nx30hBBQZ6sKdMswd30n7DRygpDT9EvIHNcOPuvlQ
 JA98LvDYSA0+oKYZMpZRjro4b5OT7KVb++DjFdHx8UaMxIIQqHjWoODJFE9Yn58UCQtk
 cU/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908900; x=1797513700;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DrobbVZmPa0t92T6kbH4SIFKdw638fwv3okPeaVxpk8=;
 b=GpwfJbfwT7pbQlLwNOIEQpfTJznawjvA97LZWvE65ivozs4UCfyDyelnp7BGQXo8gA
 WLmChoqA1vxPM0rArK8j5hGWli0wB+GbqJbPazGj2Lkn/5OpUD5p+4fAJD6VjLx4qwWu
 srBfWbXByvybpHr3s9I+mQunt9YISFPAJyiJpVQGFshDQlpqs5Di1DHRiqfAaRfTUFqD
 R1V5q+3yMc7yKIwUBVfmcgTJNEr7L8tYN25J6nlYn2lspliZ/VXCMmSUtMFAOIVg1Kjs
 UYm0PbnDdoyRsUFjPxYXsmn92B1DRJNxV0ruMQi1nqFJyu1x0LDdoyLK3ONpsRoZ8dKc
 QneA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnnFjmP59WXnJhIbEAX2DsdS8irxDf3RL7kud4f8k3W3ZvwaSGGY2nJMqBpuI1dirqcxA=@lists.linux.it
X-Gm-Message-State: AB4q+uG9ayvsYqaMvM3UHnvI1wYimhI9iZPxmvgeHN49LrHr5YrwGtQf
 uSdcdDE1PJXInvwvM30P7IjkmlesjJTS6ana5XhShag0eSh4A7yQQ5MJXFy3hKACf+E=
X-Gm-Gg: AZFdTZcXerzJPQxZRlzjr+TNIvB7qeGus6fjpvHvphZhx6CQEHn/5Vg+I9FDlVxLUNu
 2z0H3Li7j7/t2M1WnQb/J+7fyuBUjPkd2w9oOmB4XSKlj4fKzF6hIQ9GAYBUFjmUmtrqk0Cg+Qo
 f50WV+nvu/FdX2NozjZnfU0+TfFzu4fMehuFwZkC7NHyN7UyQp3ytlE6FGO5uUXz/5x2xUGCWGh
 o1gWq/TSYiNZ6kf+2uhCj6zfzZqsSqFoWjG7LSimSQihxta4ObBnoeI25TYMq5dZuV2dTZWkXnl
 jo0tbNaOQuo/WL4MOEaV1c+BPXoNOp01sbt3qVc1I5T5+C7ntnJylv7WQQkokvb3LtV2AG6+xFY
 FrUCnN03AUUUmazBteaoBS7Io4KeDnWGxQtuShMCy619DDDfgIk7EpH+OPnoEdtFCWAvMJzdwjL
 g3yXnWn5jO4AMl0+3Mx5RwHmuXANBs/78RABL7FGONT+C7oEA2cTh/TAwPbByy8HOIVacyJ/Xu5
 qWkYJyhWUshh4zsScLXip2Y16Fr/IXTeAJ1UpNFf6xLcnjexpJ00S/fiK2bGWOdIAI1eWPka7kA
 wfkci206EI7dc55GO4hPjeZ57HyEwaH9aB8i
X-Received: by 2002:a5d:5947:0:b0:48d:ff71:dd87 with SMTP id
 ffacd0b85a97d-4e04adeb2e4mr7496461f8f.17.1796908899742; 
 Thu, 10 Dec 2026 05:21:39 -0800 (PST)
Received: from [192.168.1.109] ([176.114.240.8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c80c54sm14047141f8f.46.2026.12.10.05.21.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 05:21:39 -0800 (PST)
Message-ID: <d78da315-289b-4abd-b6fa-2c4fcd94d104@suse.com>
Date: Thu, 10 Dec 2026 14:21:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Petr Vorel <pvorel@suse.cz>, ltp@lists.linux.it
References: <20261210102239.194330-1-pvorel@suse.cz>
 <20261210102239.194330-3-pvorel@suse.cz>
Content-Language: en-US
In-Reply-To: <20261210102239.194330-3-pvorel@suse.cz>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2 2/3] lapi: Remove {name_to,
 open_by}_handle_at() fallbacks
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
> name_to_handle_at() and open_by_handle_at() were added into various libc
> long time ago:
> 
> * glibc 2.14 (2011; we support glibc >= 2.22)
> * musl 1.1.21 (2019)
> * uclibc-ng v1.0.35 (2020)
> 
> It should be safe to remove it.
> 
> Acked-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
> ---
>   configure.ac                     |  1 -
>   include/lapi/name_to_handle_at.h | 16 ----------------
>   2 files changed, 17 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index d75e94162d..a921235c60 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -136,7 +136,6 @@ AC_CHECK_FUNCS_ONCE([ \
>       modify_ldt \
>       mount_setattr \
>       move_mount \
> -    name_to_handle_at \
>       open_tree \
>       open_tree_attr \
>       openat \
> diff --git a/include/lapi/name_to_handle_at.h b/include/lapi/name_to_handle_at.h
> index 7c76438ece..e5e29011bf 100644
> --- a/include/lapi/name_to_handle_at.h
> +++ b/include/lapi/name_to_handle_at.h
> @@ -14,22 +14,6 @@
>   #include "lapi/fcntl.h"
>   #include "tst_buffers.h"
>   
> -#ifndef HAVE_NAME_TO_HANDLE_AT
> -static inline int name_to_handle_at(int dfd, const char *pathname,
> -                                    struct file_handle *handle,
> -                                    int *mount_id, int flags)
> -{
> -	return tst_syscall(__NR_name_to_handle_at, dfd, pathname, handle,
> -			   mount_id, flags);
> -}
> -
> -static inline int open_by_handle_at(int mount_fd, struct file_handle *handle,
> -                                    int flags)
> -{
> -	return tst_syscall(__NR_open_by_handle_at, mount_fd, handle, flags);
> -}
> -#endif /* HAVE_NAME_TO_HANDLE_AT */
> -

nit:
with these changes, should we also remove
<sys/syscall.h>, "config.h" and "lapi/syscalls.h" headers


>   /* Returns a valid pointer on success, NULL on errors */
>   static inline struct file_handle *
>   allocate_file_handle(int dfd, const char *pathname)


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
