Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540983;
	b=TcjFLCMKurwihQQg8NunYC8RT8SVBeJ5iZNkIdDCWG1rMrbnhcijic05I6cV+NxwIANl
	 usObdg6siWyHPnq1jYrs9NebQylp8rezGVyuptF1Nu4LXv2TjWzA0Jq7aoJLzGU67Ed3B
	 kWhl96E9uSASJPev3YsJo9zsRRpgJMTAI8XFef0Ps4XzrEUbv/CPCIF5dkFbSYcm7cgkI
	 4XSLy9pE68yR2fOIF7mczOqzkvSq7dMoqRzY6BHxhxaQE7uUa8sliSn4Ev/fTNzDTHp9+
	 qtgImzZKMRyjdKW5XOaFOGw7M3gNYskmLU3lc8pbmbTVzP+lDyDvi5WSNcIMyxOwT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540983;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jGiY8c7aAFLJ4nqRnUVPjnuITl3y0i92eFwC6PgIUy4=;
	b=rDmK+DvvtAHUaz/XciOFCF6hGGBDa6zKum8K+Q3CEwpPdu1bpB3KJ4FPDUN10781GaYJ
	 GqsusXjc6uMHy94nX9TpclTVRhhUB37Hbizuy409GrXzYOf1OBLSh901WQG3EC916ueNn
	 Uet6vQEW6cM0VKdekxgFYUrPdAOJ2tMzBKAUzOkg0GMbD77xBnThN8H8oK0ugHmosNd/0
	 TZQkfSOlr/vcr9LUOeYJOkKJkG1T+IuMx3sdUAAK6VIw7W26DtBktnyb3Kdv/OCZ4WeUB
	 4q2Qbh9GlOvye5RcRrhZw4f0TrZom8hyOGtxY3+gxC7F39OsI/RrkYoooJYkPQxkjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af0+iPoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08CD606A31F;
	Tue, 29 Dec 2026 10:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af0+iPoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF721F000D9;
	Tue, 29 Dec 2026 10:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540983;
	bh=jGiY8c7aAFLJ4nqRnUVPjnuITl3y0i92eFwC6PgIUy4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Af0+iPoRxwTK9FlqOqxG2oUpoBXVnkUMfc1sQp00huSHjSQ3vxCiTWoTIOWh5xI4A
	 oYl2S+woqC+7y30FDZrXtSXnS7DdGkAGAMLnl6+8G3Imda7aoVk81G+ikkUhgSzq9K
	 M/vNEe10vEpWJpLR1Z/dzIjgU+eQ2zoyv6M5JupPZeFbzT2vm0nGKip8wd5YzD9PSy
	 vGOeIHgsiFDSPwg5Di1VBEktr701cc/4xzp5Q6XEvh0asNnV9/hjCHyPy9pT3xGIva
	 bupwUrqlhW9n4MQed5kjisfDHwFmd6L/EcNUhe9hEGPPRaSc5CXYM/Gbbzm6QcRYIK
	 gYZ6nJyDU6STw==
