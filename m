Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760545;
	b=QP757xpwkEsNx9f3H7SMt3UpRWYgr/3xOpliv4xQEDqeRq1umKBpyHexkKSwSMp/tTFr
	 6e+GRdzrdUpgVP++2yKDTM6PH4byUiV11Do4TGUzC2Dm6yxopeUMjaBEIunfA7T7L5NoK
	 N9Rb++ClmkjOxKFlhnWRW355K6qfb2oNCUt1bZDE5TC8pLN57If+vgcCHyWtohsrIls3n
	 Z4+BDySmCJZF97J9XVrA0BYWhKHi4lcROOjNxdUVZpMMa4sRKpMn/C+JfbWptwRG9dzhR
	 EE7EIhBMuNbERS7Et8xQpw2TDZp0+w+Gmo1qLzwYkRgYXmJ2GJD3xbC7MuP0v2Ah6Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NtWu8V/cmbyCO9AoXeb5f6y7DL4u6oa2YXGy9awPcCE=;
	b=jlABvJ86O4J2myfKV1uFpKy4F+F89jNSkA/CJV4Fgj9B4RZHgR1qWUeaGXlZzAt9mnHe
	 22z4zNfNoBMOZF77awj6Knz91ZOBYL5CSxwaLjmtz5R2migkIJnb+zhgQG+iWAB9si3er
	 /gN2NqQLwT1GZzz6Rzz8BxMKnBESpgWYSc04PegaldvEO2fzzjIZOeYK3Thl02u+y+52C
	 e2QzDsoRmEGuKkM6ujXm79wsyx2ORBVGASjHoAUnhD3G+GJvdWAT+8skp62PiEPltlwTy
	 bAPue65hnWDAmmo/68G0J6StZlqM8anwHppmxu2YrOhf71DdTVQMm34kNnM7ElUD1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXl9CUD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3321606A339
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXl9CUD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD841F00A10;
	Tue,  8 Dec 2026 20:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760544;
	bh=NtWu8V/cmbyCO9AoXeb5f6y7DL4u6oa2YXGy9awPcCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YXl9CUD89JCYHd5LYOXA1vv6Wud3I6JlCceQToFwULq9NmIPNWDwHP/g0G05Q3cD5
	 wNFqiDs2uEWx9FXzGseXh2sXt40MRFfF8CuQOlMKJ7kn5Vnd99oHgAhMGsWHiDzX7K
	 jyY4AbdeJq8ME4lSVNs7antWO7kwpMGyKlF7mGE/hzIBevstJHPPeVJD1aRvkd3m0s
	 JvPp/LZDMLSosYOPUxF9LeOZfNN/OUmdBPD9ufpe+7pbiIG1n8TFdfWACZ1vzxN31P
	 EJQlgxEBKiRGwqbKwjDT+Qjki3AfYfVS5/wtQY7MnoTAW7m5GsrNEOIsJFaAR0lQkv
	 j/RjzDPvczpTw==
Message-ID: <sashiko-outbox-257390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
References: <cover.1796673102.git.tavip@google.com>
 <3f5c2ab345245e8036dbd071a25c675b940356ca.1796673102.git.tavip@google.com>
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
Date: Tue, 08 Dec 2026 20:09:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: skb_send_sock_readable() rescans frag_list and nr_frags
  on every send
--

commit 9fbb4244400305b9aaa134b0334a3d4301b6219a
Author: Octavian Purdila <tavip@google.com>

net: skbuff, skmsg, strparser: reject unreadable frags

This commit rejects skbs with unreadable fragments in __skb_to_sgvec(),
__skb_send_sock(), sk_psock_skb_ingress_enqueue(), and strp_recv(), and
propagates skb->unreadable onto head when strp_recv() appends to frag_list.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..0399b93509d3c 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -3341,6 +3341,41 @@ static int sendmsg_unlocked(struct sock *sk, struc=
t msghdr *msg)
>  	return sock_sendmsg(sock, msg);
>  }
> =20
> +static bool skb_send_sock_readable(const struct sk_buff *skb, int offset,
> +				   int len)
> +{
> +	const struct sk_buff *head =3D skb;
> +
> +	if (likely(skb_frags_readable(skb) && !skb_has_frag_list(skb)))
> +		return true;
> +
> +	while (len > 0) {
> +		int headlen =3D skb_headlen(skb);
> +		int pagelen =3D skb_pagelen(skb);
> +
> +		if (offset < pagelen) {
> +			int slen =3D min(len, pagelen - offset);
> +
> +			if (offset + slen > headlen &&
> +			    unlikely(!skb_frags_readable(skb)))
> +				return false;
> +			len -=3D slen;
> +			offset =3D 0;
> +		} else {
> +			offset -=3D pagelen;
> +		}
> +
> +		if (skb =3D=3D head)
> +			skb =3D skb_shinfo(skb)->frag_list;
> +		else
> +			skb =3D skb->next;
> +		if (!skb)
> +			break;
> +	}
> +
> +	return true;
> +}
> +
>  typedef int (*sendmsg_func)(struct sock *sk, struct msghdr *msg);
>  static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int off=
set,
>  			   int len, sendmsg_func sendmsg, int flags)
> @@ -3351,6 +3386,9 @@ static int __skb_send_sock(struct sock *sk, struct =
sk_buff *skb, int offset,
>  	unsigned short fragidx;
>  	int slen, ret;
> =20
> +	if (unlikely(!skb_send_sock_readable(skb, offset, len)))
> +		return -EFAULT;
> +
>  do_frag_list:
> =20
>  	/* Deal with head data */

[Severity: Medium]
Can skb_send_sock_readable() become a hot-path regression for normal readab=
le
frag_list traffic, especially under send-buffer backpressure?

Because the fast path requires !skb_has_frag_list(skb), every readable
frag_list skb falls into the loop and calls skb_pagelen() -> __skb_pagelen()
on each child in [offset, offset + len), touching skb_shinfo() and iterating
all nr_frags descriptors.

For multi-skb frag_list messages assembled by strp_recv() and redirected via
sk_psock_backlog() -> skb_send_sock(), each partial write or -EAGAIN retry
re-scans the entire remaining frag_list tail and pulls cold tail skb_shinfo
cachelines, instead of stopping at the first send.

On linear skbs, !skb_has_frag_list(skb) also unconditionally loads
skb_shinfo(skb)->frag_list before checking !skb_is_nonlinear(skb).

Since strp_recv(), GRO, and IP fragment reassembly already propagate
skb->unreadable onto head, could the fast path return early when
skb_frags_readable(skb) is true (or at least skip skb_shinfo() for linear
ranges and use skb->len for flat frag_list children)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796673102.gi=
t.tavip@google.com?part=3D5
