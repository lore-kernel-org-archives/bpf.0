Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260193;
	b=HJspyVPqlmL3xw39IzsCPcOV1OXhiALz510w2CqJOilEF0KbwXhYWdoG8uoK3RYgfkkc
	 xXOAzy5aiYBH29OagTEkoGAIBLyPaiQ77qz12b0t22hyM9W3igsLHg5VaP5ynyPsNUi2d
	 uBcaIIIZXoOgba91SOJbwj5n4YC9WbLu04vHUgsF+CHTTT/sYJ4nay+QesU2f3yi2RWiQ
	 nppVohUt45uPjQDd55Whbc5eRfP5RHEzoGO+uHO5eYcx+1XLjPb/Yno+RCYyh9Ex28JLT
	 qRAlBY4Y5+96ncKnp0DI4Xq2TKgbRYJRDTMAdXD8GwvR5lVtglPPRuz54arkEyDweww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260193;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=96RDz/59/esGcR4jJGIF70gsxCYBkbLlpGC2+aps9UA=;
	b=hiMnjbaYFJ3cZkAV3OtLNCseEo6W/LqBzbzpicBtK4CjsIGikX6ZsQhVnklwxG/DmMDh
	 NHfwpmhyNfE3yIgRbkiR6bSlMttNUYFW8WQLcUuu1uow/EAa0GEq5dRJYCNe5hXrA01hY
	 y8uqmPSadEqlPkbk5tR8dd67NYJpIDS8+84KDzveblZbcDkzzBAl03gAi7q7ottqXrpeX
	 yqwqn98p9DT1fJJGoxiaHU3XOiN97c1fztC75wSEZGIlDW+30LYJcYatsg8w4WURX9rMX
	 m0BtqQJcMj4URVU9g1LMNWHMT5n3i68A1bh0p4sa5eMvCCbl9BhOU4m8mRBahQLvP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jf7albN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C92606A323;
	Sat, 26 Dec 2026 04:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf7albN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E5E1F000DA;
	Sat, 26 Dec 2026 04:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260193;
	bh=96RDz/59/esGcR4jJGIF70gsxCYBkbLlpGC2+aps9UA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Jf7albN/vHvRh1LiLEY2XnLBaM6zO9JJrhUHaWBleMTZaEjBq5dWNF/ctVbkZlNxp
	 JIPu+qorvzxyDxAlWqlhKtlrCHA/4h2LjEvC7vCr3KxMNzsglyba/XHSJo4GjQkySY
	 0mZCfTIOexAmQNRpriJPgLnxjNKVPJwPELbSPo1zu30vJHQGG680ehdVebA9aJWN8v
	 9SFgGDRJUxtyzs8v4RpjNM5ICxLkJZPy9RzvyPSEQuMdkyhbVNTcmKBSgkpdrg4u1Z
	 6cZ1cheodVV8DFOUVPxCh54zmtqJhSWQ5KK7C/+1OIkIBhmU9phlaPHG+CoBfWPpGA
	 pCb09cGV9wzPw==
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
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
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Sat, 26 Dec 2026 04:43:11 +0000
Message-ID: <179826019159.179043.10940432695822498270@kernel.org>
In-Reply-To: <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 10 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says safety interrupts are 'suppressed'
  before request_irq() and across link-down/up.
- [Medium] The commit message blames the IRQ storm on stale status
  latched during boot that fires once request_irq() is called.
- [Medium] The patch changes what an existing zero field in struct
  stmmac_safety_feature_cfg means, and the existing platform…
- [Medium] The RCWE-based write-back gating is applied to only one of the
  four safety status registers, and the commit message gives no reason.
- [Medium] The new XGMAC_RXFCEIE define (BIT(16) of
  XGMAC_MTL_ECC_INT_ENABLE, dwxgmac2.h:290) contradicts the…
- [Medium] The new drain of FuSa status registers now also runs from the
  phylink mac_link_down() callback, and from mac_link_up() when…
- [Medium] ECC checkers, data-path parity and FSM parity/timeout are now
  switched off and back on at runtime while the datapath is live.
- [Medium] net: stmmac: XDP reopen cycles IRQs without draining safety HW
  or phylink
- [Medium] net: stmmac: __stmmac_open() registers IRQs before
  phylink_start() and NAPI
