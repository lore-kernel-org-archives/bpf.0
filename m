Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645382;
	b=qPVQIpoirMH8Ub3LMaWukWOjJfWB6ppE5XLHhIYg6M1r8Kji6FHEMej/lUvR/eooZe5m
	 qxtXV+1aaOs15YYNCsJP4jJg88PMegY4CjWkTE44AfhcjdDIbM9Gfrxp1jDUpTBM2d8NK
	 M4bKpV+ikeIuO3fRNZ98fvzTBzk/AwUi/KzE2yHbMZv1KUFL05i/XIltrnsM0EEVixk5H
	 51lP3b0kVkTxLsF8ld7GEE0uRs3vH/ajCOELmcu+MDzynel3uMHClkNrObKVAy/pEHHwq
	 7Gja3ngUhg4E7hUm2b6fLBXENqmhohZKp5Fc1Sqfjzsnlc6jg5Bd4KhjYfV19njElEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Eki3weyiZuYsDZ8twidxBNBPaI5ADJOb91bHRClJRU=;
	b=CGuSrJuDBgykRoplqMUa7Bc3TzT5X5CtXEuz0neDYMF3tFfhX9zxAvECSRc+u6AA4gxj
	 4eH7h5K66OfdV42NfiplAOIkgDxNvr7hqHCo3aQKCJVYmD3S7ood5zsmISV9OKzt7pcTu
	 Ol5WG9H2CEmHA+tv1icDEpN1AuyTolW5U7gpvC+KFscapjj5HiVMpzQ+tpesYprpKhdBc
	 MIM00u+naUHaQg1t2OHywyteYrTOcT98iOQFzkYtq1LJc7TAHOeSmNOuuJ7wtfM4fGGkV
	 CyGGxqH+NdH93X2amGkai+10MOm0ybBUp0dTR7Xi4fVfHIJ8s6zL9thkAeSZbK/t9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8XKKTEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1930C606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8XKKTEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D3C1F000D9;
	Sat, 19 Dec 2026 01:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645381;
	bh=/Eki3weyiZuYsDZ8twidxBNBPaI5ADJOb91bHRClJRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i8XKKTEW5VNKexfpkuzADACdxc3ybFrFzUQBvreYJD2EslTklrwMVTgzOkunGhnSs
	 8yIngbYELmouYKmNv4sPHHQmc/P7xHRf4Hi4iAB/JtYcRFx74mHDz9tZnaGWwdlIw7
	 elx+1hJa9G6jUuXCEJr4Tl0cU0oi9L64G7E55ltYLfuyxnFJTCeeWpLSVJXH5Fgz0q
	 KTcWx/pTBf1sQR2AUP534uYC7yDdBj9XCGoNUukbQx2cwMZ3IK1zpHXPmhdN83i4ty
	 uG4NNh1L7BuikAyqRNQtYnIwy1qmViwZGEnvOFV0HSu4QFzFhKl+wIacZCllMHNkWR
	 LtxgHe+sc3hKw==
Message-ID: <sashiko-outbox-278898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 1/4] net: stmmac: Add DW25GMAC support in
 stmmac core driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
 <20261218015600.162555-2-jitendra.vegiraju@broadcom.com>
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
Date: Sat, 19 Dec 2026 01:56:21 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] net: stmmac: sleep in hard-IRQ via readl_poll_timeout() in
  dw25gmac.c
- [High] net: stmmac: dw25gmac_dma_init() omits multi-MSI INTM_MODE1
  setup
- [High] net: stmmac: dw25gmac_setup() sets unused xgmii.speed25000
  field
- [Medium] net: stmmac: unsynchronized indirect DMA register access in
  dw25gmac.c
- [Medium] net: stmmac: early return skips DMA ring address setup in
  dw25gmac.c
- [Medium] net: stmmac: dw25gmac_dma_init() ignores dma_cfg->txpbl and
  rxpbl
- [Medium] net: stmmac: dw25gmac_setup() omits mac->num_vlan
  initialization
- [Medium] stmmac: dw25gmac400_dma_ops writes incompatible XGMAC2
  DMA/EDMA registers
- [Medium] stmmac: unchecked chan-to-TC mapping and mbps_10_100 flag on
  DW25GMAC
- [Medium] stmmac: undisclosed ACPI fwnode->secondary override in
  stmmac_phylink_setup()
