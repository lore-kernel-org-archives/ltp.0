Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CC8606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 12:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jEjDPov;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BwFOwJj2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0jEjDPov;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BwFOwJj2
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8A8E53E9CFC
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 13:47:22 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6DF633E5DD6
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:47:08 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id AAEB760095D
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:47:07 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 3B69A222BC;
 Fri, 11 Dec 2026 12:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796993168;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pn/NoQsbeJtkffW8VA9qMiM3q+LuPLTY6eQidAkd8sQ=;
 b=0jEjDPov4EPaMJvVMgZ/hKoaodyHtVjPdJoN63tLk+jO4HLyZQ3dBz2Ys0LY5TJilbh6Dl
 AYsW87q5+m6Yvl9Gsli7PwcQZpSByH/fnaUx7yExKbYeu8QmEv5fcHSs5oTAQmsUuOaAms
 +0Rwvmqb1Ib+UsQyk8aWscC/nPACk1E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796993168;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pn/NoQsbeJtkffW8VA9qMiM3q+LuPLTY6eQidAkd8sQ=;
 b=BwFOwJj2wA8I5smAvS3Xouh7sCp4T8os2n7HFy8iIhzbY+fuWYkRhWC2o4r0JkFm7OBahx
 Z+Hc1QikYFJbsfCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796993168;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pn/NoQsbeJtkffW8VA9qMiM3q+LuPLTY6eQidAkd8sQ=;
 b=0jEjDPov4EPaMJvVMgZ/hKoaodyHtVjPdJoN63tLk+jO4HLyZQ3dBz2Ys0LY5TJilbh6Dl
 AYsW87q5+m6Yvl9Gsli7PwcQZpSByH/fnaUx7yExKbYeu8QmEv5fcHSs5oTAQmsUuOaAms
 +0Rwvmqb1Ib+UsQyk8aWscC/nPACk1E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796993168;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pn/NoQsbeJtkffW8VA9qMiM3q+LuPLTY6eQidAkd8sQ=;
 b=BwFOwJj2wA8I5smAvS3Xouh7sCp4T8os2n7HFy8iIhzbY+fuWYkRhWC2o4r0JkFm7OBahx
 Z+Hc1QikYFJbsfCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8D148134B2;
 Fri, 11 Dec 2026 12:46:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id cm/SBorwG2vXGgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 11 Dec 2026 12:46:02 +0000
Date: Fri, 11 Dec 2026 13:45:54 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Cyril Hrubis <chrubis@suse.cz>
Message-ID: <20261211124554.GA608884@pevik>
References: <20261125210933.2913177-1-anders.roxell@linaro.org>
 <20261125210933.2913177-5-anders.roxell@linaro.org>
 <axfsTvWLs37zlita@yuki.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axfsTvWLs37zlita@yuki.lan>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3 4/4] openposix: Add runtest files for kirk
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Reply-To: Petr Vorel <pvorel@suse.cz>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

> Hi!
> > diff --git a/testcases/open_posix_testsuite/scripts/generate-runtest.sh b/testcases/open_posix_testsuite/scripts/generate-runtest.sh
> > new file mode 100755
> > index 000000000000..d523fa483bb6
> > --- /dev/null
> > +++ b/testcases/open_posix_testsuite/scripts/generate-runtest.sh
> > @@ -0,0 +1,35 @@
> > +#!/bin/sh
> > +# SPDX-License-Identifier: GPL-2.0-or-later
> > +# Copyright (c) 2026 Linaro Limited
> > +
> > +if [ $# -ne 3 ]; then
> > +	echo "Usage: $(basename "$0") <installed testdir> <testdir relative to LTPROOT> <suite>" >&2
> > +	exit 1
> > +fi
> > +
> > +installed_testdir=$1
> > +testdir_rel=$2
> > +suite=$3
> > +
> > +cd "$installed_testdir" || exit 1
> > +
> > +if [ ! -d "$suite" ]; then
> > +	echo "$installed_testdir/$suite does not exist" >&2
> > +	exit 1
> > +fi
> > +
> > +run_tests_line='^[^ ]*/run-tests\.sh [^ ]* '
> > +
> > +find "$suite" -name speculative -prune -o -name run.sh -print | sort | \
> > +while read -r run_sh; do
> > +	if ! grep -q "$run_tests_line" "$run_sh"; then
> > +		echo "$run_sh has no run-tests.sh line" >&2
> > +		exit 1
> > +	fi
> > +	dir=${run_sh%/run.sh}
> > +	tests=$(sed -n "s,$run_tests_line,,p" "$run_sh")
> > +	for test_name in $tests; do
> > +		[ -f "$dir/$test_name" ] || continue
> > +		echo "${test_name%.*} openposix_run.sh ${testdir_rel:+$testdir_rel/}$dir/$test_name"
> > +	done
> > +done

> This script is a bit ugly, we parse files we generated during the make
> install phase, that is INSTALL_TARGETS from the Makefile.

> I guess that the cleanest solution would be to generate the runtest file
> along with the makefiles from the scripts/generate-makefile.sh:

> diff --git a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
> index 1c12a456c..9e0a7a2ba 100755
> --- a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
> +++ b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
> @@ -94,6 +94,10 @@ generate_makefile() {
>                 esac
>         done

> +       for t in ${tests}; do
> +               echo "openposix_run.sh $prereq_dir $t" >> openposix-runtest
> +       done
> +
>         if [ ! -f "$makefile.1" ]; then

>                 cat > "$makefile.1" <<EOF
> @@ -315,6 +319,8 @@ export PATH="$PATH:`dirname "$0"`"
>  AUTHORDATE=`grep "Ngie Cooper" "$0" | head -n 1 | sed 's,# *,,'`
>  TOP_SRCDIR=${TOP_SRCDIR:=`dirname "$0"`/..}

> +echo "# Generated Open Posix Test runtest file" > openposix-runtest
> +
>  # For the generic cases.
>  generate_locate_test_makefile buildonly '.test' "$buildonly_compiler_args"
>  generate_locate_test_makefile runnable '.run-test'

Sounds reasonable, I'm sorry to overlook it.

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
