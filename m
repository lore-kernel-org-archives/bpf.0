Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727755;
	b=1cg2/pnaM+ZyGgjHisC5sGvePr8ee8CNpWoMNeLL+tRLfPb4R+fASt00O/J3c2ivnakI
	 qooAPsFWxqRGIF0l+Ic4azhJxe5eQh1r3t02Q92axyq1lgaF1xCOjV5OhJO6Pk7YZNpgn
	 crJTAzbKqlE9vCskMc1t+hSjnD8l4kcCLiJL6ZwfNHqO0MTXHgDG/7LA+mf1XD+j4PCPz
	 FoF6rcwIAFWxkKhLBLjs6WPXvib4zp4qU2BS2ImLgBV6Ku/jaDrNlMxYqtzZhyinpcG/S
	 PAk6m/lCcRHf56m/P7s4W3cIZa/EPLaURZRGk78hO/MPvdpTesxz7nr9AwAOj66QHYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727755;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j0MjiVmjB6s8nK+/tRv2voeIFBEQedQ7F4TrCr7WL7g=;
	b=crHPD/q+ETKR8AW7jwvd5w6ra1WQdj9FX/e73QJyTSrjMQN8beMrGWY4MD+24fwbMVAU
	 eOFEecV2C9fEnLnLXeCXF4QokykO+VVVqbmcvu4BwfTYMX42fGQ8v3WsoovseaDVxOcln
	 dGd2kGuu7T2BVM8Smtsz3yJEIPYrKRexEGyDktC14shdlfa4miL1nsgEq1efptQFauEy5
	 O/pYXC/aZ68jt7K3Dl+n5TUuDt6GMWkhZ3EVQV36m7BGNfKWkzlPzySsWqXWZQCiT+gcU
	 a9oA5UhxXyIYeiKWAIZQHfny8i35KynQHknInug9/aBra70F34f90GZCG8oKpV9UL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuL0zdQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A50C606A32F;
	Sun, 20 Dec 2026 00:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuL0zdQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B1C1F000D9;
	Sun, 20 Dec 2026 00:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727754;
	bh=j0MjiVmjB6s8nK+/tRv2voeIFBEQedQ7F4TrCr7WL7g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OuL0zdQUbAqueZaKXMnkSP9vObCYyMXkTwLnd2ToVGzAhKAs8SxH25T2NoKXSGagy
	 sSH3wnyD+SZqp3XtPfc9SZWN0XkepmE9Drhu5e/jBo0taQvpGsendKX60wuP9OpJE9
	 OYSAkUWqE7TSkO02w8JFGRhxI+O5WDx9HvcIIr4OLteBZppnqJCtBv6QfxuYnrcEsF
	 U48zZb8Z1o7sp71nWK8+GX79RcbxHIxS2cjD7Y+JKG/QINGwVALaZHxPyph/V4GDow
	 Z3B5YDRXaPhh27utOU+TnjBX8wCoOephFLCyB06gwUBdvmxjQ2QksLIO8Pw7KiOLhB
	 dPIclXJYGDtWQ==
Subject: Re: [PATCH net-next v10 1/4] net: stmmac: Add DW25GMAC support in
 stmmac core driver
From: netdev-bot+sashiko@kernel.org
To: jitendra.vegiraju@broadcom.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, richardcochran@gmail.com, linux@armlinux.org.uk,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-kernel@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com,
 bpf@vger.kernel.org, horms@kernel.org, florian.fainelli@broadcom.com,
 quic_abchauha@quicinc.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com
Date: Sun, 20 Dec 2026 00:49:13 +0000
Message-ID: <179772775300.3147.15082370627754558042@kernel.org>
In-Reply-To: <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 6 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The TX channel init callback can sleep in hard-IRQ context.
- [High] A 25G link on DW25GMAC programs the MAC speed-select field for
  10G.
- [Medium] The descriptor ring base is skipped when an indirect access
  times out, but the channel is still started.
- [Medium] rd_dma_ch_ind() and wr_dma_ch_ind() (dw25gmac.c:24-58) run a
  multi-step sequence on one global register pair,…
- [Medium] This patch changes stmmac_phylink_setup()
  (stmmac_main.c:1499-1508) for every stmmac device.
- [Medium] dw25gmac_setup() (dwxgmac2_core.c:1579-1597) does not set
  mac->num_vlan, and the new dwxgmac2_common_setup() helper does not…
- [Medium] dw25gmac_dma_init() (dw25gmac.c:60-104) replaces
  dwxgmac2_dma_init() for DW25GMAC but ignores dma_cfg->multi_msi_en.
