Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839962;
	b=W6asKewRpwTdf461lg4fGsCKUDS6kZMLtCITdXIvIl81q7iPj6TsPYN72bnWQcXJDaKd
	 vEa7kyvWKNr989nlH5463NDzjgSP9n4sDDamS06ImUK80K8nkm92TIucQGT3HWLdyCNHU
	 Ib+lZFlNmjEUxmjs0DK8ixTavhQHQLvncJ93SAVQhob4dOsg+q76uhbtHzy/wkp1mxPVU
	 nVigEUo6Oeepkj8grMIRNCu5u5oWLdKhAmEZaC2eMTwN4YzsFaZs0GndA/RSG3Vh94izb
	 sPZ9ZqAO6Be6VPLjllk1+MLj4YDHgw5GMy0ahXMy78bXszOpa3RM85BpHi4tmqA+9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839962;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jD2yaHvB9Tl5D3PZU97eGQ89jx0+C5CLoioOpX5i27w=;
	b=R6CoOTKQJzbBRHVndyrpR3mWKt6grq0KPsfi9IXA4Mfu7kzk07Jg8U1pFhUDd1xW89gB
	 ny4Zcn2gk2IPLAOMe5dhk9gyqWGbexje862dqYkPleQCLYTERZ6bXx8XALLtVIehQ7usP
	 awYnTUb8onIqIzIPWZy1h0qLt6Xn9seR2s82ak5S5Dstr8uLW0U7Gh18lAlj0iYL+Lenl
	 H61SuHNDySy8ffnTPdL4tpHuvQTURw2ENiSU2DoI9gLgE/2ebpzkEBO8gDh941qwQcHVl
	 l5VpK10qRaA9WaYQJ2z6RfiCKtWrhk+0nEmLj9x+quWLE3arHG7+P8LsTQu4CNNPhYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CktOAvrn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040C9606A69A;
	Mon, 21 Dec 2026 07:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CktOAvrn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93301F000DB;
	Mon, 21 Dec 2026 07:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839961;
	bh=jD2yaHvB9Tl5D3PZU97eGQ89jx0+C5CLoioOpX5i27w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CktOAvrn4rsSQ1c9WrJWntfUPWyXhYzBdQG7eLEiX5+fP71SbN+V1woY2Oy7ZGxJb
	 Ygz6E+HRLiu+PpOJvGgmUUvo8X60PKpIWM6hY1sx16fzJzXcSUT1mVIUFIvJB8J9iA
	 D8/JlMhNwveCxQDN48pdvUFcvwirlQVdJ00Lo96KSzsAVNpNd+tH9WqUcBal9ttI0Z
	 qI+bX1aeXDsBR6S8xU1qbc4FvthjqQFw1LDfBo/qnjveqLWoWX+QWHoctf6msT7zPZ
	 ehbIUWhP5hIU2aUOUm+OL8RPZY3Qy/xDD3D7RyDUY0GisDhmQtqiNIz1dWYN2CAwtY
	 wVj95uLTFy5nw==
Subject: Re: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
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
Date: Mon, 21 Dec 2026 07:59:19 +0000
Message-ID: <179783995950.3147.7480842899765851564@kernel.org>
In-Reply-To: <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 7 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] With an XDP program attached, the FuSa safety features stay off
  after every open, resume or reset.
- [Medium] The disable-and-drain step before request_irq() was added only
  to stmmac_hw_setup(), which the __stmmac_open() path uses.
- [Medium] The commit message says the mask-and-drain happens 'when
  called with a zeroed safety_cfg'.
- [Medium] A patch tagged Fixes: and therefore headed for stable also
  adds features and user-visible ethtool -S strings, and the message…
- [Medium] XGMAC_RXFCEIE is defined as BIT(16) in
  XGMAC_MTL_ECC_INT_ENABLE (dwxgmac2.h:290).