Subject: Re: [PATCH net v9 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, brgl@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
 yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Tue, 29 Dec 2026 10:43:01 +0000
Message-ID: <179854098111.2435140.6085230588765620133@kernel.org>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 3 (2) · Medium: 6 (2) · Low: 4 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The safety IRQ storm is still reachable on system resume.
- [High] On the uncorrectable error recovery path, the new disable call
  in stmmac_mac_link_down() is normally skipped.
- [Medium] dwxgmac3_safety_feat_config() newly enables the MAC RXF
  correctable ECC interrupt (XGMAC_RXFCEIE, BIT(16)), including for the…
- [Medium] dwxgmac3_safety_feat_config() sets XGMAC_CPEN (CSR parity
  protection) in XGMAC_MAC_SCSR_CONTROL on every enable when asp != 0x4,…
- [Medium] Attaching or detaching XDP while the physical link is down can
  leave the safety checkers disabled after the link comes up.
- [Medium] net: stmmac: XDP reopen cycles safety IRQs and races with
  mac_link_up()
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in ECC
  disable mask
- [Low] The two safety_feat_config implementations treat a zero field in
  struct stmmac_safety_feature_cfg differently.
- [Low] If stmmac_request_irq() fails when __stmmac_open() is called from
  stmmac_change_mtu(), the PHY is left powered up with phylink stopped.
- [Low] net: stmmac: dwxgmac3_safety_feat_config() programs FSM timer
  without tmouten
- [Low] net: stmmac: safety_feat_config() uses fragile all-zero struct
  sentinel

Unanswered issues:
- [Medium] The new status drain can silently discard a real uncorrectable
  error.

Disputed issues:
- [High] Attaching the first XDP program, or detaching the last one, on a
  running interface still requests the safety IRQ with the safety…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but if the 'sfty'
  interrupt resolves to the same IRQ number as 'macirq', no handler…
- [High] This problem wasn't introduced by this patch, but if
  __stmmac_open() fails in stmmac_change_mtu(), the netdev stays up with…
- [Medium] This problem wasn't introduced by this patch, but
  dwxgmac3_safety_feat_irq_status() treats an MTL event as correctable…
- [Medium] This problem wasn't introduced by this patch, but a reset
  request raised while stmmac_service_task() is still running can be…
- [Low] This problem wasn't introduced by this patch, but the debugfs
  capability dump describes the DWMAC4/5 ASP value with the XGMAC table.

--

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit keeps the stmmac safety checkers and their interrupts disabled
until the link is up, so that stale or repeated safety errors cannot fire the
safety IRQ while stmmac_open() is still running. It adds a disable and drain
step to the dwmac5 and dwxgmac3 safety_feat_config callbacks and drives them
from stmmac_hw_setup(), stmmac_mac_link_up() and stmmac_mac_link_down(). It
also moves phylink_start() after stmmac_request_irq() and gates the XGMAC
checkers on the individual safety_feat_cfg fields.

> stmmac_xdp_set_prog() can also hit the same storm. When an XDP
> program is attached or detached on a running interface,
> stmmac_xdp_release() frees the safety IRQ with the safety sources still
> enabled, and stmmac_xdp_open() requests it again without masking or
> draining them first. This path predates this series and is not covered
> by this patch.

[Severity: High]
Could this path be closed in the same patch, since it leaves the storm named
in the subject reachable?

When the first XDP program is attached, or the last one detached, on a
running interface, stmmac_xdp_set_prog() in stmmac_xdp.c does:

stmmac_xdp_release()
   stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);   <- checkers still enabled
stmmac_xdp_open()
   stmmac_mac_set(priv, priv->ioaddr, true);
   stmmac_start_all_dma(priv);
   stmmac_request_irq(dev);                    <- no mask or drain before

Neither function goes through phylink or stmmac_hw_setup() in stmmac_main.c,
so none of the new disable calls run. An error latched between the free and
the request fires as soon as the handler is registered, and an uncorrectable
one then resets the interface through stmmac_global_err().

Would it work to call stmmac_safety_feat_configuration(priv, false) before
the IRQ is freed, and to enable the checkers again after stmmac_request_irq()
succeeds if the link is up?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> index 1d1a36930ddff..72ce95641b2bb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
>  
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);

[Severity: Low]
Should the interrupt enables in dwmac5_safety_feat_config() also follow the
individual cfg fields?

They are cleared here, but for any cfg that is not all-zero the later code in
dwmac5.c sets them again unconditionally:

	value = readl(ioaddr + MTL_ECC_INT_ENABLE);
	value |= RPCEIE; /* RX Parser Memory Correctable Error */
	value |= ECEIE; /* EST Memory Correctable Error */
	value |= RXCEIE; /* RX Memory Correctable Error */
	value |= TXCEIE; /* TX Memory Correctable Error */
	writel(value, ioaddr + MTL_ECC_INT_ENABLE);