- [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
- [Low] A patch tagged Fixes: 5c2215167d12 also carries unrelated feature
  work.
- [Low] net: stmmac: safety_feat_config() relies on fragile all-zero
  sentinel checks

--

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit tries to fix a safety IRQ storm. It disables and drains the
FuSa interrupt sources in stmmac_hw_setup() before request_irq(), turns
safety features back on in stmmac_mac_link_up() and turns them off again
in stmmac_mac_link_down().

It also reworks the dwmac5 and dwxgmac3 safety_feat_config() helpers to
add a disable path. On XGMAC it adds per-field gating and new RXF/SGF
error counters. Finally, it reorders __stmmac_open() so that
phylink_start() runs after request_irq().

> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.

[Severity: Medium]
Is stale status really the whole root cause? The handler that
request_irq() installs already reads and writes back every safety status
register:

stmmac_safety_interrupt()
  stmmac_safety_feat_interrupt()
    dwxgmac3_safety_feat_irq_status()
      dwxgmac3_handle_mac_err()  /* XGMAC_MAC_DPP_FSM_INT_STATUS */
      dwxgmac3_handle_mtl_err()  /* XGMAC_MTL_ECC_INT_STATUS */
      dwxgmac3_handle_dma_err()  /* XGMAC_DMA_ECC_INT_STATUS,
                                    XGMAC_DMA_DPP_INT_STATUS */

dwmac5_safety_feat_irq_status() does the same for the dwmac5 registers.

The first invocation would clear a one-shot stale latch, so it isn't
clear how that alone causes a storm. The new drain in stmmac_hw_setup()
also runs after the DMA software reset in stmmac_init_dma_engine().

For a real storm, one of two things seems necessary. Either the
condition keeps re-asserting, for example an FSM timeout while the link
or clocks are down. Or stmmac_global_err() forms a loop: reset subtask,
dev_close()/dev_open(), re-enable, fire again.

Could the commit message say which mechanism actually drives the storm?
That would show whether the fix is minimal or whether it hides a
persistent hardware fault.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> index f1bb981cab7cd..36e1de772a1ac 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
>  
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {

[Severity: Medium]
Should the NULL case skip the status drain?

Only dwmac-intel, dwmac-mediatek and stmmac_pci allocate
plat->safety_feat_cfg. Every in-tree XGMAC platform and the DT-based
dwmac5 platforms, including dwmac-qcom-ethqos, pass NULL. On those,
stmmac_mac_link_up() takes this else branch and unmasks the interrupts
without clearing the ECC and DPP/FSM status registers first.
dwmac5_safety_feat_config() has the same structure.

The earlier drain in stmmac_hw_setup() doesn't fully cover this. It runs
before stmmac_mac_set(true), stmmac_start_all_dma(), the PTP/EST setup
and phylink_start(), so status can still latch between there and link
up.

On XGMAC, for example, the disable path masks XGMAC_DCEIE but none of
the XGMAC_MTL_ECC_CONTROL bits it sets cover the descriptor cache
checker. DMA activity before link up can still latch DCES/DAMS/DUES, and
XGMAC_DCEIE is then set again unconditionally further down.

The XDP path is another way in. stmmac_xdp_release() calls
netif_carrier_off() without disabling the safety features. If
phylink_resolve() runs before stmmac_xdp_open() restores the carrier, it
can call stmmac_mac_link_up() with no stmmac_mac_link_down() before it,
so nothing has been drained.

In either case the safety IRQ fires on link up for an old event. That
logs a misleading error, and if the error is uncorrectable,
stmmac_global_err() resets the adapter for no good reason.

The commit message says the skip is deliberate, but doesn't explain why
NULL should differ from a cfg with every field set, which does drain at
the same point. Could both helpers select all_safety_feats first and
then run the same disable/drain sequence for everyone?

[ ... ]

> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {
> +			value = readl(ioaddr + MAC_FSM_CONTROL);
> +			value &= ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);
> +
> +			value = readl(ioaddr + MTL_DPP_CONTROL);
> +			value &= ~(EPSI | EDPP);
> +			writel(value, ioaddr + MTL_DPP_CONTROL);

[Severity: Medium]
Does this change what a zero field in struct stmmac_safety_feature_cfg
means for existing platforms?

Before this patch, dwmac5_safety_feat_config() only OR'ed bits in. A zero
field left the register at its reset or firmware value:

	if (safety_feat_cfg->edpp)
		value |= EDPP;

Now this block runs first for any non-NULL cfg. That includes the enable
call from stmmac_mac_link_up() with plat->safety_feat_cfg. Afterwards,
only fields set to 1 are turned back on.

ehl_common_data(), tgl_common_data() and adln_common_data() in
dwmac-intel.c set these fields to zero:

	plat->safety_feat_cfg->epsi = 0;
	plat->safety_feat_cfg->edpp = 0;
	plat->safety_feat_cfg->prtyen = 0;
	plat->safety_feat_cfg->tmouten = 0;

On those parts, wouldn't data path parity and FSM parity/timeout now be
forced off on every hw_setup and link cycle, rather than left at their
default? Whether protection is actually reduced depends on the reset
values of these bits, which I couldn't confirm.

The field comments in include/linux/stmmac.h still say "enable ...",
even though zero now means "force off".

The two implementations now also read the struct differently.
dwxgmac3_safety_feat_config() gates RPCEIE/ECEIE/RXCEIE/TXCEIE/TCEIE on
the fields. dwmac5_safety_feat_config() still sets them unconditionally,
so tgl/adln with mrxpee = 0 still get RPCEIE on dwmac5.

No existing initializer sets the new mrxfee and hdmaee fields. A future
XGMAC glue driver that copies the current pattern would silently disable
RXF and HDMA ECC.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b9..c7bb4d3d215cb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h

[ ... ]

>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)

[Severity: Medium]
Is BIT(16) the right bit for the RXF correctable error enable?

Each existing enable uses the same bit as its status bit in
XGMAC_MTL_ECC_INT_STATUS:

  TXCEIE BIT(0)  / TXCES
  RXCEIE BIT(4)  / RXCES
  ECEIE  BIT(8)  / ECES
  RPCEIE BIT(12) / RPCES

Later in this patch, dwxgmac3_mtl_errors[] puts the new status bits
here:

	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
	...
	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */

By that pairing, the RXF correctable enable would be BIT(20) and BIT(16)
would be the SGF GCL enable.

dwxgmac3_safety_feat_config() always sets XGMAC_RXFCEIE on XGMAC. No
XGMAC platform passes a cfg, and all_safety_feats has mrxfee = 1.

If the table is right, this unmasks SGF GCL correctable errors and never
unmasks the RXF ones. If the header is right, RXF errors are counted as
SCES and the RXFCES counter never moves.

Which one matches the databook?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..cd19210258fb3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
>  				    void __iomem *ioaddr, bool correctable,
>  				    struct stmmac_safety_stats *stats)
>  {
> +	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
>  	u32 value;
>  
>  	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> -	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +	if (w1c)
> +		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);

