Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727757;
	b=WDbLgM7w4kLO9L9l1RRrMBW3vjcDUKlrvcomN/dcsu0ehczhehOM0KKKuVx8W5LxYvBO
	 WXcfiNTHuswcUVp3RGgicQNhmK30NOpJhXx8ZCyAKj+iBKZy0HLTatCxVb04o0b2OW5A5
	 uIvmmVqugVtW0x9/Kh/mR0QM5zRInKyR5/RjP0D6lpYgbbo8hw+6FH1DzOKHrKlJKvqF3
	 +RnKZsF9a2VDCtwsj1fTTIn5b/tA1qUYdpe2Gi75JpLEXRDcWWcsKNo8QtIXldo5X60Q3
	 1n4/XU7uCI7B7tft0891mm/+ce71LI1eBtxTFmgjlFhDxXSFUyC18heGweZKgmexXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727757;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b0WfRPPN+fYTdB49eDAJ1XnccrtRca+KUw0uN8hof18=;
	b=v36vYEtrYMylAAYFHCQK3FMaJZRzsghwOyXGL+fuGVqyjZr3Uau131zRu7BEQm0xas44
	 4WB2jvw3AXAq5KjQ+Bl98iM545UhzNj0nCBxoFqDY9LsOPKEbIKmqV5u45bzunwt2czhy
	 aTdWS9ZbkxKsJOrDE6JOxKOynZdjlIqTzIAlB6oxPYGKipSIJ7fEulD144mOATwPiunDn
	 +QkbQKe7lSPy+0fPZBATivOxcw33IQYzVshvNjS8ky+fWY6roMy1E+8oSNb0YqTsqDzpe
	 M91e76wxTJT8wJbd7kcvvs0H/MANyr+Hdhy0hb0VV88q76f4Rib6yaNMRtcrQY7g22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5xRPHo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BC3606A332;
	Sun, 20 Dec 2026 00:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5xRPHo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D15B1F000D9;
	Sun, 20 Dec 2026 00:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727757;
	bh=b0WfRPPN+fYTdB49eDAJ1XnccrtRca+KUw0uN8hof18=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l5xRPHo35MWAXhdR1w5FIKMFRyrMvKvuNroARg7GrHe9ALlW4Tzd1F2D0xc5KOkSN
	 Lgjckgub4lU73/NEBjPUqmWLpIB80wtSx2vmob6V1X7XtD9eOUeWl7VepqSPpH5QNg
	 PmkkfieOruPxVJA9kgO6UQ/qtdxTfTXqZ0J00FgJlNufJ9l4qVWx0/PrKRml3bZg7t
	 QCNYO3XCoF/nhZpPeff9NmtkraLXky3rByBx6gvpBhCim040lGw50my3V4jcq05h7h
	 psAZVeKG1fIrWUPAgFoZolX9Z4zwssMWeiG7gSASzx2u2Xi4XEsf5VUNwAWkUVBQGp
	 SexU5sfsdH7dw==
Subject: Re: [PATCH net-next v10 2/4] net: stmmac: Integrate dw25gmac into
 hwif handling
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
Date: Sun, 20 Dec 2026 00:49:14 +0000
Message-ID: <179772775495.3147.14847531777332930099@kernel.org>
In-Reply-To: <20261218015600.162555-3-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-3-jitendra.vegiraju@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: stmmac: dw25gmac_dma_init_tx_chan() sleeps in hardirq
  stmmac_tx_err()
- [High] net: stmmac: dw25gmac_dma_init() omits XGMAC_INTM_MODE1 for
  multi-MSI
- [Medium] The DW25GMAC hwif entry added by this patch makes
  dw25gmac_setup() reachable during probe, and that function programs…
- [Medium] net: stmmac: unlocked concurrent indirect DMA access in
  dw25gmac
- [Medium] net: stmmac: dw25gmac_dma_init() ignores dma_cfg->txpbl and
  rxpbl
- [Medium] net: stmmac: dw25gmac_dma_init_{tx,rx}_chan() drops timeout
  before ring setup
