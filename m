Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570825;
	b=nl+Gtf/RvxCzVGHExPAEAwg3VvmxsABYSL/mA1WFDpKMXV0gPnTv/2DdUxduPg23ELNL
	 DyCloxVAJiF7Mxn7wmKKwzGRNrEDxg5luPbeoI1JImWdt1EACH81vVuQUm9H+2Pw3cash
	 UVHCg0CyUVFiQihQCmooK7mr2nJA0lUvdpgaawURGOhJ5LpqjmMvSYL4wu4AJ4L8kdBW7
	 8TnkczjwBv/h+9Fue2aHrJDg20FK0/cAiTKMYENwxaMboIg7q5orOEY65oCztKkRBSeo7
	 vHOTMlyRpFmMPA1foigGFiH5te3Ql7h7FBZN45vLF9cYmI13fj+OE7oj++KXv4BBFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yaz8KXlmnafSWDxYb8wvH4f3OTBiRAt/DrlYHislNy4=;
	b=V8R7qSusLP8ZirwtFE916q6+vZwLOn+qmGkCwt9kLUmuvkmAgckKxvGa25lj/gr9qQJT
	 6voKsyf6uCcBPdl1AOZk0kGmwXhCgtHmc3+wYPgKzjpeMMfOMp2EeCJIvlm89lk90KyPE
	 JSlI9NTypcE/7YUjtX16Dd17DUTp/a5Zk4tOzngN9Q93mGIW8i+RxBTR1vDWQK2IuK7Rr
	 AUcEUQpDICi0BVlf4d3X2xiod3t3P9y2sEsdlNRaJR2YFqLi2iXzdwZsyfUrSHdbEVpN+
	 PcShjHooZcmG6OU4v+v2BPjEP0LRJf8O08SxmmO9L+p/P0qE1aF9sg9Qq9FiN3s9pMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAyzs2mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AB9606A31D;
	Fri, 18 Dec 2026 05:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAyzs2mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782071F000D9;
	Fri, 18 Dec 2026 05:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570824;
	bh=yaz8KXlmnafSWDxYb8wvH4f3OTBiRAt/DrlYHislNy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TAyzs2mECQZA9eCEsjuDoUeNEGEDRgt6TXaH8BUjUrXIYnnKyUgf+ebIVVi9vunST
	 xMhY7N+1fw/J2z/3eL56wUxe5RRn1aHzXSHWD8lkx9+w7l5C4e9W09hz3cfK0IPT8U
	 lmy0zBD+RHkrxOPaTYRPgkvzlKJrW1oWQQE9DVCF2WeXV9PP2iygTHd3N1iIM01xtP
	 hkfNyPQfyJlpghpt5Sts5dF8sQNEb5MYVG2C0QxJiAUsTMtuBB3qa+2H8HmJZaJv/9
	 tABpBzFwduP6qSBXyAksUfbXEp0LFZDViarVtmItbgeU+l7EFx+pjZBw+a3EZQHNA1
	 /+8u5mtTyOatA==
Message-ID: <sashiko-outbox-276754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
 <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 05:13:44 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] net: stmmac: NULL safety_cfg skips draining status registers
  on link up