TCEIE in DMA_ECC_INT_ENABLE is handled the same way.

The commit message says a field of 0 now means "disabled", and
dwxgmac3_safety_feat_config() gates the same enables on the cfg fields. With
tgl_common_data() in dwmac-intel.c, which sets mrxpee = 0, RPCEIE is still
enabled on link up. The matching checker is off, so no runtime effect is
expected, but the two implementations now differ.

> +
> +		value = readl(ioaddr + MTL_ECC_CONTROL);
> +		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> +		writel(value, ioaddr + MTL_ECC_CONTROL);
> +

[ ... ]

> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {

[Severity: Low]
This isn't a bug introduced by this patch, but the debugfs dump disagrees
with the meaning of asp used here.

dwmac5_safety_feat_config() treats asp == 1 as ECC only. For every core type,
stmmac_dma_cap_show() in stmmac_main.c prints:

	seq_printf(seq, "\tSafety Features: %s\n",
		   dwxgmac_safety_feature_desc[priv->dma_cap.asp]);

On a GMAC4/5 core with asp == 1, that gives "All Safety Features with ECC and
Parity Ports on External Application Interface". The "ECC Only" string is at
index 4, which the 2-bit GMAC4 field cannot reach.

Should stmmac_dma_cap_show() use a separate table for GMAC4/5 cores?

> +			value = readl(ioaddr + MAC_FSM_CONTROL);
> +			value &= ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 7f94b92125c35..032546abf0d88 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -851,26 +851,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,

[ ... ]

> +		/* 2. Disable and drain FSM/DPP interrupt sources */
> +		if (asp != 0x4) {
> +			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +			value |= XGMAC_DPP_DISABLE;
> +			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> +

[Severity: Medium]
Does this block also need to clear XGMAC_CPEN in XGMAC_MAC_SCSR_CONTROL?

The enable path of dwxgmac3_safety_feat_config() in dwxgmac2_core.c sets it
whenever asp != 0x4:

	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
	value |= XGMAC_CPEN; /* CSR Parity Feature */
	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);

Nothing in the driver clears it. After the first link up, a link down returns
through the all-zero cfg path with the CSR parity checker still armed.

A control register parity error in that state is reported as CPI in
XGMAC_MAC_DPP_FSM_INT_STATUS. dwxgmac3_safety_feat_irq_status() always treats
MAC errors as uncorrectable, so stmmac_global_err() would reset the adapter
while the safety features are meant to be off.

> +			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +			writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);

[ ... ]

> +	/* 4. Enable MTL Safety Interrupts */
>  	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> -	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> -	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
> -	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
> -	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
> +	if (safety_cfg->mrxfee)
> +		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */

[Severity: Medium]
Should dwxgmac3_mtl_errors[] in dwxgmac2_core.c gain entries for the RXF
errors?

XGMAC_RXFCEIE is BIT(16) and was not enabled before this patch. It is now set
on link up for a NULL safety_feat_cfg as well, because all_safety_feats has
mrxfee = 1. If the status bits follow the same layout as the enables, the RXF
errors land in these entries:

	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */

An RXF error would then be logged as an unknown error, and its counter would
never appear in ethtool -S, because dwxgmac3_safety_feat_dump() rejects it:

	if (!dwxgmac3_all_errors[module].desc[offset].valid)
		return -EINVAL;

The new hdmaee checker has no named entry in dwxgmac3_dma_errors[] either.

The commit message also says "A NULL cfg enables all features as before". Is
that still accurate with this additional interrupt?

[Severity: Medium]
This is a pre-existing issue, but can a correctable error such as this one
hide an uncorrectable error that is pending at the same time?

