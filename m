Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944783;
	b=fSswdL4zw5DoFq5IHBYQvdeUTZTKZds9ZMyV6O+dhk962NVoj4Vfk1rIp9vkf8inflIT
	 TI1UWoMpTu1/302UpqOK89bVeHSO4ow7fIRG2z51Tnl2gm/jKS5KktZMLOz4XN7tre2Hk
	 +YBdwClrJnVSLuo/7SnGA4oyX4pOxE3/X2RCmJ3n+kDAiRrxMk49d8tA43MJIzDrIzsIX
	 1KguH89jCXm3VNhgu7LCpbePfDlPKh8L2gF5nd4Kn7gNdkaYykCBMzFl6L27N4MLhaW65
	 DLtmYVl8NcNu0sNDn+EL8BT+RFYGClXiMvw+2yvWOXHDMbnzyM5TTcsBdCJTnQegN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944783;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B+JEues0TW+EgogU0bKhlHDWMCGWMRidoq+kgGW7nCU=;
	b=ifQczvEqyyYFfjWazXQc1mZDkFIXaFFl9SQhMWCx1v6KUW3O9NE4Yd9N9AiJ04IXQTKc
	 ZcfOLHOGem72tVpISCRje545tgqcihIb1XH/nacTz9NeXcjyKnLSmsmfPuvQE0pr9OTO4
	 XIQZ/nHTMfdy3QLePIMmzrTAzRi+w4UxZQTIQnBc+7RuBC0c2dt9HpOMc1ZxdsDkTSsZF
	 j8mPYdwmWW8Loi0LcLUZ5+fkY9DkTe0+e6fs/81N+0JSgRC9Fn3DwL3NYFrqrbqpUMzEM
	 gZiRSPjDocEo2N5bYGV7M/KW+IUrvXlDiuUb+NhtwSp9+kiboV04fwAf/XGNOGEW3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTpG0alS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87590606A681;
	Thu, 10 Dec 2026 23:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTpG0alS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09FDB1F0092B;
	Thu, 10 Dec 2026 23:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944783;
	bh=B+JEues0TW+EgogU0bKhlHDWMCGWMRidoq+kgGW7nCU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hTpG0alSVd1/G0Sl7lv6qgNiHJxGMOTjkLD4i0woehpaUBj/IqZJGCf3mMQC+7qti
	 Sdeqc+vbJ8NPPVsQGjdkHRkvgWX+5dTS8VKMtZF/dDYI6BFINAtZI0N7p3M31Lpyqs
	 pA32+BftS7Czx/ABQVKVxx12Usl2zrWBHuTtQrgbmwKiprg/tc9hR1xKK6KFnfHLUA
	 hBLQ/QW6O13FxoABb41KnPLkghoSm+t3j74ftYedi9BUNDprJ8ci8bQz01kW2Yo+Ed
	 Qx+TD3zw7TgXTbab7tarXa6fRAxVbcXHmL1ndw88fHWTxZbNFFlCUHCGjIscm/4dga
	 8a1EWFZEOA93w==
Subject:
 Re: [PATCH net v3 2/2] net: stmmac: retry a failed RX refill from a timer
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
Date: Thu, 10 Dec 2026 23:19:41 +0000
Message-ID: <179694478159.3148.15097576649671764579@kernel.org>
In-Reply-To: <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217C91E66D2496FAF4A922BFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: stmmac: stmmac_rx_refill_timer() leaves RX DMA IRQ
  unmasked
- [Low] Stable backport dependency not recorded.

--

net: stmmac: retry a failed RX refill from a timer

When a poll leaves at most STMMAC_RX_REFILL_THRESH slots with the DMA,
this patch arms a per-channel timer that schedules RX NAPI about 10 ms
later, so a page_pool refill that failed gets retried without an RX
interrupt. It also moves the dirty_rx check in stmmac_rx() so it runs
before the descriptor status is read. When the refill then succeeds,
stmmac_rx() returns the full budget so NAPI polls again.

Link: https://lore.kernel.org/netdev/20260331195927.3353cc6d@kernel.org/
Link: https://lore.kernel.org/netdev/20260402174049.0ac088cc@kernel.org/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 15c6fb5319650..b9fa2d65dc062 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -284,6 +315,10 @@ static void __stmmac_disable_all_queues(struct stmmac_priv *priv)
>  		if (queue < tx_queues_cnt)
>  			napi_disable(&ch->tx_napi);
>  	}
> +
> +	/* With NAPI disabled no poll can re-arm the refill timers */
> +	for (queue = 0; queue < rx_queues_cnt; queue++)
> +		timer_delete_sync(&priv->channel[queue].rx_refill_timer);
>  }

[Severity: Low]
Should the applied commit message record the stable dependency on the
previous patch in the series?

stmmac_setup_tc_block_cb() calls __stmmac_disable_all_queues(), so a
cls_u32 or flower offload change now cancels a pending refill timer. After
that, only the poll loop added by "net: stmmac: poll RX after the tc block
callback re-enables NAPI" can re-arm it:

stmmac_setup_tc_block_cb() {
    __stmmac_disable_all_queues(priv);
    ...
    stmmac_enable_all_queues(priv);
    ...
    local_bh_disable();
    for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
        ...
            napi_schedule(&ch->rx_napi);
    }
    local_bh_enable();
}

