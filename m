Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488609;
	b=JDMIdBeVESAQ6tfLbnKWSFP8l6Jd1VOz1R02L7SUQYYj6RBjRuVm8AGp2Z3QXc/hkMh0
	 5M99Cq3eszJLjH9Ok+nxF28tJr079OIzXKK22PSVId7oBI0DmlHbhIu3bpd/g5lpM7Kfn
	 NqzbtQFdRK3TNpYQeUiXMaDcC+seHrLabxGW1XgtKN4EcGjf1cH5ejJjJxeR1Tn+CGp9x
	 kJuoXj8IJOgb7Ww/VrcGEdhTtWL8GV7MDHNVYYm8JI/zdQRBTfwALbo6phe3iqfuURFfo
	 +40dsc5nkBE+zXeACMRYqQPfQ1/TC9vABoDRzqz8ZhSdPJEusO5zatrwuV72E+9sHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cI4OZ28Th9MS8BgwVb0ybOUArQHe0rGROosbYm7A9hM=;
	b=rB+GpLs4hr7jQWacg3loWsFoSeNacCl5IJDAiPLIkC6ut8wyXqW5L0c1fbK7RG93+0k+
	 0ehJZ0yUEKBNn5VGn4p/yJ4WROjfpG8Idx41FbUq7c6uvgZ8Rp4NuHbPRm6oDmzuWuj/W
	 nE5XortYozFQRiFgk9RA1z6SeACMFqwIvLK7N6ZhHM3Iz8w5K/fKqY86yfwxquxRDb7lF
	 sfrwPcy4/+niK1ySiNR3ZnvVzp2fgptrnVS1zceEpc6SwZlovitKHPwDfsr3Y4gvn8Sq9
	 /JrDOu8GJbT2MdpFWr0hxJHpwYwS0/ozdTFS/vDghaINzZnzwn1ZGGG4HYvklvQSVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH3gqRXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF59E606A31D;
	Thu, 17 Dec 2026 06:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH3gqRXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED5D1F00936;
	Thu, 17 Dec 2026 06:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488608;
	bh=cI4OZ28Th9MS8BgwVb0ybOUArQHe0rGROosbYm7A9hM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YH3gqRXc63gNXG0GZn2BXd8wf/FMCjpPNLFk/qpUmGF+4/QluhYMONIadN1zT2LaI
	 9NlwssUcYzBOc65GkUB/YstVW4N8daO5mf9HpauBorpEWfhlofIuWdUAlt8GtDj0N9
	 XgCTkct0jKTe1VV2m1Zl6Eb3+KFX+Z6Hc03dctXWPkzFlQv6IDZX4DG6Opul/g/FWF
	 OKD+ELgbOOEJ0I3QcajP0UuRE+T7dc8MYgvJOGF33k5TfF6ChCUFa3Rx0MvgkwBoPg
	 wUO0M744MacJ71NB0gWP1GXmWoyPMAKg61ypRw0QXiBtzwG6FwYiMINf3V4djIZFSb
	 c3Rw+RV+ND6bw==
Message-ID: <sashiko-outbox-274604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
 <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 06:23:27 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
- [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
- [Medium] net: stmmac: non-RMW XGMAC_MTL_ECC_CONTROL write and ungated
  DCEIE
- [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
  sharing
- [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
  transitions
- [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
  phylink_resolve()
- [Medium] net: stmmac: per-IRQ safety_lock overhead on single-IRQ hot
  path
- [Low] net: stmmac: commit message contradicts diff and omits ABI/XDP
  changes
--

commit 6bc1c6332067614b52da9b48e9d4dd36208fa831
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.
>
> Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> mask all FuSa interrupt enables and drain stale status registers when
> called with a zeroed safety_cfg. Add such a call in stmmac_hw_setup() to
> ensure HW safety interrupts are disabled before request_irq(). Called
> with NULL still means enable all.
>
> Rework stmmac_safety_feat_configuration() to accept a boolean enable
> parameter. Call it with false in stmmac_hw_setup() to drain and suppress
> safety interrupts before the safety IRQ handler is registered, and with
> true in stmmac_mac_link_up() to re-enable safety features after link is
> established. Also call it with false in stmmac_mac_link_down() to
> suppress safety interrupts during link-down/up cycles.
>
> Several functional changes:
> - dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
>   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
>   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[]
>   exposes a new RXFCES ethtool -S counter.
> - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
>   netdev_dbg() to avoid log spam on every link down/up cycle.
> - to avoid race between safety status registers draining with the hardirq
>   safety reading, add an IRQ-safe spinlock to serialize these register
>   accesses.
> - reordering phylink_start() and stmmac_vlan_restore() after
>   stmmac_request_irq() in __stmmac_open() and removing phylink_stop() from
>   irq_error: (consequence of the reorder)
> - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp
>
> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety I=
RQ")
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

[Severity: Low]
Does the commit message accurately reflect the scope and ABI changes in
the diff?

The bullet about mrxfee and a new RXFCES ethtool -S counter misses hdmaee
added to struct stmmac_safety_feature_cfg and five additional ethtool -S
counters (SCES, SAMS, SUES, RXFAMS, RXFUES) exposed by dwxgmac3_mtl_errors[]
through dwxgmac3_safety_feat_dump().  It also omits the
!stmmac_xdp_is_enabled(priv) gate added to stmmac_mac_link_down() and
stmmac_mac_link_up().

In addition, dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config()
disable the ECC/FSM/DPP hardware checkers and drain status for any non-NULL
safety_cfg rather than only a zeroed one, and dwxgmac3_safety_feat_config()
introduces per-field safety_cfg gating.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/e=
thernet/stmicro/stmmac/dwmac5.c
> index f1bb981cab7cd..36e1de772a1ac 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
> =20
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> +
> +		value =3D readl(ioaddr + MTL_ECC_CONTROL);
> +		value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> +		writel(value, ioaddr + MTL_ECC_CONTROL);
> +
> +		value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + MTL_ECC_INT_STATUS);
> +
> +		value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + DMA_ECC_INT_STATUS);
> +
> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {
> +			value =3D readl(ioaddr + MAC_FSM_CONTROL);
> +			value &=3D ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);
> +
> +			value =3D readl(ioaddr + MTL_DPP_CONTROL);
> +			value &=3D ~(EPSI | EDPP);
> +			writel(value, ioaddr + MTL_DPP_CONTROL);
> +
> +			value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> +			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
> +		}
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
> +		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> +		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
> +		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
> +		    !safety_feat_cfg->epsi)
> +			return 0;
> +	} else {
>  		safety_feat_cfg =3D &all_safety_feats;
> +	}