dwxgmac3_safety_feat_irq_status() in dwxgmac2_core.c does:

	err = (mtl & (XGMAC_MEUIS | XGMAC_MECIS)) ||
	      (dma & (XGMAC_MSUIS | XGMAC_MSCIS));
	corr = (mtl & XGMAC_MECIS) || (dma & XGMAC_MSCIS);
	if (err) {
		dwxgmac3_handle_mtl_err(ndev, ioaddr, corr, stats);
		ret |= !corr;
	}

If XGMAC_MEUIS and XGMAC_MECIS are both set, corr is true.
dwxgmac3_handle_mtl_err() then acknowledges the whole status and logs it as
correctable, and ret stays 0. stmmac_safety_feat_interrupt() does not call
stmmac_global_err() in that case.

RXFCEIE adds one more correctable source that can do this. The same logic
exists in dwmac5_safety_feat_irq_status().

Would it be better to base the return value on the uncorrectable bits alone?

> +	if (safety_cfg->mrxpee)
> +		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index c311f4e5d2d5d..fdaa3eccfc3c4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
>  	stmmac_mac_set(priv, priv->ioaddr, false);
> +
> +	stmmac_safety_feat_configuration(priv, false);
> +

[Severity: High]
Is this disable call reached when the link goes down because of an
uncorrectable safety error?

stmmac_global_err() in stmmac_main.c turns the carrier off directly from the
safety IRQ handler, without masking any source:

	netif_carrier_off(priv->dev);
	set_bit(STMMAC_RESET_REQUESTED, &priv->state);
	stmmac_service_event_schedule(priv);

phylink derives its current link state from the carrier:

	return pl->netdev ? netif_carrier_ok(pl->netdev) : pl->old_link_state;

The recovery path is then:

stmmac_reset_subtask()
   dev_close()
      __stmmac_release()
         phylink_stop()
            phylink_resolve()
               cur_link_state is false, link_state.link is false

In phylink_resolve(), the check

	if (link_state.link != cur_link_state) {

fails, so mac_link_down() is not called. The checkers stay enabled with the
handler registered until stmmac_free_irq().

If errors keep occurring after link up, can the IRQ still fire continuously
and starve the worker that has to run dev_close(), in particular on
PREEMPT_RT?

Would it help to mask the safety sources in the error path itself, before the
reset work is queued?

[Severity: Medium]
Can this call also discard a real uncorrectable error on an ordinary link
flap?

stmmac_mac_link_down() runs from the phylink worker while the safety IRQ
handler is registered and may be running on another CPU. The callbacks in
dwmac5.c and dwxgmac2_core.c read and clear the status registers without a
lock or synchronize_irq(), and drop the values:

	value = readl(ioaddr + MTL_ECC_INT_STATUS);
	writel(value, ioaddr + MTL_ECC_INT_STATUS);

For example:

CPU0 (safety IRQ)                    CPU1 (phylink worker)
error latched, IRQ raised
                                     stmmac_mac_link_down()
                                        safety_feat_config callback
                                           clears the status
stmmac_safety_feat_irq_status()
   sees no bits, returns 0

The error is then neither counted nor followed by a reset.

Could the disable path mask the sources, call synchronize_irq(), and then
pass any remaining status through the normal accounting?

>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
>  
> @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  				   phy_modes(interface), speed, ERR_PTR(ret));
>  	}
>  
> +	stmmac_safety_feat_configuration(priv, true);
> +

[Severity: Medium]
Can this enable run while no safety IRQ handler is registered, if an XDP
program is attached or detached at the same time?

stmmac_xdp_set_prog() in stmmac_xdp.c calls stmmac_xdp_release() and
stmmac_xdp_open() under RTNL, but it leaves phylink running.
phylink_resolve() does not take RTNL, so this looks possible:

CPU0 (stmmac_xdp_set_prog)           CPU1 (phylink worker)
stmmac_xdp_release()
   stmmac_free_irq()
   netif_carrier_off()
                                     phylink_resolve()
                                        stmmac_mac_link_up()
                                           checkers enabled
