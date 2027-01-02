Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871849;
	b=g1L3kGe8fYWnaE4aHyLz6PuITfbF0Y0NutkpVkgWM9yVcHGiB45iwopvju+tIIsEC3WM
	 Vs2nUKH0BE5yzOWFek9VnivqRBcRRKHILDJDZXrayZzlW9cMYzLuBwtYb16FQK1/8R4IU
	 6xSwpUQgCNL6d/FXIx7uFiEvlAvjJMUqlklx0044yfiNlWsSEo9k3gf4cyFI9MD2d0BvO
	 uLS0kcSAfkdPWqMtS3oZuGxelsnONtwxIGN9DDD/Aev3EnO6gLMrcpziE28nijA/2Xvn0
	 1p/Mv0MXL/H+RWxuNdwS41b4NFUG9sJo4n22pQ/dQOdEl3fkbNDEDTBMYCIaE6g1kRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8OuTtO926P4p1HyTSmF3ZufZxydsdRvAmBRXGMrD6do=;
	b=wLI1chu+e0hlSC2lCFoaJu13rxZi4soVBTMKvLBRXUE7ZcMbocmLuuNheIovewGMwTDz
	 KHI4ydxh23zKgM4vqawUsAw+E91m/HpyinTzzAWAEaQSHRgGV7eWasnj9JrGVOYAbFwI0
	 HZm8LDSkvajCduJX/bUMf1Ae803SeB8QsAJq9y1Oy7XE+pFMCYr1BLZcMQG/OgH7JD7e1
	 fM7D43ZL5YhFvvQJ1swljHtBhrAFMAEMz3hFFwfceNb5bmCyAdruY9hTCRiXAaVHNs2YB
	 kNUHUc5W5BYmn30vM17nB+O4V9GOq4F3zPWGbkDc7LIS3eziFnYGkvsQYW2eZ1rxHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHwevgCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D030606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 06:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHwevgCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E801F000C4;
	Sat,  2 Jan 2027 06:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871849;
	bh=8OuTtO926P4p1HyTSmF3ZufZxydsdRvAmBRXGMrD6do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JHwevgCOyhsDz2MDI3hrXlzbEaYbsJwRZ8aGssSdEoHtd1R/SJoGMc2TCvSMJ02kW
	 vhn4+JI75m1SqqZEhIMG8pCRS4USXnHjYlc/47AAiQghm3q3RTQ3ylblXWtLvToRfX
	 2NlEhXxFWZsdLDvvOZM54OFv5darIVX3kbQ0FretyeJ+tcVfwtr3YO8hi318he7uXY
	 CpVcvosnMlE33qXhzNg5IV1X0o/3mAJoYyle1A39OHliXSlD4PNi1e2VY0giteq358
	 Fm9+pxRelHs2auyTRUcdZ2d955FR9MGsqrQEtjOkNr90B7RuvSRkO/G44/aNbrIJuG
	 M5PwfnXyGJ/8Q==
Message-ID: <sashiko-outbox-295221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC bpf-next] bpf: ringbuf: advance pending_pos lazily
 in __bpf_ringbuf_reserve()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fedor Truntsev" <ftruncev@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102-bpf-ringbuf-lazy-pending-v1-1-610c058c12d7@gmail.com>
References: <20270102-bpf-ringbuf-lazy-pending-v1-1-610c058c12d7@gmail.com>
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
Date: Sat, 02 Jan 2027 06:37:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: O(N) IRQ-off spinlock stall on mixed-size
  __bpf_ringbuf_reserve()
- [Medium] bpf: defeated lazy pending_pos and cold-tail read in
  __bpf_ringbuf_reserve()
- [Medium] bpf: duplicate tail-header walk in overwrite mode in
  __bpf_ringbuf_reserve()
--

commit 46b40f692f75603a73c152d32c86a40f265ac900
Author: Fedor Truntsev <ftruncev@gmail.com>

bpf: ringbuf: advance pending_pos lazily in __bpf_ringbuf_reserve()

This commit tightens the maximum record length check in
__bpf_ringbuf_reserve(), moves the non-overwrite consumer_pos space check
before the pending_pos scan, and advances pending_pos lazily only when
new_prod_pos - pend_pos exceeds rb->mask.

> diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
> index f3c16a464c71b..eed86584eb6f7 100644
> --- a/kernel/bpf/ringbuf.c
> +++ b/kernel/bpf/ringbuf.c

[ ... ]

