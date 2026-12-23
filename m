Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038824;
	b=Of+385QZyNzxzXojnm91TnWaxrNcFbdcuDbZAQOF3AQpki0rPTMo4LD6NISg8UTercKt
	 hYPu7ki2lzGBDJT2J/fYD56BMWAHIGlTtEPaLYTR5msMv5TweauEv6wheQW5hytFYQ3aj
	 iuqdkaxVYWLZhpc612d3lZ0uCmAVodKR8p9mb7uxyXAQB0TxpRkJB/hpxtRgPwXxns71b
	 aGEBmK+6WiX0qp1+eGe2bYnmnsty8EdQCO0FjpzAAdHnHhRmGXQTAJGGJkTI/fcjEJqnG
	 nR9Zr4G1/b7ZImrIOjsXfWed4oiL3n94yzhDswPqoqjCdAdxeI3BWhUYosWxv4tdCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038824;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ikHV9xjKfAvRsT2QxfHGw5tyuEe3SRdOQrPVZgceN+8=;
	b=VlAtI2dCOjR2UDWdGv0ZO6dekWqP2vxl0C705z7E4k/4Co6Ds8gnxr8zqO42fzl6YtQE
	 QCiT2rWrzf7rSlau17cdRnquLQKS8Dk4slP6lhuFFwnZjZ/AuYMkhPDYSSTSO3LcLeOHl
	 FkJgLsxCTkWnH46SA8/TeSe4n4X7Vo+sgKZc/3yfxAdBsEHgZS1C9tOaYGUIe401SePtt
	 C9SATernjK+M/WKVwZxmE33CBlfIDnE+Ea5PYS3SjR93G4GJ19B63IuQjtjV5wmiT8t4p
	 GtyRT1lji8x+w2w45KdphQf9/1joDGosgqhT0cWkf0tWPV1vYqeggPA/ZW2pSa/Ul9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxQSQv8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870AB606A334;
	Wed, 23 Dec 2026 15:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxQSQv8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763821F000DB;
	Wed, 23 Dec 2026 15:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038824;
	bh=ikHV9xjKfAvRsT2QxfHGw5tyuEe3SRdOQrPVZgceN+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kxQSQv8V5q+WOfZPY+QYjFxGFeXsq4rVmtVBSDyJlkCQCd+DetV9joWpcQIQTnhA+
	 Azb+G+uKZ9sGu7zybzw2ruNyUX9z0hoCFnQfYvqzGi9JmMRiwc/toUvkKUg+8e42ew
	 ZQ/A3VV3FKJLldYo4TpnIjMkMpHBJu0uq6RU50j3XWEL5e/Sh7gaUKggOW7zt2MXuG
	 I0QLkmKwkYmjHXoJ+HrJIJWsUcSoF6f+tBhOniolnVo3Tm9W4vcVLQLiFDaIs1kY6I
	 NTqVA0aHOPINMr9m6BMUE5pmb3ualZGT6TzynGavlkrhCsdNmsSUtSXD2L67lH/OOP
	 Iu8bm6ZTdqd+Q==
Subject: Re: [PATCH v7 2/2] net: stmmac: fix MAC safety IRQ storm before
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
Date: Wed, 23 Dec 2026 15:13:42 +0000
Message-ID: <179803882202.179043.12712647107034382846@kernel.org>
In-Reply-To: <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com>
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

Critical: 0 · High: 1 · Medium: 9 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] While an XDP program is attached, FuSa/ECC protection stays off
  with no warning.
- [Medium] The commit message presents the link-down/hw_setup call as a
  way to 'mask all FuSa interrupt enables and drain stale status' and to…
- [Medium] The root cause in the commit message is not supported by the
  code.
- [Medium] stmmac_xdp_open() is a second path that re-registers the
  safety IRQ, and the patch does not cover it.
- [Medium] XGMAC_RXFCEIE is defined as BIT(16) of
  XGMAC_MTL_ECC_INT_ENABLE (dwxgmac2.h:290).
- [Medium] stmmac_mac_link_down() and stmmac_mac_link_up() decide whether
  to touch the FuSa registers with an unlocked read of priv->xdp_prog…
- [Medium] On every link-down, the phylink worker now runs the read-and-
  write-back drain of MTL_ECC_INT_STATUS, DMA_ECC_INT_STATUS,…
- [Medium] ECC checkers, data-path parity and FSM parity/timeout used to
  be set once in stmmac_hw_setup(), before stmmac_mac_set(true) and…
