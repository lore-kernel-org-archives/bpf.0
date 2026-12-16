Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448719;
	b=WWWRIuoSdnoEDVW+suje0zOB20Lg1plB1SMQ5kpGNljfxNYTsUR2siqtWPWQRZTKyWPC
	 K4zJSXF9ErZvs/vaHa3YO0k2xZi8lILIzwZL2NoJMTmH8oScM+RoDWzORbSPLt0xnF5eP
	 0NeaYZdkwxqdY9Ff0ntNi13oDJ8/aqlDSWegIwE+brkVDZuazgdz11mF2ba0M7kiZNHCE
	 p+nh0hJd4v98Eq6scVaEqsETrog+i744/ZgeklD7n9ZwM6/KOL4bPAGXdhR0g8DDsfhfe
	 /ZLGCl1dIrbD5WN6KKeqNGHF6/GXHIn1+I/DhivLAAO+1uQY8Bd1QViP3nlkD+BBU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uVjIEOm6uU0nsOY+5Sq094FR/fOoA2iaG6o8d81wTh4=;
	b=GaWUDVD72wQYQLXhIQi6A/EeJuy1mkNWwS/lbNgiFmvlIcGt4ZM0lSBzFKu1htqux5n1
	 n4D8WK6hgVoRQLYz6zYx5JnYubHNzrJdo22JqPW6jQyZ5Ie8pfrvA8XKHziCRMEOFAFvA
	 xGgrQKfoKN2T9wX5pqr/cuFjin71PP5TA0JVjb0STGWPULfGYUVXr18fqozJHYG8pHKMt
	 6Wan5UUvYmG8BPyduIxKNpqZwsLnA/4lgq/rrfkjGYb5VatSDYIV5qBhGbRLiEwX8jw36
	 u5pVDJLODLZ63PHu02J01OfxZ4FXiM9KvRCcXOafQIkKuGQUpPGDitFbHab8hlc6Z5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVghJGxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B94606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVghJGxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FA41F01569;
	Wed, 16 Dec 2026 19:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448718;
	bh=uVjIEOm6uU0nsOY+5Sq094FR/fOoA2iaG6o8d81wTh4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fVghJGxh7nkAXqXrTnr5QloUsFqAAiduP9X8CD2BwpPXquMbYNJtZvE2UHoqA464s
	 GHyyDcfQZdsw7PsF4W5s/BzOIftHButDWvH5w4s81dBUzdzvV1W7BwLqxPzhLej40g
	 ZYjEUomiANpe0qAlJIHFHVpojd6y6lPKSnZFObXLQWf69PJ2iyrQLtI7rXhPtA8qDr
	 wEZ2FqPyJmwzOl85J7qvO7pyswZQlJeanR1Sb3YRJgYXmrg4hjS+ZnlpCLLHptAPxx
	 0V9hgY92mC5kyYU86RlnR/hWsyzqIPaszoSlsnnrhcCpaJmgYTu7etudUF4+Nw9D33
	 jN1gRTmDjPPqQ==
Message-ID: <sashiko-outbox-273730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 9/9] xdp: copy frags when converting an XSK
 zero-copy buff to an xdp_frame
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>, bpf@vger.kernel.org
In-Reply-To: <20261216185622.5655-10-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <20261216185622.5655-10-gsmecher@t0.technology>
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
Date: Wed, 16 Dec 2026 19:18:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] xdp: xdp_convert_zc_to_xdp_frame() trusts
  userspace-writable UMEM sinfo
- [High] xdp: xdp_convert_zc_to_xdp_frame() uses skb_frag_address() on
  vmap frags
--

commit ed4fc596dba353bba974ae12f825d8a8a5100768
Author: Graeme Smecher <gsmecher@t0.technology>

xdp: copy frags when converting an XSK zero-copy buff to an xdp_frame

This commit extends xdp_convert_zc_to_xdp_frame() to copy multi-buffer
fragments into order-0 pages so XSK zero-copy frames redirected to
devmap or cpumap are not truncated.

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd6493..f4c327ac8f454 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -607,6 +607,45 @@ struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct=
 xdp_buff *xdp)