- [Medium] dw25gmac_dma_init() (dw25gmac.c:83-103) programs every PDMA's
  TXPBL and RXPBL from dma_cfg->pbl only (lines 90 and 101:…
- [Low] dw25gmac_get_hw_feature() calls dwxgmac2_get_hw_feature(), which
  sets dma_cap->mbps_10_100 = 1 whenever GMIISEL is set and…
- [Low] net: stmmac: int* mismatch in rd_dma_ch_ind() and pr_err() format
  bugs

--

net: stmmac: Add DW25GMAC support in stmmac core driver

This commit adds DW25GMAC (device id 0x55) support to the stmmac core.
It adds dw25gmac400_dma_ops, which programs the Hyper-DMA PDMAs through
an indirect register window and maps each VDMA to one TC and one PDMA.
It also adds dw25gmac_setup(), and it changes stmmac_phylink_setup() to
use a secondary software node fwnode on ACPI platforms.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c
> new file mode 100644
> index 0000000000000..e5485aec84486
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c

[ ... ]

> +static int rd_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, int *value)
> +{
> +	u32 reg_val = 0;
> +	int ret;
> +
> +	reg_val |= FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |= FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |= XXVGMAC_CMD_TYPE | XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);
> +	ret = readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL, reg_val,
> +				 !(reg_val & XXVGMAC_OB), 100, 10000);

[Severity: Low]
rd_dma_ch_ind() takes int *value, but all six callers in this file
pass &value where value is a u32. The data stored through the pointer
is also a u32 from readl(ioaddr + XXVGMAC_DMA_CH_IND_DATA). The default
build hides the mismatch because of -Wno-pointer-sign, but stricter
warning settings and static analyzers will flag it.

Could the parameter be u32 *value instead?

The pr_err() calls in rd_dma_ch_ind() and wr_dma_ch_ind() have two
smaller problems:

- Neither message ends with a newline, so a timeout message can be
  joined to whatever the kernel prints next.
- Both print the u32 channel with %d rather than %u.

While touching these, "timedout" would read better as "timed out".

[Severity: High]
Can this sleep in hard-IRQ context? With a sleep_us of 100,
readl_poll_timeout() calls might_sleep_if() and usleep_range() between
polls.

dw25gmac_dma_init_tx_chan() calls rd_dma_ch_ind() or wr_dma_ch_ind() up
to four times. It is reached from the TX error path in interrupt
context:

stmmac_msi_intr_tx() / stmmac_dma_interrupt()
  stmmac_tx_err()
    stmmac_init_tx_chan()
      dw25gmac_dma_init_tx_chan()
        rd_dma_ch_ind()
          readl_poll_timeout(..., 100, 10000)

dwxgmac2_dma_interrupt() returns tx_hard_error on XGMAC_FBE or
XGMAC_TPS. A TX fatal bus error on this core would therefore trigger
"BUG: sleeping function called from invalid context". If OB is not
clear on the first read, it would also trigger "scheduling while
atomic".

The BCM8958x glue later in the series sets STMMAC_FLAG_MULTI_MSI_EN, so
stmmac_msi_intr_tx() is the path used there. dwxgmac2_dma_init_tx_chan()
only uses plain readl() and writel().

Would readl_poll_timeout_atomic() be more appropriate here?