- [Medium] dwxgmac3_handle_mac_err() (line 687) and the new pre-
  request_irq drain in dwxgmac3_safety_feat_config() (line 879) now…
- [Medium] The dwmac5_safety_feat_config() disable block runs for any
  non-NULL cfg, including the platform cfg passed at link-up.
- [Low] The Fixes:-tagged patch bundles changes that are not part of the
  fix.
- [Low] The commit message says the disable call is added 'at the end of
  stmmac_hw_setup() before request_irq()'.
- [Low] net: stmmac: fragile zero sentinel and NULL drain in
  safety_feat_config()

--

net: stmmac: fix MAC safety IRQ storm before handler registration

This patch changes dwxgmac3_safety_feat_config() and
dwmac5_safety_feat_config() so that a non-NULL cfg first masks, disables
and drains the FuSa sources. stmmac_hw_setup() now disables the safety
features before request_irq(). stmmac_mac_link_up() re-enables them and
stmmac_mac_link_down() disables them again. The patch also moves
phylink_start() after stmmac_request_irq() and adds new XGMAC ECC bits
and error table entries.

> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.

[Severity: Medium]
Does stale boot status explain a continuous storm?

The handler registered for this line is stmmac_safety_interrupt(). It
always calls stmmac_safety_feat_interrupt() ->
dwxgmac3_safety_feat_irq_status(), which reads and writes back
MAC_DPP_FSM_INT_STATUS, MTL_ECC_INT_STATUS, DMA_ECC_INT_STATUS and
DMA_DPP_INT_STATUS.

A one-shot event latched during boot would be cleared by the first
interrupt, plus at most one stmmac_global_err() reset. Something must be
re-asserting the line.

The new disable in stmmac_mac_link_down() points to either a persistent
fault tied to link state (for example FSM timeouts while the link is
down) or a stmmac_global_err() -> stmmac_reset_subtask() ->
dev_close()/dev_open() loop. In that case, could enabling at link-up just
move the storm somewhere else rather than fix it?

Is the RCWE-gated write-back in dwxgmac3_handle_mac_err() part of this
fix, or a separate change?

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
This disable block runs for any non-NULL cfg, including the platform cfg
passed from stmmac_mac_link_up(). The enable path after it only ORs bits
back in for flags set to 1.

Before this patch, a flag of 0 meant the register was left alone. Every
dwmac-intel.c configuration sets:

	plat->safety_feat_cfg->epsi = 0;
	plat->safety_feat_cfg->edpp = 0;
	plat->safety_feat_cfg->prtyen = 0;
	plat->safety_feat_cfg->tmouten = 0;

Are EDPP, EPSI, PRTYEN and TMOUTEN now forced off on those platforms,
even when the reset default or firmware had them on? The commit message
doesn't mention this.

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
Is BIT(16) the right bit for the RXF correctable error enable?

The dwxgmac3_mtl_errors[] table, updated in this same patch, decodes
status bit 16 as the SGF GCL error and puts RXFCES at bit 20:

	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
	...
	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */

Every existing enable bit sits at the same index as its status bit:
TXCEIE BIT(0) and TXCES[0], RXCEIE BIT(4) and RXCES[4], ECEIE BIT(8) and
ECES[8], RPCEIE BIT(12) and RPCES[12]. dwmac5.h uses the same layout.

dwxgmac3_safety_feat_config() sets XGMAC_RXFCEIE whenever mrxfee is set.
That includes the NULL-cfg all_safety_feats path, which every in-tree
XGMAC platform uses.

So either RXF correctable errors never raise an interrupt, or the logs
and the new ethtool -S counters blame the wrong memory. Which of the
define and the table is correct?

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
The old unconditional write-back cleared this status in both
clear-on-read and write-1-to-clear modes. The clear now depends on
XGMAC_MAC_CSR_SW_CTRL (0x290) reading back with RCWE set.

That offset is a new definition, and it is used for both the XGMAC and
XLGMAC ops. Suppose the register is missing on some variant, or the
offset is wrong, and the status bits are W1C. Wouldn't
MAC_DPP_FSM_INT_STATUS then never be cleared?

The MCSIS summary would stay set and the safety IRQ would keep firing,
which is the storm this patch is meant to fix.

The new drain in dwxgmac3_safety_feat_config() uses the same check.
MTL_ECC_INT_STATUS, DMA_ECC_INT_STATUS and DMA_DPP_INT_STATUS are still
written back unconditionally.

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
This isn't a bug, but should these changes be separate patches without
the Fixes: tag?

