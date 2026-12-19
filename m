Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645382;
	b=2CwZDlxDcDyu9YBviG2exal8gqXLrscq80iaFPLJEN0iiE04lGSvfL+x0Es/YrUprrWG
	 /bz8c1ORX9Ezh3BGRbD9/94o7B7+OqI8E5TzwFWf4Oj4usWS55DAMEcmWiB3fGf5Ld7xI
	 +VQN7exhTTEM89Que/ZtYGC6pf/bp5haVbv8beYNbIrIO419FUwx4W0F17x0+xFxJ73Sg
	 qy8lYBwKfozfeDgzfpTzqfKqgZG33zuzPMarJ1gJIZIhrtCiCef7WX8FKIbe7Mko1+6SV
	 RXOtMDyI3BzfjZTonETacHTlwb9QT0pMUf9yVsFiyuqMYr7j0YXBeWhDh/VSCQlMxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tdKCVjcVL6Bk4Ay+YfOQDkYMno7BogwfHgEhbeptm+c=;
	b=4PDPkS/tOPS8NMO9u2vSgb6RWXrXxkPrqQRK/vWIqkT/+RE8IrK5x4FAPVvvviTPL/B0
	 W/e8CV92r621jycwb+T21/ZHniSupmGKz7GzEU2EeU76IESwdbl4BXalHXqe46Ke9EXba
	 ThRNGGy7Ob3Yf7TnEdZ29XjXo+wJW/GxcjYX68qQ9ThRIaKEVkxj99YESjEkZobtrYBrc
	 zV2mLkiB74bLiuysD13foBkzrhxs3OFZSxlIlpxYEXO+pDXWKfCsdaQz62bJlNwGSnlKo
	 C0nBddUMso1K5g3tm+Z1rrAk8h08LX5xI2odu2p3s+GY7LsdrtEPybrfpdjJTm1UUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifHrWExl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C320F606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifHrWExl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BC61F000D9;
	Sat, 19 Dec 2026 01:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645382;
	bh=tdKCVjcVL6Bk4Ay+YfOQDkYMno7BogwfHgEhbeptm+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ifHrWExleX2fkqX+mr+PjTqoijCzOMTxiQJ8nUwJw66uA1hIoMwJeAJI0NYfFvAjn
	 C0NaGc9H+D3wpNaAsLN6M3FxpXjcnhCT4hk636a+ug+RfL/3kDaPQ+ZB6UvPq2bokX
	 cGN26LDCcALO152BzQPJ43LzMYBAbMNIP5ZMitaqZkljqCESNo3UJIcn0Cb4Sjvoe/
	 5nRTcn1tEuXGSr+FpGt7TE0NmwP2G/aDhhv5gBbLR0xe3o/xRbFSuuscxJ600TSBKJ
	 Rqtioc47Ar003KwlOpuzhCuS6g3sHS//5FqfbRL9xe69uNo7muWDCodUxhrA8F9BFU
	 r+2warxKFM4CQ==
Message-ID: <sashiko-outbox-278899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 2/4] net: stmmac: Integrate dw25gmac into
 hwif handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218015600.162555-3-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
 <20261218015600.162555-3-jitendra.vegiraju@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: stmmac: dw25gmac_setup() sets unused xgmii.speed25000
  breaking 25G
- [High] net: stmmac: dw25gmac_dma_init() omits XGMAC_INTM_MODE1 for
  multi-MSI
- [High] net: stmmac: dw25gmac_dma_init_tx_chan() sleeps in hardirq
  stmmac_tx_err()
- [Medium] net: stmmac: dw25gmac_setup() omits mac->num_vlan breaking HW
  VLAN filters
- [Medium] net: stmmac: dw25gmac_dma_init_{tx,rx}_chan() drops timeout
  before ring setup
- [Medium] net: stmmac: unlocked concurrent indirect DMA access in
  dw25gmac
- [Medium] net: stmmac: dw25gmac_dma_init() ignores dma_cfg->txpbl and
  rxpbl
--

commit 1e4be1e69523173b3bbc87e83886f8aa5dad79e0
Author: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>

net: stmmac: Integrate dw25gmac into hwif handling

