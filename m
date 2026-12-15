Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351237;
	b=KFvO9UaUoiqy5Mb7vKZaq8hInDB8goCdgsd9IeVD/cIDuYhxmTJzAfsSpTq89mmuvuSE
	 ly1n8+LILg5ZfUb4UQVx4O8tszNJDgX4ZoXBubHXV8XzfGOJt24bUtcPHDow8erQBbTqP
	 /zlUFIeGy73Ychm6cSTcZgtUP25E6LuYU7BQWCEN9ht9MLd7M5nVwI3DsfSvcG9ymI+kh
	 4zSUS/jsdBeSY8F9y3kh/tg5larFbmTCZfvnAHSN1cwL1dlwa2OTlunXgAn1z4cFsqjFL
	 gMfRgC9SS5jjFE6yi5Rz9VI1OD0H36LYaxAoQCIbTQsFylvhQew3WFCBxoQLbgact7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RJpE+w9j8HBErKH5TB/1moOWoC8pvTK0nOQQUnk2kLk=;
	b=gwqPum3ELn7qp/usBBNBgc0Gmdla9XmpJoMmHFeW3m6XG8dJ121nnruSrr+6zFbHp1pz
	 L6mrtO1tyFJWaofOSrrCo4naKvaNBTzmm6qplSgT2c5up3YprwA0FWpPrnlco9G1KNI3i
	 xxVCWkYnEwvxc1ngatbhGebkR5YLJGzwWUtyNH8a7aAOMHsPmXeUAr076nsWFwTBvern8
	 LMDZKSGS9+2kOYY2qaHOlTTHJJE7rro8qyt0FEnJwmTIggivBAL8D/Ss+reJ2ZKSGYvYE
	 6trKksltaBN8iqWT2wBaepWx2ml/4wcdKGqHP/j3kL5QxPEymqjNsrsC9btIRU9/yoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEtR8UYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDCB606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEtR8UYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F391F00936;
	Tue, 15 Dec 2026 16:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351236;
	bh=RJpE+w9j8HBErKH5TB/1moOWoC8pvTK0nOQQUnk2kLk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EEtR8UYdSFHc2HocYkojkvUQI+iSktOAXUFPsP4NR2ZT95IZXyn5MKbAi4uw5p7XQ
	 qxpCqEKWwLDSiWP5hRWfpRvUCYWkgEtly1Ie5AvGWLPDLlM6Denabi805iUHM1DoTU
	 iOPrDlHiodw7FRtzEQ6v3f/M3Tqnd1ilGq9f/b/jy8LKiiKm2jrMqiyCqVz4p4CjkN
	 UE+Cug8IwZCWdwaNSrUJ23waAKh7TE7uOKWi3Jlr4WUvgobrSXkuFk1DmVPCD79EZN
	 BUBXKeZdbuvQfVZywKJnSQX+Df7jHIuV+JPPWFd4hDsvNfhdEhEwzX6gNLDlwa/ZKL
	 r9m4BC9TsPQQw==
Message-ID: <sashiko-outbox-271057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/5] geneve: restore inner protocol after
 GRO-hint decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwoncho18@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
 <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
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
Date: Tue, 15 Dec 2026 16:13:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] geneve: geneve_post_decap_hint() drops skb->inner_protocol_type
--

commit d14548b2a4b8ea16fc9fed04b1b7a7653d994e30
Author: Kyuwon Cho <kyuwoncho18@gmail.com>

geneve: restore inner protocol after GRO-hint decapsulation

This commit saves skb->inner_protocol before iptunnel_pull_header() in
geneve_udp_encap_recv() and restores it in geneve_post_decap_hint() before
setting skb->encapsulation.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 0ab729f055ea0..ee60449ffdbdd 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c

[ ... ]

> @@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *=
sk, struct sk_buff *skb,
>  	 * After stripping the outer encap, the packet still carries a
>  	 * tunnel encapsulation: the nested one.
>  	 */
> +	skb_set_inner_protocol(skb, nested_proto);
>  	skb->encapsulation =3D 1;
> =20
>  	/* GSO expect a valid transpor header, move it to the current one. */

[ ... ]

> @@ -701,6 +702,7 @@ static int geneve_udp_encap_recv(struct sock *sk, str=
uct sk_buff *skb)
>  	}
> =20
>  	opts_len =3D geneveh->opt_len * 4;
> +	nested_proto =3D skb->inner_protocol;
>  	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
>  				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
>  		dev_dstats_rx_dropped(geneve->dev);

[Severity: Low]
Does saving only skb->inner_protocol and restoring it with
skb_set_inner_protocol() drop skb->inner_protocol_type when the incoming
GSO packet uses ENCAP_TYPE_IPPROTO?

When a GSO packet from an ipip tunnel over FOU/GUE is encapsulated in a
collect_md Geneve tunnel with a supplied GRO hint option and forwarded over
veth, geneve_build_skb() preserves ENCAP_TYPE_IPPROTO and
skb->inner_ipproto into geneve_udp_encap_recv().

skb_set_inner_protocol() unconditionally sets skb->inner_protocol_type to
ENCAP_TYPE_ETHER, reinterpreting inner_ipproto as an EtherType.  Downstream
callers like xfrm_get_inner_ipproto() then parse skb_inner_mac_header(skb)
as an Ethernet header instead of an IP header, corrupting xo->inner_ipproto.

Saving skb->inner_protocol_type alongside the union value and calling
skb_set_inner_ipproto() when it is ENCAP_TYPE_IPPROTO would preserve the
discriminator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797260836.gi=
t.kyuwoncho18@gmail.com?part=3D2
