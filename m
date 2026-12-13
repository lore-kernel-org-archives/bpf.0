Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176273;
	b=4JcC75OoKtqjTuHzy8jfU7WqTCqgZ8E13d8kACZDptEp7F+Kp7vHQxLbFHQ3bnL9HDAJ
	 beI04YFmsn8My856iQ97FwNr+WRLZsuBY0uTObnekBhD36ynv+7PYDk7CfghbchUkWJGn
	 I9HKTDDzbNqpvOaUx8aX9e6if7BqEWfJUxSGBsKRd4I5ho7DVk9ueMRP+Tgm2gkNdHGX3
	 +7H5+2Y5EMjjMHGSe0E/5EqYhr0BDkDSs+bLJhYHu2xNyM2oQgvekZMZhNKdMiqnmYG0a
	 2aVtRre1vnav2iWgziloImCQfLqkmC9HmGSuoWdgvKEEsRUiPMZozV6pnRsuq0Vm/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rt0PPKu3b4fIBhDImBwVQgvC/qBvTVkblQ8jt4wG+Ik=;
	b=IBgRm3QlKke370J51zJP+bzLmylk3c1toUx+Jr6Z97/0lN5qhZ1d2cft8fgaySVzuU9n
	 N4v5XvnsnOKJuLTQs0q4MZiSKqNOXFabe9wEsNQnbpuQCFFAwaXiiEjlEbsx5YDlfLLAL
	 x1M1ry06FKK9Ysxz5XIf+AhdXKnDjzoVTYfjj/ZkyQW0f5nBqKnMjIc6qAHYy+ipm+uFD
	 yyzrvwCcQyKW5rE+Bm1KLtNs2AlEkkaDxYlL2C0/vkC/55IKcvOfai8IIRxac+phtGXMG
	 BdyRZPInXiSCaMBTzMcJ2LBpsSDfv9qcR3EL55JyJ4HjOIRHLKIOVNT2UAWMExeeakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X26txFXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6363E606A32F
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 15:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X26txFXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89001F01562;
	Sun, 13 Dec 2026 15:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176273;
	bh=rt0PPKu3b4fIBhDImBwVQgvC/qBvTVkblQ8jt4wG+Ik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X26txFXwTA3iKQo+Y4ypglP8dtmbeBf2LSxaXmJOaScCy/DtFvbfpTlw6UWCFRPN1
	 4DhL9xT+HT/PGWOFaS/BqnnOR2HqGQFrEvEsAHCyXM0OKu7k3Uh2rCc13h8emXe1ah
	 FgnreAfw/5cBaQ0PdaXeniB0r2qx8bYDsoYPZqe5P5bul/XVOZnnPxgMtWVCAQDkRp
	 X3XSsacfLrXEbkGWWznvHq2ryL+Zn0CDETxphNIE6x31xviNCvIUVBHgY96p0IHxv/
	 AND9uucSIYDFO2tp9swnhhHPwVJAddIzNb8AkGH3SDs4Wu88On2VEFbUKqhdcmO42V
	 SmCFGTlbf7X6g==
Message-ID: <sashiko-outbox-266898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 3/5] ip_tunnel: clear encapsulation metadata on
 decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwoncho18@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <7d69a355a6cc249d5a91c3bedcc068fa8162e332.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
 <7d69a355a6cc249d5a91c3bedcc068fa8162e332.1797024885.git.kyuwoncho18@gmail.com>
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
- [Low] ip_tunnel: Fixes tag cites 179bc67f69b6 instead of a09a4c8dd1ec
--

commit 8f0634fb834630b420d48edc5f49ae083879b558
Author: Kyuwon Cho <kyuwoncho18@gmail.com>

> ip_tunnel: clear encapsulation metadata on decapsulation
>
> iptunnel_handle_offloads() records inner headers when a packet is
> encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
> skb->encapsulation so that another encapsulation replaces that record.
>
> After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
> clears skb->encapsulation but leaves the most recent inner protocol and
> header record active.  The recorded inner_network_header can then precede
> skb->data.  If MPLS is pushed, skb_mpls_push() retains the stale offset,
> and OVS fragmentation uses the negative network offset as an unsigned
> copy length.
>
> Use skb_clear_encap() when removing tunnel offload state.  This clears the
> inner protocol marker and the other encapsulation metadata together.  A
> later encapsulation or MPLS push will record current inner headers.
>
> Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/netdev/179638227378.3146.1773216138338754=
7386@kernel.org/
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

[Severity: Low]
Should the Fixes tag cite a09a4c8dd1ec ("tunnels: Remove encapsulation
offloads on decap.") instead?

iptunnel_pull_offloads() did not exist at 179bc67f69b6 ("net: local checksum
offload for encapsulation"); that commit only added local checksum offload
and never touched include/net/ip_tunnels.h.  The helper was introduced with
only skb->encapsulation =3D 0, leaving skb->inner_protocol and related
encapsulation metadata stale on decapsulation, in:

  Fixes: a09a4c8dd1ec ("tunnels: Remove encapsulation offloads on decap.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797024885.gi=
t.kyuwoncho18@gmail.com?part=3D3
