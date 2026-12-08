Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C496E606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 11:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=shAQeXVb;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HyK7vx+H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=shAQeXVb;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HyK7vx+H
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C9AE83EA59D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 12:38:38 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F13473C8583
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 12:38:21 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 9164060004B
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 12:38:20 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 0403B1FD8D;
 Tue,  8 Dec 2026 11:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796729899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lciDcZsBjK7vyviC0O/jGp69RrCxG25uFSzMGfR7eBM=;
 b=shAQeXVbxAvfpIywQvkQ2k6VDpKnQEZhkAh7UVdJEbdbtcSCv+XoKbj324Ld+9hjDBnNCB
 6SKgrOfgFUstylemy1eeB+BxA9TN+JyNvn6/Kh68f5M9GvYnOiiQwjMpNlQe8fpshBb0L9
 Qrd6jCOvsJ3RApTXhfIayQd+nEJ8ipc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796729899;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lciDcZsBjK7vyviC0O/jGp69RrCxG25uFSzMGfR7eBM=;
 b=HyK7vx+H6KzGHo0VQ5kwjjyVChGrWTiwOFE3itfVR9kbhYeIQzcPJZE4xpbmNW9sgzr7YX
 Ocqd6z6dJduRnoCA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=shAQeXVb;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=HyK7vx+H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796729899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lciDcZsBjK7vyviC0O/jGp69RrCxG25uFSzMGfR7eBM=;
 b=shAQeXVbxAvfpIywQvkQ2k6VDpKnQEZhkAh7UVdJEbdbtcSCv+XoKbj324Ld+9hjDBnNCB
 6SKgrOfgFUstylemy1eeB+BxA9TN+JyNvn6/Kh68f5M9GvYnOiiQwjMpNlQe8fpshBb0L9
 Qrd6jCOvsJ3RApTXhfIayQd+nEJ8ipc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796729899;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lciDcZsBjK7vyviC0O/jGp69RrCxG25uFSzMGfR7eBM=;
 b=HyK7vx+H6KzGHo0VQ5kwjjyVChGrWTiwOFE3itfVR9kbhYeIQzcPJZE4xpbmNW9sgzr7YX
 Ocqd6z6dJduRnoCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9D1391339F;
 Tue,  8 Dec 2026 11:38:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id NOyTHirsF2tJbQAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Tue, 08 Dec 2026 11:38:18 +0000
Date: Tue, 8 Dec 2026 12:38:54 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Anders Roxell <anders.roxell@linaro.org>
Message-ID: <axfsTvWLs37zlita@yuki.lan>
References: <20261125210933.2913177-1-anders.roxell@linaro.org>
 <20261125210933.2913177-5-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125210933.2913177-5-anders.roxell@linaro.org>
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; MIME_TRACE(0.00)[0:+];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 TO_MATCH_ENVRCPT_ALL(0.00)[]; ARC_NA(0.00)[];
 FROM_HAS_DN(0.00)[]; DKIM_TRACE(0.00)[suse.cz:+];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCPT_COUNT_THREE(0.00)[3];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 0403B1FD8D
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi!
> diff --git a/testcases/open_posix_testsuite/scripts/generate-runtest.sh b/testcases/open_posix_testsuite/scripts/generate-runtest.sh
> new file mode 100755
> index 000000000000..d523fa483bb6
> --- /dev/null
> +++ b/testcases/open_posix_testsuite/scripts/generate-runtest.sh
> @@ -0,0 +1,35 @@
> +#!/bin/sh
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +# Copyright (c) 2026 Linaro Limited
> +
> +if [ $# -ne 3 ]; then
> +	echo "Usage: $(basename "$0") <installed testdir> <testdir relative to LTPROOT> <suite>" >&2
> +	exit 1
> +fi
> +
> +installed_testdir=$1
> +testdir_rel=$2
> +suite=$3
> +
> +cd "$installed_testdir" || exit 1
> +
> +if [ ! -d "$suite" ]; then
> +	echo "$installed_testdir/$suite does not exist" >&2
> +	exit 1
> +fi
> +
> +run_tests_line='^[^ ]*/run-tests\.sh [^ ]* '
> +
> +find "$suite" -name speculative -prune -o -name run.sh -print | sort | \
> +while read -r run_sh; do
> +	if ! grep -q "$run_tests_line" "$run_sh"; then
> +		echo "$run_sh has no run-tests.sh line" >&2
> +		exit 1
> +	fi
> +	dir=${run_sh%/run.sh}
> +	tests=$(sed -n "s,$run_tests_line,,p" "$run_sh")
> +	for test_name in $tests; do
> +		[ -f "$dir/$test_name" ] || continue
> +		echo "${test_name%.*} openposix_run.sh ${testdir_rel:+$testdir_rel/}$dir/$test_name"
> +	done
> +done

This script is a bit ugly, we parse files we generated during the make
install phase, that is INSTALL_TARGETS from the Makefile.

I guess that the cleanest solution would be to generate the runtest file
along with the makefiles from the scripts/generate-makefile.sh:

diff --git a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
index 1c12a456c..9e0a7a2ba 100755
--- a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
+++ b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
@@ -94,6 +94,10 @@ generate_makefile() {
                esac
        done

+       for t in ${tests}; do
+               echo "openposix_run.sh $prereq_dir $t" >> openposix-runtest
+       done
+
        if [ ! -f "$makefile.1" ]; then

                cat > "$makefile.1" <<EOF
@@ -315,6 +319,8 @@ export PATH="$PATH:`dirname "$0"`"
 AUTHORDATE=`grep "Ngie Cooper" "$0" | head -n 1 | sed 's,# *,,'`
 TOP_SRCDIR=${TOP_SRCDIR:=`dirname "$0"`/..}

+echo "# Generated Open Posix Test runtest file" > openposix-runtest
+
 # For the generic cases.
 generate_locate_test_makefile buildonly '.test' "$buildonly_compiler_args"
 generate_locate_test_makefile runnable '.run-test'


-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
