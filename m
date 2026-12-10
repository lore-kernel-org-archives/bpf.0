Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944781;
	b=YopxXFSZPVqmyZbl8mD+0gaKQ5i+5uZIUZWdWH6R0Cn7yxSOTqdj/Ibg1uzcOy9YG3DN
	 gD2bazyw+64zGPROvVDbntnobUJJQAlSH7oHjs4IIveYtTIsTxIY9lMPcTEXz2i2zyboR
	 1qyXq3zqqSkdFeKuSfgxSzWA++B2L3R/bN63whGtziMHPyyNS7yc8A55LiFHkvqydzxqd
	 gFj+tvVoFDee9U3xVikkI3KjhIdmriIuOcPaNZW1v77Miv2mjy0dHd6Zgy1RxFyLOj0PV
	 fpli5Vkep6uxVqecuIgtW4QDLxby3kLKmDrns8Q3FqqYAjCmmbi/u2k80KXWletRtZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y64n9sPJAMWMLCHHJFfopRv41jnEix90Nz1C0l4A+CI=;
	b=AJr02eg4D/wrKmQSSPmU3atWWRVE55IHkjmQJTDz6O09XsX7do1Q2LPamQXK5wLjUc81
	 YZmN+YeRB09ekmQtjJ0ktTcRtRXieVFDVozjU2Tac/b8X4kbG0/ihFC/UECSoTK1XLGh3
	 qRot6bdEg7jskaU9X6Vf4NYFSA50lvYIBF+D6RkmtzjDQOcwxUNcb02fYy0LfX8iGxoZz
	 2kUBGYXnX/MaNTIUS46gGSiIb3g8WD3ZQvsizuOJbaihOVghq9fzFxeNmCvenrUziVYN6
	 efEP2fKI9DGu72ewFxZnMXN5crvhLnsX6/lI6+RXL6XSMqjhZnIJlddk9MAhhH4y8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jZYo0/PF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE5C606A31A;
	Thu, 10 Dec 2026 23:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZYo0/PF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DBB51F0092B;
	Thu, 10 Dec 2026 23:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944781;
	bh=Y64n9sPJAMWMLCHHJFfopRv41jnEix90Nz1C0l4A+CI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jZYo0/PFa2IuLsor8ftSpkZ8AzWc4AA68TVozVvtJn67BF+xr6azyhulYHAITx5Gu
	 r/+nKAm8po0RKVKgst6JcQhPzhyM2zc4X1j1QnDYM+6NISRRpUsyNRJkVQzcf3mGC2
	 t20fUsPH8Z1HkJ3Bk4JqASR3akDpIlND/YWoxwlEZANKBP0gh0oHhSd4nEfJ1ftO1i
	 jYP+mA7IzmP9IP7ksYW3Gmy6beIA5YmK2JBdmlyMlOajyO03IfgVv2TjIy1Fy5Yfar
	 CyMS8CsUOc19Lb8ALi+JwhV2WtvEN/x+pgFsLiYfbLSMqJiuswkl9T5YwTh68OKZbY
	 bAn4EZmIPGMtQ==
Subject: Re: [PATCH net v3 1/2] net: stmmac: poll RX after the tc block
 callback re-enables NAPI
From: netdev-bot+sashiko@kernel.org
To: Anandu.Padinhare@electrifex.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
 rmk+kernel@armlinux.org.uk, cfsworks@gmail.com, nb@tipi-net.de,
 david.wu@rock-chips.com, lorenzo@kernel.org, contact@c127.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 23:19:39 +0000
Message-ID: <179694477955.3148.3902974139820110287@kernel.org>
In-Reply-To: <MA0PR01MB921759F0A11A1572939FD4CBFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB921759F0A11A1572939FD4CBFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix is incomplete: TX can stall after a tc offload change
  in the same way RX did.
- [Medium] The new catch-up loop in stmmac_setup_tc_block_cb() calls
  napi_schedule(&ch->rx_napi) or napi_schedule(&ch->rxtx_napi) without…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is in the
  function the patch changes, and the new loop assumes the interface is…

--

net: stmmac: poll RX after the tc block callback re-enables NAPI

This patch schedules one NAPI poll per RX queue (rxtx_napi on AF_XDP
zero-copy queues) after stmmac_setup_tc_block_cb() re-enables the queues.
It covers RX interrupts that arrive while NAPI is disabled. It also covers
the case where a full-budget poll, completed by the NAPI core during
napi_disable(), leaves the RX interrupt masked.

Link: https://lore.kernel.org/netdev/179593407568.3146.3078773695061553580@kernel.org/
Link: https://lore.kernel.org/netdev/179650307649.3148.17022466268731706828@kernel.org/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..15c6fb5319650 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -6586,6 +6586,7 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
>  {
>  	struct stmmac_priv *priv = cb_priv;
>  	int ret = -EOPNOTSUPP;
> +	u8 queue;
>  
>  	if (!tc_cls_can_offload_and_chain0(priv->dev, type_data))
>  		return ret;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. It is in
the function being changed, though, and the new napi_schedule() loop also
assumes the interface is up.

Right after this check, stmmac_setup_tc_block_cb() calls
__stmmac_disable_all_queues() and never checks netif_running():

	if (!tc_cls_can_offload_and_chain0(priv->dev, type_data))
		return ret;

	__stmmac_disable_all_queues(priv);

When the interface is down, every rx/tx/rxtx NAPI is already disabled, with
SCHED and NPSVC set. stmmac_release()->stmmac_disable_all_queues() leaves
them that way, and so does netif_napi_add at probe if the NAPI was never
enabled.

A second napi_disable() then reaches napi_disable_locked() and waits on
bits that are never cleared:

net/core/dev.c:napi_disable_locked() {
    ...
	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}
    ...
}