- [Low] net: stmmac: int* mismatch in rd_dma_ch_ind() and pr_err()
  format bugs
- [Low] net: stmmac: dw25gmac_get_hw_feature() falsely sets mbps_10_100
--

commit aacf22ee85c881d9b0685590222cd36db60de9a6
Author: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>

net: stmmac: Add DW25GMAC support in stmmac core driver

This patch adds core driver support for Synopsys DW25GMAC, introducing
dw25gmac400_dma_ops with indirect Hyper-DMA register helpers, a
dw25gmac_setup() callback, and an ACPI secondary software-node lookup in
stmmac_phylink_setup().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c b/drivers/net=
/ethernet/stmicro/stmmac/dw25gmac.c
> new file mode 100644
> index 0000000000000..e5485aec84486
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c

[ ... ]

> +static int rd_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, int=
 *value)
> +{
> +	u32 reg_val =3D 0;
> +	int ret;
> +
> +	reg_val |=3D FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |=3D FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |=3D XXVGMAC_CMD_TYPE | XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);
> +	ret =3D readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL, reg_val,
> +				 !(reg_val & XXVGMAC_OB), 100, 10000);
> +	if (ret) {
> +		pr_err("dw25gmac indirect read timedout on channel %d", channel);
> +		return ret;
> +	}
> +	*value =3D readl(ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	return ret;
> +}
> +
> +static int wr_dma_ch_ind(void __iomem *ioaddr, u8 mode, u32 channel, u32=
 val)
> +{
> +	u32 reg_val =3D 0;
> +	int ret;
> +
> +	writel(val, ioaddr + XXVGMAC_DMA_CH_IND_DATA);
> +	reg_val |=3D FIELD_PREP(XXVGMAC_MODE_SELECT, mode);
> +	reg_val |=3D FIELD_PREP(XXVGMAC_ADDR_OFFSET, channel);
> +	reg_val |=3D XXVGMAC_OB;
> +	writel(reg_val, ioaddr + XXVGMAC_DMA_CH_IND_CONTROL);
> +	ret =3D readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL, reg_val,
> +				 !(reg_val & XXVGMAC_OB), 100, 10000);
> +	if (ret)
> +		pr_err("dw25gmac indirect write timedout on channel %d", channel);
> +	return ret;
> +}

[Severity: High]
Can readl_poll_timeout() sleep in hard-IRQ context here?

Both rd_dma_ch_ind() and wr_dma_ch_ind() are called from
dw25gmac_dma_init_tx_chan(), which is reached directly from hard-IRQ
handlers on a TX DMA error:

  stmmac_dma_interrupt() / stmmac_msi_intr_tx()
    -> stmmac_tx_err()
      -> stmmac_init_tx_chan()
        -> dw25gmac_dma_init_tx_chan()
          -> rd_dma_ch_ind() / wr_dma_ch_ind()
            -> readl_poll_timeout(..., 100, 10000)

With a non-zero sleep interval, readl_poll_timeout() calls might_sleep()
and usleep_range(), causing a scheduling-while-atomic bug or deadlock
whenever a TX hard error occurs.  Using readl_poll_timeout_atomic() avoids
sleeping in IRQ context.

[Severity: Medium]
What serializes concurrent access to XXVGMAC_DMA_CH_IND_CONTROL and
XXVGMAC_DMA_CH_IND_DATA?

These two registers are shared across all DMA channels.  With multi-MSI
enabled, per-channel TX IRQs can run concurrently on different CPUs, and
single-queue AF_XDP reconfiguration leaves other queues active with IRQs
enabled:

CPU0 (stmmac_xdp_enable_pool)       CPU1 (<hardirq> stmmac_msi_intr_tx)
dw25gmac_dma_init_rx_chan()
  wr_dma_ch_ind(MODE_RXDESCCTRL)
    writel(val0, IND_DATA)
                                    stmmac_tx_err()
                                      dw25gmac_dma_init_tx_chan()
                                        wr_dma_ch_ind(MODE_TXDESCCTRL)
                                          writel(val1, IND_DATA)
    writel(ctrl0 | OB, IND_CONTROL)   <-- writes val1 to RXDESCCTRL
                                          writel(ctrl1 | OB, IND_CONTROL)

Interleaved accesses can silently corrupt descriptor-cache or TC-mapping
registers on the wrong channel, or cause spurious timeouts.  These indirect
helpers need an IRQ-safe per-device spinlock around the register pair.