[Severity: Medium]
Why does only XGMAC_MAC_DPP_FSM_INT_STATUS get the RCWE gate?

The other three status registers are still written back
unconditionally:

  XGMAC_MTL_ECC_INT_STATUS in dwxgmac3_handle_mtl_err()
  XGMAC_DMA_ECC_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS in
  dwxgmac3_handle_dma_err()

The new drain in dwxgmac3_safety_feat_config() does the same, and dwmac5
has no RCWE handling at all.

Writing back the value just read is a no-op in clear-on-read mode. In
write-1-to-clear mode it clears exactly the bits that were read. So the
old unconditional write-back already worked in both modes.

RCWE resets to 0, so by default the MAC DPP/FSM status is now never
written back. Two cases look risky:

  - an XGMAC/XLGMAC revision sharing this code needs a write to clear
    this register regardless of RCWE
  - 0x290 is not MAC_CSR_SW_Ctrl on some core

In either case, wouldn't the safety IRQ stay asserted and
stmmac_global_err() reset the device every time? That is the same storm
this patch is trying to fix.

Also, the new XGMAC_MAC_CSR_SW_CTRL define sits inside the MTL register
block in dwxgmac2.h.

> @@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
>  	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
>  	{ true, "RPUES", "MTL RX Parser Memory Error" },
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
> +	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
> +	{ true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /* 17 */
> +	{ true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 20 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 21 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 22 */
> +	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
> +	{ true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 21 */
> +	{ true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 */

[Severity: Low]
This isn't a bug, but this patch has a Fixes: tag and also adds new
features:

  - new mrxfee/hdmaee fields in include/linux/stmmac.h
  - new XGMAC register and bit definitions
  - the newly enabled XGMAC_RXFCEIE interrupt
  - six new ethtool -S counters here (SCES, SAMS, SUES, RXFCES, RXFAMS,
    RXFUES)

It also changes XGMAC per-field semantics, log levels, RCWE handling in
the IRQ handler and the order of __stmmac_open(). The commit message
lists all of this under "Additional changes".

Could this be split, so the IRQ storm fix can go to net and stable on
its own and the new interrupt sources, struct fields and counters go to
net-next?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..74f8eafc035bf 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Medium]
Can this drain race with the safety IRQ handler?

The safety IRQ is registered by the time this runs.
stmmac_mac_link_down() is called from the phylink resolve worker, and
also from phylink_stop() in __stmmac_release(), which runs before
stmmac_free_irq().

The disable path reads and writes back the same status registers that
the IRQ handler clears. That is stmmac_safety_interrupt(), or
stmmac_interrupt() when sfty_irq <= 0. Nothing serializes the two paths:

CPU1 (safety IRQ)
dwxgmac3_safety_feat_irq_status()
    mtl = readl(ioaddr + XGMAC_MTL_SAFETY_INT_STATUS); /* MEUIS set */

CPU0 (link down)
stmmac_mac_link_down()
  stmmac_safety_feat_configuration(priv, false)
    dwxgmac3_safety_feat_config()
        value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
        writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);

CPU1
    dwxgmac3_handle_mtl_err()
        value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS); /* now 0 */

CPU1 then logs nothing and updates no sstats counter. It still reports
an uncorrectable error, so stmmac_global_err() resets the device with no
recorded cause.

The same drain also runs from stmmac_mac_link_up() when
plat->safety_feat_cfg is non-NULL (dwmac-intel, dwmac-mediatek,
stmmac_pci).

Doesn't this throw away real pending safety errors on every link
transition? The stated purpose of the drain is only to clear stale
status before request_irq().

> @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Does the XDP reopen path need the same treatment?

stmmac_xdp_set_prog() on a running interface calls stmmac_xdp_release()
and then stmmac_xdp_open(). Neither goes through stmmac_hw_setup(),
phylink_stop()/phylink_start() or stmmac_safety_feat_configuration().

With the link up, stmmac_mac_link_up() has already armed the safety
interrupts, and they stay armed across the whole sequence:

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq()       /* safety sources still enabled */
    stmmac_stop_all_dma()
    stmmac_mac_set(false)
  stmmac_xdp_open()
    stmmac_mac_set(true)
    stmmac_start_all_dma()
    stmmac_request_irq()    /* no mask or drain before this */

A fault latched in that window fires as soon as the handler is
registered, which is the situation the commit message sets out to fix.
On a shared line it can also fire with no stmmac handler to claim it. If
stmmac_request_irq() fails in stmmac_xdp_open(), the sources stay armed
with no handler at all.

That gap predates this patch, but the new call here adds another way to
hit it. phylink stays active during the XDP reopen, and
phylink_resolve() runs from a workqueue without holding rtnl_lock. A
link-up at the wrong moment can therefore call stmmac_mac_link_up() and
arm the safety interrupts between stmmac_xdp_release() and
stmmac_request_irq().

Should stmmac_xdp_release() disable the safety features before freeing
the IRQs, with stmmac_xdp_open() draining before stmmac_request_irq()
and re-enabling afterwards? That alone would not close the race with
phylink_resolve(), so how would you serialize the two?

[Severity: Medium]
Is it safe to switch the ECC checkers, data path parity and FSM
parity/timeout off and on while the datapath is live?

Before this patch, they were programmed once in stmmac_hw_setup(): after
the DMA software reset, and before stmmac_mac_set(true) and
stmmac_start_all_dma().

Now stmmac_mac_link_down() disables them before stmmac_mac_set(false),
while DMA is still running. This call turns them back on as the last
step, after stmmac_mac_set(true), when frames may already be in the MTL
FIFOs.

__stmmac_open() also runs stmmac_setup_est() after stmmac_hw_setup() has
disabled the EST/GCL ECC. So the GCL can be written while ECC is off.

Suppose clearing these bits also stops ECC or parity generation. Could
data written while protection was off, or an FSM caught mid-transaction,
then trip the re-armed checkers? Those errors are uncorrectable, so
stmmac_global_err() would reset the device, possibly on every link flap.
I couldn't confirm how the hardware behaves here.

[ ... ]

> @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
>  
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: Medium]
The commit message says this suppresses safety interrupts. Doesn't it
also switch off the protection itself?