- [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
  transitions
- [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
  phylink_resolve()
- [Medium] net: stmmac: unsynchronized safety register drain races with
  safety ISR
- [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
  ECC disable mask
- [Low] net: stmmac: stmmac_hw_setup() drains safety IRQs before MAC/DMA
  start
- [Low] net: stmmac: fragile zero sentinel and NULL drain in
  safety_feat_config()
- [Low] net: stmmac: Fixes-tagged patch bundles new features and ethtool
  -S counters
--

commit 63dd30df4b3c378f433f0511435b736b1da88313
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit masks and drains MAC safety interrupts during stmmac_hw_setup()
and stmmac_mac_link_down(), re-enables safety features in
stmmac_mac_link_up(), and reorders phylink_start() after
stmmac_request_irq() in __stmmac_open().  It also adds per-feature gating
and new MTL ECC error entries for DWXGMAC3, and checks XGMAC_RCWE before
writing back XGMAC_MAC_DPP_FSM_INT_STATUS.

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
[ ... ]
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

[Severity: Low]
Can safety_feat_config() take an explicit enable flag or use a separate
disable callback instead of overloading an all-zero struct as a sentinel?

stmmac_safety_feat_configuration() already has a bool en parameter, yet it
passes an all-zero disable_cfg struct and forces both
dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() to check 9 or
10 fields manually.  That check is fragile when new fields are added to
struct stmmac_safety_feature_cfg, and branching on NULL versus non-NULL
also creates asymmetric status-draining behavior across platforms.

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

[Severity: Medium]
Does the disable mask in XGMAC_MTL_ECC_CONTROL omit BIT(5) for the DMA
descriptor cache ECC checker?

XGMAC_DMA_ECC_INT_ENABLE defines XGMAC_DCEIE right after XGMAC_TCEIE, and
dwxgmac3_dma_errors[] defines DCES/DAMS/DUES right after TCES/TAMS/TUES.
In dwxgmac3_safety_feat_config(), the disable path leaves BIT(5) at its
reset value of 0 while writing 0 to XGMAC_DMA_ECC_INT_ENABLE only masks
correctable errors, so an uncorrectable or address-mismatch descriptor
cache error could still assert the safety IRQ before stmmac_request_irq()
or while the link is down.

[ ... ]

>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)
>  #define XGMAC_TXCEIE			BIT(0)

[Severity: Medium]
Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?

Every other enable bit in XGMAC_MTL_ECC_INT_ENABLE matches the 4-bit
stride of XGMAC_MTL_ECC_INT_STATUS (TXCES at 0, RXCES at 4, ECES at 8,
RPCES at 12), and dwxgmac3_mtl_errors[] maps bit 16 to SCES (MTL SGF GCL)
and bit 20 to RXFCES (MAC RXF).  Writing BIT(16) when mrxfee is set
enables SGF GCL correctable-error interrupts while leaving MAC RXF
correctable-error interrupts masked.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..cd19210258fb3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
[ ... ]
> @@ -837,26 +839,113 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {
[ ... ]
> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
[ ... ]
> +		value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
[ ... ]
> +	} else {
> +		safety_cfg =3D &all_safety_feats;
> +	}

[Severity: Medium]
Does skipping the status drain when safety_cfg is NULL leave stale faults
latched on link up for XGMAC and DT DWMAC5 platforms?

All in-tree XGMAC and DT DWMAC5 platforms leave priv->plat->safety_feat_cfg
as NULL, so stmmac_safety_feat_configuration(priv, true) enters the else
branch in both dwxgmac3_safety_feat_config() and
dwmac5_safety_feat_config() without draining the ECC, FSM, or DPP status
registers.  Any fault latched after stmmac_hw_setup() starts MAC and DMA
(or during an XDP-enabled link-down cycle where disable and drain were
skipped) will immediately fire a safety interrupt on link up and can
trigger a full adapter reset via stmmac_global_err().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..472858e3588e8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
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
Does gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled()
break safety lifecycle symmetry across XDP attach, detach, and close?

stmmac_xdp_set_prog() cycles stmmac_xdp_release() and stmmac_xdp_open()
without calling phylink_stop()/phylink_start() or touching safety
registers.  If XDP is attached while the link is up, stmmac_xdp_release()
frees IRQs and stmmac_xdp_open() re-registers them while safety interrupts
remain armed and undrained, re-exposing the IRQ storm window; a subsequent
close (__stmmac_release() -> phylink_stop() -> stmmac_mac_link_down())
then skips disabling safety hardware before stmmac_free_irq().

Conversely, if stmmac_hw_setup() runs while XDP is attached (such as on
open, MTU change, resume, or reset), safety features are disabled and
skipped on link up, and remain permanently disabled even after XDP is
detached because stmmac_xdp_open() never re-enables them.

[ ... ]

> @@ -1199,6 +1221,9 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	if (!stmmac_xdp_is_enabled(priv))
> +		stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Can stmmac_xdp_is_enabled() in stmmac_mac_link_up() and
stmmac_mac_link_down() race with stmmac_xdp_set_prog()?

phylink_resolve() invokes the link callbacks from a workqueue without
rtnl_lock(), while stmmac_xdp_set_prog() updates priv->xdp_prog via xchg()
under rtnl_lock() without stopping phylink.  Beyond the unmarked data race
on priv->xdp_prog in stmmac_xdp_is_enabled(), there is a TOCTOU window
where safety features are armed while IRQs are unregistered:

CPU0                              CPU1
stmmac_mac_link_up()              stmmac_xdp_set_prog(prog)
  !stmmac_xdp_is_enabled() (true)   stmmac_xdp_release()
                                      stmmac_free_irq()
                                    xchg(&priv->xdp_prog, prog)
  stmmac_safety_feat_configuration(priv, true)
                                    stmmac_xdp_open()
                                      stmmac_request_irq()  <-- armed IRQ

The same window occurs on XDP detach between xchg(&priv->xdp_prog, NULL)
and stmmac_xdp_open() calling stmmac_request_irq().

[ ... ]

> @@ -3099,6 +3124,9 @@ static bool stmmac_safety_feat_interrupt(struct stm=
mac_priv *priv)
>  {
>  	int ret;
> =20
> +	if (!priv->dma_cap.asp)
> +		return false;
> +
>  	ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);

[Severity: Medium]
Can draining safety status registers from stmmac_mac_link_down(),
stmmac_mac_link_up(), or stmmac_resume() race with
stmmac_safety_feat_interrupt() running in IRQ context?

Those paths call stmmac_safety_feat_configuration() while safety IRQs are
registered and active, with no IRQ-safe lock or synchronize_irq()
serializing them against the safety ISR:

CPU0 (phylink_resolve)            CPU1 (<hardirq>)
                                  stmmac_safety_feat_interrupt()
                                    readl(MTL_SAFETY_INT_STATUS) -> error
stmmac_mac_link_down()
  stmmac_safety_feat_configuration(..., false)
    readl/writel(MTL_ECC_INT_STATUS)  <-- clears detail status
                                    handle_mtl_err()
                                      readl(MTL_ECC_INT_STATUS) -> 0
                                    stmmac_global_err()  <-- reset, no log

Conversely, CPU0 can drain a W1C status register before CPU1 reads the
summary status, silently suppressing stmmac_global_err() recovery.  Without
synchronize_irq(), an in-flight safety ISR can also still run
stmmac_global_err() after stmmac_mac_link_down() returns.

[ ... ]

> @@ -3734,8 +3751,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
> =20
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: Low]
The commit message states this call is added at the end of
stmmac_hw_setup(), but it remains mid-function before stmmac_mac_set(...,
true) and stmmac_start_all_dma().  Should it be moved to the end of
stmmac_hw_setup() so any fault latched during MAC and DMA startup is also
drained before stmmac_request_irq(), or should the commit message be
updated to match?

> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index 528da651ed7f0..dda37b711eb21 100644
> --- a/include/linux/stmmac.h
> +++ b/include/linux/stmmac.h
> @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
>  };
> =20
>  struct stmmac_safety_feature_cfg {
> -	u32 tsoee;
> -	u32 mrxpee;
> -	u32 mestee;
> -	u32 mrxee;
> -	u32 mtxee;
> -	u32 epsi;
> -	u32 edpp;
> -	u32 prtyen;
> -	u32 tmouten;
> +	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> +	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> +	u32 tsoee;    /* enable TSO memory ECC */

[Severity: Low]
Because this commit carries Fixes: 5c2215167d12 ("net: stmmac: Add driver
support for common safety IRQ") for stable backporting, should the
unrelated changes be split out into separate patches?

Adding mrxfee and hdmaee to struct stmmac_safety_feature_cfg (with no
in-tree XGMAC callers), exposing six new ethtool -S counters in
dwxgmac3_mtl_errors[], and fixing XGMAC_RCWE handling in
dwxgmac3_handle_mac_err() are independent of the safety IRQ storm fix;
the new fields and ethtool -S counters belong in net-next rather than a
Fixes-tagged patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-stmmac-saf=
ety-fixes-v7-0-389c805d33e1@oss.qualcomm.com?part=3D2