The tc core doesn't check whether the device is running either.
tc_setup_cb_add() calls __tc_setup_cb_call() with RTNL and block->cb_lock
held. tc_cls_can_offload_and_chain0() only looks at NETIF_F_HW_TC and the
chain index.

Could a sequence like this hang the task forever while it holds RTNL, the
netdev instance lock and the block cb_lock?

  ethtool -K eth0 hw-tc-offload on
  ip link set eth0 down
  tc qdisc add dev eth0 ingress
  tc filter add dev eth0 ingress flower skip_sw ... action drop

Deleting an offloaded filter or tearing down its qdisc while the interface
is down looks like it reaches the same path. So does block unbind playback
during unregister after dev_close().

Would a netif_running() check here make sense, with the NAPI
disable/enable and the new catch-up loop skipped when the interface is
down?

> @@ -6604,6 +6605,23 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
>  	}
>  
>  	stmmac_enable_all_queues(priv);
> +
> +	/* RX interrupts while NAPI was disabled scheduled no poll, and a
> +	 * full-budget poll may have left the RX interrupt masked. Poll
> +	 * every RX queue once to catch up and unmask it.
> +	 */
> +	local_bh_disable();
> +	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {

[Severity: Medium]
Can TX stall after a tc offload change the same way RX did?

__stmmac_disable_all_queues() disables tx_napi for every TX queue as well:

	if (queue < tx_queues_cnt)
		napi_disable(&ch->tx_napi);

This loop is bounded by rx_queues_to_use and only schedules rx_napi or
rxtx_napi. A non-zero-copy tx_napi, including one on a TX-only queue, gets
no poll after stmmac_enable_all_queues().

netif_tx_disable() is not called, so stmmac_xmit() keeps queueing frames.
The TX DMA keeps completing them while tx_napi is disabled.

Both cases from the commit message seem to apply to TX too.

A TI that arrives while tx_napi is disabled reaches stmmac_napi_check().
There napi_schedule_prep(tx_napi) fails, but dwmac4_dma_interrupt() still
acknowledges it:

	writel(intr_status & intr_en,
	       ioaddr + DMA_CHAN_STATUS(dwmac4_addrs, chan));

stmmac_napi_poll_tx() only re-enables TIE on an under-budget completion:

	if (work_done < budget && napi_complete_done(napi, work_done)) {
		...
		stmmac_enable_dma_irq(priv, priv->ioaddr, chan, 0, 1);

A full-budget TX poll that __napi_poll() completes because
napi_disable_pending() is true would leave TIE masked after napi_enable().

The TX coalesce timer doesn't look like a fallback during the window.
SCHED stays set on a disabled NAPI, so stmmac_tx_timer_arm() sees
napi_is_scheduled() as true. Each xmit then calls hrtimer_try_to_cancel()
instead of arming the timer.

If stmmac_tx_timer() fires in the window, napi_schedule_prep() fails and it
returns HRTIMER_NORESTART. With tx-usecs 0 there is no timer at all.

If the TX queue was stopped in the window, by netif_tx_stop_queue() in
xmit or by BQL, only stmmac_tx_clean() can wake it. Would TX then stay
stopped until dev_watchdog->stmmac_tx_timeout()->stmmac_global_err()
resets the whole interface?

The commit message says the tc callback "leaves the RX DMA and its
interrupt enabled". The TX DMA keeps running in the same window. The test
setup had "nothing sent by the board", so this path doesn't seem to have
been exercised.

Should this loop also schedule tx_napi for each non-zero-copy queue below
tx_queues_to_use, as stmmac_enable_all_queues() does? The later patch in
the series, "net: stmmac: retry a failed RX refill from a timer", doesn't
appear to change this.

> +		struct stmmac_channel *ch = &priv->channel[queue];
> +
> +		if (stmmac_xdp_is_enabled(priv) &&
> +		    test_bit(queue, priv->af_xdp_zc_qps))
> +			napi_schedule(&ch->rxtx_napi);
> +		else
> +			napi_schedule(&ch->rx_napi);

[Severity: Medium]
These napi_schedule() calls don't mask the channel's DMA interrupt first.
Elsewhere in the driver the mask comes before the schedule, for example in
stmmac_napi_check():

	if (napi_schedule_prep(rx_napi)) {
		spin_lock_irqsave(&ch->lock, flags);
		stmmac_disable_dma_irq(priv, priv->ioaddr, chan, 1, 0);
		spin_unlock_irqrestore(&ch->lock, flags);
		__napi_schedule(rx_napi);
	}

The poll functions rely on that order. They only call
stmmac_enable_dma_irq() when they complete.

In the first scenario from the commit message, NAPI was idle and RIE is
still enabled, so this loop starts a poll with RIE unmasked.

While that poll and its re-polls run, each RI enters stmmac_napi_check().
napi_schedule_prep() fails because SCHED is already set, so the handler
only sets MISSED and never masks RIE. Each hardirq still does its MMIO
status read and ack.

Under a sustained RX flood, polls keep using the full budget. Does that
leave interrupt mitigation defeated until a poll finishes under budget and
a later RI finds the NAPI idle? For rxtx_napi, both RIE and TIE would stay
unmasked.

Would it be better to follow the existing pattern here? That would be
napi_schedule_prep(), then stmmac_disable_dma_irq(priv, priv->ioaddr,
queue, 1, 0) (or 1, 1 for rxtx_napi) under ch->lock, then
__napi_schedule().

> +	}
> +	local_bh_enable();
> +
>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/MA0PR01MB9217FBE758C5792E5F413750FD572%40MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
