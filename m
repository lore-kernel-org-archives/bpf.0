Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375620;
	b=jt9sgePN3UDu24s15zpeO7ygjETXgotbOhMHPFCEDD/pgwvvQnro/lqGoHN4WAT2hoS8
	 SAEaJuD0M6Vk7b4vlIHSUt1b6iGnTO8kBwLJDoQ5V2OO9GlImJ+VG+b74qPQuRMoY3Ss9
	 H7eKXiKxKbKaJ0K+XBCVrzQrZL8H0tEeG0oDs6UqDtXTpoJLHZG8BLWr+bl+RmV7La0dH
	 UzQhbyF8tEO435IW6wyr4WoJxBjn6jjLAuVxzsDBPD7NKuzHXf4Wi8r+PT1r4fJAtkjSJ
	 HNhg/Q+lH6Ww4WzbBqBmaF2yEpDLfIDy5ebfSPLHM9+kuJZT7g16qZg5TK72J0Iv6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i34c2Y7S2VuB5Tyu5RgxXGHIRQtEG9+bezFRG3QwCZI=;
	b=2OJN3f6PaUhBV9Okh0JcOJU/1hQlXz3cd9qZc8WlLO6uk3JfO14tVn5nFguwOk6FM2bI
	 4ocRtEjAtCd5BSXRM4b+2nif/vb79CY/pz1toNxP3zqR9cZV8g4mjpHhMBppQjn68GQUj
	 QmSTpuR+EWAfI15RVk0ul5q4JswTQ8Ao5uoaLO56Kv94wJ1p8Ybb546haZasmvzUHImSc
	 gVMQa8VDB3Rcn8F5l4RiK5QW2fnDRgpyyfrDq5+bCgQqT54CH1fvu5ODGHWB6B/S4jKJU
	 i5MFbsa3YtGHg0k6JBGSlsDL42/s/j5uNDzJUPkzI7Hx1LNQmRyMmX3+/DkKGk7IrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOzFr9U9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833CA606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 23:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOzFr9U9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCCE1F00936;
	Tue, 15 Dec 2026 23:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375620;
	bh=i34c2Y7S2VuB5Tyu5RgxXGHIRQtEG9+bezFRG3QwCZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HOzFr9U9CcmjIM71xmIG2eiZpAmHflftoh7hgr8Eg+ETM7JtKPOO2BS4R9kJu8Q0k
	 XLW0EGOA+bN7d6bpnFT9hCcHVHTlSXwirk+taOMsNcR4D6SkdBDsDdkokhccZBdUkH
	 +/C7ZXE7Ez4PR/jSECcswajVOdjsX4xnayJ4/+FcGpJUnfgU6l7/7IT7EkdF9zeN/W
	 HOF+BZiU50I1wSIqzJA6ydmQJIC9Ykjyvxrk/2GxK77zuXYtoMihcdk8gZO84pj1QD
	 KePmhSy1n/qiDDRL4k2chbM9fyXLiQ8GOXDOi2KmIrRcUkw1akQdmiTZJtCbZG/LN3
	 KNMNpkmTe2JYA==
Message-ID: <sashiko-outbox-271558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] xdp: make room for skb_shared_info in
 xdp_build_skb_from_zc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Ahmed" <aarnahmd@amazon.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261214225959.31720-1-aarnahmd@amazon.com>
References: <20261214225959.31720-1-aarnahmd@amazon.com>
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
Date: Tue, 15 Dec 2026 23:00:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xdp: xdp_build_skb_from_zc() drops valid frames over
  PAGE_SIZE
- [Medium] xdp: xdp_build_skb_from_zc() demotes 1500B frames to
  full-page allocs
--

commit b5a59419eb7aa043480741442c645071da138ae1
Author: Aaron Ahmed <aarnahmd@amazon.com>

xdp: make room for skb_shared_info in xdp_build_skb_from_zc()

This commit expands the buffer size allocated in xdp_build_skb_from_zc()
to ensure the headroom, copied packet data, and struct skb_shared_info
all fit, returning NULL if the resulting size exceeds PAGE_SIZE.

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd6493..dc421a61db3a0 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -740,15 +740,22 @@ struct sk_buff *xdp_build_skb_from_zc(struct xdp_bu=
ff *xdp)
>  {
>  	const struct xdp_rxq_info *rxq =3D xdp->rxq;
>  	u32 len =3D xdp->data_end - xdp->data_meta;
> -	u32 truesize =3D xdp->frame_sz;
>  	struct sk_buff *skb =3D NULL;
>  	struct page_pool *pp;
> +	u32 truesize;
>  	int metalen;
>  	void *data;
> =20
>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>  		return NULL;
> =20
> +	/* frame_sz leaves no room for skb_shared_info, make sure it fits */
> +	truesize =3D max_t(u32, xdp->frame_sz,
> +			 SKB_HEAD_ALIGN(xdp->data_meta - xdp->data_hard_start +
> +					LARGEST_ALIGN(len)));

[Severity: Medium]
Does preserving the full XDP headroom here force standard 1500-byte MTU
frames into full-page allocations?

With 256 bytes of XDP_PACKET_HEADROOM and a 1514-byte Ethernet frame,
truesize becomes 2112 bytes, exceeding PAGE_SIZE / 2.  Because
system_page_pool uses order-0 pages, page_pool_alloc_netmem() promotes
the allocation to a full 4096-byte page instead of two buffers per page.

That halves the pool's effective packet capacity and nearly doubles
skb->truesize for socket receive accounting.  Since the bytes before
xdp->data_meta are never copied, reserving NET_SKB_PAD instead of the
full XDP headroom keeps MTU 1500 frames at 1920 bytes.

> +	if (unlikely(truesize > PAGE_SIZE))
> +		return NULL;

[Severity: Medium]
Will this drop valid AF_XDP zero-copy frames when using 4096-byte UMEM
chunks?

Single-buffer zero-copy pools reserve no tailroom, allowing frames up
to 3840 bytes in a 4096-byte chunk via xsk_pool_get_rx_frame_size().
With 256 bytes of headroom and 320 bytes of skb_shared_info, any frame
over 3520 bytes exceeds PAGE_SIZE and is dropped by the caller.

Falling back to __alloc_skb() when the required buffer exceeds
PAGE_SIZE, as napi_alloc_skb() does, would avoid dropping these frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214225959.3172=
0-1-aarnahmd@amazon.com?part=3D1