[Severity: Low]
Should rd_dma_ch_ind() take u32 *value instead of int *value?  All callers
pass a u32 * for a 32-bit unsigned register value.

Also, both pr_err() calls omit a trailing newline and print u32 channel
with %d instead of %u.

[ ... ]

> +void dw25gmac_dma_init(void __iomem *ioaddr,
> +		       struct stmmac_dma_cfg *dma_cfg)
> +{
> +	u32 tx_pdmas, rx_pdmas;
> +	u32 hw_cap;
> +	u32 value;
> +	int ret;
> +	u32 i;
> +
> +	value =3D readl(ioaddr + XGMAC_DMA_SYSBUS_MODE);
> +	value &=3D ~(XGMAC_AAL | XGMAC_EAME);
> +	if (dma_cfg->aal)
> +		value |=3D XGMAC_AAL;
> +	if (dma_cfg->eame)
> +		value |=3D XGMAC_EAME;
> +	writel(value, ioaddr + XGMAC_DMA_SYSBUS_MODE);

[Severity: High]
Does dw25gmac_dma_init() omit setting XGMAC_INTM_MODE1 in XGMAC_DMA_MODE
when dma_cfg->multi_msi_en is set?

Unlike dwxgmac2_dma_init(), this leaves INTM at mode 0 after DMA reset, so
every DMA completion also asserts the common MAC interrupt where
stmmac_mac_interrupt() returns IRQ_NONE.  Under traffic with multi-MSI
enabled, this causes an IRQ_NONE storm until the kernel disables the common
MAC IRQ.

[ ... ]

> +	/* Initialize all PDMAs with burst length fields */
> +	for (i =3D 0; i < tx_pdmas; i++) {
> +		ret =3D rd_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, &value);
> +		if (ret)
> +			continue;
> +		value &=3D ~(XXVGMAC_TXPBL | XXVGMAC_TPBLX8_MODE);
> +		if (dma_cfg->pblx8)
> +			value |=3D XXVGMAC_TPBLX8_MODE;
> +		value |=3D FIELD_PREP(XXVGMAC_TXPBL, dma_cfg->pbl);
> +		wr_dma_ch_ind(ioaddr, MODE_TXEXTCFG, i, value);
> +	}
> +
> +	for (i =3D 0; i < rx_pdmas; i++) {
> +		ret =3D rd_dma_ch_ind(ioaddr, MODE_RXEXTCFG, i, &value);
> +		if (ret)
> +			continue;
> +		value &=3D ~(XXVGMAC_RXPBL | XXVGMAC_RPBLX8_MODE);
> +		if (dma_cfg->pblx8)
> +			value |=3D XXVGMAC_RPBLX8_MODE;
> +		value |=3D FIELD_PREP(XXVGMAC_RXPBL, dma_cfg->pbl);
> +		wr_dma_ch_ind(ioaddr, MODE_RXEXTCFG, i, value);
> +	}

[Severity: Medium]
Should these loops use dma_cfg->txpbl ?: dma_cfg->pbl and
dma_cfg->rxpbl ?: dma_cfg->pbl instead of dma_cfg->pbl directly?

struct stmmac_dma_cfg documents that txpbl and rxpbl override pbl when
non-zero, and stmmac_set_gso_features() checks dma_cfg->txpbl ?: dma_cfg->p=
bl
to decide whether TSO can be enabled.  Ignoring txpbl/rxpbl can leave
hardware programmed with a burst limit below 4 even when TSO is enabled.

> +}
> +
> +void dw25gmac_dma_init_tx_chan(struct stmmac_priv *priv,
> +			       void __iomem *ioaddr,
> +			       struct stmmac_dma_cfg *dma_cfg,
> +			       dma_addr_t dma_addr, u32 chan)
> +{
> +	u32 value;
> +	int ret;
> +	u32 tc;
> +
> +	/* Descriptor cache size and prefetch threshold size */
> +	ret =3D rd_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, &value);
> +	if (ret)
> +		return;
> +	value &=3D ~XXVGMAC_TXDCSZ;
> +	value |=3D FIELD_PREP(XXVGMAC_TXDCSZ,
> +			    XXVGMAC_TXDCSZ_256BYTES);
> +	value &=3D ~XXVGMAC_TDPS;
> +	value |=3D FIELD_PREP(XXVGMAC_TDPS, XXVGMAC_TDPS_HALF);
> +	ret =3D wr_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, value);
> +	if (ret)
> +		return;

