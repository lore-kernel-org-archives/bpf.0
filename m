Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546810;
	b=MzmLigAS1SeJV+dUxtTPPu67tFKT4DOcr/ZIGDzJbay+WBLh5xBCRnP2ykbudg0wT272
	 8Vx3r2IvtyGAYTmoJV8XmijsZIYvwFiqcSDaDU8S+NKTGAtQpqE3/5oTB6VMDYw1u5LXJ
	 YyTmshv7JI989n+4S3HzH0R4V8MPEk1GEza0XPBPfg0CEP31rG+pQWmotATjLg8/5Gmt1
	 bN/5GAUX/Eo2rC8Jb7+au+/AbcvGdoeK8Y5Ry6a6xryE953y8zKXDI/0LbaTDBHJq+ufZ
	 K8hdCsu6BhKiyTVVfumaH/YA2hUtN0ixpaVC5FOKyPNUqqTDmuztb+m5Mae/CAfLMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rV2BKTRRHhXT24/s/bbzsxBTb88wVhKsUyrhsXQpKdM=;
	b=isEl+WAVDdNChqbC/caOl+Z7RIxjgbmdAhP3vUav3/ypPEtnhdTztKnEgOErPXkLi9ZS
	 TyPEOmKkM7KHcvNBKhR4IMML8YSD/UsN0S96y8or9pzZPt5WeCyBBnpd/5LtgfyYwluOg
	 KnYQhIQlK8d1kY+zVQz9nLGmYv3u2BoYi/ZDwn8dfVFNZpUP7XxhtLzIKbow4TNtY5W2B
	 mEUeYkPNZIhYWWQ/a571UF61oFG8QzOnw42lL1pDsNdN0lPNrx97n2nUDOe+af8020N+y
	 jXlYFyKvHI18vWyTOBMvTglIK7LXP8S9DAhceZIX/oZiIqY+nUgTtMEZyuWZDlffv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJoXF5+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4410A606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 12:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJoXF5+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC98B1F000D9;
	Tue, 29 Dec 2026 12:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546809;
	bh=rV2BKTRRHhXT24/s/bbzsxBTb88wVhKsUyrhsXQpKdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJoXF5+OS73BoQmsACFlPvgcDZXiUe8jfu4kmFedaxo3pjky7r3+/QnQVpiIMBRhK
	 Hby6JEx8XNIWOD5i1CsyEmlklomwF6ogobTpMC2FTVBs9W3YDhHOhG9KBVe0p7sgxw
	 i4rGXkv/7ajlKOQPY6pznDAGxNTwQChWada5Ka3C9qUBU5SuaiCd+Qss6rkUIwhvFH
	 yx4M61gLXBwqx1YU6rR7MF3AYPRu4VFdN/ZjdbnuVuMyf9Z91NrUpmZJJmOHwF7WfZ
	 Msrtb+ddUO4FROHbaGpI8clXftUiq9DM2MlGIzbJf/4cawan/5efgDzi1ZKCYMbI/d
	 scieHZCYRP3Jg==
Message-ID: <sashiko-outbox-291498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] xsk: don't expose the TX metadata address as a
 hardware timestamp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228121924.1200-1-sbfmt06@gmail.com>
References: <20261228121924.1200-1-sbfmt06@gmail.com>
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
Date: Tue, 29 Dec 2026 12:20:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xsk: per-packet slab alloc and locked free for 64-bit TX
  timestamp packets
--

commit c6dfff2dc7e88b92112088389156931a64ea4f7b
Author: Minjun Choi <sbfmt06@gmail.com>

xsk: don't expose the TX metadata address as a hardware timestamp

This commit removes struct xsk_tx_metadata_compl from the skb_shared_info
union with hwtstamps and stores the TX timestamp pointer in struct xsk_addrs
instead.

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 1e9f243de05e6..c9a9b4e0816a6 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c

[ ... ]

> @@ -834,18 +835,35 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_=
buff *skb)
>  	return xsk_addr;
>  }
> =20
> -static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
> +static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr,
> +				       __u64 *tx_timestamp)
>  {
> -	if (IS_ENABLED(CONFIG_64BIT)) {
> +	struct xsk_addrs *xsk_addr;
> +
> +	if (IS_ENABLED(CONFIG_64BIT) && !tx_timestamp) {
>  		skb_shinfo(skb)->destructor_arg =3D (void *)((uintptr_t)addr | 0x1UL);
>  		return 0;
>  	}
> =20
> -	if (unlikely(!__xsk_addrs_alloc(skb, addr)))
> +	xsk_addr =3D __xsk_addrs_alloc(skb, addr);
> +	if (unlikely(!xsk_addr))
>  		return -ENOMEM;
> +
> +	xsk_addr->tx_timestamp =3D tx_timestamp;
>  	return 0;
>  }

[Severity: Medium]
Does requiring !tx_timestamp here introduce a per-packet slab allocation
regression for 64-bit copy-mode AF_XDP sockets using
XDP_TXMD_FLAGS_TIMESTAMP?

Previously, single-descriptor timestamped packets used the inline
tagged-pointer fast path in xsk_skb_destructor_set_addr().  Now every
timestamped packet in __xsk_generic_xmit() allocates and zeroes a 192-byte
SLAB_HWCACHE_ALIGN struct xsk_addrs via __xsk_addrs_alloc().

On completion, xsk_destruct_skb() -> xsk_cq_submit_addr_locked() then
dereferences that object and calls kmem_cache_free() while holding the
IRQ-disabled pool->cq_prod_lock, increasing lock hold time on every
timestamped packet.

Moving kmem_cache_free() outside pool->cq_prod_lock would avoid extending
lock hold time, and encoding a timestamp flag to derive the metadata pointer
from pool and addr on completion would avoid the per-packet slab allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228121924.1200=
-1-sbfmt06@gmail.com?part=3D1
