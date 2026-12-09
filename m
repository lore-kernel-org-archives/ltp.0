Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BF1606A31D
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 21:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAK6fYiL
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 44DD13E2345
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:32 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 840BD3E2345
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:57:16 +0100 (CET)
Received: from mail-pj2-x02.google.com (mail-pj2-x02.google.com
 [IPv6:2607:f8b0:4864:39::2])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 18E72600071
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:57:16 +0100 (CET)
Received: by mail-pj2-x02.google.com with SMTP id
 98e67ed59e1d1-3b5aabaaf5cso421988a91.1
 for <ltp@lists.linux.it>; Wed, 09 Dec 2026 13:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853434; x=1797458234; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YtVMhdhuCoLbB5+1jxvHWpdbSsRpr5kyrVRMg1b15Xs=;
 b=aAK6fYiLbbQtjIAseHIJehfclnYRCvpCpxCz4X+ajD+Yo3FH1Z3idG5cd5QoZBbZsQ
 yUcgGxTX9u8QdYJZgDrvmW3+TTmQ1vjSEOHKD9Il/nwejtYGYgIYH04+HpqUMq65fHpz
 lFg/+kzJNe3iWtYKrj5FW1AkUBHE69n5eJvC0o7Bis+q63z7wV+pjYVr7b7NKItpkVbL
 j8YUikHCdjvUM9jHhB80H+MsZ51dCgw1ATAQKLlUN4QNXY449ic4gIoT5IXpe+I0hMJm
 l+mUC9dd8NVYbZ2tU4LGIdvIcaNhWvcO6aqn1UNcT+4TOB4IngvJA0h/G2SyAAT8I68q
 i21w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853434; x=1797458234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YtVMhdhuCoLbB5+1jxvHWpdbSsRpr5kyrVRMg1b15Xs=;
 b=bzAxdUaxq0qhrBe4FLU/GjYOlftiX2ykeUSorgz5IBSefx5LPBuUaGTIX88DHtY4oC
 TsfjpALBu3O2TruUYeJeql68p4Yr7nkY67JevpUKWAzzfIvBFFzu0QUfQN5vRcUANUjW
 7Kosrx7M4Df2IMfau79k8NNuD4BHrQyyuRhlRpdm0o/YqQcXP05RQtsQ3tvGRuWSP6rR
 PVrYmefco1oNMspC8Ffi+7PpTGCnDjlYa+22Jzg8pmXXOw/Egmcr99Ggl4mcvYKEEqsA
 G3gRCzZuWG9FLFcgYCY3sYcPH/36eFHyKo0zU2NPhYnJ/Fe71thnRX7h6/tcqJPMwtCQ
 rO3A==
X-Gm-Message-State: AB4q+uHQi/oJiIsmbj08xyDGA8cdQVDEn4TN+w4ukQT8PQnZ/cBl2+V/
 UFOA5gN9CPL/FNSlrAeJfjOt96MCa8XdpRV1+1mVgIxXSvEwbyr6LpVY
X-Gm-Gg: AZFdTZdQ+lULzcXABve8Yiwm3hBQxMAvhPr8y5QxWXb7lNjlUY+mGKug0Ss2BTNks/V
 3OheCKwOfVgojlczX0SNiJ+Xh2P5KU93S4+dDPUdtGWFlC4sXKpvknPqOnt5Uc9+jVgf4gY6H4g
 XjlF63kWz01o+LOeniEPtiumFFSwoTV4vQ9p4U0bjWq23cGP1swEFJzOIBOlgRcAEqYIj//kfE8
 9FxexmWKDJ2dxnh+ntv8j1vKmdtCbijBSAo+hRchGVD0CsDOx47UgUX39th8BTaGWtu47AycS21
 w/+9MsfyWmhd7jigB5bOPXnwFLNtElQMaQnAPIcZFhmQzlhTUaaHDCU92fkcGgQpAkHUb79Qdhw
 Zle1hyLIOietBjDu3b59WAIctnlCV+6aHY0vdRB2zyWPE2sfmuQ835obtYUbVq8gfEhGuuQTJ1D
 L5LJs/sfQJWY/Lc9kqXd8lrggJgtM0W//cClDcbSRbcJrW95hGkE+jp3+ZSike7HTYz+o9NwcMO
 j8fp/lSYTAlkTO3YbT6XQoMsb2rBr9h9Um88W8dUcr/zJDswKrNl1c1XS3Z8oFMn1SsenivnBy7
 opM7uLUWNVj/Tg3JkyF3gKD0TWlGQoXhD8jWz2kYRaB1eDcg4HE3VFvJRbjby92Zq39wRMrbTQj
 5Z+BIifdeR+HrgA3+jOmlBDjDtmMDS/SUf9GDWI3SilSvaXkRoIAiJ6fAYV3T+w==
X-Received: by 2002:a17:90a:d884:b0:3ac:6fcf:81a2 with SMTP id
 98e67ed59e1d1-3b86f711a5cmr4045606a91.57.1796853434487; 
 Wed, 09 Dec 2026 13:57:14 -0800 (PST)
Received: from ip-10-0-142-6.us-west-2.compute.internal
 (ec2-3-42-157-126.us-west-2.compute.amazonaws.com. [3.42.157.126])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d2104bbsm937964a91.1.2026.12.09.13.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:57:14 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Martin Doucha <mdoucha@suse.cz>
Date: Wed,  9 Dec 2026 21:57:13 +0000
Message-ID: <20261209215713.5615-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209162445.40887-1-mdoucha@suse.cz>
References: <20261209162445.40887-1-mdoucha@suse.cz>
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
Subject: Re: [LTP] pids.sh: Fix cleanup race condition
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

Hi Martin,

On Wed Dec 9 17:24:40 2026 +0100, Martin Doucha <mdoucha@suse.cz> wrote:
> pids.sh: Fix cleanup race condition

>  cleanup()
>  {
> -	killall -9 pids_task2 >/dev/null 2>&1
> -	killall -9 pids_task1 >/dev/null 2>&1
> +	killall -9 -w pids_task2 >/dev/null 2>&1
> +	killall -9 -w pids_task1 >/dev/null 2>&1
>  
>  	cgroup_cleanup
>  }

The -w option is a psmisc extension not supported by BusyBox killall (e.g.
on Alpine), which treats -w as a process name and returns without waiting.
Also, in case9(), pids_task1 forks an orphaned child into $testpath/child1,
and stop_pids_tasks_path() runs wait $i (which fails immediately since the
orphan is not a shell child) right before rmdir $testpath/child1 runs inside
case9(), leaving $testpath/child1 behind if rmdir races with process exit so
cgroup_cleanup still fails on a busy cgroup. Waiting for $path/$task_list to
become empty in stop_pids_tasks_path() (and in cleanup() before removing any
remaining $testpath/child* directories and calling cgroup_cleanup) avoids
both issues.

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