[Severity: Medium]
Should the status-register drain also run when safety_feat_cfg is NULL?

Both dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() only
drain status registers inside the non-NULL branch, while all in-tree XGMAC
platforms and DT-based DWMAC5 platforms leave priv->plat->safety_feat_cfg
as NULL.  On link up, any fault latched after stmmac_hw_setup() starts
MAC/DMA (or during an XDP-enabled link-down cycle) is left undrained and
can immediately fire a safety interrupt and trigger stmmac_global_err().

Substituting &all_safety_feats before the drain block would keep NULL
consistent with passing a non-NULL config.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b9..c7bb4d3d215cb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -274,10 +274,20 @@
>  #define XGMAC_ADDR			GENMASK(9, 0)
>  #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
>  #define XGMAC_MTL_ECC_CONTROL		0x000010c0
> +#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker =
Disable */
> +#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker =
Disable */
> +#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Dis=
able */
> +#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Check=
er Disable */
> +#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker D=
isable */
> +#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disabl=
e */
> +#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Check=
er Disable */
> +#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
> +#define XGMAC_RCWE			BIT(0)
>  #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
>  #define XGMAC_MEUIS			BIT(1)
>  #define XGMAC_MECIS			BIT(0)
>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)

[Severity: Medium]
Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?

Every other correctable-error enable bit in XGMAC_MTL_ECC_INT_ENABLE
matches its 4-bit-strided CES status bit in XGMAC_MTL_ECC_INT_STATUS
(TXCEIE at bit 0, RXCEIE at bit 4, ECEIE at bit 8, RPCEIE at bit 12).  In
dwxgmac3_mtl_errors[], bit 16 is SCES (MTL SGF GCL) while RXFCES (MAC RXF)
is bit 20, so dwxgmac3_safety_feat_config() leaves MAC RXF correctable
error interrupts masked and enables SGF GCL interrupts instead.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..845037d972493 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c

[ ... ]

> @@ -837,26 +839,110 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {

[ ... ]

> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +		writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		       XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		       XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +		       XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_ECC_CONTROL);

[ ... ]

> +	/* 3. Enable ECC control based on safety_cfg */
> +	value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +		XGMAC_MTL_ECC_CONTROL_RXFED;

[ ... ]

> +	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);

[ ... ]

> +	/* 5. Enable DMA Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>  	value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);

[Severity: Medium]
Does overwriting XGMAC_MTL_ECC_CONTROL directly with writel() leave
unlisted ECC checkers active on the disable path and clobber unrelated
control bits?

The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
and HDMAED, alongside DMA descriptor cache errors DCES/DAMS/DUES) cleared
to 0 (active).  Because XGMAC_MTL_ECC_INT_ENABLE and
XGMAC_DMA_ECC_INT_ENABLE only mask correctable-error interrupts, an active
checker can still raise uncorrectable or address-mismatch safety interrupts
before request_irq() or while the link is down.

Separately, XGMAC_DCEIE is set unconditionally in XGMAC_DMA_ECC_INT_ENABLE
for any non-all-zero safety_cfg rather than being gated by a safety_cfg
field.  Using read-modify-write on XGMAC_MTL_ECC_CONTROL (and setting the
descriptor cache disable bit if present) would avoid clobbering other
control bits.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index f5c0ff3af1d25..fea735b0be32f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -359,6 +359,8 @@ struct stmmac_priv {
>  	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
>  	unsigned int num_svlans;
>  	int sfty_irq;
> +	/* protect safety register reads/writes */
> +	spinlock_t safety_lock ____cacheline_aligned_in_smp;
>  	struct stmmac_msi *msi;
> =20
>  #ifdef CONFIG_DEBUG_FS

