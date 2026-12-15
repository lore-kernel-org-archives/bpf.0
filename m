Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350594;
	b=smNk+ISpTVbqzkOKcp2M31w387qT7/AKnNJCBz8orS65PjcmciA2u3vXbwj+eUUSpYFG
	 W0uL7uzQXWk8E+8vk7hUgcguwxc9/euvtDtRzBeRAE87k0R0vykKXkiEqp142eWiF8ruA
	 v70x/GGcnVBuYQ6oG8wpL6ZCCAqvOErRwMRw0vAaow41LFbXuMfbx/jOaf9kRh+esSu2r
	 2IgaJQW3vdrf/bOgKO0vs28TMmbxG58jkb9ch8MkuulI5LTq+Od8CHzCqmFbgvbmghFwD
	 XIp6vBFtvfygXNTV+YPyQseDeylAaOM0+A1fs3g3OP5jFllYItZNgemAnzmsQj0QmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RbZEPDmT0I3XmVpXlEg/lSdx/lQVJsy1kPniUiwAfKA=;
	b=bzL70zLm1AcaKaPChHUN4UEqKxD7TUY0TTKR4pI9fHeBQqtFi49YyrtBcmqCBpgS+khc
	 n3ffS04OUkhQ++vTTBWGOmG3ML5Qw4xeJGImOncl7AD8ctq9W0EFpvmHm0fMXSUtj3Ovm
	 e2foFt8m34ROANtWWSm9Sk+vcmYPX4NomhF6xS417bo/ZdfDrPMcbeAlw6fyp+LOnoAFn
	 il4nvkjdbDnUyvVoj44EUMYXVPZRGBtVmIPW146ZpAajKwdvyrXGvleoH0kJX34OLowKA
	 O2pvR/utVLtk70kyB9i5OyujYdVJXdEz4KuVKhIZ7i+IJIaDtf61z0Z6QHebOtTCceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZHw0Ttd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A228606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZHw0Ttd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94791F00936;
	Tue, 15 Dec 2026 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350594;
	bh=RbZEPDmT0I3XmVpXlEg/lSdx/lQVJsy1kPniUiwAfKA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bZHw0Ttdtna3sA44rsb7O3qnzuhN3Rv6jSzQ/u4TEu+8/Z++4OzjvxAQ8xEEIqQlI
	 D1/U5pvLKvctGPyZ+LBqqdFQku9MaTH1x0OjDBXrQb3hIDZ5fFY16FgYxpBh99X4hA
	 DsO7ooaiHNd0HLlb2c6ToHw+9I/SNskh/4+NcCWisvtl4L/o9+dhEu3034/4Nl2V4B
	 a5ohu8ph+/uGOy1Nzd+SrjNl+cMyLyoEfNpAqbAnq4jpbqQ2uxSqpzn36MbVG5PqBX
	 DK5KAs/RyZk+BSbBh6/DTCD08iI5VyQJhZlZlhazrTQ7D8hSFAfQAWF3KaI4EkD9Ms
	 wqAP03swM0i4w==
Message-ID: <sashiko-outbox-271037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 04/10] libbpf: Account for the overwrite
 position in ring__avail_data_size()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <bd23c771481f6d572ec6192571892cdebda38b57.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <bd23c771481f6d572ec6192571892cdebda38b57.1797349889.git.memxor@gmail.com>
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
Date: Tue, 15 Dec 2026 16:03:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] libbpf: 32-bit truncation in ring__avail_data_size() wraps
  every 4 GiB
- [Low] libbpf: ringbuf_overwrite_pos() reads upper 32 bits on
  big-endian compat
- [Low] libbpf: ringbuf_kern_long_sz() fails to cache negative vmlinux
  BTF lookups
--

commit bae552bc14af87203a7733b8e19c836ab7b0a474
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

libbpf: Account for the overwrite position in ring__avail_data_size()

This commit updates ring__avail_data_size() to read overwrite_pos from the
producer page in overwrite mode and return the minimum of producer_pos -
consumer_pos and producer_pos - overwrite_pos.  For 32-bit libbpf on a
64-bit kernel, it queries kernel BTF to determine the kernel unsigned long
size and locate overwrite_pos.

> diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
> index 78fcb3df243f9..8a9d064bfcea8 100644
> --- a/tools/lib/bpf/ringbuf.c
> +++ b/tools/lib/bpf/ringbuf.c

[ ... ]