On dwmac5, the disable path clears:

  - TSOEE/MRXPEE/MESTEE/MRXEE/MTXEE in MTL_ECC_CONTROL
  - PRTYEN/TMOUTEN in MAC_FSM_CONTROL
  - EPSI/EDPP in MTL_DPP_CONTROL

On XGMAC, it sets the MTXED/MRXED/MGCLED/MRXPED/TSOED/HDMAED/RXFED
checker disable bits in XGMAC_MTL_ECC_CONTROL, and also sets
XGMAC_DPP_DISABLE:

	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
	value |= XGMAC_DPP_DISABLE;
	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);

stmmac_hw_setup() then enables the MAC and starts DMA with protection
off. The only place that turns it back on is stmmac_mac_link_up(), and
stmmac_mac_link_down() turns it off again. Memory and parity errors in
those windows are neither detected nor counted in the ethtool safety
stats.

stmmac_mac_link_up() can also return before reaching the new enable
call:

	default:
		netdev_err(priv->dev,
			   "unsupported speed %s on %s, leaving the MAC disabled\n",
			   phy_speed_to_str(speed), phy_modes(interface));
		return;

An ASP-capable platform whose carrier never comes up, or that hits this
return, now runs with ECC/DPP/FSM protection off. Before this patch it
was on.

