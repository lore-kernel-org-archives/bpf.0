Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350644;
	b=lubVBLP/CgSYbhEixkiaN16BmjDnsFy6sg1bzpdETjY8lSNwjiIy3FjYePzNhMVYPPDy
	 Zc/59wHECBjsPmCvzEu3CcbnbjvNq3MTkuqbyp++4KfdQ8B/skn4eK4KPLmPdgdYiYITE
	 eSWEepgx9wthcvCHG5e62XObNdrjlzbqiDdTzcRGCvOnubHK5YQbhq+yPrBAs2whkPy8x
	 5u21pQDU7q3ryl0iPAYrdZW/gPCbXLhQvyXZaxb5aZHWUhtkY9sr1K1jOWyefJXgNXPqk
	 EfN0+kZTYdJrHdoGIkHF0lyvkmwIF95bBZ3nqYxP0296U/KVBSnB9HjhJfl6AV3NSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/OrugelVEEfeqts/dcm5LbgIjQHmspn3ZyytOpk0DnU=;
	b=sHCEnb1TM/CBzA6EvncAWzqyexKofffiHr19rH3T68hsEkcQOEu7Iasic9Hgm/68W9vu
	 NrFCMhPtIDojRc0hWt9XJ8++PGD2B5JWweDV14Jhu31OuWMffh4I/Bh+2UNQ80qjJrmnD
	 bCkCaigRE6dyl9gjoxI+Qb0x6IMLGQ/NyqA0Ptl/dWgaOg/ZN/h0ErU8JitDFM99VQZV+
	 tzWubCDR4XmnJp1fWob1g8mc+L7N67KacCxuYrCC8eo1/7h5LXtWScCgYt9WstWoX1TGt
	 wpSVbMdMgx/Zgsv2UcYWr8kEqxUHYYjE4AbBijJMlPQhR/fUd8K1zGgE0EKIFpLZS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9C9tU3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323B7606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9C9tU3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1611F00936;
	Tue, 15 Dec 2026 16:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350644;
	bh=/OrugelVEEfeqts/dcm5LbgIjQHmspn3ZyytOpk0DnU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M9C9tU3wD7F93fkZLC3WiphNlI+U3omwNjjM9bo5ThIdPbczi+uwNv8wjrm5Q88j3
	 GfhINVs2VZhFtU0JpwycrcP3HA5+JDIEsjpW7uCJBK65ZN+1NlV7XvbhrygFhFpi53
	 6JRhQRnbTKVhowd1zUTRWblgcp6VxjzTdDcgaztPyQhs11de3c0OfjnZUyrouO77Nc
	 RcdRuJ7swEXT+n4wSKqPuJQoi+llTS8Ot3K+RO27AXbgME3tp4PdqVg/kF2t3PBjSU
	 WJu4t1mNtlc8/bLj89DyqX8QYRYhIt0syRDnPkfI/gk028tRxxds0xFYpqGu1Rc32J
	 m34skK5KQTn8A==
Message-ID: <sashiko-outbox-271040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 07/10] libbpf: Support overwritable ring
 buffers in the record API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:04:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: redundant producer_pos acquires and barriers in
  overwrite ringbuf
--

commit 8882ad5405d4ec1d1a77e3aaf53c65a36f649523
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Support overwritable ring buffers in the record API

This commit adds support for overwritable BPF ring buffers
(BPF_F_RB_OVERWRITE) to the libbpf record API by introducing
ring__invalidated(), adding ringbuf_overwrite_next() for ring__next(),
and updating ring__release() to handle producer lapping.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index 7845f8734aa9d..a86e2c9b18618 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c
> @@ -539,11 +539,79 @@ static int ringbuf_validate_rec_api(const struct ri=
ng *r)

[ ... ]

> +static bool ringbuf_pos_valid(const struct ring *r, unsigned long pos, u=
nsigned long *prod_pos)
> +{
> +	/* pairs with smp_wmb() after the producer_pos update in the kernel */
> +	smp_rmb();
> +	*prod_pos =3D smp_load_acquire(r->producer_pos);
> +	return *prod_pos - pos <=3D r->mask;
> +}
> +
> +/* ring__next() for overwritable ring buffers */
> +static const struct ring_rec *ringbuf_overwrite_next(struct ring *r)
> +{
> +	unsigned long pos =3D r->next_pos, prod_pos;
> +	__u32 *len_ptr, len, rec_sz;
> +
> +	prod_pos =3D smp_load_acquire(r->producer_pos);

[Severity: Low]
Can the per-record producer_pos loads and barriers on the overwrite path
be reduced?

ringbuf_pos_valid() runs smp_load_acquire(r->producer_pos) right after
smp_rmb(), issuing two hardware barriers on weakly-ordered architectures
and i386.  ring__invalidated() and ring__release() discard prod_pos and
only need READ_ONCE(*r->producer_pos) after smp_rmb().

ringbuf_overwrite_next() also loads r->producer_pos on every call instead
of reusing r->prod_pos like ring__next(), even though ringbuf_pos_valid()
reloads it on the same record.  This adds an extra load on the contended
producer_pos cacheline shared with pending_pos and overwrite_pos.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D7