> @@ -72,6 +74,49 @@ static void ringbuf_free_ring(struct ring_buffer *rb, =
struct ring *r)
>  	free(r);
>  }
> =20
> +/*
> + * A 32-bit libbpf can run on a 64-bit kernel, so it gets the size of the
> + * kernel's unsigned long from kernel BTF. Returns 0 if kernel BTF is
> + * unavailable.
> + */
> +static size_t ringbuf_kern_long_sz(void)
> +{
> +	static size_t kern_long_sz;
> +	struct btf *btf;
> +	size_t sz;
> +
> +	sz =3D READ_ONCE(kern_long_sz);
> +	if (sz)
> +		return sz;
> +
> +	btf =3D btf__load_vmlinux_btf();
> +	if (!btf)
> +		return 0;
> +	sz =3D btf__pointer_size(btf);
> +	btf__free(btf);
> +	WRITE_ONCE(kern_long_sz, sz);
> +	return sz;
> +}

[Severity: Low]
Should ringbuf_kern_long_sz() cache negative lookups when kernel BTF is
unavailable?

Because 0 is used for both the uninitialized state and the failure return,
every subsequent ring_buffer__add() for an overwrite ring on 32-bit
userspace re-runs btf__load_vmlinux_btf(), repeating the sysfs and fallback
vmlinux probes and emitting pr_warn() messages each time.  Storing a
distinct sentinel (for example -1 in a ssize_t) would avoid re-probing.

> +
> +/*
> + * overwrite_pos is the third unsigned long in the producer page, after
> + * producer_pos and pending_pos, so its offset depends on the size of the
> + * kernel's unsigned long. Returns NULL if a 32-bit libbpf can't find th=
at
> + * size.
> + */
> +static unsigned long *ringbuf_overwrite_pos(const struct ring *r)
> +{
> +	size_t long_sz =3D sizeof(unsigned long);
> +
> +	if (long_sz !=3D sizeof(__u64)) {
> +		long_sz =3D ringbuf_kern_long_sz();
> +		if (!long_sz)
> +			return NULL;
> +	}
> +
> +	return (void *)r->producer_pos + 2 * long_sz;
> +}

[Severity: Low]
Does this point to the upper 32 bits of overwrite_pos on 32-bit big-endian
userspace running on a 64-bit big-endian kernel?

On a 64-bit big-endian kernel, overwrite_pos occupies bytes 16..23 of the
producer page with the least-significant 32 bits at bytes 20..23.
Returning byte offset 16 as a 32-bit unsigned long pointer causes
ring__avail_data_size() to read the upper 32 bits (which stay 0 until 4 GiB
have been overwritten), reporting wrong available byte counts.

[ ... ]

> @@ -426,11 +473,19 @@ unsigned long ring__producer_pos(const struct ring =
*r)
> =20
>  size_t ring__avail_data_size(const struct ring *r)
>  {
> -	unsigned long cons_pos, prod_pos;
> +	unsigned long cons_pos, prod_pos, over_pos;
> =20
>  	cons_pos =3D ring__consumer_pos(r);
> +	if (!r->overwrite_pos)
> +		return ring__producer_pos(r) - cons_pos;
> +
> +	/*
> +	 * Records before overwrite_pos are gone. Load it before producer_pos, =
like
> +	 * the kernel does, so that it can't be ahead of producer_pos.
> +	 */
> +	over_pos =3D smp_load_acquire(r->overwrite_pos);
>  	prod_pos =3D ring__producer_pos(r);
> -	return prod_pos - cons_pos;
> +	return min(prod_pos - cons_pos, prod_pos - over_pos);
>  }

[Severity: Medium]
Can 32-bit truncation in ring__avail_data_size() wrap prod_pos - cons_pos
every 4 GiB when 32-bit userspace runs on a 64-bit kernel?

In overwrite mode, the kernel lets producer_pos advance past consumer_pos
without bound.  ring__avail_data_size() still loads cons_pos, over_pos, and
prod_pos as 32-bit values and computes min(prod_pos - cons_pos, prod_pos -
over_pos) in 32-bit arithmetic.

For example, on a 4096-byte ring with 64-bit consumer_pos =3D 0, producer_p=
os
=3D 0x100000040, and overwrite_pos =3D 0x0fffff040, 32-bit prod_pos - cons_=
pos
wraps to 64 (or 0 at 0x100000000), under-reporting a full ring buffer.
Reading the full 64-bit counters on a 64-bit kernel would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797349889.gi=
t.memxor@gmail.com?part=3D4
