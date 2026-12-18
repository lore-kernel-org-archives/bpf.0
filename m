Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604823;
	b=aGeJBNEAkvEOGnZK4nQhhsdgsl3We9gfBwIoiren6LYwrgoHI1UiwxMfgCJWP9riImk6
	 MGt1wyHYsiBFfS35iF/5IXdeayRxQB7NLOiAN4lurXI/KvjX5eKTJSqU1XHTM++XVjz9T
	 hI6pa3HJP/CKK7IbOzJfPXks2oOkzsYZFv5ZyUcNIUWGWBmSRAKATJOZ/golbSOgKv3y6
	 pD/H4/5fIm4xkSykBBZxb7yGP7T0aoRX/BCC2Hp3VvIJcuTjcZhQtiBH6XJK1S2JXPRYd
	 ZcknGvBqYjipww8wrwnD6J4r1adEaOtZ87PKMwTEO2DFe/5nKeaM5uaTyLPuMerRk9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604823;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=a2kQWC2t/SvoQqxzxLxlv+i5G5I/8ryzPHxNNnfIjGU=;
	b=fYOnnONhH3h1F8wVWKFXMFCSxzz9DDSDKQdcZlMcNMMcjc3XApNL7gIYd1ggyn35jJNa
	 TP79/vYM7Snsi7yp1vQTrBHxprNQ6c2hR1mlg2EaKAjUV5ACwgbB/GbKT1tspsGNQHACS
	 bXGLmSohzRW2EXn3HO7vO8AATPF9J366Sr2N1PPBLy3fKPqoNEk10yWoSaLi/9uVuKSng
	 BDe66+ZrRYQzM2j63suwcH63RP3CjEnDok7GJ1wS9+Zpd5L65gYNDJJgXcMjxwUCStb6/
	 UGzIaKgWqQZk1xCtFvHPJW2voBzhvsGGagaReJmOg2o+seO8SUZSU+odVrHjQ9pJUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ji0EO9aI;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96041606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96041606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ji0EO9aI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D3317C072B9;
	Fri, 18 Dec 2026 14:40:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D15996044E;
	Fri, 18 Dec 2026 14:40:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A7001103C1017;
	Fri, 18 Dec 2026 15:40:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604820; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=a2kQWC2t/SvoQqxzxLxlv+i5G5I/8ryzPHxNNnfIjGU=;
	b=ji0EO9aIzsf+19A7OXKdfhzFKRPvnhovxJS9wM+0/tfF/uuqAqQYFNlrLFnPTdC4Pm87dC
	XL0GAdHOcZlGp8u1Gtsat70u47pyOH3fLreh/gKp4oYV3d24aVgbFiUHjrOo7tRz3+fu5/
	XpBHtYgCiLieSjDFa0f4gOr6JW8YrKs4rQYQyd4jTz+jU0IOfE8Bg9QVZI0ND6W/YuJ9t8
	GAe4dHGEnKbnEkoQZPKE2aPY5JeHlmvmIvImGnVZo/xZU/Ww0IOpGZRtVPuB090p0HzVFr
	buTJPh9mnOjIpTVJ0aCMWm20o767ZXNlpElw5IsTzl6Fuil+MavvSmiBUB87Ug==
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:40:18 +0100
Message-Id: <DNNXQ59B1PYX.KXN9G1VYRSI1@bootlin.com>
Subject: Re: [PATCH bpf-next 2/8] samples/bpf: drop the trace_output sample
Cc: <bpf@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>,
 =?utf-8?b?QWxleGlzIExvdGhvcsOpIChlQlBGIEZvdW5kYXRpb24p?=
 <alexis.lothore@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
 <20261217-drop_kprobe_samples-v1-2-561ac9b1a3b9@bootlin.com>
 <sashiko-outbox-275559@kernel.org>
In-Reply-To: <sashiko-outbox-275559@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:23 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] samples/bpf: commit message misdescribes deleted trace_output
>   sample
> - [Low] bpf: dangling trace_output paths in bpf_perf_event_output() docs
> --
>
> commit ebe4155ac03671ebc25be634b6fcd595a134cc36
> Author: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@bootlin.com=
>
>
> samples/bpf: drop the trace_output sample
>
> This commit removes the trace_output BPF sample program along with its
> Makefile and .gitignore entries.
>
>> The trace_output sample showcases how to attach a kprobe program to a
>> system calls (through a kprobe) to monitor on which CPU a specific PID
>> emits system calls. The selftests already cover all those aspects:
>> - syscalls attachment is covered in test_attach_probe or
>>   bpf_syscall_macro
>> - processor id and comm retrieval are used in a lot of selftests
>> - data passing through a perf event array map is covered in
>>   test_perf_buffer
>
> [Severity: Low]
> Is this description of trace_output accurate?
>
> In trace_output.bpf.c, bpf_prog1() attaches to ksyscall/write without PID
> filtering and never retrieves the processor ID or comm.  It only records
> bpf_get_current_pid_tgid() and a fixed cookie, then sends them with
> bpf_perf_event_output() to map index 0.
>
> In trace_output_user.c, print_bpf_output() ignores the cpu argument, chec=
ks
> the cookie, and prints event throughput.
>
> [ ... ]

Yes, I mixed it up as well, will be fixed.
>
>> diff --git a/samples/bpf/trace_output.bpf.c b/samples/bpf/trace_output.b=
pf.c
>> deleted file mode 100644
>> index 565a73b51b04a..0000000000000
>> --- a/samples/bpf/trace_output.bpf.c
>> +++ /dev/null
>> @@ -1,29 +0,0 @@
>> -#include "vmlinux.h"
>
> [ ... ]
>
>> diff --git a/samples/bpf/trace_output_user.c b/samples/bpf/trace_output_=
user.c
>> deleted file mode 100644
>> index d316fd2c8e245..0000000000000
>> --- a/samples/bpf/trace_output_user.c
>> +++ /dev/null
>> @@ -1,105 +0,0 @@
>> -// SPDX-License-Identifier: GPL-2.0-only
>
> [Severity: Low]
> Does removing these files leave dangling references in the UAPI header
> documentation for bpf_perf_event_output()?
>
> Both include/uapi/linux/bpf.h and tools/include/uapi/linux/bpf.h still po=
int
> readers to samples/bpf/trace_output_user.c and samples/bpf/trace_output.b=
pf.c
> in the comment block used to generate the bpf-helpers(7) man page.  Shoul=
d
> those references be removed or updated to the perf_buffer selftest?

Indeed. I'll drop the samples mention from the headers.

Alexis

--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