stmmac_ethtool.c builds the ethtool -S string set from the valid
entries in this table. These six new entries appear in the middle of the
output and shift the indices of the stats after them.

The same applies to several other changes:

- the new and reordered mrxfee/hdmaee fields in struct
  stmmac_safety_feature_cfg, which no in-tree platform sets
- the per-field gating in dwxgmac3_safety_feat_config(), which no
  in-tree XGMAC platform uses (only dwmac-intel.c, dwmac-mediatek.c and
  stmmac_pci.c set plat->safety_feat_cfg, and all of them use
  dwmac4/dwmac5)
- the change from netdev_info() to netdev_dbg()

> @@ -837,26 +839,113 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {

[ ... ]

> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> +		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +			 XGMAC_MTL_ECC_CONTROL_RXFED;
> +		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);

[Severity: Low]
stmmac_safety_feat_configuration() already knows whether it wants to
enable or disable, but it passes that down as an all-zero disable_cfg
on the stack. dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() then have to work out the intent again
from a hand-written test of every field.

The two tests already differ. The XGMAC one checks ten fields and
leaves out epsi. The dwmac5 one checks nine and leaves out mrxfee and
hdmaee. Each callback ignores the fields it leaves out, so this is
harmless today.

The next field added to struct stmmac_safety_feature_cfg, though, has
to be added to both lists by hand. If it isn't, a platform cfg that
sets only that field is taken as a disable request. The callback then
returns before anything is re-enabled.

The NULL case also behaves differently. With a NULL cfg the
disable/drain block is skipped entirely. At link-up, the DT and XGMAC
platforms leave plat->safety_feat_cfg NULL, so they re-enable the
interrupt sources without draining status first.

dwmac-intel.c, dwmac-mediatek.c and stmmac_pci.c instead disable and
drain before enabling. So whether the status registers get drained
depends on whether the platform supplied a cfg, which doesn't look
intentional.

There are only two implementations of the safety_feat_config op and
one caller. Would it be simpler to pass the enable flag through to the
op, or to add a separate disable op to struct stmmac_ops? Then neither
callback has to guess, and the NULL and non-NULL cfg cases would share
the same disable/drain handling.

[Severity: Medium]
The commit message says this masks "all FuSa interrupt enables" and
drains stale status, and that the link-down call is there to "suppress
safety interrupts during link-down/up cycles". Doesn't this turn off the
checkers themselves, not just their interrupts?

On XGMAC this sets every *ED disable bit in MTL_ECC_CONTROL, sets
XGMAC_DPP_DISABLE and clears PRTYEN/TMOUTEN. dwmac5_safety_feat_config()
also clears TSOEE/MRXPEE/MESTEE/MRXEE/MTXEE, EDPP/EPSI and
PRTYEN/TMOUTEN.

So every ASP platform loses ECC, parity and FSM protection from
stmmac_hw_setup() until the first link-up, and again whenever the link
is down. That includes the Intel, MediaTek and stmmac_pci GMAC4/5
platforms. DMA keeps running across link-down, because
stmmac_mac_link_down() only clears the MAC TX/RX enable.

The drain also throws away latched errors without dwxgmac3_log_error()
or sstats accounting. For platforms with a non-NULL
plat->safety_feat_cfg, the enable call at link-up goes through this
block too.

phylink_start() now runs after stmmac_request_irq(). Given that, is this
policy change needed to keep the IRQ quiet before the handler is
registered?

> +
> +		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);

[Severity: Medium]
Can this drain race with the safety IRQ handler?

The phylink worker now runs this drain on every link-down while the
safety IRQ is registered. On platforms with a non-NULL
plat->safety_feat_cfg it also runs on every link-up.

dwxgmac3_safety_feat_irq_status() reads the summary registers
(XGMAC_MTL_SAFETY_INT_STATUS and XGMAC_DMA_SAFETY_INT_STATUS) and then
reads and writes back these same per-module status registers. No shared
lock, disable_irq() or synchronize_irq() serializes the two paths.

On PREEMPT_RT the safety handler is force-threaded:

phylink worker                       safety IRQ thread
                                     hardirq fires, thread woken
stmmac_mac_link_down()
  stmmac_safety_feat_configuration()
    dwxgmac3_safety_feat_config()
      drains MTL_ECC_INT_STATUS
                                     dwxgmac3_safety_feat_irq_status()
                                       sees no summary bits

Would an uncorrectable error then be lost: not logged, not counted in
sstats, and not recovered through stmmac_global_err()? The drain in
dwmac5_safety_feat_config() has the same problem.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..472858e3588e8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,33 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, false);
> +

