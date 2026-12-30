Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647468;
	b=r/sW8BPwLplciilNuJuZyk5i647H5mYnJhYaBifN1ixyrhH6saYRXmYWPLoLOTC6jmLd
	 2YDX3VM5z2Pvr9aLJQPQcYFtkrNMzZWkin+oYJSBaC36PIzzSlTDMVms58WSZgCtGc3Km
	 FnHdK42Vdwd1riOvdIHnDzW7wsP2gvxfAxDpddTW/xKC2TP2F6YXNKKVIxZd6VWoeIkmH
	 2tD6ZtPzSIIZQkd+0MZfZWSQQnsI3ZYnS5EhWRMTTLqsBhqvehECf7Xq8PH0nDSxXGQI+
	 10XVwKD8ngulSxj/idfFoUJJ9NS07zbeV63UcNyGbGyIX9LBl4qeLTCHZhfCg7krwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qOQzGFmpMqRUSUEYprlLrVH5zjZGxktsdcerBDWn3WM=;
	b=vp33Fwj2oXXrs9fwT5ias2XPWx82YT5CTN5xz2zwMKD2YByNskmM2h6d+hfoUVmSkF/y
	 JbtIsf1P7SQKa7bwgs0B7ab+uELqmAOevwkunuInu4nTq07HEBgFNdzsSJuo+2uyF9HBY
	 Tb3OMiicK9gI7yBHOXvFcdzS2ohUHbbGDSmVLveGbgzW38B11XZO/XRYK7wj9GC/M86H1
	 xsktaHVXdDYNY55SX/AvUWmR4u8J1kjgnL+cyIDtG9xf+sC0TyoS3DyYDEoX01tGuZ1Vu
	 OIaEoJ/vvM23tubUZ6323QJ1N9WD1LXKbzmX2x+lrMd3iFQ0AHzk4JEGXo9ge+CgIRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7MkNKme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9007606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7MkNKme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415A71F000D9;
	Wed, 30 Dec 2026 16:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647468;
	bh=qOQzGFmpMqRUSUEYprlLrVH5zjZGxktsdcerBDWn3WM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h7MkNKmezgIVSpQIdJrhJ7nRygx1O+YH49buUbKIuguHfePPM084UGAIG/lgx/F42
	 mR8cnXax8eeDWJnl2Jjp9xdTGuOeuFeHLUq+dzfUjUIYRclAFukeRSZrQH7SJIbgco
	 505Vpd9UwxLnwNq3HIvaPMkNeDZzo/ejk2Y3sEJaUq3cKJY1yA+fUM1bSs40aru3vm
	 PLfWBfC6E3kC225cvGxbuxtFZRtfVGnNCerrBC2qQViAYI3xjkB1eYLvRckOfKP3+T
	 cHw6vGf/iwcQz/bvy5TBga2gPUmQtOJd3LmQZr7hyGhFmooKFDDQRta9eo1jD7fL/x
	 bbLBU5l3j+q/w==
Message-ID: <sashiko-outbox-293052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 07/10] libbpf: Support overwritable ring
 buffers in the record API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <4e05a3a6cb476401a94f1a06f2d0a61b95ad0c69.1798645332.git.memxor@gmail.com>
References: <cover.1798645332.git.memxor@gmail.com>
 <4e05a3a6cb476401a94f1a06f2d0a61b95ad0c69.1798645332.git.memxor@gmail.com>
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
Date: Wed, 30 Dec 2026 16:17:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: unbounded retry loop in ringbuf_overwrite_next() can
  livelock
- [Low] libbpf: redundant producer_pos acquires and barriers in
  overwrite mode
--

commit 3241c825095ef3b530f1b5751c4c19478ccecd93
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Support overwritable ring buffers in the record API

This commit enables the record API (ring__next(), ring__release(), and
ring__rewind()) for overwritable BPF ring buffers and adds
ring__invalidated() so callers can check whether a record may have been
overwritten while it was read.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index 191f4c8cfe9f3..2e5d52c08834c 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c
> @@ -506,11 +506,67 @@ static int ringbuf_validate_rec_api(const struct ri=
ng *r)

[ ... ]

> +static bool ringbuf_pos_valid(const struct ring *r, unsigned long pos, u=
nsigned long *prod_pos)
> +{
> +	*prod_pos =3D smp_load_acquire(r->producer_pos);
> +	return *prod_pos - pos <=3D r->mask;
> +}
> +
> +/* ring__next() for overwritable ring buffers */
> +static const struct ring_rec *ringbuf_overwrite_next(struct ring *r)
> +{
> +	unsigned long pos =3D r->next_pos, prod_pos;
> +	__u32 *len_ptr, len;
> +
> +	prod_pos =3D smp_load_acquire(r->producer_pos);

[Severity: Low]
Can ringbuf_overwrite_next() reuse the cached r->prod_pos instead of
loading r->producer_pos with smp_load_acquire() on every call?

ringbuf_pos_valid() reloads r->producer_pos before returning a record, so
this initial load adds an extra read of the contended producer_pos cacheline
(shared with pending_pos and overwrite_pos in struct bpf_ringbuf) and an
extra acquire barrier per record.

Reusing r->prod_pos, reloading only when pos =3D=3D prod_pos, and saving
r->prod_pos =3D prod_pos after ringbuf_pos_valid() would avoid the extra lo=
ad.

Separately, ring__invalidated() calls smp_rmb() right before
ringbuf_pos_valid(), which executes another smp_load_acquire(r->producer_po=
s)
and discards prod_pos (and similarly in ring__release() after loading len).
A plain READ_ONCE(*r->producer_pos) suffices there on weakly-ordered CPUs.

> +	for (;;) {
> +		if (prod_pos - pos > r->mask) {
> +			/*
> +			 * The producer lapped us, continue from the oldest record.
> +			 * overwrite_pos is never ahead of a producer_pos that is
> +			 * loaded after it.
> +			 */
> +			pos =3D smp_load_acquire(r->overwrite_pos);
> +			prod_pos =3D smp_load_acquire(r->producer_pos);
> +			continue;
> +		}
> +		r->next_pos =3D pos;
> +		if (pos =3D=3D prod_pos)
> +			return NULL;
> +
> +		len_ptr =3D r->data + (pos & r->mask);
> +		len =3D smp_load_acquire(len_ptr);
> +		/* if the producer lapped us, this is not a record header */
> +		if (!ringbuf_pos_valid(r, pos, &prod_pos))
> +			continue;

[Severity: Medium]
Can this unbounded retry loop livelock under high-rate producers?

In kernel/bpf/ringbuf.c, __bpf_ringbuf_reserve() advances rb->overwrite_pos
only while new_prod_pos - over_pos > rb->mask.  On a full ring buffer,
overwrite_pos sits at the eviction boundary with at most one record of
headroom regardless of ring size.

When ringbuf_overwrite_next() restarts from r->overwrite_pos, a single
concurrent reservation can push producer_pos past pos + r->mask and fail
ringbuf_pos_valid().  Each retry loads the shared producer_pos/overwrite_pos
cacheline and the oldest record header in r->data.

Under sustained multi-CPU tracing or XDP traffic, retries can spin
indefinitely at 100% CPU, wedging the consumer loop while bouncing the
cacheline dirtied under rb->spinlock.  Bounding the retry count or adding
backoff would prevent ring__next() from spinning without limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798645332.gi=
t.memxor@gmail.com?part=3D7