stmmac_xdp_open()
   stmmac_request_irq()

An error latched in that window has no handler to service it, and it
fires as soon as stmmac_request_irq() registers one. That is the storm
this patch is meant to prevent.

The commit message already mentions the case where the checkers simply
stay enabled across the XDP release and open. This race is different: it
is new with this patch, because stmmac_mac_link_up() did not touch the
checkers before. Disabling them ahead of stmmac_free_irq() would not be
enough on its own, since a concurrent link up can enable them again.

Should the XDP path stop phylink around the reconfiguration, or should
the enable here depend on the safety IRQ handler being registered?

[Severity: Medium]
Can the checkers stay disabled if XDP is attached or detached while the
physical link is down?

stmmac_mac_link_up() is now the only place that enables them, but
stmmac_xdp_open() in stmmac_main.c turns the carrier on unconditionally:

	stmmac_enable_all_queues(priv);
	netif_carrier_on(dev);

The sequence would be:

stmmac_open() without a link
   stmmac_hw_setup() disables the checkers
stmmac_xdp_set_prog()
   stmmac_xdp_release()
   stmmac_xdp_open()
      netif_carrier_on()
PHY reports link up
   phylink_resolve()
      cur_link_state and link_state.link are both true
      mac_link_up() is skipped

The interface would then run without its configured ECC, FSM and data path
parity protection until the next full link transition. Before this patch,
stmmac_hw_setup() enabled the checkers regardless of the link state.

[Severity: High]
This is a pre-existing issue, but which handler services the safety status
once the checkers are enabled here, if the sfty and macirq interrupts resolve
to the same IRQ number?

stmmac_request_irq_single() in stmmac_main.c skips the safety handler when
the numbers match:

	if (priv->sfty_irq > 0 && priv->sfty_irq != dev->irq) {
		ret = request_irq(priv->sfty_irq, stmmac_safety_interrupt,

stmmac_interrupt() checks the safety status only when there is no safety IRQ
at all:

	if (priv->sfty_irq <= 0 && stmmac_safety_feat_interrupt(priv))
		return IRQ_HANDLED;

With equal positive numbers, neither path reads or clears the status. A
level-triggered line would stay asserted while stmmac_interrupt() keeps
returning IRQ_HANDLED.

The in-tree arm64 device trees that define sfty use separate lines, but the
registration code allows for equal numbers. Should stmmac_interrupt() also
check the safety status when priv->sfty_irq == dev->irq?

[Severity: Medium]
This is a pre-existing issue, but can a reset request be lost if a safety
error arrives after this enable while stmmac_service_task() in stmmac_main.c
is still running?

stmmac_service_task()
   stmmac_reset_subtask()
      test_and_clear_bit(STMMAC_RESET_REQUESTED)
      dev_close()
      dev_open()
         link comes up from the phylink worker, checkers enabled
         safety IRQ -> stmmac_global_err()
            netif_carrier_off()
            set_bit(STMMAC_RESET_REQUESTED)
            stmmac_service_event_schedule()
               STMMAC_SERVICE_SCHED still set, work not queued
   clear_bit(STMMAC_SERVICE_SCHED)

The task exits without looking at STMMAC_RESET_REQUESTED again. The carrier
then stays off with a reset pending until another error, a phylink resolve or
a manual down/up.

Could stmmac_service_task() recheck STMMAC_RESET_REQUESTED after clearing
STMMAC_SERVICE_SCHED?

>  	stmmac_mac_set(priv, priv->ioaddr, true);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, true);

[ ... ]

> @@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			goto clk_unblock;
>  	}
>  
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: Medium]
Is a disable bit for the DMA descriptor cache ECC checker missing from
this list?