Suppose a stable tree takes this patch without that one. A tc change
during memory pressure would then cancel the retry with nothing to re-arm
it. RX could stay stalled, which is the failure the commit message says
this patch fixes.

The applied message has a bare Cc: stable and a Fixes: tag for the initial
driver commit. The only mention of the other patch is this sentence:

    With this patch and the previous one, receive came back by
    itself in every run

The explicit dependency is only in the v3 changelog below the --- line,
and that changelog is dropped when the patch is applied. Could a
prerequisite note be added to the Cc: stable line, as described in
Documentation/process/stable-kernel-rules.rst?

There is a similar question for stmmac_rx(). The at_dirty change reworks
the dirty_rx check added by 0bb05e6adfa9 ("net: stmmac: Prevent NULL deref
when RX memory exhausted"). It also fixes the missed-frame behaviour that
commit introduced. Should 0bb05e6adfa9 also be named, either in a Fixes:
tag or as a stable prerequisite?

[ ... ]

> @@ -263,6 +265,35 @@ static void stmmac_verify_args(void)
>  		pr_warn("stmmac: module parameter 'flow_ctrl' is obsolete - please remove from your module configuration\n");
>  }
>  
> +/* The RX DMA suspends once it has used all its buffers, and not every core
> + * raises an interrupt that schedules RX NAPI when that happens, so a refill
> + * that failed for lack of memory might never be retried. Retry it from a
> + * timer when few slots are left with the DMA.
> + */
> +static bool stmmac_rx_refill_needed(struct stmmac_priv *priv, u32 queue)
> +{
> +	struct stmmac_rx_queue *rx_q = &priv->dma_conf.rx_queue[queue];
> +
> +	return CIRC_SPACE(rx_q->cur_rx, rx_q->dirty_rx,
> +			  priv->dma_conf.dma_rx_size) < STMMAC_RX_REFILL_THRESH;
> +}
> +
> +static void stmmac_rx_refill_timer_arm(struct stmmac_channel *ch)
> +{
> +	unsigned long expires = jiffies +
> +				msecs_to_jiffies(STMMAC_RX_REFILL_RETRY_MS);
> +
> +	if (!timer_pending(&ch->rx_refill_timer))
> +		mod_timer(&ch->rx_refill_timer, expires);
> +}
> +
> +static void stmmac_rx_refill_timer(struct timer_list *t)
> +{
> +	struct stmmac_channel *ch = timer_container_of(ch, t, rx_refill_timer);
> +
> +	napi_schedule(&ch->rx_napi);
> +}
> +
>  static void __stmmac_disable_all_queues(struct stmmac_priv *priv)
>  {
>  	u8 rx_queues_cnt = priv->plat->rx_queues_to_use;

[Severity: Medium]
Does stmmac_rx_refill_timer() need to mask the RX DMA interrupt before
it schedules NAPI?

stmmac_napi_poll_rx() arms rx_refill_timer, then usually completes NAPI
and calls stmmac_enable_dma_irq() for the channel, so the RX interrupt
is unmasked by the time the timer fires. The callback then calls
napi_schedule() directly and leaves it unmasked. The two existing
places that schedule NAPI for a channel, stmmac_napi_check() and the
sibling stmmac_tx_timer(), mask the channel interrupt first:

    if (likely(napi_schedule_prep(napi))) {
        unsigned long flags;

        spin_lock_irqsave(&ch->lock, flags);
        stmmac_disable_dma_irq(priv, priv->ioaddr, ch->index, 0, 1);
        spin_unlock_irqrestore(&ch->lock, flags);
        __napi_schedule(napi);
    }

With the interrupt left unmasked, the poll started by the timer runs
with RX interrupts live. If the refill now succeeds, stmmac_rx_refill()
restarts the RX DMA, and if the poll stopped at dirty_rx, stmmac_rx()
returns limit so NAPI stays scheduled. Each RX interrupt that arrives
meanwhile goes through stmmac_napi_check(), where napi_schedule_prep()
fails because NAPIF_STATE_SCHED is already set. That sets
NAPIF_STATE_MISSED and skips stmmac_disable_dma_irq(), so the mask is
never applied. When a poll finally completes under budget,
napi_complete_done() sees MISSED and reschedules, so the interrupt
stays unmasked across polls for as long as frames keep arriving.

On cores without RIWT (use_riwt == 0), stmmac_rx_need_ic() sets IC on
every descriptor, so this is one hard interrupt per frame while NAPI
is already polling, which is the load NAPI masking exists to avoid.
It is not a stall, and it clears once traffic pauses long enough for a
poll to finish with no interrupt in between. But it lands in exactly
the recovery path this patch adds, under memory pressure with a burst
of traffic waiting.

Could the callback follow stmmac_tx_timer() instead, using
napi_schedule_prep(), then stmmac_disable_dma_irq(priv, priv->ioaddr,
ch->index, 1, 0) under ch->lock, then __napi_schedule()? That looks
safe against teardown too. napi_disable() leaves NAPIF_STATE_SCHED set
before timer_delete_sync() runs, so napi_schedule_prep() would fail
without touching the DMA registers.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/MA0PR01MB9217FBE758C5792E5F413750FD572%40MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
