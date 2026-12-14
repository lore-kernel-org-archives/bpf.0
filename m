Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244332;
	b=bKU8fJq5GG9Lxj1plYwGWIE3nCI4SCYCXLWF2Tm2XCx+FmPPT5GtEXmoVSpmQp7Mxduy
	 TnstMqQ0H39oiJaV9mLJb7bCLJG6QhPMkKMaNovY2rZDH/kHKQLpj4C5RM+1yyTNmpqvw
	 PtKTYCqUlarwOMNrjByxb0CA2RVznJnCf4jnJ1C7t0YEz40wDGjdNuT4IpDyHPZyggWNB
	 7ENNBpamwx+PiYySN1lSaL82Zo4dAfFdYFxlPvlQDAWCM896Q4UNDNIDojbp1hcOhVEJ/
	 SAWQswT3Ss7UEkk2K701A6wCdNtm3vYj2vnxG4M5So6JWX8PQr4bMukNDeNix38XWGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cuKacbS8X2xz+96u0DqdnKKv/d9vzdcTSTsxyrztbhI=;
	b=DNPFszOrG0Dv0DdZN7r4udvL55qyAz6hf1dwJYi0w+Eyj4cHaKw+UQNQ3jX8E7JCnW+M
	 aTcBf/B4jJ3Whn5xUwRn/LQOnvYH0s2gx4uDF8gnwsc3z94ftiCHZAoJyHSSJDoQjm9Zb
	 u0KVem0RhRt/SRLPPXazYAj23JeY61ExubEPaj0DreaNqbTQ7bibncV5r2bZnMFR2pZqJ
	 c035KJvAeUpwUo/muZ98A05OAdJDYL9PZXqoaPEvi0Sfj360xMY2FmDMJZFwkdZE0dt7w
	 UdAdKj9MAksp8aYbQk6IRMlmN5FsxYDxUUeneZ/ezx8L9gF+a038+rHCAxuHj1/Tv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX0tZWMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F48606A33C
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX0tZWMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EAC1F01565;
	Mon, 14 Dec 2026 10:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244332;
	bh=cuKacbS8X2xz+96u0DqdnKKv/d9vzdcTSTsxyrztbhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NX0tZWMgB7xFvWpbIxD488C33FCzrBnPXiBcnYDFzef7UjiJr4VfA5amk91PF8+hg
	 TMtaOvc+759fxO6pHO4dFeEak33ZSHrp25CqcGAA7+EC3SNYyrzTvFA06R7tbSI0VY
	 STBgzgx6bkzGPMMTxf03O7TozNP/sBPlMzs6Yq7YxJtRVWgvyGum9/6uWveQwRP3MO
	 1/Gc9BgyoFCTunuubQ9mI0wpgwx2uonMLNKerhZ4/tezYum5rXLAXvOZgBEN1+TA4F
	 ArTYhNO0wYPrD6KyFn3Joi/VhUvmB4PUf9uxqqn0NuuWedoJdQJz38nl5TsAjOTnvr
	 7g9SKAYPwbsVw==
Message-ID: <sashiko-outbox-268311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
 <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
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
Date: Mon, 14 Dec 2026 10:32:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] veth: byte_queue_limits sysfs and BQL API overloaded with
  packet counts
--

commit 1d047b5832a33e5b2a7e5573b4bac8c8ad0511e2
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

veth: implement Byte Queue Limits (BQL) for latency reduction

This commit adds Byte Queue Limits support to veth when NAPI and a qdisc
are active, accounting one unit per packet with a 100 us default
completion coalescing window.

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 601019ea1e824..ecbfe6ca8f59d 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -322,15 +354,28 @@ static void __veth_xdp_flush(struct veth_rq *rq)
>  	preempt_enable_nested();
>  }
> =20
> -static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
> +static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb, bool do_=
bql,
> +		       struct netdev_queue *txq)
>  {
>  	struct ptr_ring *ring =3D &rq->xdp_ring;
>  	int ret =3D NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
> =20
>  	spin_lock(&ring->producer_lock);
> -	if (__ptr_ring_produce(ring, skb))
> -		ret =3D NETDEV_TX_BUSY; /* signal qdisc layer */
> -	else if (__ptr_ring_check_produce(ring) =3D=3D -ENOSPC)
> +	if (__ptr_ring_check_produce(ring)) {
> +		spin_unlock(&ring->producer_lock);
> +		return NETDEV_TX_BUSY; /* signal qdisc layer */
> +	}
> +
> +	if (do_bql)
> +		netdev_tx_sent_queue(txq, 1); /* one unit per packet */

[Severity: Medium]
As reported by David Laight on v8 [1], should veth charge bytes instead of
packets into BQL, or expose a machine-readable unit indicator in sysfs?

Setting dev->bql =3D true exposes byte_queue_limits/ in sysfs, where every
other BQL driver and netdev_tx_sent_queue() account bytes.  With no unit
attribute in net/core/net-sysfs.c (and inflight, limit_max and limit_min
still documented as bytes), userspace cannot detect packet-counted queues.

Monitoring agents will report packet counts as bytes, and tuning scripts
writing typical byte bounds (such as limit_min =3D 1500) will configure
packet limits far above VETH_RING_SIZE (256), effectively disabling BQL
latency control.

In addition, try_bulk_dequeue_skb() in net/sched/sch_generic.c subtracts
byte skb->len directly from packet-unit dql_avail(&txq->dql), which
suppresses bulk dequeue until packet headroom exceeds the frame length.

[1] https://lore.kernel.org/r/20261209110320.09c32dce@pumpkin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213103051.4834=
2-1-simon.schippers@tu-dortmund.de?part=3D4