- [Medium] stmmac_mac_link_down() and stmmac_mac_link_up() each decide on
  their own whether to touch the safety hardware, by reading…
- [Medium] Memory ECC, data-path parity and FSM parity/timeout are now
  switched off in stmmac_mac_link_down() before stmmac_mac_set(false),…
- [Medium] The disable/drain path in dwmac5_safety_feat_config() and
  dwxgmac3_safety_feat_config() reads MTL_ECC_INT_STATUS,…
- [Low] The new XGMAC_RCWE check (MAC_CSR_SW_CTRL bit 0) gates the write-
  back only for XGMAC_MAC_DPP_FSM_INT_STATUS, in…

--

net: stmmac: fix MAC safety IRQ storm before handler registration

This patch disables and drains the FuSa safety interrupt sources in
stmmac_hw_setup() before the safety IRQ is requested. Safety features are
re-enabled from stmmac_mac_link_up() and disabled again in
stmmac_mac_link_down(). It also reworks the dwmac5 and dwxgmac3
safety_feat_config callbacks, adds a safety_lock, adds new XGMAC RXF/HDMA
ECC controls and error table entries, and moves phylink_start() after
stmmac_request_irq() in __stmmac_open().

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
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);

[Severity: Medium]
The commit message says the mask-and-drain happens "when called with a
zeroed safety_cfg". Is that accurate?

This block runs for any non-NULL safety_feat_cfg. The all-zero check
further down only decides whether to return early afterwards. The
if (safety_cfg) block in dwxgmac3_safety_feat_config() works the same way.

dwmac-intel.c, dwmac-mediatek.c and stmmac_pci.c all set
plat->safety_feat_cfg. On those platforms every
stmmac_mac_link_up()->stmmac_safety_feat_configuration(priv, true) call
first zeroes the interrupt enables. It then clears the MTL/DMA ECC and MAC
DPP/FSM status by writing the values back, and only then re-enables.

Can errors latched at that moment be discarded without being logged or
counted?

The meaning of a zero field also changes. In dwmac5 a zero field used to
mean "do not enable" and left the hardware alone. Now TSOEE, MRXPEE,
MESTEE, MRXEE, MTXEE, PRTYEN, TMOUTEN, EPSI and EDPP are actively cleared.
For example, dwmac-intel sets edpp, prtyen and tmouten to 0, and mrxpee to
0 on some SKUs:

drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c:
	plat->safety_feat_cfg->edpp = 0;

dwxgmac3_safety_feat_config() also starts honouring safety_cfg fields,
which it ignored before.

Could the commit message describe these semantics accurately?

> +
> +		value = readl(ioaddr + MTL_ECC_CONTROL);
> +		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> +		writel(value, ioaddr + MTL_ECC_CONTROL);
> +
> +		value = readl(ioaddr + MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + DMA_ECC_INT_STATUS);
> +
> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {
> +			value = readl(ioaddr + MAC_FSM_CONTROL);
> +			value &= ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);
> +
> +			value = readl(ioaddr + MTL_DPP_CONTROL);
> +			value &= ~(EPSI | EDPP);
> +			writel(value, ioaddr + MTL_DPP_CONTROL);
> +
> +			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> +			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);

[Severity: Medium]
This drain clears MTL_ECC_INT_STATUS, DMA_ECC_INT_STATUS and
MAC_DPP_FSM_INT_STATUS by writing back what it reads. It does not go
through the safety_feat_irq_status() callback, so nothing is logged, sstats
is not updated and stmmac_global_err() is not called. The XGMAC version
does the same for XGMAC_MTL_ECC_INT_STATUS, XGMAC_DMA_ECC_INT_STATUS,
XGMAC_MAC_DPP_FSM_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS.

That seems fine in stmmac_hw_setup() before request_irq(). However, the
same sequence now also runs at runtime:

  - from stmmac_mac_link_down() on every link down
  - on every link up when plat->safety_feat_cfg is non-NULL

