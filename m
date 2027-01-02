Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885454;
	b=27FAS2slYOKRcrp4hjA5swPJRZaYZD2E6gSWIo70zhuv2iiE8y+6jWagphIIdW5PwoKg
	 lZoU5sRuBKxH0chX4KMnTZpuUUFtp1f14O5zkFH6EA+92TlSDXHD7/KY6wq9O4AXxi8Uq
	 memXlZg+8arXjSa5IJhE43N1UWIDlTw1awZG+F6P3hqe8OHODpmHRY5O0MpoWiCWlBZB3
	 Z12ra6YBKB70YZnnID0KvPL14PYxh2lrY+CPGLUxDYQdMKirWww4FfjZruHaRdu1zwljb
	 bElL5Q6E2bz5u5D3CP1yTLHvVOQaGG8N+GckJuqZ2g35VKw3QJkJax5P10HjSB3evwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4MVHzzriTsxQKWFMvhADe7i6ZhcAYN2vjSPcY5k7+FA=;
	b=sut0fp5ZCpYxYq56u4n6kTwvj3kiKx4gkVK/w8+6WBeRYLYFA0ll5A7DezKPALRbR19f
	 +Xc+nanpJatPU1hN15mhju28TEUC6P8BnwJDSAUmFiva/bOaRKpCu/tgA0M3TAdKzfx72
	 GL1NL1W+vC8a/pJyufW2NFdzk5GEO4PUX3F0ASnn0Z3gXalV2uc3JvStSFjWdwbGppFgO
	 vo/QyjllvahtarDuCFwVES5xx9BlQyWwdo1sYAO08/0CNRlSNN9YYTykcD3ZJ4PrCnRDp
	 bDj6t5gBJWUhwVD0yVlgBW2aGuX7KoeTLrVeRMUqVq1Y8R1+L463qoX8RFJ17hNxu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klbdQ5up;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57442606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 10:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klbdQ5up
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AC61F000CA;
	Sat,  2 Jan 2027 10:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885453;
	bh=4MVHzzriTsxQKWFMvhADe7i6ZhcAYN2vjSPcY5k7+FA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=klbdQ5upT4v4o4RD+RL3VEHxFzWUs5WotiVnpXBtSZUT7puQVSFXH3MNQKxDEH0Fb
	 Yhptd/lgAT8ye1s8/YHmZFlhcSnl5iBR3QzbKNP5pTFcNmBlMjgE5zAtLwhZuPJ9oZ
	 eIXjOS6y55hqVBqy6s3q4GjxsB1wJymUegIVsKpeWUCitd4M0w0p0jdNzxGH5LWuxZ
	 qmybc1mjkOneO9yV/uqI7OrUkgBUb7LODrkSQNo6WRKsqM8F7fYXUYPZKpgRVCxjii
	 BuZ227zuP1tYoyIAw+flk6EEEsQvqOQQ2arqrZ/ewb/PqrMlKfgNxZjLbghb5aet6g
	 StRD8qvARhb3Q==
Message-ID: <sashiko-outbox-295308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net: gro: charge header pulls to the socket that
 owns the skb
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270101-gro-truesize-v3-1-651863c23827@jamessawyer.co.uk>
References: <20270101-gro-truesize-v3-1-651863c23827@jamessawyer.co.uk>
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
Date: Sat, 02 Jan 2027 10:24:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: gro: skb_gro_pull_header() skips truesize charging on
  pull failure
--

commit 04613be2062ee23ecba2bce8cd50b41b1fd1f1ab
Author: James Sawyer <james@jamessawyer.co.uk>

net: gro: charge header pulls to the socket that owns the skb

This commit introduces skb_gro_pull_header() to charge head growth from
pskb_may_pull() to the owning socket's sk_wmem_alloc and skb->truesize,
and uses it for pulls in the GRO engine and UDP fraglist GRO path.

> diff --git a/include/net/gro.h b/include/net/gro.h
> index 7a19d44864563..94f04de1c56e7 100644
> --- a/include/net/gro.h
> +++ b/include/net/gro.h

[ ... ]

> @@ -169,11 +170,30 @@ static inline void skb_gro_frag0_invalidate(struct =
sk_buff *skb)
>  	NAPI_GRO_CB(skb)->frag0_len =3D 0;
>  }
> =20
> +/* pskb_may_pull() for GRO. pskb_expand_head() does not update the trues=
ize of
> + * a socket-owned skb, so charge the growth of the head to the socket he=
re.
> + */
> +static inline bool skb_gro_pull_header(struct sk_buff *skb, unsigned int=
 hlen)
> +{
> +	unsigned int osize =3D skb_end_offset(skb);
> +	unsigned int delta;
> +
> +	if (!pskb_may_pull(skb, hlen))
> +		return false;
> +
> +	delta =3D skb_end_offset(skb) - osize;
> +	if (unlikely(delta && is_skb_wmem(skb))) {
> +		refcount_add(delta, &skb->sk->sk_wmem_alloc);
> +		skb->truesize +=3D delta;
> +	}
> +	return true;
> +}

[Severity: Medium]
Can this early return skip charging head growth to skb->truesize and
sk_wmem_alloc when pskb_may_pull() fails?

In __pskb_pull_tail(), pskb_expand_head() grows skb_end_offset(skb) before
handling frag_list, where skb_clone() or pskb_pull() can still fail and
return NULL.  dev_gro_receive() does not drop the skb on a failed pull; it
falls back to GRO_NORMAL and delivers the undercharged skb up the stack.

Saving the return value of pskb_may_pull(), charging any non-zero delta,
and then returning the saved result would handle this error path as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-gro-truesi=
ze-v3-1-651863c23827@jamessawyer.co.uk?part=3D1