The new defines skip BIT(5), between TSOED and HDMAED. Elsewhere in the
driver the descriptor cache comes right after TSO: XGMAC_DCEIE follows
XGMAC_TCEIE in XGMAC_DMA_ECC_INT_ENABLE, and dwxgmac3_dma_errors[] lists
DCES, DAMS and DUES after the TSO entries. That hints at BIT(5), but it
is only an inference from the layout, and you said in an earlier version
that your databook leaves this bit undefined.

The question matters because the disable path in
dwxgmac3_safety_feat_config() would otherwise leave that checker running
on cores that have it. Clearing XGMAC_DMA_ECC_INT_ENABLE masks only the
correctable errors, so an uncorrectable (DUES) or address mismatch
(DAMS) error could still assert the safety IRQ before
stmmac_request_irq() or while the link is down.

Could you check how this checker is turned off on cores with descriptor
cache ECC? If the databook has no control for it, a short comment next
to these defines would help.

[Severity: High]
Does this comment hold for stmmac_resume(), which also calls
stmmac_hw_setup()?

stmmac_suspend() in stmmac_main.c neither frees nor disables the safety IRQ,
so stmmac_safety_interrupt() is still registered at this point:

stmmac_resume()
   stmmac_mdio_reset(), stmmac_legacy_serdes_power_up(), rtnl_lock()
   stmmac_hw_setup()
      stmmac_init_dma_engine()
         stmmac_reset()
      stmmac_core_init()
      stmmac_mtl_configuration()
      stmmac_rxp_config()
      stmmac_safety_feat_configuration(priv, false)

If the block lost power during suspend, or if the software reset restores the
default-enabled checkers, the live handler can fire repeatedly before the
disable call is reached. Can that lead to the same storm and RCU stalls
during resume, plus a dev_close()/dev_open() cycle queued by
stmmac_global_err()?

Would it be possible to keep the safety IRQ disabled across the reset, or to
mask the sources as soon as the registers are accessible and again right
after the reset?