What happens if an uncorrectable ECC, DPP or FSM error has latched and the
safety IRQ is raised, but the handler is waiting on safety_lock on another
CPU, or is a pending threaded handler on PREEMPT_RT?

CPU1                                   CPU2
stmmac_mac_link_down()
  spin_lock_irqsave(&priv->safety_lock)
  drain clears status
                                       stmmac_safety_feat_interrupt()
                                         spin_lock(&priv->safety_lock)
  spin_unlock_irqrestore()
                                         irq_status sees a clear summary
                                         returns 0, no stmmac_global_err()

Would the uncorrectable error be lost and the recovery reset never happen?

> +		}
> +

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b9..c7bb4d3d215cb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -274,10 +274,20 @@

[ ... ]

>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)

[Severity: Medium]
Is BIT(16) the right position for the RXF correctable error interrupt
enable?

The new dwxgmac3_mtl_errors[] entries put the SGF GCL correctable error at
bit 16 and the MAC RXF correctable error at bit 20:

	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
	...
	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */

The existing enables follow the 4-bits-per-memory status layout:

  TXCEIE BIT(0)  / TXCES bit 0
  RXCEIE BIT(4)  / RXCES bit 4
  ECEIE  BIT(8)  / ECES bit 8
  RPCEIE BIT(12) / RPCES bit 12

By that layout the RXF enable would be BIT(20).

No XGMAC platform passes a safety_feat_cfg. So dwxgmac3_safety_feat_config()
uses all_safety_feats with mrxfee = 1 and sets BIT(16) on every XGMAC3
device.

Would this enable SGF GCL correctable error interrupts, which were never
enabled before? Meanwhile RXF correctable errors would latch in status bit
20 without raising an interrupt. The define and the table can't both be
right.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..845037d972493 100644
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

[Severity: Low]
Is this RCWE check part of the storm fix, or a separate change? The commit
message lists it but gives no reason.

The gating only covers XGMAC_MAC_DPP_FSM_INT_STATUS. Three other status
registers are still written back unconditionally:

  - XGMAC_MTL_ECC_INT_STATUS
  - XGMAC_DMA_ECC_INT_STATUS
  - XGMAC_DMA_DPP_INT_STATUS

That happens in dwxgmac3_handle_mtl_err(), dwxgmac3_handle_dma_err() and
the new drain block.

On dwmac5, dwmac5_handle_mac_err() and the new drain block in
dwmac5_safety_feat_config() also still write MAC_DPP_FSM_INT_STATUS back
unconditionally.

Should this be consistent across registers and cores? If not, could the
commit message explain why only this register needs it?

>  
>  	dwxgmac3_log_error(ndev, value, correctable, "MAC",
>  			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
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

[Severity: Medium]
The commit message only mentions "a new RXFCES ethtool -S counter". Six
entries change from valid = false to valid = true here: SCES, SAMS, SUES,
RXFCES, RXFAMS and RXFUES.

dwxgmac3_safety_feat_dump() returns 0 when .valid is true. So
stmmac_get_strings() and the counters would now emit six new ethtool -S
entries on XGMAC cores with ASP. The commit message doesn't mention the
SGF GCL group at all.

The patch also adds:

  - MAC RXF and HDMA ECC checker control
  - the RXFCEIE interrupt
  - two new fields in include/linux/stmmac.h: mrxfee, and hdmaee, which
    the commit message doesn't mention
  - the RCWE write-back gating

This carries a Fixes: tag. Would it be better to split the IRQ ordering
fix from these additions?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..6efbec85b8ed9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Medium]
Memory ECC, data path parity and FSM parity/timeout are now switched off
here before stmmac_mac_set(false). The DMA channels started in
stmmac_hw_setup() are still running at this point.

They are switched back on at the end of stmmac_mac_link_up(). By then
stmmac_mac_set(priv, priv->ioaddr, true) has already re-enabled MAC Rx/Tx.

