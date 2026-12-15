Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350674;
	b=VHrCcVckbZ3MLtlVQj9izAAaRs0+EQiZIXAGHhfKyav/xfK9L7S4bTvdN/VNlYTuuMEU
	 hfC+KdcOWOostB6xZBlZMWI0Odjq5vceWvf0sUjHMoG6Kxg4MK7dzR1TBvn4W4QQkBiSA
	 Xo/oQMeRZ/2UEi+vmM/r0EPCSjQZuMQmHyghgITWJKWYc2oiRJOpScC6lrwCH+Uq0DTQg
	 wi05FMuMB/NZfaET7yDYaGTufLkGit1C6WtepCW7LZ+IQqNm946/clt9u1eOs2grhyd6s
	 PS0dpctGXwap9yRv9CSXW3IQMdBf++DQrlW5i/Kw6d2NlWREaeafQO+fnTKYQaRvPYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BRR5SNjVNa+vBosW9RJ4QAWN4ooUEk0dxR5zT/lcmEc=;
	b=2f14KuHwve0QWmLGMgRNETNFIrsd/zOT54FtbRaiu18hlrkxz4Ua45sykR6dIh5NSwc2
	 ho9GoNs2wUXSaHvOq+Lt5CKV5qpWjcaORsy9WvCEserz3dgbWnnDdBHlzqKhkJleh6qTW
	 erqY/O5PlDtbq+ydaVXzCd9z58BwfeAphPWcuFSOgbXvYOzIRm9QadDR8f5MiUE/+7856
	 tJQHNS+zLKTzfKOufvCdfmPtHA2R27gah/ymY9lMYpVN8m7ey4BlAIqDSrMDCv22euWM8
	 M5V8hr6WReAmT1Tqezaew5QiZig+piYBGqmkhpDg4xpAfCd2yJduQ0f816JpMZjMVfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWuj7BaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92E3606A327
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWuj7BaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988ED1F0156A;
	Tue, 15 Dec 2026 16:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350674;
	bh=BRR5SNjVNa+vBosW9RJ4QAWN4ooUEk0dxR5zT/lcmEc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RWuj7BaXc7cNTteD1CBWcTXuArHaE3QSdTM+y51LgH4VoASP/76ka1AkxmMiqEDBe
	 fDsdLjrNeobGsJ0Eeq3Dw5L9e6YPnxFLRXH99xtCHAgAY8PjkQu+G5LzYAZgdW6a3f
	 tM6HJ2L2RkvInNftRhQV5t7XkslR/ZIEqfwrGj0odUxT08gA7nCB/08j0JwR4fBZtW
	 tAjiU9QTieP2sZ+GQ3NDDAYQtWl3VRRY+tA+5VltpL/XpCehH0UW3UCGnI97WA3S/J
	 orbtEvVeO5z2BSsSezQCT7odZv6tVOX+ZToGBsMmFyyTFSzs87nQ8FXBGvm64R5Z/w
	 +9dx4TqrayZZw==
Message-ID: <sashiko-outbox-271041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 05/10] libbpf: Add a record API for
 consuming BPF ring buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:04:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: ring__release() smp_mb() has x86-64 red-zone OOB and
  compiler fallback
- [Low] libbpf: unconditional consumer_pos store and smp_mb() in
  ring__release()
--

commit 0a9b0bc140a9f18ad0ac00803e745343c9acc32a
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Add a record API for consuming BPF ring buffers

This patch adds a record-based API (ring__next(), ring__release(), and
ring__rewind()) to consume BPF ring buffer records one by one without a
sample callback.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index 8a9d064bfcea8..d25e585fd4b60 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c

[ ... ]

> @@ -514,6 +522,86 @@ int ring__consume(struct ring *r)
>  	return ring__consume_n(r, INT_MAX);
>  }
> =20

[ ... ]

> +int ring__release(struct ring *r)
> +{
> +	unsigned long pos =3D r->next_pos;
> +	__u32 len;
> +	int err;
> +
> +	err =3D ringbuf_validate_rec_api(r);
> +	if (err)
> +		return libbpf_err(err);
> +
> +	smp_store_release(r->consumer_pos, pos);

[Severity: Low]
Should this skip the store to r->consumer_pos and the following barrier when
pos already equals *r->consumer_pos?

With the documented do/while loop around ring__next() and ring__release(),
empty polls or epoll wakeups while the head record still has
BPF_RINGBUF_BUSY_BIT set (ringbuf_map_poll_kern() reports EPOLLIN whenever
prod_pos !=3D cons_pos) hit this path without advancing pos.  Writing the s=
ame
value dirties the shared consumer_pos cacheline across kernel producer CPUs
reading rb->consumer_pos in __bpf_ringbuf_reserve() and bpf_ringbuf_commit(=
).

Guarding the store and barrier with a check that pos differs from
*r->consumer_pos avoids that contention while keeping the trailing prod_pos
and busy-bit check intact.

> +	/*
> +	 * bpf_ringbuf_commit() clears the busy bit of a record and then checks
> +	 * consumer_pos to see if it has to wake us up. We update consumer_pos
> +	 * and then check the record, so without a full barrier in between both
> +	 * sides can miss each other's update.
> +	 */
> +	smp_mb();

[Severity: Medium]
Is smp_mb() safe to call from libbpf here?

On x86-64, tools/arch/x86/include/asm/barrier.h defines smp_mb() as:

	#define smp_mb()  asm volatile("lock; addl $0,-132(%%rsp)" ::: "memory", "=
cc")

Because the System V AMD64 red zone only extends 128 bytes below %rsp,
writing at -132(%rsp) is an out-of-bounds stack write.  It fails under
Valgrind on every call and can fault on tight stacks near a guard page.

On architectures not covered by tools/include/asm/barrier.h (such as
LoongArch), smp_mb() also falls back to tools/include/asm-generic/barrier.h
where mb() is only barrier(), omitting the hardware fence and allowing
missed epoll wakeups.

Since ringbuf.c already uses compiler atomic builtins (for example
__atomic_exchange_n() in user_ringbuf_commit()), using
__atomic_thread_fence(__ATOMIC_SEQ_CST) here would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D5
