Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7400606A33A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liQII4iS
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 385243E9C8C
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 10:19:17 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 647863C025A
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 10:19:01 +0100 (CET)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id F2905100095F
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 10:19:00 +0100 (CET)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc1b6e4ef0so6275375e9.3
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 01:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980740; x=1797585540; darn=lists.linux.it;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AY8pQHo82LGc6HjNi939xcDo/q47wr9An5vYB6VKzIA=;
 b=liQII4iSZRcuAc2hhoNvXy3IDF7AZSJiKNGPAzVbQ/TQqEpa2DdAdaVU+OQ4Nre/tb
 pExYUCMseV0DFbxQS+l21zzXgqqrjGxnvhB1NTJuzZp9ZxWXmrajG9pl0Ir4DnJBfHTP
 +1AeFVX0XqfCTCblSd7LtZEY80W92vg2wN4f8NPjWCIl9lsopzeZapzzrn+rTqngP710
 UFdISjcq/GCyZhItiEq7uLWOX7imrjfqFFNCOsa+pIvl01uGgPQb4BjVC+ivqFdXIJRS
 jh4a7G70EVNTU6zY/C5Oa6aXymMYr3BFq+BMsfxuB0mRfR/S27VPVmx+7CluqmHUI6RT
 gxGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980740; x=1797585540;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AY8pQHo82LGc6HjNi939xcDo/q47wr9An5vYB6VKzIA=;
 b=0r3iwRqHiFPnzGXxM3mj8ix6+Iz8PdvHZm23WlwLgl4xIpOtt8Nkbs9JY+e61hnI9P
 ga/Pg043CpNHxdM6AzGmYjX9Ez7yncopSTEee1tsbpWKPjmqAbxesDbuBDUbMZeEsiTc
 9GNfaM076gWPFtgvh7acM/nD7e0BweTqcih+7N+w77KSBtqhRMTW3l/7rnZH9ROQrq/B
 Ds+UZpUD8GAsamUn6AX/42vyvftqC4rw5SonsSyfjgneYvtc2XzDBd62JQKj2Y0wWZTZ
 XzA0OAhZuIjdQ4s32HAZ2ZdmmhQCa74uQliYOCSo71e+baOSv6NwB/JHAZrMkuz/IFSg
 P+0A==
X-Forwarded-Encrypted: i=1;
 AL+hErF0MA8oLSMF3nI427YZAfdCPkv6JRjxtNTHv0xR14/elCbKdeMt/UEYrx0yC/ppDKmHKXI=@lists.linux.it
X-Gm-Message-State: APuU4Z9lLl18hBcuEZxfXdujyYNQ4cpos5GlQehzjqvlZ4jfCChp+mRF
 DwpzMk2iDzqK4ZwWUUDXkZPWSXQHDQfQ8+pQ+wlsGxnWkyKyhPHvvxwd
X-Gm-Gg: AZFdTZcPtvDQolN0endjIRvVXg0VPyGuQyMk+ur8BzZIsRN4rYI2wKHgvjt7y67GL++
 lQMX2PCcvTzkjBV6FRQsBIEHMIAS98AF5jqgCDdRTxOeVbGvlU6YhRXuxaYx9ckOILRsfgXyZEj
 VyIHilm/ZuMRgjmebjeC02Jfd0RjX5/5J2gFwFbKvhGM/jhozHWu9EKXkRNEeF/WJu+QQ8lwEwx
 gwWEatvxFg9zLg1nDxXrGQWtPOITSU5m7dxKFavSTbHxKNnU6P/EgZULjLm69oGWT+8MG+adk4t
 8URWJ5V4qq2Cmh087DJyy/R8AC2JLTOwOE5nM6J8CHzRHecgC3tnZffn47dTCH7g0oqrhC1hAiC
 MJlj5pb4wDlPaDj3cnVpwYygJkNztwfodc0YmNISruv2eY1fRlVsc6hcIUDYezL+cR+dqSWHd6L
 v+RiLfPtsOaIP9HSZKWYhvlM2mTzFYevKl4q1n/UsyN/vmzALBh2diRB4KCYw2aea7xXUBiSwzI
 /asGVP9ZMNLcetvPYDj/7crJOQAz45Ysw52fDjDUrDRq7vNHg7xladDsM7IAWr1DuNoefCOn5m3
 DCTYCHJsZWpVum6Eg5CwSBjHxEogFj5x2jH88D8L+Dcxgi6v1kvbb4QR0Gm97BE6rALZdowVFcP
 0djdglh0V0sw=
X-Received: by 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id
 5b1f17b1804b1-4bc27a1ffb6mr35235855e9.19.1796980740099; 
 Fri, 11 Dec 2026 01:19:00 -0800 (PST)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ab67bsm28082735e9.13.2026.12.11.01.18.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:18:59 -0800 (PST)
Date: Fri, 11 Dec 2026 10:18:57 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: Martin Doucha <mdoucha@suse.cz>
Message-ID: <20261211091857.GA222709@pevik>
References: <20261210155250.47587-1-mdoucha@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210155250.47587-1-mdoucha@suse.cz>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3 1/2] pids.sh: Use waitpid to wait for detached
 subprocesses
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Martin,

> Some test cases spawn detached processes in the test cgroups. Regular
> wait command only reaps descendants of the calling shell. Use waitpid
> to reap processes which regular wait cannot find.

waitpid is not not part of busybox, therefore this requires util-linux.
But since this is a fallback, I'm ok that test will not be fixed on minimal
environments.

Thanks for fixing, whole patch merged.

Kind regards,
Petr

> +++ b/testcases/kernel/controllers/pids/pids.sh
> @@ -82,6 +82,7 @@ stop_pids_tasks_path()
>  	for i in $(cat "$path/$task_list"); do
>  		kill -9 $i 2>/dev/null
>  		wait $i 2>/dev/null
> +		[ $? -eq 127 ] && waitpid -e $i 2>/dev/null
>  	done
>  }

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