>  
>  	ret = stmmac_rx_ipc(priv, priv->hw);
>  	if (priv->hw->rx_csum && !ret) {
> @@ -4289,14 +4304,14 @@ static int __stmmac_open(struct net_device *dev,
>  
>  	stmmac_init_coalesce(priv);
>  
> -	phylink_start(priv->phylink);
> -
> -	stmmac_vlan_restore(priv);
> -
>  	ret = stmmac_request_irq(dev);
>  	if (ret)
>  		goto irq_error;
>  
> +	phylink_start(priv->phylink);
> +
> +	stmmac_vlan_restore(priv);
> +
>  	stmmac_enable_all_queues(priv);
>  	netif_tx_start_all_queues(priv->dev);
>  	stmmac_enable_all_dma_irq(priv);
> @@ -4304,8 +4319,6 @@ static int __stmmac_open(struct net_device *dev,
>  	return 0;
>  
>  irq_error:
> -	phylink_stop(priv->phylink);
> -

[Severity: Low]
Dropping phylink_stop() matches the new ordering, but is the PHY now left
powered up when stmmac_request_irq() fails during an MTU change?

__stmmac_open() in stmmac_main.c resumes a suspended PHY early on:

	phylink_prepare_resume(priv->phylink);

Previously phylink_stop() -> phy_stop() suspended it again on this path. The
stmmac_open() caller still disconnects the PHY on error, but
stmmac_change_mtu() only frees the DMA configuration. The PHY then stays
powered with phylink stopped.

The ptp_error and est_error paths already had this gap. Should the error
paths in __stmmac_open() undo the phylink_prepare_resume() call?

[Severity: High]
This is a pre-existing issue, but can a failure here during an MTU change
make a later interface down hang with RTNL held?

stmmac_change_mtu() in stmmac_main.c does the following for a jumbo MTU
change on a running interface:

	__stmmac_release(dev);
	...
	ret = __stmmac_open(dev, dma_conf);
	if (ret) {
		WRITE_ONCE(dev->mtu, old_mtu);
		free_dma_desc_resources(priv, dma_conf);
		kfree(dma_conf);
		...
		return ret;
	}

The device is not closed on failure, so netif_running() stays true with NAPI
disabled, the IRQs freed and the rings released. A later down runs the
release a second time:

__stmmac_release()
   stmmac_disable_all_queues()
      napi_disable()
         napi_disable_locked()

which waits without a timeout on bits left set by the first disable:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

Past that point, __stmmac_release() would also free IRQs that are no longer
registered and use the stale ring pointers copied into priv->dma_conf.

A stmmac_hw_setup() failure, such as a DMA reset timeout, reaches the same
state. Should stmmac_change_mtu() close the device when the reopen fails?

>  	stmmac_stop_all_dma(priv);
>  
>  	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)

[ ... ]

> @@ -879,10 +963,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  	if (asp == 0x4)
>  		return 0;
>  
> -	/* 4. Enable Parity and Timeout for FSM */
> +	/* 6. Enable Parity and Timeout for FSM */
>  	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> -	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
> -	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
> +	if (safety_cfg->prtyen)
> +		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
> +	if (safety_cfg->tmouten)
> +		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
>  	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
>  
>  	/* Program the FSM active timer so the timeout checker actually fires.

[Severity: Low]
Should the FSM active timer setup that follows also depend on
safety_cfg->tmouten?

XGMAC_TMOUTEN is now set only when the cfg asks for it, but
dwxgmac3_safety_feat_config() still programs the timer whenever the
clock rate is known:

	if (csr_clk_mhz) {
		value = readl(ioaddr + XGMAC_MAC_FSM_ACT_TIMER);

With a non-NULL cfg that has tmouten = 0 and some other feature enabled,
XGMAC_MAC_FSM_ACT_TIMER is set up with the 4s timeout for a checker that
stays off. dwmac5_safety_feat_config() in dwmac5.c tests both:

	if (safety_feat_cfg->tmouten && csr_clk_mhz) {

No in-tree XGMAC platform passes such a cfg, so there is no functional
impact today, but using the same condition here would keep the two
implementations consistent.

[ ... ]

> @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
>  	return 0;
>  }
>  
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
> +{
> +	unsigned int csr_clk_mhz = 0;
> +
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_dbg(priv->dev, "Enabling Safety Features\n");
> +			if (priv->plat->stmmac_clk)
> +				csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
> +						  1000000;
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg,
> +						  csr_clk_mhz);
> +		} else {
> +			struct stmmac_safety_feature_cfg disable_cfg = {};
> +
> +			netdev_dbg(priv->dev, "Disabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg, csr_clk_mhz);
> +		}
> +	} else {
> +		netdev_dbg(priv->dev, "No Safety Features support found\n");
> +	}
> +}
> +
>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
>  	stmmac_mac_set(priv, priv->ioaddr, false);
> +
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
>  

[Severity: Low]
Would it be cleaner to tell the callback explicitly whether to enable or
disable, instead of passing an all-zero cfg?

stmmac_safety_feat_configuration() already has the bool en, but it is
turned into a zeroed struct that both implementations then have to
recognize field by field. The cfg pointer now has three meanings:

  NULL                   enable everything, no disable or drain first
  non-NULL, all zero     disable and drain, then return
  non-NULL, not all zero disable and drain, then enable selectively

The open-coded checks are easy to get out of sync with struct
stmmac_safety_feature_cfg. They already differ:
dwmac5_safety_feat_config() does not look at mrxfee and hdmaee, and
dwxgmac3_safety_feat_config() does not look at epsi. That is harmless
now, but if a field is added later and missed in one of the checks, a
cfg that sets only that field would silently disable everything.

safety_feat_config has only these two implementations, and
stmmac_safety_feat_configuration() is its only caller. This patch
already changes all three, and no platform glue driver calls it. Could
the callback take a bool enable argument, or could there be a separate
disable callback?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21%40oss.qualcomm.com