>  	xdpf->frame_sz =3D PAGE_SIZE;
>  	xdpf->mem_type =3D MEM_TYPE_PAGE_ORDER0;
> =20
> +	if (unlikely(xdp_buff_has_frags(xdp))) {
> +		const struct skb_shared_info *xinfo;
> +		struct skb_shared_info *sinfo;
> +		u32 i, nr_frags;
> +
> +		/* Like the head, copy the frags into order-0 pages, so that
> +		 * xdp_return_frame() releases the whole frame with put_page().
> +		 */
> +		xinfo =3D xdp_get_shared_info_from_buff(xdp);
> +		sinfo =3D xdp_get_shared_info_from_frame(xdpf);
> +		nr_frags =3D xinfo->nr_frags;
> +
> +		for (i =3D 0; i < nr_frags; i++) {
> +			const skb_frag_t *frag =3D &xinfo->frags[i];
> +			u32 len =3D skb_frag_size(frag);
> +
> +			page =3D dev_alloc_page();
> +			if (unlikely(!page))
> +				break;
> +
> +			memcpy(page_address(page), skb_frag_address(frag), len);

[Severity: High]
Can skb_frag_address(frag) fault here on vmap-backed XSK UMEM?

xdp_umem_addr_map() maps UMEM via vmap(), so xdp->data is a vmalloc
address rather than a linear-map address.  xsk_buff_add_frag() stores
virt_to_netmem(data) (which calls virt_to_page()) into xinfo->frags[],
producing an invalid struct page pointer.

On arm64 with CONFIG_KASAN_HW_TAGS, skb_frag_address() calls
page_to_virt() -> page_kasan_tag(), dereferencing that invalid pointer
and faulting on every redirected multi-buffer ZC frame.  Under
CONFIG_HIGHMEM, page_address() similarly faults or returns NULL.

Copying each fragment directly from xskb->pool->xskb_list using
pos->xdp.data and its length avoids the virt_to_page()/page_address()
round-trip.

> +			__skb_fill_page_desc_noacc(sinfo, i, page, 0, len);
> +
> +			if (page_is_pfmemalloc(page))
> +				xdpf->flags |=3D XDP_FLAGS_FRAGS_PF_MEMALLOC;
> +		}
> +
> +		xdpf->flags |=3D XDP_FLAGS_HAS_FRAGS;
> +		sinfo->nr_frags =3D i;
> +		sinfo->xdp_frags_size =3D xinfo->xdp_frags_size;

[Severity: Critical]
Is it safe to read fragment metadata from xinfo when it lives in
userspace-writable UMEM?

xdp_umem_pin_pages() pins UMEM with FOLL_WRITE and xp_init_xskb_addr()
places xdp->data_hard_start inside pool->addrs, so xinfo sits in the
UMEM tailroom.  A local process with only CAP_NET_RAW (checked in
xsk_create()) can overwrite xinfo while NAPI runs this conversion.

Because xinfo->nr_frags is an unchecked u8, raising it above
MAX_SKB_FRAGS makes __skb_fill_page_desc_noacc() write past
sinfo->frags[] into adjacent kernel pages.  Clearing nr_frags to 0
leaves XDP_FLAGS_HAS_FRAGS set with zero frags.

In addition, frag->len is read without READ_ONCE() or a PAGE_SIZE bound,
so a larger value overflows the allocated order-0 page in memcpy().
Trusting frag->netmem and frag->offset allows a NULL pointer dereference
or leaking arbitrary kernel memory into the redirected frame.

Finally, copying xinfo->xdp_frags_size verbatim instead of summing the
copied lengths lets userspace desynchronize skb->len and skb->data_len
downstream.

Iterating the kernel-private xskb->pool->xskb_list with MAX_SKB_FRAGS
and PAGE_SIZE bounds checks and summing the copied lengths avoids
trusting UMEM metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185622.5655=
-1-gsmecher@t0.technology?part=3D9