This commit adds a DW25GMAC entry to the stmmac_hw table in hwif.c and saves
version.dev_id in priv->dev_id so glue driver setup functions can override =
it
before stmmac_hwif_find() runs.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/eth=
ernet/stmicro/stmmac/hwif.c
> index 8d26b43ab2a6a..f381fdb1e58ae 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -287,6 +287,27 @@ static const struct stmmac_hwif_entry {
>  		.mmc =3D &dwxgmac_mmc_ops,
>  		.est =3D &dwmac510_est_ops,
>  		.setup =3D dwxlgmac2_setup,
> +	}, {
> +		.core_type =3D DWMAC_CORE_XGMAC,
> +		.min_id =3D DW25GMAC_CORE_4_00,
> +		.dev_id =3D DW25GMAC_ID,
> +		.regs =3D {
> +			.ptp_off =3D PTP_XGMAC_OFFSET,
> +			.mmc_off =3D MMC_XGMAC_OFFSET,
> +			.est_off =3D EST_XGMAC_OFFSET,
> +		},
> +		.desc =3D &dwxgmac210_desc_ops,
> +		.dma =3D &dw25gmac400_dma_ops,

[Severity: High]
Does dw25gmac_dma_init() omit setting XGMAC_INTM_MODE1 in XGMAC_DMA_MODE wh=
en
dma_cfg->multi_msi_en is set?

Unlike dwxgmac2_dma_init(), dw25gmac_dma_init() never updates XGMAC_DMA_MOD=
E.
On multi-MSI platforms this leaves INTM at its reset default, so every TX a=
nd
RX DMA completion also asserts the common interrupt line and floods
stmmac_mac_interrupt() with spurious interrupts.

[Severity: Medium]
Should dw25gmac_dma_init() honor dma_cfg->txpbl and dma_cfg->rxpbl instead =
of
unconditionally programming dma_cfg->pbl into XXVGMAC_TXPBL and
XXVGMAC_RXPBL?

struct stmmac_dma_cfg specifies that non-zero txpbl and rxpbl override pbl,
and stmmac_set_gso_features() relies on that contract.  Platforms using
snps,txpbl or snps,rxpbl will have their burst limits silently ignored or
programmed as zero if pbl is unset, degrading DMA throughput.

[Severity: High]
Can dw25gmac_dma_init_tx_chan() sleep in hardirq context during TX error
recovery?

When dwxgmac2_dma_interrupt() reports tx_hard_error, stmmac_msi_intr_tx()
(and stmmac_interrupt() -> stmmac_dma_interrupt()) calls stmmac_tx_err() ->
stmmac_init_tx_chan() -> dw25gmac_dma_init_tx_chan() in hardirq context.
Both rd_dma_ch_ind() and wr_dma_ch_ind() call readl_poll_timeout() with a
100 us sleep interval, triggering might_sleep_if() warnings and a
scheduling-while-atomic crash if XXVGMAC_OB is still set on the first poll.

Using readl_poll_timeout_atomic() avoids sleeping in atomic context.

[Severity: Medium]
Is access to the device-wide XXVGMAC_DMA_CH_IND_CONTROL and
XXVGMAC_DMA_CH_IND_DATA registers serialized against concurrent callers?

On a multi-MSI controller, two TX channels hitting tx_hard_error on differe=
nt
CPUs can invoke rd_dma_ch_ind() and wr_dma_ch_ind() concurrently without a
lock (and a TX error IRQ can likewise race with stmmac_xdp_enable_pool()):

CPU0                                 CPU1
stmmac_msi_intr_tx() (ch 0)          stmmac_msi_intr_tx() (ch 1)
  ... -> wr_dma_ch_ind(ch 0, v0)       ... -> wr_dma_ch_ind(ch 1, v1)
    writel(v0, IND_DATA)
                                         writel(v1, IND_DATA)
    writel(ch 0 | OB, IND_CONTROL)       <-- writes v1 to ch 0
                                         writel(ch 1 | OB, IND_CONTROL)

Interleaving these transactions silently programs the wrong channel register
or causes indirect-access timeouts.  Protecting the indirect register pair
with an IRQ-safe spinlock alongside atomic polling would prevent this data
race.

[Severity: Medium]
What happens if rd_dma_ch_ind() or wr_dma_ch_ind() times out inside
dw25gmac_dma_init_tx_chan() or dw25gmac_dma_init_rx_chan()?

Both callbacks return void and exit early on timeout before programming
XGMAC_DMA_CH_TxDESC_HADDR/LADDR or XGMAC_DMA_CH_RxDESC_HADDR/LADDR.  Callers
such as stmmac_enable_tx_queue() and stmmac_enable_rx_queue() then
unconditionally start DMA, which after freeing an old coherent ring leaves
hardware pointing at freed memory and causes DMA use-after-free.

> +		.mac =3D &dwxgmac210_ops,
> +		.vlan =3D &dwxgmac210_vlan_ops,

[Severity: Medium]
Does dw25gmac_setup() need to initialize mac->num_vlan via
stmmac_get_num_vlan(priv->ioaddr) to match dwxgmac210_vlan_ops?

Unlike dwxgmac2_setup(), dw25gmac_setup() leaves priv->hw->num_vlan at 0, so
stmmac_vlan_rx_add_vid(), stmmac_vlan_rx_kill_vid(), and
stmmac_vlan_restore() permanently skip exact hardware RX VLAN filter
programming.

[ ... ]

> +		.setup =3D dw25gmac_setup,

[Severity: High]
Does dw25gmac_setup() break 25 Gbps link-up by writing XGMAC_CONFIG_SS_25000
into mac->link.xgmii.speed25000 instead of mac->link.xlgmii.speed25000?

stmmac_mac_link_up() handles SPEED_25000 by ORing
priv->hw->link.xlgmii.speed25000, while xgmii.speed25000 is never read.
Because xlgmii.speed25000 remains 0 (which equals XGMAC_CONFIG_SS_10000),
every 25 Gbps link-up silently configures XGMAC_TX_CONFIG for 10 Gbps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015600.1625=
55-1-jitendra.vegiraju@broadcom.com?part=3D2