Is that intended? If so, could the commit message describe it?

[ ... ]

> @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
>  	return 0;
>  }
>  
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
> +{
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_dbg(priv->dev, "Enabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg);
> +		} else {
> +			struct stmmac_safety_feature_cfg disable_cfg = {};
> +
> +			netdev_dbg(priv->dev, "Disabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg);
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
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);

[Severity: Low]
This isn't a bug, but could the disable request be passed explicitly
instead of being encoded as an all-zero struct?

stmmac_safety_feat_configuration() already has a bool en, but it drops
that information and passes a zeroed disable_cfg. The callbacks then
have to work out what was meant from a single pointer with three
meanings:

  NULL                   skip disable/drain, enable everything
  non-NULL, all zero     disable/drain, return early
  non-NULL, some set     disable/drain, enable the selected fields

To detect the second case, dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() each open-code a list of field checks. The
lists already differ: dwmac5 tests 9 fields and leaves out mrxfee and
hdmaee, while dwxgmac3 tests 10 and leaves out epsi. Anyone adding a
field to struct stmmac_safety_feature_cfg has to remember to update
them. If they forget, a cfg that sets only the new field is silently
treated as a disable request.

The safety_feat_config callback is private to the driver, with two
implementations and one call site. Would a bool enable argument, or a
separate disable callback, work here? Either would remove both field
lists.

[ ... ]

> @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev,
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

[Severity: Medium]
Can this reorder lose an RX notification on older cores?

stmmac_hw_setup() has already enabled the MAC and started DMA by this
point. With stmmac_request_irq() moved up, dev->irq is now live across
all of phylink_start() and stmmac_vlan_restore(), while NAPI is still
disabled and the DMA interrupts are still masked. phylink_start() can
sleep in PHY/PCS setup and also kicks off phylink_resolve(), so this
window is much longer than before.

In single-IRQ mode the line is requested with IRQF_SHARED. Another
device on the line, or a MAC/PCS/LPI interrupt, can then get us here:

stmmac_interrupt()
  stmmac_dma_interrupt()
    stmmac_napi_check()
      dwmac_dma_interrupt()
        writel((intr_status & 0x1ffff), ioaddr + DMA_STATUS);

On DWMAC_CORE_GMAC and DWMAC_CORE_MAC100, that write clears
DMA_STATUS_RI even though DMA_INTR_ENA_RIE is not set, and handle_rx is
not returned. If a frame was already received into the ring during link
bring-up, its RX status is gone and NAPI is never scheduled for it. The
frame then sits there until another one arrives.

dwmac4_dma_interrupt() and dwxgmac2_dma_interrupt() mask the clear with
intr_en, so they don't lose the event. They can still bump
rx_normal_irq_n/tx_normal_irq_n while NAPI is disabled.

I can see why the handler must be registered before
stmmac_mac_link_up() arms the safety interrupts. But could
phylink_start() go last instead, after stmmac_enable_all_queues() and
stmmac_enable_all_dma_irq()? stmmac_resume() already uses that order: it
restores VLANs and enables the queues and DMA IRQs before calling
phylink_resume(). Is there a reason __stmmac_open() can't do the same?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d%40oss.qualcomm.com
