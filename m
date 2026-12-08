Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729845;
	b=MtKCkKrOuBgV3TPYHDUKyfVssBsA/BL1yZyOWb6Q7uJ4FIWcRNCtdj19t2gq1PtjOjtW
	 uXB7aw3pqgSnOQwDH+IgmOwiv7dCnF6+HIv3defSnbCLnHPVRReAuE7y4264iwQ9CKo8n
	 fiG0zqjpBToTuB//YOUiT2dIEDCoryPEzAYXwh6QkZPm0YZpOdkM7qblJvt/iNdloSzSI
	 s3/C3S9iztNEG46/uG+Xd1IIW8sjjfY4ZpiI2Cw/o9HNMMBmkXN3VkAm7utEsXsltpbEn
	 lfmNlqgQN69Of5ZwOJMqelZe3dT+AMXHCCOIYN+yupJ82gdKw5zFF9hDKkkkWZc/gjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j79fyU7ZoF6dfSvVwip1DkAu0HwLn+7bFrfkqzzMJgA=;
	b=Fy7ZSaYp1brSk+nyUbBqqUeJu4ogGD5SHmEflPLlToJuGyIX0VlQolos5UDDE+HSR+5t
	 S0N+tq2ycRwDpOh+1JndYvKnX2kR3GrcLB2PC3Cdf5CnnO/x7UdhozdGtRil3dKVLcgYv
	 wk+EUnQPM6euElf1DdGKUWtRH/o8JMZXlNbTN8qgnbAk0RZDfvFMecRp5fBi3CsNppRF6
	 94ISLRVlW81z5++f1kuUzYsOPNq2L93OlmN/OYVUz6AGx5mKXnN/06CxjNa5V9c7ToBnm
	 xJl624NVHEGojWS6pIEIZKWnFJ57ejfw369m/LjsVZt4snWpzGwEIfpeq6QPC7BapGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0Ue1IAI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF22606A339
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 11:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0Ue1IAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B281F0092B;
	Tue,  8 Dec 2026 11:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729845;
	bh=j79fyU7ZoF6dfSvVwip1DkAu0HwLn+7bFrfkqzzMJgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0Ue1IAIKfm1oSZ+tJYP0sboqqssD9VJVaoVGoF0VGesiClMoLqrbHoiVhV+NB0+b
	 QE4E35zNJ4FCn4GiGwnWP5p83tRn72RoT7tfQrco6ikZ7RjoFGOh3Wy0lTAQX1ROsV
	 XUytu3lGMyRsLMPTImmM1lVfZqXpTvmVakAvXa/lQeqHC217PRAIToc7DlUqpKnH7y
	 WCF7W8aggbkLrUyp9Y+1Ym+pM3kbXKxry/pHO/OB2Lh7j6tMUkUy8xFeOKBWtUGb6C
	 dYCIpxNdOMqsrgn2IdZN1trEaA8AO8Dbd4F+H+c54m8mxShlIBl3z3KR8PfNNTwMSR
	 RC3BiE+VbaoOQ==
Message-ID: <sashiko-outbox-256302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a
 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anandu Padinhare" <Anandu.Padinhare@electrifex.com>
Cc: =?utf-8?b?YnBmQHZnZXIua2VybmVsLm9yZw==?= <bpf@vger.kernel.org>
In-Reply-To: <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: stmmac_rx_refill_timer() leaves RX DMA IRQ
  unmasked
--

commit f8d29b325b954c9115e8e9c723b90b96354a6926
Author: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

net: stmmac: retry a failed RX refill from a timer

This commit adds a per-channel timer that reschedules RX NAPI when a
poll leaves few buffers with the DMA after a failed refill, and returns
the full budget when a poll stopped before dirty_rx and the refill
succeeds.

Link: https://lore.kernel.org/netdev/20260331195927.3353cc6d@kernel.org/
Link: https://lore.kernel.org/netdev/20260402174049.0ac088cc@kernel.org/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15c6fb5319650..b9fa2d65dc062 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> +static void stmmac_rx_refill_timer(struct timer_list *t)
> +{
> +	struct stmmac_channel *ch =3D timer_container_of(ch, t, rx_refill_timer=
);
> +
> +	napi_schedule(&ch->rx_napi);
> +}

[Severity: Medium]
Does stmmac_rx_refill_timer() leave the RX DMA interrupt unmasked while
rx_napi is polling?

When stmmac_napi_poll_rx() arms rx_refill_timer and completes NAPI, it
re-enables the RX DMA interrupt.  Once the timer schedules rx_napi,
incoming RX interrupts in stmmac_napi_check() fail napi_schedule_prep(),
skip stmmac_disable_dma_irq(), and set NAPIF_STATE_MISSED.

Under sustained traffic during refill recovery, this bypasses NAPI
interrupt mitigation so RX hard IRQs keep firing while NAPI polls (every
frame when priv->use_riwt is 0), and NAPIF_STATE_MISSED keeps
napi_complete_done() rescheduling until a quiet sub-budget poll completes.

Checking napi_schedule_prep(), masking the RX DMA interrupt under ch->lock
with stmmac_disable_dma_irq(), and calling __napi_schedule() as
stmmac_tx_timer() does would keep the interrupt masked during the poll.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/MA0PR01MB9217FBE758=
C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM?part=3D2