[Severity: Medium]
If an indirect register access times out here (or in
dw25gmac_dma_init_rx_chan()), returning early skips writing
XGMAC_DMA_CH_TxDESC_HADDR and TxDESC_LADDR (or RxDESC_HADDR and
RxDESC_LADDR).

Because init_tx_chan and init_rx_chan return void, callers such as
stmmac_enable_tx_queue() and stmmac_enable_rx_queue() still start DMA right
after freeing the previous coherent ring during XDP reconfiguration, which
leaves the hardware reading or writing freed DMA memory.

> +	/* Use one-to-one mapping between VDMA, TC, and PDMA. */
> +	tc =3D chan;
> +
> +	/* 1-to-1 PDMA to TC mapping */
> +	ret =3D rd_dma_ch_ind(ioaddr, MODE_TXEXTCFG, chan, &value);
> +	if (ret)
> +		return;
> +	value &=3D ~XXVGMAC_TP2TCMP;
> +	value |=3D FIELD_PREP(XXVGMAC_TP2TCMP, tc);
> +	ret =3D wr_dma_ch_ind(ioaddr, MODE_TXEXTCFG, chan, value);
> +	if (ret)
> +		return;
> +
> +	/* 1-to-1 VDMA to TC mapping */
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value &=3D ~XXVGMAC_TVDMA2TCMP;
> +	value |=3D FIELD_PREP(XXVGMAC_TVDMA2TCMP, tc);
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));

[Severity: Medium]
Can chan exceed priv->dma_cap.numtc or the 3-bit width of XXVGMAC_TP2TCMP
and XXVGMAC_TVDMA2TCMP (and the RX equivalents in
dw25gmac_dma_init_rx_chan())?

stmmac_hw_init() only clamps tx_queues_to_use and rx_queues_to_use against
dma_cap.number_{tx,rx}_queues (up to 16), not against dma_cap.numtc or the
decoded VDMA channel count.  When a controller exposes fewer traffic
classes than queues or more than 8 queues, this writes invalid or
truncated TC indices and breaks DMA-to-TC routing.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index d458bb177bba5..5774b7064b641 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> -int dwxlgmac2_setup(struct stmmac_priv *priv)
> +int dw25gmac_setup(struct stmmac_priv *priv)
>  {
>  	struct mac_device_info *mac =3D priv->hw;
> =20
> -	dev_info(priv->device, "\tXLGMAC\n");
> +	dwxgmac2_common_setup(priv, "DW25GMAC");
> =20
> -	priv->dev->priv_flags |=3D IFF_UNICAST_FLT;
> -	mac->pcsr =3D priv->ioaddr;
> -	mac->multicast_filter_bins =3D priv->plat->multicast_filter_bins;
> -	mac->unicast_filter_entries =3D priv->plat->unicast_filter_entries;
> -	mac->mcast_bits_log2 =3D 0;
> +	mac->link.caps =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +			 MAC_1000FD | MAC_2500FD | MAC_5000FD |
> +			 MAC_10000FD | MAC_25000FD;
> +	mac->link.duplex =3D 0;
> +	mac->link.speed1000 =3D XGMAC_CONFIG_SS_1000_GMII;
> +	mac->link.speed2500 =3D XGMAC_CONFIG_SS_2500_GMII;
> +	mac->link.xgmii.speed2500 =3D XGMAC_CONFIG_SS_2500;
> +	mac->link.xgmii.speed5000 =3D XGMAC_CONFIG_SS_5000;
> +	mac->link.xgmii.speed10000 =3D XGMAC_CONFIG_SS_10000;
> +	mac->link.xgmii.speed25000 =3D XGMAC_CONFIG_SS_25000;
> +	mac->link.speed_mask =3D XGMAC_CONFIG_SS_MASK;
> =20
> -	if (mac->multicast_filter_bins)
> -		mac->mcast_bits_log2 =3D ilog2(mac->multicast_filter_bins);
> +	return 0;
> +}

[Severity: High]
Does setting mac->link.xgmii.speed25000 leave 25 Gbps links programmed at
10 Gbps?

The new xgmii.speed25000 field in struct mac_link is never read anywhere.
stmmac_mac_link_up() handles SPEED_25000 using
priv->hw->link.xlgmii.speed25000, which remains 0 here, and 0 is
XGMAC_CONFIG_SS_10000 in XGMAC_TX_CONFIG.  Setting
mac->link.xlgmii.speed25000 =3D XGMAC_CONFIG_SS_25000 (and dropping the
unused xgmii.speed25000 field) avoids misprogramming 25 Gbps links.