> +	if (ret) {
> +		pr_err("dw25gmac indirect read timedout on channel %d", channel);
> +		return ret;
> +	}
> +	*value = readl(ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	return ret;
> +}
> +
> +static int wr_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, u32 val)
> +{
> +	u32 reg_val = 0;
> +	int ret;
> +
> +	writel(val, ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	reg_val |= FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |= FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |= XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);

[Severity: Medium]
Does anything serialize access to XXVGMAC_DMA_CH_IND_CONTROL and
XXVGMAC_DMA_CH_IND_DATA? They form one global register pair, and the
sequence here is to write DATA, then write CONTROL, then poll.

The per-channel callers can run at the same time. One case is
stmmac_msi_intr_tx() for two channels on different CPUs, both calling
stmmac_tx_err(). Another is stmmac_enable_tx_queue() during XSK pool
setup racing a TX error IRQ on another channel:

CPU0 (chan A)                      CPU1 (chan B)
writel(valA, ..._IND_DATA)
                                   writel(valB, ..._IND_DATA)
writel(ctrl A, ..._IND_CONTROL)

Wouldn't valB then be committed into channel A's TXEXTCFG or
TXDESCCTRL?

rd_dma_ch_ind() has the same window between the CONTROL write and the
DATA read. A spinlock here would also need the non-sleeping poll
mentioned above.

[ ... ]

> +void dw25gmac_dma_init(void __iomem *ioaddr,
> +		       struct stmmac_dma_cfg *dma_cfg)
> +{

[ ... ]

> +	value = readl(ioaddr + XGMAC_DMA_SYSBUS_MODE);
> +	value &= ~(XGMAC_AAL | XGMAC_EAME);
> +	if (dma_cfg->aal)
> +		value |= XGMAC_AAL;
> +	if (dma_cfg->eame)
> +		value |= XGMAC_EAME;
> +	writel(value, ioaddr + XGMAC_DMA_SYSBUS_MODE);

[Severity: Medium]
dw25gmac_dma_init() replaces dwxgmac2_dma_init() but never checks
dma_cfg->multi_msi_en. The XGMAC version does:

dwxgmac2_dma_init() {
	if (dma_cfg->multi_msi_en) {
		value = readl(ioaddr + XGMAC_DMA_MODE);
		value = u32_replace_bits(value, XGMAC_INTM_MODE1,
					 XGMAC_INTM_MASK);
	...
}

The BCM8958x glue later in the series sets STMMAC_FLAG_MULTI_MSI_EN.
Won't XGMAC_DMA_MODE.INTM then stay at its reset value? The reused
dwxgmac2 interrupt code and the per-channel MSI handlers expect INTM
mode 1.

> +
> +	/* Get PDMA counts from HW */

[ ... ]

> +	for (i = 0; i < tx_pdmas; i++) {
> +		ret = rd_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, &value);
> +		if (ret)
> +			continue;
> +		value &= ~(XXVGMAC_TXPBL | XXVGMAC_TPBLX8_MODE);
> +		if (dma_cfg->pblx8)
> +			value |= XXVGMAC_TPBLX8_MODE;
> +		value |= FIELD_PREP(XXVGMAC_TXPBL, dma_cfg->pbl);

[Severity: Medium]
Should this use dma_cfg->txpbl, and dma_cfg->rxpbl in the RX loop
below? struct stmmac_dma_cfg says a non-zero txpbl or rxpbl overrides
pbl, and the XGMAC peers do:

	u32 txpbl = dma_cfg->txpbl ?: dma_cfg->pbl;

As written, a platform that sets snps,txpbl or snps,rxpbl gets a
different burst size on DW25GMAC than it asked for.

dw25gmac400_dma_ops also keeps .init_chan = dwxgmac2_dma_init_chan. That
function still ORs XGMAC_PBLx8 (bit 16) into the per-VDMA
XGMAC_DMA_CH_CONTROL register. On this core PBLx8 has moved to
XXVGMAC_TPBLX8_MODE and XXVGMAC_RPBLX8_MODE.

Is setting bit 16 of DMA_CH_CONTROL still valid on this core?

> +		wr_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, value);
> +	}

[ ... ]

> +void dw25gmac_dma_init_tx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan)
> +{

[ ... ]

> +	/* Descriptor cache size and prefetch threshold size */
> +	ret = rd_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, &value);
> +	if (ret)
> +		return;

[ ... ]

> +	writel(upper_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(chan));
> +	writel(lower_32_bits(dma_addr),
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(chan));
> +}

[Severity: Medium]
If any of the indirect accesses time out, this function returns before
it writes XGMAC_DMA_CH_TxDESC_HADDR/LADDR. The callback returns void, so
callers such as stmmac_tx_err() and stmmac_enable_tx_queue() still call
stmmac_start_tx_dma().

Consider a ring that was reallocated by an XSK pool swap, or reset after
a TX error. Wouldn't the VDMA then fetch descriptors from the previous
ring's bus address, which may already be freed or unmapped?

dw25gmac_dma_init_rx_chan() has the same pattern for
RxDESC_HADDR/LADDR. dw25gmac_dma_init() also ignores wr_dma_ch_ind()
failures, which can leave a PDMA at its reset PBL.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d458bb177bba5..5774b7064b641 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -1557,30 +1571,37 @@ int dwxgmac2_setup(struct stmmac_priv *priv)
>  	mac->link.xgmii.speed10000 = XGMAC_CONFIG_SS_10000;
>  	mac->link.speed_mask = XGMAC_CONFIG_SS_MASK;
>  
> -	mac->mii.addr = XGMAC_MDIO_ADDR;
> -	mac->mii.data = XGMAC_MDIO_DATA;
> -	mac->mii.addr_mask = GENMASK_U32(20, 16);
> -	mac->mii.reg_mask = GENMASK_U32(15, 0);
> -	mac->mii.clk_csr_mask = GENMASK_U32(21, 19);
>  	mac->num_vlan = stmmac_get_num_vlan(priv->ioaddr);
>  
>  	return 0;
>  }
>  
> -int dwxlgmac2_setup(struct stmmac_priv *priv)
> +int dw25gmac_setup(struct stmmac_priv *priv)
>  {
>  	struct mac_device_info *mac = priv->hw;

[ ... ]

> +	mac->link.caps = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +			 MAC_1000FD | MAC_2500FD | MAC_5000FD |
> +			 MAC_10000FD | MAC_25000FD;
> +	mac->link.duplex = 0;
> +	mac->link.speed1000 = XGMAC_CONFIG_SS_1000_GMII;
> +	mac->link.speed2500 = XGMAC_CONFIG_SS_2500_GMII;
> +	mac->link.xgmii.speed2500 = XGMAC_CONFIG_SS_2500;
> +	mac->link.xgmii.speed5000 = XGMAC_CONFIG_SS_5000;
> +	mac->link.xgmii.speed10000 = XGMAC_CONFIG_SS_10000;
> +	mac->link.xgmii.speed25000 = XGMAC_CONFIG_SS_25000;

[Severity: High]
Does anything read link.xgmii.speed25000? The only SPEED_25000 user
appears to be stmmac_mac_link_up(), and it reads the xlgmii field:

stmmac_mac_link_up() {
	...
	case SPEED_25000:
		ctrl |= priv->hw->link.xlgmii.speed25000;
		break;
	...
}

dw25gmac_setup() never sets xlgmii.speed25000, so it is still zero from
the allocation. ctrl already has the speed_mask bits cleared.

Wouldn't a 25G link then leave SS at 0b000, which is
XGMAC_CONFIG_SS_10000?

> +	mac->link.speed_mask = XGMAC_CONFIG_SS_MASK;
>  
> -	if (mac->multicast_filter_bins)
> -		mac->mcast_bits_log2 = ilog2(mac->multicast_filter_bins);
> +	return 0;
> +}

