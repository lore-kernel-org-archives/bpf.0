Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729844;
	b=SN6cisYbAeExcYQjSo2k+dHEFgPI9/Mrdg9n0E192CJs9B0q3YELV9AL11TUS5/s9+zV
	 5HMgH3UAgAp9JGCw8Dy9ov+2lGVBX5L/gczi7HjRLb34pRPxJJestEW8j63o5CvbC6Z8O
	 6/tNMxD7lAwA5vROlL+TxgMo2D20D6LHuJXSiYTLKLqHBzc6ger2G2RukF1o+QIYaXLdY
	 ytGq6xaTfqsRMo2g44k0Xk2qth9iP+S36IBNUn5ts1G1TyJi7eUMJJGYAdoAPbcSKqj6H
	 I7tS7Th26EHiQ+GMkSTNuiqSLwPzgXntdq7Lfa2X2cEMr67g8pbLX3TutZArq/Re0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=02PZvZ0/WaUSUlXucwlc9UXaBHf1cTZYISd2lWaAVwU=;
	b=s96pamzmL4vRTMBLPA0iTCSl/EuyZLhr65Yx1O/ucNlGMUtm/muiZ3i28rMbJC4Nvf0y
	 l+mYsW9Ttt0cpiKee2Mj7is73CZobZqPGQmBCXSc/ZqF2/+Lx2reH48o0a6nH1yJyWPNF
	 XoPTM0/6Lmes4/MzY8DogksdHmEYEYStDxL5/PHb0akJTBt3eYHPNi4vu9JrkymXKPkqk
	 8vboY89FxlR2fKuL+AwU0yisuhW3lFyjxfoze5s2Kslb+YJT/5OlyaYa3Sk+c7Vq0HopR
	 i/wz1Zm5eJpd1WgeSZwz9S/KMxiy6sO+AniBR8lfEnRFC6Ub4a/0bTFvQCvtPJHXfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/h7Q4H+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8AD606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 11:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/h7Q4H+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740571F00A04;
	Tue,  8 Dec 2026 11:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729844;
	bh=02PZvZ0/WaUSUlXucwlc9UXaBHf1cTZYISd2lWaAVwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/h7Q4H+jCmypFWxh8r/XAoHO/MmZ4W5EhQN0AjfdbHGYSI8Y2sfMk7645nwDUq6K
	 XxqU1Bor5U/CEC4t3x5EEAID0rJ9YtCWjORJiteKpNOtM5fn7Jov0fE00wk+19ebPL
	 uoUqdvElPv8vyL0YllBThcimCTvjwXV8oIicyzSPu+SLSoZN74GDIkW80gWDyIxjfv
	 5tnVadmBbI83Bp5Ics5M4i22X5XiFST/jsDQ4E+TeMz2jzLFOhenqjnrcXx3ZD+/oa
	 6Bu5Ha70sP7aZgF0mG2PbunXgNTv6InjRo8QeYxCCjV03CKYCfu3q1KUqxbfog3k4h
	 2Qdm7s+KN4ydg==
Message-ID: <sashiko-outbox-256301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 1/2] net: stmmac: poll RX after the tc block
 callback re-enables NAPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anandu Padinhare" <Anandu.Padinhare@electrifex.com>
Cc: =?utf-8?b?YnBmQHZnZXIua2VybmVsLm9yZw==?= <bpf@vger.kernel.org>
In-Reply-To: <MA0PR01MB921759F0A11A1572939FD4CBFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB921759F0A11A1572939FD4CBFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
Date: Tue, 08 Dec 2026 11:37:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: stmmac: post-enable tc block poll loop omits tx_napi
  queues
- [Medium] net: stmmac: tc block napi_schedule() leaves DMA IRQ unmasked
  under load
--

commit db3e4bbbd3b8617d6adf0a900c2c3a314bdb6015
Author: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

net: stmmac: poll RX after the tc block callback re-enables NAPI

This commit schedules a NAPI poll on each RX queue after
stmmac_setup_tc_block_cb() re-enables the queues, so receive does not stall
if an RX interrupt was missed or left masked while NAPI was disabled.

Link: https://lore.kernel.org/netdev/179593407568.3146.3078773695061553580@=
kernel.org/
Link: https://lore.kernel.org/netdev/179650307649.3148.17022466268731706828=
@kernel.org/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..15c6fb5319650 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -6604,6 +6605,23 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_=
type type, void *type_data,
>  	}
> =20
>  	stmmac_enable_all_queues(priv);
> +
> +	/* RX interrupts while NAPI was disabled scheduled no poll, and a
> +	 * full-budget poll may have left the RX interrupt masked. Poll
> +	 * every RX queue once to catch up and unmask it.
> +	 */
> +	local_bh_disable();
> +	for (queue =3D 0; queue < priv->plat->rx_queues_to_use; queue++) {
> +		struct stmmac_channel *ch =3D &priv->channel[queue];
> +
> +		if (stmmac_xdp_is_enabled(priv) &&
> +		    test_bit(queue, priv->af_xdp_zc_qps))
> +			napi_schedule(&ch->rxtx_napi);
> +		else
> +			napi_schedule(&ch->rx_napi);

[Severity: Medium]
Can calling napi_schedule() directly here leave the DMA interrupt unmasked
while NAPI is polling?

If the RX DMA interrupt is already unmasked when stmmac_enable_all_queues()
returns, napi_schedule() sets NAPIF_STATE_SCHED while the hardware interrupt
stays enabled.  Hardirqs arriving in stmmac_napi_check() then see
napi_schedule_prep() return false and skip stmmac_disable_dma_irq().

Under sustained RX traffic, full-budget polls and NAPIF_STATE_MISSED
reschedules in napi_complete_done() keep the interrupt firing alongside
NAPI polling until traffic subsides.

Masking the DMA interrupt with stmmac_disable_dma_irq() under ch->lock
inside napi_schedule_prep() before calling __napi_schedule(), as
stmmac_tx_timer() does, would preserve NAPI interrupt suppression.

> +	}
> +	local_bh_enable();

[Severity: High]
Does this loop leave non-AF_XDP TX queues vulnerable to the same two stalls
by omitting ch->tx_napi?

__stmmac_disable_all_queues() disables ch->tx_napi for every non-AF_XDP TX
queue up to tx_queues_to_use while TX DMA, TX interrupts, and txtimer keep
running.  This loop only iterates rx_queues_to_use and never schedules
ch->tx_napi.

If a full-budget stmmac_napi_poll_tx() is cut short by napi_disable(), the
TX DMA interrupt stays masked and stmmac_tx_timer_arm() cancels txtimer
instead of arming it (or returns early when tx_coal_timer is 0).  TX
interrupts or txtimer firing while tx_napi is disabled are also dropped.

Completed TX descriptors can then remain unreclaimed and a stopped TX queue
can hang until stmmac_tx_timeout() resets the adapter.

Iterating up to max(rx_queues_to_use, tx_queues_to_use) and scheduling
ch->tx_napi for non-AF_XDP TX queues would match stmmac_enable_all_queues().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/MA0PR01MB9217FBE758=
C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM?part=3D1