[Severity: Medium]
Should dw25gmac_setup() also initialize mac->num_vlan =3D
stmmac_get_num_vlan(priv->ioaddr), as dwxgmac2_setup() does?

Leaving mac->num_vlan at 0 causes stmmac_vlan_rx_add_vid(),
stmmac_vlan_rx_kill_vid(), and stmmac_vlan_restore() to skip programming
hardware VLAN RX filters.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers=
/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> index 0a6e82a155c0e..078e7c1c58ca8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c

[ ... ]

> +static int dw25gmac_get_hw_feature(void __iomem *ioaddr,
> +				   struct dma_features *dma_cap)
> +{
> +	u32 hw_cap;
> +	int ret;
> +
> +	ret =3D dwxgmac2_get_hw_feature(ioaddr, dma_cap);

[Severity: Low]
Does calling dwxgmac2_get_hw_feature() falsely set dma_cap->mbps_10_100
on DW25GMAC?

dwxgmac2_get_hw_feature() sets mbps_10_100 =3D 1 whenever mbps_1000 is set
and priv->synopsys_id >=3D DWXGMAC_CORE_2_20 (0x22), which matches
DW25GMAC_CORE_4_00 (0x40).  Since dw25gmac_setup() does not support 10/100
Mbps, debugfs stmmac_dma_cap_show() will misreport 10/100 Mbps support.

[ ... ]

> +const struct stmmac_dma_ops dw25gmac400_dma_ops =3D {
> +	.reset =3D dwxgmac2_dma_reset,
> +	.init =3D dw25gmac_dma_init,
> +	.init_chan =3D dwxgmac2_dma_init_chan,
> +	.init_rx_chan =3D dw25gmac_dma_init_rx_chan,
> +	.init_tx_chan =3D dw25gmac_dma_init_tx_chan,
> +	.axi =3D dwxgmac2_dma_axi,

[Severity: Medium]
Are dwxgmac2_dma_init_chan and dwxgmac2_dma_axi compatible with DW25GMAC
HDMA registers?

dwxgmac2_dma_init_chan() sets XGMAC_PBLx8 (BIT(16)) in
XGMAC_DMA_CH_CONTROL(chan) even though DW25GMAC configures PBLx8 per PDMA
through indirect MODE_TXEXTCFG and MODE_RXEXTCFG.  Likewise,
dwxgmac2_dma_axi() writes 0x3fffffff to legacy global XGMAC_TX_EDMA_CTRL
and XGMAC_RX_EDMA_CTRL even though DW25GMAC configures TDPS and RDPS per
channel via indirect MODE_TXDESCCTRL and MODE_RXDESCCTRL, risking writes to
reserved or repurposed register bits.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..7892439cd08d3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

> @@ -1494,7 +1496,14 @@ static int stmmac_phylink_setup(struct stmmac_priv=
 *priv)
>  			config->wol_mac_support |=3D WAKE_MAGIC;
>  	}
> =20
> -	phylink =3D phylink_create(config, dev_fwnode(priv->device),
> +	/* On platforms supporting acpi, when a software node is added
> +	 * to describe fixed-link node, the software node becomes
> +	 * secondary node to acpi fwnode.
> +	 */
> +	fwnode =3D dev_fwnode(priv->device);
> +	if (is_acpi_device_node(fwnode) && is_software_node(fwnode->secondary))
> +		fwnode =3D fwnode->secondary;
> +	phylink =3D phylink_create(config, fwnode,
>  				 priv->plat->phy_interface,
>  				 &stmmac_phylink_mac_ops);
>  	if (IS_ERR(phylink))

[Severity: Medium]
Can unconditionally replacing fwnode with fwnode->secondary hide primary
ACPI properties from phylink_create()?

If any ACPI stmmac device attaches a secondary software node for unrelated
properties, discarding the primary ACPI node prevents phylink_create() from
seeing managed, sfp, or fixed-link properties defined in ACPI.  This
workaround also leaves stmmac_mdio_register() inconsistent because it still
queries the primary fwnode for fixed-link, and the change is not mentioned
in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015600.1625=
55-1-jitendra.vegiraju@broadcom.com?part=3D1
