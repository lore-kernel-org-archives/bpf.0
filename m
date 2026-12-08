Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766615;
	b=c5ljeBwtRsowyUuCnGAHqY2GNyxACj/CsDlYn1TUuzPBa/InVXwfbnoMyRWDlrIgH0kN
	 sImhIiMZM4NNaDGyaNjB4WZ2412e/p5NJDDlR5vfHMdghBAnwWOw1yKZESPcLcXfnXUzQ
	 B93S74QiX5KRkleEW2hDs8JCXiOiC7q9OS+z5eQO5LHmskLfgx0fhWt67+uJfBfbspesm
	 RlSGgs/mcpC8KUF6GJ9cJnEajhr9yxdPkKzRKHjVDF6VDb9BX87y+cXk2i8SozifC3XK8
	 jEQ1JRlkDrzxmSxEMMQKsM2OnA7yfEdLFRt/OTAv/xU2N9VEAX/Da14rmgIUN6wzQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wUaQhf7tbI4BeuZlOr1dQehWfqj7CSgVy4Vo5D2ibKc=;
	b=BOheSonpzeATCdJ/gb+jSMJcjitOyOZGqyyl5Km1bJ3xo8yOPRULU2420XT0Ucv+Wb++
	 e5eJpvvHFlWO7PwMsY0EYT34rpxF6qnN1h32gosTgGZGFXCSbs84uYbHDzIqqbac42Zo+
	 3VH5kMHPLH69zg2TfsXXK/xJRIq0xzm+t0uoiGAtl09y1VENMgZJfPxt3nSwx+8Xa7gXC
	 PFuePM+ft0Q5J3p0sploacVQT2gzGq62obfwWJfqi9wvn7lN5E9FTpsmfncCox5oWWHhe
	 iC1NitHXTr1XT8B2GBYn/jZ2K9o7ZTreLrkdRzfC5yNRZU0ff6XWMrwLUqHTAIHi8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSuKJzOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFE2606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSuKJzOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC26B1F0092B;
	Tue,  8 Dec 2026 21:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766614;
	bh=wUaQhf7tbI4BeuZlOr1dQehWfqj7CSgVy4Vo5D2ibKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSuKJzOIX9GnihciP52x/oXIg6f9zuQs1kWnVGPLJyCQvJfSIB/6KNVoWWgQj/oqe
	 uUQ8bbxyfVfwlXfPlWsraC7mzzPAY9Gx+uUernUWhluZ5JpnT3Jwfree/Ul6+NRYtp
	 i55jXemNGz1hScChcENjVHktMxPkPvZga50ULJnMeYk7hfEIUDQMk0T5lIepzZ1Sl7
	 3GxuenQQL4ahYa0g+HisjidVJCpL5Oq11qDZel5+5lJGEtbsEmYd0nkiHo9vaEaTL9
	 vtTS0Zk9JMcfqKGLxTp23lhgWI3qVe5v9WmHk1UxpwrUfE/hkRffivUUnfbPeUeL1m
	 L0RNtV5U2a94g==
Message-ID: <sashiko-outbox-257556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in
 MSI-X mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-2-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-2-technoboy85@gmail.com>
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
Date: Tue, 08 Dec 2026 21:50:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] e1000e: races in e1000e_poll() and e1000_set_itr() across MSI-X
  vectors
- [Medium] e1000e: shared MSI-X NAPI causes cross-CPU bouncing and
  double polling
- [Medium] e1000e: dynamic ITR leaves Tx EITR unthrottled and breaks
  bulk NAPI pacing
--

commit 9a9875e7f038fac7ec2cf9eee02578203a2bbf61
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: clean the Tx ring from NAPI in MSI-X mode

