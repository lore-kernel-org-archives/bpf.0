Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176273;
	b=u/piN7H1+8ShZ05Qi/SRjpMAPaa81pZOugNhPvJwT8mT5zwAfiDD6RkDnuh5nohnqpM3
	 /D2gTW9eXfLkQkbwcpZaH+O+t6e/SMjHpu30/7vA0stIwC+Q6XuRbN7UXcVF+YR4FJYTp
	 PIMtklUU9e3EFTQD63qfTV21Ok/ZL5xdqxkqpAszPjNDNxnwbwgUgIKsVzdQ8siQXLpyb
	 tKOc7EKNyDfN2Yb19EHDIUzUfkYUU1B+J5SgX5TFjdix/XtqlwGXsipWXxM1Nd2MSDEZF
	 PoSAAbCTYvD3gGhlkixXYH0p87M2OypKVd3Q99ZhlRNlBGCNJg4IpcAdLyIkgUrMsCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N71qteNzsyT9WZFeSZg67yU/7/YCmuEkvWZJuZC3IrY=;
	b=H9R5aiH/MwdXLC9PU3+UDix/PzG2zHzy2q4A/HjW/J2a8fv+A4V6wJwfh8hdE6jmAz1u
	 mGons6i66Ffdn4IMiDJFGWdPKIUxM23DFHvrTc/9kXLlVU3vd1h9suaKgdNAIre5P1ukC
	 Dpe4+BszJ/ygoPAnEJx5IkaH4W204vmjFPnW9rUyvso8LMzTyWd9ZPw9nFmuIkZ/T4nww
	 Ab30kOUF3UNF1snTvSK5hWoh81MoqmHE/cIvjx2XmmPInPKvMOE6Y+oJxHt8VaUxj4Bw3
	 3iTa4cL5aM+lVkbH6SvFLZ4we+fXYemZ36WfmYElWziEBHOreiPsmgNEPsZmmmKz4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BFm1ASj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77F4606A329
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 15:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFm1ASj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6476F1F00936;
	Sun, 13 Dec 2026 15:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176272;
	bh=N71qteNzsyT9WZFeSZg67yU/7/YCmuEkvWZJuZC3IrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFm1ASj/A+DzYpu5GpR/6EGbIhjVC3+/rlNInM3duHkDT2kWfR4DkBRTdKb8Gx12I
	 jTTjEWmHEbT5xSIB+b15+5/nVaG3MVx2NnzSioS1aG4/0Ptc93jInEFDJS5c5iPRO2
	 2D4CuawlaJEKQkePGL5tqd5o2AaWLmfdH9+MPwZlXh93obp9Lu+21wrjCa7Ec8bmoH
	 c/bY10+AzUVff8VcdDTP3crilCzvWBUwZb11u7qVaEmCUltZYkDYGoOMLszp+c1j4Z
	 7TwB4+pkNjqPLcZ4yZ+SalkK65H7/zje8GtSUTO1dLLzBXhyJG9eKj5FQQLP1uYsnP
	 vErQlZJbsPVrQ==
Message-ID: <sashiko-outbox-266897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/5] geneve: restore inner protocol after
 GRO-hint decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwoncho18@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
 <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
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
Date: Sun, 13 Dec 2026 15:37:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] geneve: geneve_post_decap_hint() corrupts inner_protocol on
  virtio/tun GSO
--

commit 708807f3f8ab7fd795fa83f6a193a5f67a251297
Author: Kyuwon Cho <kyuwoncho18@gmail.com>

geneve: restore inner protocol after GRO-hint decapsulation

This commit restores skb->inner_protocol from the GRO hint in
geneve_post_decap_hint() before re-enabling skb->encapsulation.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 0ab729f055ea0..d638da6d0529e 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *=
sk, struct sk_buff *skb,
>  	 * After stripping the outer encap, the packet still carries a
>  	 * tunnel encapsulation: the nested one.
>  	 */
> +	skb_set_inner_protocol(skb, p);
>  	skb->encapsulation =3D 1;
> =20
>  	/* GSO expect a valid transpor header, move it to the current one. */

[Severity: High]
Can this corrupt skb->inner_protocol for UDP-tunnel GSO packets arriving
through virtio_net or tun/tap?

virtio_net_hdr_tnl_to_skb() sets inner_mac_header =3D=3D inner_network_head=
er
(at the inner IP header), sets inner_protocol to ETH_P_IP or ETH_P_IPV6,
and sets SKB_GSO_DODGY.  Because dev_gro_receive() flushes SKB_GSO_DODGY
packets, geneve_gro_complete() never adjusts inner_mac_header.

For nested Ethernet-in-UDP tunnels (such as VXLAN), geneve_sk_gro_hint_off()
returns htons(ETH_P_TEB).  Overwriting inner_protocol with ETH_P_TEB makes
__skb_udp_tunnel_segment() -> skb_network_protocol() read bytes 12..13 of
the inner IP header as eth->h_proto, dropping the packets (-EPROTONOSUPPORT=
).

In addition, geneve_opt_gro_hint_validate() never checks
gro_hint->inner_proto_id on SKB_GSO_DODGY packets, so an untrusted sender
can spoof inner_protocol (such as ETH_P_IPV6 on a TCPv4 GSO packet) and
dispatch to the wrong L3 GSO segmenter.

Should geneve_post_decap_hint() keep the L3 inner_protocol when
inner_mac_header =3D=3D inner_network_header and validate inner_proto_id for
SKB_GSO_DODGY packets?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797024885.gi=
t.kyuwoncho18@gmail.com?part=3D2
