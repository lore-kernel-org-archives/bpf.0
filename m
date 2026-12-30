Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647224;
	b=JRwVElEmPBzVnyHHRJaJwDKKf2W99jL4PDnpDb52ewXJTwbEirHqEpDQV+FIMH1P0HJx
	 3xt3Y1nZ5xAGW8j3H2y0SxJTctGzf63ztuZXhkQrkUCJ6NpXo/ATlSot9+PLZ113YfdYf
	 VZqxbYmpzpEdIetj/BHrW+T9kR2VhYJ8oGBGgal1q1iv3FQrrmkSyyVv9WvrfnATjbaoX
	 lwXXgRIwBVjl4SDXDuVwu7e/PV23dv6OLF9M0xXlGyaraUwBjwhLvjw1sKsrSjcEg/Y5/
	 v/3tOTtip5HnXATacfc6MQe6cDPX/IrWLYLewu7MiE1VRclYMwwH751GiDkp0SHJkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o749DN+G0U4yMClencF13NaeD67fRF++PjeKJxlr8QE=;
	b=GciVdnhDtURrl4Q7fv3mkcQNMgbzesa9J0P6H3wVMN5+1UAmL4YP2vrrDZrO8ImWlqoR
	 gWxCyRw/IIkV0i93lnokf15dbwYxqBZQeaZL0Ns3TPx0OZNnMVgwOpmCMompS30NBUkE7
	 HZueduO5C09oHclvm3Gm/d2uQa332nebdAYUfxmSU3mpy/FFYqL7ANFXOR2X2FlgcaxDN
	 HQnQevF5rNdLINUF3TCMwyd1EuIZ+Q3WYokw4Vda+YCB5uZILPHylKCMH3IPwswVuuRKC
	 +g8edaZ7Uo4ZOJwR8k7aNburcl30uFsEMAJ4WRHe6cRJbgpbTrlLiNNbuMFK7A628pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6xe7led;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44152606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6xe7led
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82751F000D9;
	Wed, 30 Dec 2026 16:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647223;
	bh=o749DN+G0U4yMClencF13NaeD67fRF++PjeKJxlr8QE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j6xe7led4l0Zx611XpxZQwrUPVboPq/XWNAhiAsSX4eZuD3t/Go/8jHXgU8dVZTJ1
	 PYC/zAEJBWphchJDU8pNc/Dhc9A0eGOwfkZCFmNqKrLWIPYE0Iro0epvrTpZSZ2xGn
	 i5berwpCsUbD5KGyFzBiyMHyz7lKM8bEpuckcoB4HWzFMR9qdK10a0wIIWxfR1SoCk
	 t/HnXipJv8KolktQOxML01wGeuk0EzVKvS2o7raf248EE8W42KvHj6UU28MyLBtYEa
	 k/eORL3hWckV3zp7kIoGnUqHRZvc0UJ2KdwnWuhZVXGb/wy5fzqvlrWVJSyFb75nk4
	 GExtFTFfcx5Kw==
Message-ID: <sashiko-outbox-293048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 05/10] libbpf: Add a record API for
 consuming BPF ring buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <dbc73165f6718aa0afcdb324313d218e9db3d020.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
 <dbc73165f6718aa0afcdb324313d218e9db3d020.1798645332.git.memxor@gmail.com>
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
Date: Wed, 30 Dec 2026 16:13:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] libbpf: ring__release() smp_mb() has x86-64 red-zone OOB and
  compiler fallback
- [Low] libbpf: unconditional consumer_pos store and smp_mb() in
  ring__release()
- [Low] libbpf: ring__release() doc omits need to release after
  discarded ring__next()
- [Low] libbpf: avoidable producer_pos reloads in ring__next() and
  ring__release()
- [Low] libbpf: struct ring cacheline layout regression from prepending
  ring_rec
--

commit 5ca18454ff48bb4c61471d7e0c2d9139a555e3bb
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Add a record API for consuming BPF ring buffers

This commit adds ring__next(), ring__release(), and ring__rewind() to
libbpf so callers can consume BPF ring buffer records one by one without
a sample callback.

> diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
> index 56300be81016a..8d6870e81a082 100644
> --- a/tools/lib/bpf/libbpf.h
> +++ b/tools/lib/bpf/libbpf.h

[ ... ]

> +/**
> + * @brief **ring__release()** consumes all records returned by **ring__n=
ext()**
> + * since the last **ring__release()** or **ring__rewind()**.
> + *
> + * By default the kernel wakes up a waiting consumer only when a record =
is
> + * committed at the consumer position, so there is no wakeup for the next
> + * record if it was committed before the release. **ring__release()** re=
turns 1
> + * in that case, so that the caller can read the record instead of waiti=
ng.
> + *
> + * @param r A ringbuffer object.
> + * @return 1 if the next record is already committed, 0 if not, or a neg=
ative
> + * error code on failure.
> + */
> +LIBBPF_API int ring__release(struct ring *r);

[Severity: Low]
Should this documentation note that callers must also call ring__release()
even when ring__next() returns NULL?