- [Low] The new DW25GMAC entry in stmmac_hw[] (hwif.c) pairs `.vlan =
  &dwxgmac210_vlan_ops` with `.setup = dw25gmac_setup`.

--

net: stmmac: Integrate dw25gmac into hwif handling

This adds a DW25GMAC entry to the stmmac_hw[] table in hwif.c. It also
stores the hardware dev_id in priv->dev_id before mac_setup runs, so a
glue driver can override it for early adopter DW25GMAC IP that doesn't
report the new dev_id.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> index 8d26b43ab2a6a..f381fdb1e58ae 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -287,6 +287,27 @@ static const struct stmmac_hwif_entry {
>  		.mmc = &dwxgmac_mmc_ops,
>  		.est = &dwmac510_est_ops,
>  		.setup = dwxlgmac2_setup,
> +	}, {
> +		.core_type = DWMAC_CORE_XGMAC,
> +		.min_id = DW25GMAC_CORE_4_00,
> +		.dev_id = DW25GMAC_ID,
> +		.regs = {
> +			.ptp_off = PTP_XGMAC_OFFSET,
> +			.mmc_off = MMC_XGMAC_OFFSET,
> +			.est_off = EST_XGMAC_OFFSET,
> +		},
> +		.desc = &dwxgmac210_desc_ops,
> +		.dma = &dw25gmac400_dma_ops,
> +		.mac = &dwxgmac210_ops,
> +		.vlan = &dwxgmac210_vlan_ops,

[Severity: High]
With multi-MSI enabled, does dw25gmac_dma_init() need to set the DMA
interrupt mode the way dwxgmac2_dma_init() does?

dwxgmac2_dma_init() has this:

    if (dma_cfg->multi_msi_en) {
        value = readl(ioaddr + XGMAC_DMA_MODE);
        value = u32_replace_bits(value, XGMAC_INTM_MODE1,
                                 XGMAC_INTM_MASK);
        writel(value, ioaddr + XGMAC_DMA_MODE);
    }

dw25gmac_dma_init() never writes XGMAC_DMA_MODE, and
dw25gmac400_dma_ops reuses dwxgmac2_dma_reset(), so INTM is left at
its reset value of 0. In that mode every per-channel TX/RX
completion also asserts the common sbd_intr_o line.

stmmac_main.c sets dma_cfg->multi_msi_en for STMMAC_FLAG_MULTI_MSI_EN,
and stmmac_request_irq_multi_msi() puts stmmac_mac_interrupt() on
the common line. That handler only deals with MAC level events, so
under traffic it is entered for every DMA completion and finds
nothing to do. That is a lot of spurious interrupts on the datapath
and undermines the point of the per-queue vectors.

The BCM8958x glue later in the series sets STMMAC_FLAG_MULTI_MSI_EN,
so it hits this on every packet.

Does DW25GMAC have the INTM field at the same place in
XGMAC_DMA_MODE? If so, can the same block be added to
dw25gmac_dma_init()?

[Severity: Medium]
If an indirect channel access times out, does the descriptor ring
base still get programmed?

dw25gmac_dma_init_tx_chan() and dw25gmac_dma_init_rx_chan() return
void. Each does four rd_dma_ch_ind()/wr_dma_ch_ind() calls and
returns early on any error, for example:

    ret = rd_dma_ch_ind(ioaddr, MODE_TXDESCCTRL, chan, &value);
    if (ret)
        return;

That skips the XGMAC_DMA_CH_TxDESC_HADDR/LADDR(chan) writes, or the
RxDESC ones, at the end of the function, and the caller can't tell.
stmmac_init_dma_engine(), stmmac_enable_rx_queue(),
stmmac_enable_tx_queue(), stmmac_xdp_open() and stmmac_tx_err() all
go on to set the tail pointer and start DMA.

After a DMA reset, the channel is left with the reset value of the
descriptor base, presumably 0, and DMA is started on it. The AF_XDP
pool path is worse. stmmac_disable_tx_queue() frees the old ring and
stmmac_enable_tx_queue() allocates a new one before calling
stmmac_init_tx_chan(). On a timeout the hardware still points at the
freed coherent ring when stmmac_start_tx_dma() runs, and the RX side
has the same problem.

This only happens on an indirect access timeout, but when it does the
result is DMA into memory the driver no longer owns. Should the
descriptor base writes happen regardless of the indirect accesses
failing, or should the failure be propagated, which would mean
changing init_tx_chan/init_rx_chan to return int?

[Severity: Medium]
This entry activates dw25gmac_dma_init(). Should it honour
dma_cfg->txpbl and dma_cfg->rxpbl?

dw25gmac_dma_init() programs dma_cfg->pbl into both burst fields:

    value |= FIELD_PREP(XXVGMAC_TXPBL, dma_cfg->pbl);
    ...
    value |= FIELD_PREP(XXVGMAC_RXPBL, dma_cfg->pbl);

struct stmmac_dma_cfg in include/linux/stmmac.h documents txpbl and
rxpbl as separate limits, with pbl substituted only when they are
zero. The other DMA backends follow that, for example
dwxgmac2_dma_init_rx_chan() and dwxgmac2_dma_init_tx_chan() use
rxpbl ?: pbl and txpbl ?: pbl.

stmmac_platform.c parses snps,txpbl and snps,rxpbl from DT into those
fields, and defaults pbl to DEFAULT_DMA_PBL when snps,pbl is absent.
A DW25GMAC described in DT with snps,txpbl or snps,rxpbl silently
gets pbl in both directions instead. A glue driver that sets only
txpbl and rxpbl and leaves pbl at 0 gets a burst limit of 0.

It also no longer matches stmmac_set_gso_features(), which decides
TSO eligibility from dma_cfg->txpbl ?: dma_cfg->pbl being at least 4
and assumes that is what the hardware was programmed with.

The BCM8958x glue later in the series only sets pbl, so it is not
affected.

Can dw25gmac_dma_init() use dma_cfg->txpbl ?: dma_cfg->pbl and
dma_cfg->rxpbl ?: dma_cfg->pbl like the other backends?

[Severity: Medium]
With this entry, is anything serializing access to the indirect
channel registers?

rd_dma_ch_ind() and wr_dma_ch_ind() in dw25gmac.c each do a
multi-step sequence on the single device-wide pair
XXVGMAC_DMA_CH_IND_CONTROL and XXVGMAC_DMA_CH_IND_DATA: write DATA
(for a write), write CONTROL with the mode and channel, poll for
XXVGMAC_OB to clear, then read DATA (for a read). No lock is held.

dw25gmac_dma_init_tx_chan() and dw25gmac_dma_init_rx_chan() use
them, and both can run concurrently at runtime:

- With STMMAC_FLAG_MULTI_MSI_EN, stmmac_msi_intr_tx() is a separate
  IRQ per TX channel. Two channels taking tx_hard_error at the same
  time run stmmac_tx_err() -> stmmac_init_tx_chan() on two CPUs.

- stmmac_xdp_enable_pool() and stmmac_xdp_disable_pool() only stop
  the target queue, then call stmmac_enable_rx_queue() and
  stmmac_enable_tx_queue() in process context. A TX hard error IRQ on
  another queue can run stmmac_tx_err() in the middle of that, on
  another CPU or by interrupting the same one.

If two sequences interleave, one side's CONTROL or DATA write lands
inside the other's transaction. The descriptor cache size, prefetch
threshold or TC mapping gets programmed into the wrong channel, or a
read returns another channel's value. Nothing reports it.

Since one of the callers is a hardirq handler, this seems to need an
IRQ-safe spinlock around each indirect transaction, which also means
the poll inside has to be the atomic variant. Is there a reason it is
safe as is, or would you add a lock for the indirect pair?

[Severity: High]
With this entry, the TX error recovery path can now reach
dw25gmac_dma_init_tx_chan(). Doesn't that run in hardirq context?

dwxgmac2_dma_interrupt() returns tx_hard_error on XGMAC_TPS or
XGMAC_FBE. stmmac_interrupt() (through stmmac_dma_interrupt()) and
stmmac_msi_intr_tx() both handle that by calling stmmac_tx_err()
directly from the IRQ handler. stmmac_tx_err() then calls
stmmac_init_tx_chan(), which is dw25gmac_dma_init_tx_chan() for this
entry.

dw25gmac_dma_init_tx_chan() does four indirect accesses through
rd_dma_ch_ind() and wr_dma_ch_ind() in dw25gmac.c. Both helpers poll
with a sleeping poll:

    ret = readl_poll_timeout(ioaddr + XXVGMAC_DMA_CH_IND_CONTROL,
                             reg_val, !(reg_val & XXVGMAC_OB),
                             100, 10000);

The non-zero sleep_us makes poll_timeout_us() call might_sleep_if(),
and usleep_range() whenever XXVGMAC_OB is still set on the first read.
On a DW25GMAC, any TX hard error then sleeps in hardirq. That is a
scheduling while atomic bug, and CONFIG_DEBUG_ATOMIC_SLEEP will warn
even when the first read succeeds.

Can these helpers use readl_poll_timeout_atomic()? Or is the indirect
access slow enough that the recovery needs to be deferred out of the
IRQ handler for this core?

[Severity: Low]
This entry uses dwxgmac210_vlan_ops, which has the hardware tag filter
callbacks. Should dw25gmac_setup() also set mac->num_vlan?

dwxgmac2_setup() in dwxgmac2_core.c does this:

    mac->num_vlan = stmmac_get_num_vlan(priv->ioaddr);

dw25gmac_setup() has no such call. num_vlan therefore stays 0 from
devm_kzalloc_obj() in stmmac_hwif_init().

stmmac_vlan_rx_add_vid(), stmmac_vlan_rx_kill_vid() and
stmmac_vlan_restore() in stmmac_main.c all gate the perfect filter path
on this field:

    if (priv->hw->num_vlan) {
        ret = stmmac_add_hw_vlan_rx_fltr(priv, ndev, priv->hw, proto, vid);

Take a DW25GMAC probed through this entry with no plat->mac_setup. Its
VLAN tag filter table is never programmed, and filtering falls back to
the hash filter only.

The BCM8958x glue later in the series sets mac->num_vlan = BRCM_MAX_VLANS
itself, so it doesn't hit this. Other DW25GMAC integrations that use the
generic setup path would.

> +		.hwtimestamp = &stmmac_ptp,
> +		.ptp = &stmmac_ptp_clock_ops,
> +		.mode = NULL,
> +		.tc = &dwmac510_tc_ops,
> +		.mmc = &dwxgmac_mmc_ops,
> +		.est = &dwmac510_est_ops,
> +		.setup = dw25gmac_setup,

[Severity: Medium]
With this entry, probe can now reach dw25gmac_setup(). Will a 25G link
then be programmed as 10G?

dw25gmac_setup() in dwxgmac2_core.c puts the 25G encoding in the xgmii
field:

    mac->link.xgmii.speed25000 = XGMAC_CONFIG_SS_25000;

The only reader of a 25G speed value is stmmac_mac_link_up() in
stmmac_main.c, and it reads the xlgmii field:

    case SPEED_25000:
        ctrl |= priv->hw->link.xlgmii.speed25000;
        break;

For DW25GMAC, link.xlgmii.speed25000 is never set, so it stays 0.
link.caps includes MAC_25000FD, so phylink can resolve SPEED_25000, for
example on 25GBASE-R. stmmac_mac_link_up() then clears the SS bits and
writes back 0, which is XGMAC_CONFIG_SS_10000. The MAC runs at 10G while
the link is at 25G, and no warning is printed.

The in-series BCM8958x glue uses mac_setup and limits the link to 10G,
so it avoids this. A platform with a real 25G DW25GMAC on this generic
path would hit it.

Should dw25gmac_setup() set link.xlgmii.speed25000 instead? The other
option is for stmmac_mac_link_up() to pick the field based on the
interface.

> +		.quirks = NULL,
>  	},
>  };

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015600.162555-1-jitendra.vegiraju%40broadcom.com