> @@ -479,24 +453,40 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringb=
uf *rb, u64 size)
>  	if (raw_res_spin_lock_irqsave(&rb->spinlock, flags))
>  		return NULL;
> =20
> -	pend_pos =3D rb->pending_pos;
>  	prod_pos =3D rb->producer_pos;
>  	new_prod_pos =3D prod_pos + len;
> =20
> -	while (prod_pos - pend_pos > 0) {
> -		hdr =3D (void *)rb->data + (pend_pos & rb->mask);
> -		hdr_len =3D READ_ONCE(hdr->len);
> -		if (hdr_len & BPF_RINGBUF_BUSY_BIT)
> -			break;
> -		pend_pos +=3D bpf_ringbuf_round_up_hdr_len(hdr_len);
> -	}
> -	rb->pending_pos =3D pend_pos;
> -
> -	if (!bpf_ringbuf_has_space(rb, new_prod_pos, cons_pos, pend_pos)) {
> +	/*
> +	 * No space if producer position advances more than (ringbuf_size - 1)
> +	 * ahead of consumer position when not in overwrite mode.
> +	 */
> +	if (!rb->overwrite_mode && new_prod_pos - cons_pos > rb->mask) {
>  		raw_res_spin_unlock_irqrestore(&rb->spinlock, flags);
>  		return NULL;
>  	}
> =20
> +	/*
> +	 * Lazily advance pending_pos only when the new reservation would wrap
> +	 * past the oldest potentially uncommitted record. Because len <=3D rb-=
>mask,
> +	 * new_prod_pos - pend_pos > rb->mask implies pend_pos < prod_pos, so
> +	 * pend_pos always addresses an existing record header.
> +	 */
> +	pend_pos =3D rb->pending_pos;
> +	if (unlikely(new_prod_pos - pend_pos > rb->mask)) {
> +		do {
> +			hdr =3D (void *)rb->data + (pend_pos & rb->mask);
> +			hdr_len =3D READ_ONCE(hdr->len);
> +			if (hdr_len & BPF_RINGBUF_BUSY_BIT) {
> +				rb->pending_pos =3D pend_pos;
> +				raw_res_spin_unlock_irqrestore(&rb->spinlock,
> +							       flags);
> +				return NULL;
> +			}
> +			pend_pos +=3D bpf_ringbuf_round_up_hdr_len(hdr_len);
> +		} while (new_prod_pos - pend_pos > rb->mask);
> +		rb->pending_pos =3D pend_pos;
> +	}

[Severity: High]
Can leaving pending_pos trailing producer_pos by nearly the ring buffer size
cause an O(N) IRQ-disabled spinlock stall on mixed-size workloads?

Previously, __bpf_ringbuf_reserve() kept rb->pending_pos caught up to
rb->producer_pos on every reservation, so without stalled producers the scan
stayed O(1).  Now pending_pos only advances far enough to keep
new_prod_pos - pend_pos <=3D rb->mask, leaving it permanently near a full r=
ing
behind producer_pos after the first wraparound.

In a non-overwrite ring buffer where the consumer keeps up and no producer
stalls, wrapping with 8- or 16-byte records and then reserving length L via
bpf_ringbuf_output() forces the loop to walk up to L / 8 cold headers across
4 KiB vmap-backed pages inside rb->spinlock.

That turns a single large reservation into an IRQ-off latency cliff and can
push contending CPUs toward the 250 ms rqspinlock timeout (RES_DEF_TIMEOUT),
causing spurious reservation failures.

[Severity: Medium]
Is this check actually unlikely() in steady state, and does deferring it
avoid cacheline misses inside rb->spinlock?

After the first wraparound, producer_pos - pending_pos stays within one
record length of rb->mask + 1.  Whenever the next reservation is at least as
large as the last stepped-over record (all fixed-size workloads), the
condition is true on every call, putting the hot path out-of-line.

Reading hdr->len at pend_pos also shifts the lookup from the recently
written record at prod_pos - len to a cold ring-tail slot touched a full
ring buffer ago, adding a synchronous cache and 4 KiB DTLB miss inside the
IRQ-disabled spinlock.

In multi-producer workloads, cross-CPU cacheline traffic remains as well:
for len >=3D 64, one CPU loads the tail slot via pend_pos right before the
next CPU steals that cacheline at prod_pos; for len < 64, pend_pos and
prod_pos share a 64-byte cacheline with bpf_ringbuf_commit()'s xchg().

[ ... ]

> @@ -508,7 +498,7 @@ static void *__bpf_ringbuf_reserve(struct bpf_ringbuf=
 *rb, u64 size)
>  			hdr =3D (void *)rb->data + (over_pos & rb->mask);
>  			hdr_len =3D READ_ONCE(hdr->len);
>  			/*
> -			 * The bpf_ringbuf_has_space() check above ensures we won=E2=80=99t
> +			 * The pending_pos check above ensures we won't
>  			 * step over a record currently being worked on by another
>  			 * producer.
>  			 */

[Severity: Medium]
Will overwrite mode now walk the same tail record headers twice inside
rb->spinlock?

In steady-state BPF_F_RB_OVERWRITE mode without a prior failed larger
reservation, rb->overwrite_pos equals rb->pending_pos.  Both loops then walk
the exact same range under new_prod_pos - pos > rb->mask, doubling the
READ_ONCE(hdr->len) traffic inside the IRQ-disabled spinlock.

Saving the initial pending_pos before the first loop and fast-forwarding
over_pos =3D pend_pos when over_pos equals it would avoid the duplicate walk
while preserving the failed-large-reservation case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-bpf-ringbu=
f-lazy-pending-v1-1-610c058c12d7@gmail.com?part=3D1
