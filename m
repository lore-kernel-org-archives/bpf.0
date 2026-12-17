Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520987;
	b=kKiSpJciRnbLX9viBUgDKsHhwBG0mnYbWFU09m3F5lCC2CTQWNdEpwzjAtKzixkNyNez
	 xpH9I8fLAets/gajrQdZIFon+u48M8gdRlbXcHh6V6SuyfNbFv0s2i/PzAiHS8OA8vnjA
	 3QqfZdb16xzCl9qvGAwROPjyV0Yc7Ffk+EvjXcxoXnWi4VbmHyr/tY48VwJMdKkCOt/0r
	 Qet3lpfqnJtiAertYGPXnvZYEirWUext0aS//kuMR2seoI6yC/d1OnOH8JMSl9jkjmV4j
	 gNswjoArtfEvAHUPuIQgFND5nYCkLlhFSsGpD45rRxt2IaNRW/zxV7907+3fuqLDwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oc5ifDv+S+8j1c56zFCv5Gm+B8ifUYSYVg4TxmZceO4=;
	b=jiqhbQe0sjqY5tbrjsiZHtr7nPMyw/YghtSq4NBTM6eFA2GMNlkLZ20j/BywVxuI58RE
	 Kk+JgE4UbMCggKcEd2RqQv6Xn2XuQOu2JVdA9PjhQRaipb234qNqIaZuVVuzFg0uFDfiV
	 ZawSQkVoZzt37RTw40lU4SwYsfJnTf0rfhCYaRaVw9gINnAnoL3X4h3eBgF6MwyuSU/WU
	 9NbUGR7BHOZXkzPwY2pCfNBnah2N/0dKdpyHepRqFMe7t+DEGUas0kTAA+Rp3DXZHU34Z
	 l5vI/xZQPVs1LiPNFA5BN298262q+b4valJuJFWDwTgVnbCu8pnxU+C33Qtp2jomfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkeXmb5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0351606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkeXmb5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF2E1F000D9;
	Thu, 17 Dec 2026 15:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520987;
	bh=Oc5ifDv+S+8j1c56zFCv5Gm+B8ifUYSYVg4TxmZceO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fkeXmb5acsQ/VrWyJfn3mD+nkY9Zun+biIP5/N+YUZcVNE4Uk3BRY1EMhtg514OtK
	 nnb/doF7SfzxeaSI0dDUNXpYFXY9WExMl7QzGB2BNFtSyV80VruOHO6BRQhOYb/v26
	 ewET0YFZ8XHs5sBStah37rR4P4juuvfa584GnajAi00MQaQ8HtzBQZB3iJFv5pmzRX
	 pwmZju8Apdrtdy0Za5QPyDFAtprvwv/gh2Df0kaXED70GgyhR3nDWHJbKqF3/Hd/bm
	 0lDw7+HL9GKiAm62RM0u/0cCVpWGoeOXV4G8kSpG82RbsR5ElqksrLgkWWGQPzupQF
	 3TAL5bdyLteBg==
Message-ID: <sashiko-outbox-275559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/8] samples/bpf: drop the trace_output sample
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?= <alexis.lothore@bootlin.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-drop_kprobe_samples-v1-2-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-2-561ac9b1a3b9@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:23:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] samples/bpf: commit message misdescribes deleted trace_output
  sample
- [Low] bpf: dangling trace_output paths in bpf_perf_event_output() docs
--

commit ebe4155ac03671ebc25be634b6fcd595a134cc36
Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com>

samples/bpf: drop the trace_output sample

This commit removes the trace_output BPF sample program along with its
Makefile and .gitignore entries.

> The trace_output sample showcases how to attach a kprobe program to a
> system calls (through a kprobe) to monitor on which CPU a specific PID
> emits system calls. The selftests already cover all those aspects:
> - syscalls attachment is covered in test_attach_probe or
>   bpf_syscall_macro
> - processor id and comm retrieval are used in a lot of selftests
> - data passing through a perf event array map is covered in
>   test_perf_buffer

[Severity: Low]
Is this description of trace_output accurate?

In trace_output.bpf.c, bpf_prog1() attaches to ksyscall/write without PID
filtering and never retrieves the processor ID or comm.  It only records
bpf_get_current_pid_tgid() and a fixed cookie, then sends them with
bpf_perf_event_output() to map index 0.

In trace_output_user.c, print_bpf_output() ignores the cpu argument, checks
the cookie, and prints event throughput.

[ ... ]

> diff --git a/samples/bpf/trace_output.bpf.c b/samples/bpf/trace_output.bp=
f.c
> deleted file mode 100644
> index 565a73b51b04a..0000000000000
> --- a/samples/bpf/trace_output.bpf.c
> +++ /dev/null
> @@ -1,29 +0,0 @@
> -#include "vmlinux.h"

[ ... ]

> diff --git a/samples/bpf/trace_output_user.c b/samples/bpf/trace_output_u=
ser.c
> deleted file mode 100644
> index d316fd2c8e245..0000000000000
> --- a/samples/bpf/trace_output_user.c
> +++ /dev/null
> @@ -1,105 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only

[Severity: Low]
Does removing these files leave dangling references in the UAPI header
documentation for bpf_perf_event_output()?

Both include/uapi/linux/bpf.h and tools/include/uapi/linux/bpf.h still point
readers to samples/bpf/trace_output_user.c and samples/bpf/trace_output.bpf=
.c
in the comment block used to generate the bpf-helpers(7) man page.  Should
those references be removed or updated to the perf_buffer selftest?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drop_kprob=
e_samples-v1-0-561ac9b1a3b9@bootlin.com?part=3D2