ring__next() advances r->next_pos past discarded records without updating
consumer_pos.  If a caller only calls ring__release() after a non-NULL
record, trailing or standalone discarded records leave consumer_pos behind
producer_pos, causing ringbuf_map_poll_kern() to keep returning EPOLLIN
in an epoll busy-loop while holding onto the discarded records' ring space.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index 6ae5a33593c3e..3ab743ea22a00 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c
> @@ -23,6 +23,9 @@
>  #include "bpf.h"
> =20
>  struct ring {
> +	struct ring_rec rec;
> +	/* always zero, in case struct ring_rec needs new fields */
> +	__u64 rec_reserved[2];
>  	ring_buffer_sample_fn sample_cb;
>  	void *ctx;
>  	void *data;
> @@ -30,6 +33,9 @@
>  	unsigned long *producer_pos;
>  	unsigned long *overwrite_pos;
>  	unsigned long mask;
> +	/* ring__next() state: position of the next record and cached producer_=
pos */
> +	unsigned long next_pos;
> +	unsigned long prod_pos;
>  	int map_fd;
>  	bool overwrite;
>  };

[Severity: Low]
Could rec and rec_reserved be placed at the end of struct ring instead of
the start?

Previously, all fields accessed by ringbuf_process_ring() fit in a single
64-byte cacheline on 64-bit builds.  Prepending 40 bytes of rec and
rec_reserved[2] and inserting next_pos/prod_pos before overwrite spreads
the callback path's hot fields across at least two cachelines and puts 16
bytes of unused padding in the middle of ring__next()'s hot fields.

Moving rec and rec_reserved[2] to the end and grouping overwrite with the
hot pointer fields preserves the trailing zero padding while keeping
ringbuf_process_ring() in one cacheline.

[ ... ]

> +const struct ring_rec *ring__next(struct ring *r)
> +{
> +	unsigned long pos, prod_pos;
> +	__u32 *len_ptr, len, rec_sz;
> +	int err;
> +
> +	err =3D ringbuf_validate_rec_api(r);
> +	if (err)
> +		return libbpf_err_ptr(err);
> +
> +	pos =3D r->next_pos;
> +	prod_pos =3D r->prod_pos;
> +	for (;;) {
> +		if (pos =3D=3D prod_pos) {
> +			prod_pos =3D smp_load_acquire(r->producer_pos);
> +			if (pos =3D=3D prod_pos)
> +				return NULL;
> +		}
> +
> +		len_ptr =3D r->data + (pos & r->mask);
> +		len =3D smp_load_acquire(len_ptr);
> +		/* record is not committed yet */
> +		if (len & BPF_RINGBUF_BUSY_BIT)
> +			return NULL;
> +
> +		rec_sz =3D roundup_len(len);
> +		r->next_pos =3D pos + rec_sz;
> +		r->prod_pos =3D prod_pos;

[Severity: Low]
Can r->prod_pos be updated as soon as r->producer_pos is reloaded, rather
than after the BPF_RINGBUF_BUSY_BIT check?

When the first record after a reload is still busy, ring__next() returns
NULL without caching prod_pos, so subsequent polls re-read the shared
producer_pos/pending_pos cacheline that BPF producers dirty on every
reservation.  Similarly, ring__release() unconditionally reloads
r->producer_pos even when the cached r->prod_pos is already ahead of pos.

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
Should this skip the store to r->consumer_pos and the smp_mb() when pos
already equals *r->consumer_pos?

The documented do/while loop calls ring__release() even when ring__next()
returned NULL (for example on an empty ring, or while a reserved head
record still has BPF_RINGBUF_BUSY_BIT set and level-triggered epoll keeps
returning EPOLLIN).  Writing the unchanged value dirties the shared
consumer_pos cacheline and bounces it away from kernel BPF producers
reading rb->consumer_pos in __bpf_ringbuf_reserve() and
bpf_ringbuf_commit().

> +	/*
> +	 * bpf_ringbuf_commit() clears the busy bit of a record and then checks
> +	 * consumer_pos to see if it has to wake us up. We update consumer_pos
> +	 * and then check the record, so without a full barrier in between both
> +	 * sides can miss each other's update.
> +	 */
> +	smp_mb();

[Severity: Medium]
As reported by Tamir Duberstein on v2 [1], does smp_mb() from
tools/include/asm/barrier.h work safely here on all architectures?

On weakly-ordered 64-bit architectures omitted from
tools/include/asm/barrier.h (such as LoongArch64), smp_mb() falls back to
a compiler-only barrier() in tools/include/asm-generic/barrier.h, emitting
no hardware fence and allowing missed epoll wakeups between updating
r->consumer_pos and checking the next record.

On x86-64, tools/arch/x86/include/asm/barrier.h defines smp_mb() as
"lock; addl $0,-132(%rsp)", which writes 4 bytes below the 128-byte
System V ABI red zone, triggering Valgrind stack-write errors and risking
SIGSEGV near a stack guard page.

Since ringbuf.c already uses compiler atomic builtins (such as
__atomic_exchange_n() in user_ringbuf_commit()), using
__atomic_thread_fence(__ATOMIC_SEQ_CST) avoids both issues.

[1] https://lore.kernel.org/r/179738367697.23203.1640421223779271971.b4-rev=
iew@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798645332.gi=
t.memxor@gmail.com?part=3D5