[Severity: Medium]
dwxgmac2_setup() sets mac->num_vlan = stmmac_get_num_vlan(priv->ioaddr),
but neither dw25gmac_setup() nor dwxgmac2_common_setup() does. Is that
intended?

With hw->num_vlan left at zero, stmmac_vlan_rx_add_vid() and
stmmac_vlan_rx_kill_vid() skip the hardware VLAN tag filters:

	if (priv->hw->num_vlan) {
		ret = stmmac_add_hw_vlan_rx_fltr(priv, ndev, priv->hw, proto, vid);

As a result, VLAN filtering falls back to the hash only. The BCM8958x
glue later in the series sets num_vlan = 32 in its own brcm_mac_setup(),
but the generic dw25gmac_setup() path still does not set it.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> index 0a6e82a155c0e..078e7c1c58ca8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c

[ ... ]

> @@ -480,6 +481,26 @@ static int dwxgmac2_get_hw_feature(void __iomem *ioaddr,
>  	return 0;
>  }
>  
> +static int dw25gmac_get_hw_feature(void __iomem *ioaddr,
> +				   struct dma_features *dma_cap)
> +{
> +	u32 hw_cap;
> +	int ret;
> +
> +	ret = dwxgmac2_get_hw_feature(ioaddr, dma_cap);

[Severity: Low]
dwxgmac2_get_hw_feature() contains an XGMAC-specific version check:

	if (dma_cap->mbps_1000 && priv->synopsys_id >= DWXGMAC_CORE_2_20)
		dma_cap->mbps_10_100 = 1;

DW25GMAC_CORE_4_00 (0x40) always passes this check, so mbps_10_100 gets
set. dw25gmac_setup() leaves MAC_10 and MAC_100 out of link.caps, which
means debugfs reports 10/100 support that phylink does not advertise.

Should dw25gmac_get_hw_feature() clear mbps_10_100?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..7892439cd08d3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -1494,7 +1496,14 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
>  			config->wol_mac_support |= WAKE_MAGIC;
>  	}
>  
> -	phylink = phylink_create(config, dev_fwnode(priv->device),
> +	/* On platforms supporting acpi, when a software node is added
> +	 * to describe fixed-link node, the software node becomes
> +	 * secondary node to acpi fwnode.
> +	 */
> +	fwnode = dev_fwnode(priv->device);
> +	if (is_acpi_device_node(fwnode) && is_software_node(fwnode->secondary))
> +		fwnode = fwnode->secondary;

[Severity: Medium]
This changes the fwnode given to phylink for every ACPI-enumerated
stmmac device that has a secondary software node, not only DW25GMAC.
The commit message does not mention it. Could this be split out, or at
least described in the changelog?

phylink now reads managed, phy-mode, fixed-link and sfp only from the
software node. Other consumers still use the primary node:

stmmac_mdio_register() {
	fwnode = dev_fwnode(priv->device);
	if (fwnode) {
		fixed_node = fwnode_get_named_child_node(fwnode, "fixed-link");
	...
}

fwnode_get_named_child_node() does not fall back to the secondary node,
and stmmac_init_phy() also uses the primary node for the PHY lookup.

Consider a glue driver that provides mdio_bus_data and puts a fixed-link
in a secondary software node. Wouldn't it still scan for a PHY and fail
with "No PHY found"?

> +	phylink = phylink_create(config, fwnode,
>  				 priv->plat->phy_interface,
>  				 &stmmac_phylink_mac_ops);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015600.162555-1-jitendra.vegiraju%40broadcom.com