[Severity: Medium]
The commit message says this check is there "to avoid conflicting with
XDP open/release paths". Can an unlocked read of priv->xdp_prog give
that exclusion?

stmmac_mac_link_down() and stmmac_mac_link_up() run from
phylink_resolve(), which doesn't hold RTNL. stmmac_xdp_set_prog()
changes the pointer under RTNL, between the release and the open:

stmmac_xdp_set_prog()
    stmmac_xdp_release(dev);      /* frees the IRQs */
    old_prog = xchg(&priv->xdp_prog, prog);
    ...
    stmmac_xdp_open(dev);         /* requests the IRQs again */

Attaching a program: a link-up that runs after the release but before
the xchg() still sees NULL and re-enables every safety source.
stmmac_xdp_open() then requests the IRQ with the sources unmasked and
nothing drained.

Detaching a program: xdp_prog is already NULL while stmmac_xdp_open()
runs, so the link callbacks can run at the same time as it.

The check and the register writes are not atomic. Is a real lock needed
here instead?

[Severity: Medium]
Is it safe to switch the ECC, DPP and FSM checks on and off while the
datapath is running?

Before this patch they were set once in stmmac_hw_setup(), before
stmmac_mac_set(true) and stmmac_start_all_dma().

Now they are disabled here while DMA is still running. They are
re-enabled in stmmac_mac_link_up() while the MTL FIFOs, TSO and
descriptor cache memories may still hold data.

Check bits may not be generated while protection is off. GMAC5's
MTXEE/MRXEE are "ECC enable" bits, and parity generation may depend on
EDPP. Could re-enabling then raise false correctable or uncorrectable
errors on that data?

An uncorrectable report goes through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open(), which runs
stmmac_hw_setup() and link-up again. Could link flaps then turn into a
reset loop?

[ ... ]

> @@ -1199,6 +1221,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: High]
Do the safety features stay off for as long as an XDP program is
attached?

stmmac_hw_setup() now always calls
stmmac_safety_feat_configuration(priv, false), with no XDP check. That
turns off the ECC checkers, data path parity and FSM parity/timeout,
then returns early. This call in stmmac_mac_link_up() is the only place
that turns them back on.

Only stmmac_xdp_set_prog() changes priv->xdp_prog. The pointer survives
all of these, and each one goes through stmmac_hw_setup():

- ndo_stop/ndo_open
- MTU changes
- the dev_close()/dev_open() reset in stmmac_reset_subtask()
- stmmac_resume()

With XDP attached, each of these paths leaves ECC, parity and FSM
checking disabled, along with their interrupts. Removing the program
while the link is up doesn't restore them, because stmmac_xdp_open()
never touches the safety config.

stmmac_xdp_open() and stmmac_xdp_release() never call the phylink
mac_link_up/mac_link_down callbacks. What conflict does this check
avoid?

The gating is also inconsistent. With XDP attached,
stmmac_mac_link_down() skips the disable that the commit message says
link cycles need.

The message has also been moved to netdev_dbg(), so nothing is logged,
while dma_cap.asp still reports the feature.

[ ... ]

> @@ -3734,8 +3751,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
>  
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);
>  
>  	ret = stmmac_rx_ipc(priv, priv->hw);

[Severity: Low]
The commit message says:

    Add such a call at the end of stmmac_hw_setup() before request_irq().

The call actually replaces the old enable in the middle of
stmmac_hw_setup(). It comes right after stmmac_rxp_config(), and before
stmmac_rx_ipc(), stmmac_mac_set(priv, priv->ioaddr, true),
stmmac_dma_operation_mode() and stmmac_start_all_dma().

Could the description say that the MAC and DMA are now started with the
safety logic disabled?

> @@ -4226,14 +4245,14 @@ static int __stmmac_open(struct net_device *dev,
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

[Severity: Medium]
This handles __stmmac_open(), but what about stmmac_xdp_open()? It also
calls stmmac_request_irq(), and it doesn't go through stmmac_hw_setup():

stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
  xchg(&priv->xdp_prog, prog);
  stmmac_xdp_open()
    stmmac_request_irq(dev);

Suppose XDP is attached or detached while the link is up. The safety
sources enabled by an earlier stmmac_mac_link_up() stay enabled while
no handler is registered. Nothing drains them before the IRQ is
requested again.

By the commit message's own reasoning, can the same storm be triggered
through this path?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-safety-fixes-v7-0-389c805d33e1%40oss.qualcomm.com