This patch changes the 82574 MSI-X Tx interrupt handler to schedule the
shared NAPI instance instead of cleaning the Tx ring in hardirq context,
cleans Tx unconditionally in e1000e_poll(), and re-enables both Rx and Tx
interrupts when polling finishes.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..996bd6f5fa834 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __alway=
s_unused irq, void *data)
>  {
>  	struct net_device *netdev =3D data;
>  	struct e1000_adapter *adapter =3D netdev_priv(netdev);
> -	struct e1000_hw *hw =3D &adapter->hw;
> -	struct e1000_ring *tx_ring =3D adapter->tx_ring;
> -
> -	adapter->total_tx_bytes =3D 0;
> -	adapter->total_tx_packets =3D 0;
> -
> -	if (!e1000_clean_tx_irq(tx_ring))
> -		/* Ring was not completely cleaned, so fire another interrupt */
> -		ew32(ICS, tx_ring->ims_val);
> =20
> -	if (!test_bit(__E1000_DOWN, &adapter->state))
> -		ew32(IMS, adapter->tx_ring->ims_val);
> +	/* Tx completions are processed in NAPI context, the Tx interrupt is
> +	 * re-enabled when polling is done.
> +	 */
> +	if (napi_schedule_prep(&adapter->napi)) {
> +		adapter->total_tx_bytes =3D 0;
> +		adapter->total_tx_packets =3D 0;
> +		adapter->total_rx_bytes =3D 0;
> +		adapter->total_rx_packets =3D 0;
> +		__napi_schedule_irqoff(&adapter->napi);
> +	}
> =20
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Can sharing adapter->napi across the separate Rx and Tx MSI-X vectors cause
cross-CPU NAPI bouncing and redundant double polling under bidirectional
traffic?

e1000_configure_msix() maps RXQ0 and TXQ0 to separate vectors with per-vect=
or
auto-masking, and neither handler masks the sibling vector.  While NAPI is
polling from one vector, the peer vector can fire, set NAPIF_STATE_MISSED,
and force napi_complete_done() to schedule a redundant second poll.

Alternating Rx and Tx interrupts also bounce adapter->napi, ring, and GRO
state across CPUs when the two vectors have different IRQ affinities, and
prevent Rx and Tx completions from running in parallel.  Using a dedicated
napi_struct for Tx or combining Rx and Tx on a single MSI-X vector would
avoid this contention.

[Severity: Medium]
Does leaving tx_ring->itr_register unthrottled defeat dynamic ITR moderation
now that Tx interrupts drive adapter->napi?

e1000_configure_msix() programs the Tx EITR once at the initial 20,000 ints=
/s
(50 us) rate, while e1000_set_itr() only stages updates for rx_ring and
e1000_intr_msix_tx() never writes tx_ring->itr_register.

Because e1000_intr_msix_tx() now wakes NAPI and zeroes both Rx and Tx
counters every 50 us, e1000_update_itr() sees a 5x shorter window than the
250 us bulk_latency expects.  This trips the bytes < 6000 threshold, pushes
ITR back to low_latency, and leaves Tx outside non-gigabit or AIM clamping.

[ ... ]

> @@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, in=
t budget)
>  			e1000_set_itr(adapter);
>  		if (!test_bit(__E1000_DOWN, &adapter->state)) {
>  			if (adapter->msix_entries)
> -				ew32(IMS, adapter->rx_ring->ims_val);
> +				ew32(IMS, adapter->rx_ring->ims_val |
> +					  adapter->tx_ring->ims_val);
>  			else
>  				e1000_irq_enable(adapter);
>  		}

[Severity: High]
Can calling e1000_set_itr() and unmasking both MSI-X causes after
napi_complete_done() race with the unmasked sibling vector?

Because RXQ0 and TXQ0 are auto-masked independently in hardware, once
napi_complete_done() clears NAPIF_STATE_SCHED, the sibling vector can fire
before e1000e_poll() finishes updating ITR and writing IMS:

CPU0 (e1000e_poll)                CPU1 (e1000_intr_msix_tx)
napi_complete_done()
  clears NAPIF_STATE_SCHED
                                  napi_schedule_prep(&adapter->napi)
                                    zeroes adapter->total_{tx,rx}_*
                                    __napi_schedule_irqoff()
                                  e1000e_poll() starts
e1000_set_itr(adapter)            <-- data race on counters and ITR fields
ew32(IMS, rx_ims | tx_ims)        <-- unmasks IRQs during CPU1 poll

This corrupts ITR state and prematurely re-enables both MSI-X vectors while
CPU1's NAPI instance is scheduled, polling, or keeping IRQs masked for
busy-polling or napi_defer_hard_irqs.

A second race occurs on Tx-triggered polls: RXQ0 stays unmasked and
e1000_intr_msix_rx() reads rx_ring->set_itr and rx_ring->itr_val before
napi_schedule_prep().  Racing with e1000_set_itr() can drop ITR updates or,
if FLAG2_DISABLE_AIM zeroes rx_ring->itr_val between reads, divide by zero.

Using a separate napi_struct per MSI-X vector or combining Rx and Tx onto o=
ne
MSI-X vector would close both race windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D1
