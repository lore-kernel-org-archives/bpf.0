Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050303;
	b=iNXgyCRj0UK6pm0IAcF7Oj50ALNu6RVqsLw65YlBLCeOVp+UhT2G24WkG10X5xRHS16V
	 Q0KZoxMqi6BZCb/uspmgkB9DSGJp6NCG7F6Osbw0ghil9QxHC0z/RjrkGnu2kgQniwKYX
	 YX8ncaPzao5+5H2zVlrggGXpbv5efcSolTgbT35B6rKj1WJWbdNR3MASku1FWbngSKWpp
	 uim33Awb3lu9WDN18BItSdlHLOSb01CzkO6Dtjhs7w1z29U7c3ZNmhNbgUQM1z0W0kW+Z
	 HXXGSGPWKUv1xz5e24klAC3rs811f78IFdwh1wcmW/pNNpPQdhxd7zpgmtj5A5+hqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UMSQSEH8OIbdIJIpDOJ3jPAtl2wEo+sWbHwpDmI1RHg=;
	b=Nx6sLNGuVk7yQw9ws/SyWgf21lAPipDhAD7f6lMmQtFN2gp+WM35wFulZx6sSmOuhqo5
	 F0/Pr/+JIlFIKkeQu28ZZpenYSm69Z98tpAnJ+cFP4N0JYYpcwAGTCRAeM0f4pmNBrzl6
	 Anj/r2v6namk7PN4rlaxvGu0/n/piEoW6vJ/lwEZ3l+HMHI64rX3TbxDNqmxnt4M6/Eqc
	 oSixMPnbVU23gRv5y+KfTNHfvGWj4RqsqlKxHQq/IVVhXZAxrjEeGOe7De8sT+hRoEK94
	 To8v8UAyKADdqA6dx7zMep97Do5AFyTcisWKD7maGcd0i42CKEgYyDzwEbJQ5rg/VGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dup/X1cK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566C4606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 18:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dup/X1cK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0264F1F000D9;
	Wed, 23 Dec 2026 18:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050303;
	bh=UMSQSEH8OIbdIJIpDOJ3jPAtl2wEo+sWbHwpDmI1RHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dup/X1cKxwR4CXtWKAZwWpG51/rgV/2pN2uT4pbtmDcVqmlZteae1c8v56WWhG8NZ
	 j+YEYTNDkTu0jDDIo4FYfgI3eXx5HQEtH/62x8f88Uz8gV2KSxr+GeO9vN8RiwTkZu
	 c1GE8eW+V+1tJ1Ar+Q6uPHUvwGzGt1nJ1CLUKj17hUk3Bp4aIIz8NDXQbIk4h/r2+T
	 NiIXfS26yDjTgnsqotZ4sR8Xn3vsmJS56h+Laot7tyC8E+hkw/t0kEdVWLhO4HM46K
	 lAn2RXx4oqjnR8YkWR3wIV2TYX4KtJ/paprGsf/bvkCqJs5dhUw75oHgLeICWNxJjO
	 knjuaIHrZ2IBQ==
Message-ID: <sashiko-outbox-286533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: gro: do not inflate truesize of socket-owned
 skbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
References: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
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
Date: Wed, 23 Dec 2026 18:25:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: gro: skb_gro_receive() guard still allows delta_truesize
  < len
--

commit 63f0a35fd9b231ae3eb1f63f15d0734c0bb767ca
Author: James Sawyer <james@jamessawyer.co.uk>

net: gro: do not inflate truesize of socket-owned skbs

This commit makes skb_gro_receive() fall back to the frag_list merge path
when SKB_TRUESIZE(skb_end_offset(skb)) exceeds skb->truesize, avoiding
unsigned underflow of delta_truesize and sk_wmem_alloc saturation for
socket-owned skbs whose linear head was expanded by pskb_expand_head().

> diff --git a/net/core/gro.c b/net/core/gro.c
> index c093fe388dfe8..87aa28c47a9d9 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -135,6 +135,16 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buf=
f *skb)
>  		if (nr_frags > MAX_SKB_FRAGS)
>  			goto merge;
> =20
> +		/* all fragments truesize : remove (head size + sk_buff) */
> +		new_truesize =3D SKB_TRUESIZE(skb_end_offset(skb));
> +
> +		/* pskb_expand_head() does not grow the truesize of a socket-owned
> +		 * skb, so its head can be larger than what was charged for it.
> +		 * Stealing the frags would then uncharge more than was charged.
> +		 */
> +		if (unlikely(new_truesize > skb->truesize))
> +			goto merge;

[Severity: Medium]
Can this check still allow delta_truesize to be smaller than len?

When pskb_expand_head() expands a sock_wfree-owned skb's head without
growing skb->truesize (e.g. pulling IPv6 extension headers in
ipv6_gro_pull_exthdrs()), new_truesize can reach skb->truesize without
exceeding it, stealing len bytes of frags into p for as little as 0 bytes.

This undercharges p->truesize, bypassing receive-side sk_rmem_alloc
accounting, and hits WARN_ON_ONCE(delta < 0 || delta < len) in
skb_try_coalesce() on local TCP delivery.  Also falling back to merge when
skb->truesize - new_truesize < len would avoid undercharging p->truesize.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-gro-truesi=
ze-v1-1-614dfc9f072e@jamessawyer.co.uk?part=3D1