On dwmac5 the MTL_ECC_CONTROL bits enable ECC itself, and EDPP/EPSI control
data path parity. On XGMAC, XGMAC_DPP_DISABLE is set here and cleared again
on link up.

Can frames pushed into the MTL FIFO while protection is off fail the checks
once the checkers are re-armed with traffic flowing? If so, the error would
go through stmmac_safety_feat_interrupt()->stmmac_global_err() and trigger
a full reset, possibly on every link flap under load.

The old code programmed protection once, before stmmac_mac_set(true) and
stmmac_start_all_dma().

>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
> @@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: High]
With an XDP program attached, do the safety features ever get re-enabled?

stmmac_hw_setup() now always calls stmmac_safety_feat_configuration(priv,
false). That clears all ECC, FSM parity/timeout and DPP enables, plus their
interrupt enables.

This call in stmmac_mac_link_up() is the only one that turns them back on.
It is skipped whenever priv->xdp_prog is set. Before this patch,
stmmac_hw_setup() enabled them whatever the XDP state.

Some ways to reach this:

  Attach XDP while the interface is down, then bring it up:
    __stmmac_open()->stmmac_hw_setup()       disables
    phylink_start()->stmmac_mac_link_up()    skips the enable

  Suspend and resume with XDP attached:
    stmmac_resume()->stmmac_hw_setup()       disables
    phylink_resume()->stmmac_mac_link_up()   skips the enable

  A safety error calls stmmac_global_err() and the reset subtask reopens
  the device, with the same result.

Detaching XDP afterwards doesn't restore them either.
stmmac_xdp_set_prog()->stmmac_xdp_release()/stmmac_xdp_open() never calls
stmmac_hw_setup() or the safety configuration, and phylink sees no link
change. The features only come back after a later link flap with no XDP
program attached.

The matching guard in stmmac_mac_link_down() also means the new link down
suppression does nothing while XDP is attached.

What is the reason for gating these calls on XDP? The commit message
doesn't mention it.

[Severity: Medium]
This is the same root cause, reached a different way.
stmmac_mac_link_down() and stmmac_mac_link_up() each read priv->xdp_prog
on their own, with no locking. Both run from phylink_resolve() under
pl->state_mutex but not RTNL. stmmac_xdp_set_prog() changes priv->xdp_prog
with xchg() under RTNL only.

Can the pair get unbalanced through ordinary ordering?

  link goes down, no XDP          link_down disables and drains
  XDP attached while link down    stmmac_xdp_open() does no safety config
  link comes up                   link_up sees XDP, skips the enable

The link would then be up and passing traffic with every FuSa ECC, parity
and timeout feature masked.

The reverse order also breaks the pairing: link_down is skipped with XDP
attached, XDP is detached, then link_up enables without draining.

[ ... ]

> @@ -3734,8 +3759,10 @@ static int stmmac_hw_setup(struct net_device *dev)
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
This disable and drain only covers paths that go through stmmac_hw_setup().
Can the same storm still happen when XDP is toggled on a running interface?

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
    stmmac_stop_all_dma(priv);
    free_dma_desc_resources(priv, &priv->dma_conf);
    stmmac_mac_set(priv, priv->ioaddr, false);
  stmmac_xdp_open()
    ...
    stmmac_mac_set(priv, priv->ioaddr, true);
    stmmac_start_all_dma(priv);
    ret = stmmac_request_irq(dev);

The hardware safety sources stay enabled across this sequence. Nothing
calls stmmac_safety_feat_configuration(priv, false) or drains the MTL/DMA
ECC and DPP/FSM status before stmmac_request_irq().

Any safety status latched between free_irq and request_irq would still be
pending when the handler is registered again. Isn't that the condition the
commit message describes as causing the storm?

> 
> 	ret = stmmac_rx_ipc(priv, priv->hw);
> 	if (!ret) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com