[Severity: Medium]
Does putting ____cacheline_aligned_in_smp only on safety_lock still pack
priv->state onto the same cacheline?

____cacheline_aligned_in_smp aligns the start of safety_lock without
trailing padding, so msi, dbgfs_dir, and priv->state immediately follow it
in the same 64-byte cacheline.  When no dedicated sfty_irq is present,
stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every DMA
interrupt and dirties safety_lock, causing cross-CPU cacheline bouncing
with hot readers of priv->state in stmmac_xdp_xmit() and
stmmac_xsk_wakeup().

Aligning the field following safety_lock (or moving safety_lock to the end
of struct stmmac_priv) would isolate it.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..6efbec85b8ed9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_confi=
g *config, unsigned int mode,
>  	return 0;
>  }
> =20

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);

[Severity: Medium]
Can gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled()
leave safety interrupts armed after stmmac_free_irq(), or permanently
disabled after XDP detach?

If the link comes up without XDP (enabling safety features) and an XDP
program is attached on the running interface, stmmac_xdp_release() frees
IRQs without disabling safety hardware.  A subsequent __stmmac_release()
relies on phylink_stop() -> stmmac_mac_link_down() to disable safety
features before stmmac_free_irq(), which is skipped while XDP is attached,
leaving safety interrupts armed with no handler (and risking an unhandled
IRQ storm on shared lines).

Conversely, if XDP is attached before open (or across MTU change, resume,
or reset), stmmac_hw_setup() disables safety features unconditionally and
stmmac_mac_link_up() skips re-enabling them.  Detaching XDP later via
stmmac_xdp_set_prog() -> stmmac_xdp_open() neither restarts phylink nor
re-enables safety features, leaving FuSa disabled until a link flap or
reopen.

> @@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Can stmmac_xdp_is_enabled() race with stmmac_xdp_set_prog() here?

stmmac_xdp_is_enabled() performs a plain unlocked load of priv->xdp_prog.
phylink_resolve() calls stmmac_mac_link_up() and stmmac_mac_link_down()
under pl->state_mutex without rtnl_lock(), whereas stmmac_xdp_set_prog()
runs under rtnl_lock() and updates priv->xdp_prog via xchg() without
stopping phylink:

CPU0 (phylink_resolve)            CPU1 (stmmac_xdp_set_prog)
stmmac_mac_link_up()
  !stmmac_xdp_is_enabled(priv)
  /* reads NULL */
                                  stmmac_xdp_release()
                                    stmmac_free_irq()
                                  xchg(&priv->xdp_prog, prog)
  stmmac_safety_feat_configuration(priv, true)  <-- arms safety IRQs
                                  stmmac_xdp_open()
                                    stmmac_request_irq()  <-- IRQ storm

Besides the unmarked data race on priv->xdp_prog, this re-creates the
safety IRQ storm window during stmmac_xdp_open().  On XDP detach,
stmmac_mac_link_up() can similarly arm safety hardware after xchg() clears
priv->xdp_prog and before stmmac_xdp_open() re-registers IRQs.

> @@ -3099,8 +3130,13 @@ static bool stmmac_safety_feat_interrupt(struct st=
mmac_priv *priv)
>  {
>  	int ret;
> =20
> +	if (!priv->dma_cap.asp)
> +		return false;
> +
> +	spin_lock(&priv->safety_lock);
>  	ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> +	spin_unlock(&priv->safety_lock);
>  	if (ret && (ret !=3D -EINVAL)) {
>  		stmmac_global_err(priv);
>  		return true;

[Severity: Medium]
Does taking priv->safety_lock unconditionally here add lock overhead to
every DMA interrupt in single-IRQ mode?

When no dedicated sfty IRQ is present (priv->sfty_irq <=3D 0),
stmmac_interrupt() invokes stmmac_safety_feat_interrupt() on every RX/TX
interrupt before stmmac_dma_interrupt().  Acquiring priv->safety_lock on
each interrupt puts an atomic lock/unlock (or rt_mutex acquire/release on
PREEMPT_RT) onto the hot path and stalls concurrent DMA interrupt
servicing on other CPUs while stmmac_safety_feat_configuration() holds the
lock across its MMIO sequence during link transitions.

Checking the summary safety status registers before acquiring the lock, or
using synchronize_irq() on the cold disable path, would keep the lock off
the normal DMA interrupt path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-stmmac-saf=
ety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com?part=3D2
