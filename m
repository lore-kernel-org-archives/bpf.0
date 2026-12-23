Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000112;
	b=kKzCmC1Nz+jdDQOSOK+veMk91W4B52all7c6HYqr+WRaBVCgAx0Fmvyi1Ov7jDyLGWoR
	 gxPZiF9+7BybvYSWMqi1Q0Zge5bC4eTlju+4jSxfqbALtXccovZpt2PgWjfslurUXmU/H
	 dQ6bZHlItVNrfZ9xlY4m1glo5ahGPGj1vHUiHy/xGUHEKncgvfyaAVmfgQUV27YiMQlB9
	 kwlD8QEcN+K+qHqBFCzK8iCIXbWxouXNh9LgBQpRWzpKDGc2HgqrStGCquhuJP4ub/nw5
	 vmabsICIjF1Rb5Hbht66hkudeSScfSW/cYxSv9NR0reCEsLQZIU66F86Np2e5uecdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=08P5czLj8dg3f0czSIeERnchmooBJYgzHP+FmEZR9yI=;
	b=I02XFoExEx5VTiJDtYqyLONv6masWtMGWjJ9idzCKratIqDDysJfQ6wflwWdW6JcaB5z
	 S7HewpNc6Vegq1r1D5oK5agiCB5OC4DglHVuZtwvUYpzkPJYZ/lwYE2h2ymcxorZ19etE
	 Qj40TJLNZhvg1guj+wbSUY9EVlSo4cISik/YGOtuC9oz5oT94oizIuKTqzRGYbinbbmEF
	 ewnktVI0HnQdnVyGQQ8jUhpWX/k/dvM716HFaOW11ZjjU8URAQvpSxrvgJmosO1xgWYyI
	 xFWRXfv5mI6rITozH9ztKGPxQ6erQKUI6Rycrig8QAjGF33wiZ39dmKTLP/GOlRONig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGGAigX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3622606A31A;
	Wed, 23 Dec 2026 04:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGGAigX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4B51F000D9;
	Wed, 23 Dec 2026 04:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000112;
	bh=08P5czLj8dg3f0czSIeERnchmooBJYgzHP+FmEZR9yI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dGGAigX2eFLR7jMy2Qeq2y5JofdmAqbGlqR51v5PryhlNYIbUEiNeGMnOdTnWsS3c
	 7d4Qlczi3dWY9d9bqyvA2Uhf2+G1B1eRgAAxKaqRGHRHTy1D/hnMYIgi2ThQRfM3Wu
	 Ao1wBBtGiwYaYAaE5+X8IpYiKyc7WCoabppmrsPsG2p//7ws8x0J0h/lvn9VhzbigO
	 OBtVed1P0O3R3tdf9k6HH42958WeQBFdoOkxtEUqk+b886VtMS8buVIfZUuWe8sYEh
	 G2i05rcn5ooHiyyw0AFjhObfklQEGaIpI9NAehVq9zKMwHtpUJrXriP5aXWYiM7/FM
	 BsvTbroYN6ZOg==
Message-ID: <sashiko-outbox-285489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
 <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 04:28:31 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] net: stmmac: XDP reopen cycles IRQs without draining safety
  HW or phylink
- [Medium] net: stmmac: unsynchronized safety status drain races with
  safety ISR
- [Medium] net: stmmac: __stmmac_open() registers IRQs before
  phylink_start() and NAPI
- [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
  ECC disable mask
- [Medium] net: stmmac: toggle safety checkers while MAC Rx/Tx and DMA
  are active
- [Low] net: stmmac: safety_feat_config() relies on fragile all-zero
  sentinel checks
- [Low] net: stmmac: Fixes-tagged patch bundles new features and ethtool
  -S counters
--

commit 3dc091ef9e6ab90227ae66403d455f971e3cd580
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This patch disables and drains hardware safety interrupt sources during
stmmac_hw_setup() and stmmac_mac_link_down(), and re-enables them in
stmmac_mac_link_up(), while moving phylink_start() and stmmac_vlan_restore()
after stmmac_request_irq() in __stmmac_open().  It also adds per-feature
gating and new error descriptors to the XGMAC3 safety code.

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
Can safety_feat_config() take an explicit bool enable parameter (or use a
separate disable callback) instead of encoding disablement as an all-zero
struct?

stmmac_safety_feat_configuration() already receives bool en, and
safety_feat_config is a driver-private callback with only two
implementations (dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config()) and one call site.  Overloading a single
pointer forces both callbacks to duplicate a manual per-field zero check
that is easy to desync when struct stmmac_safety_feature_cfg grows.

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
Does XGMAC_MTL_ECC_CONTROL omit BIT(5) for the DMA descriptor cache ECC
checker?

XGMAC_DMA_ECC_INT_ENABLE defines XGMAC_DCEIE right after XGMAC_TCEIE, and
dwxgmac3_dma_errors[] defines DCES/DAMS/DUES right after TCES/TAMS/TUES.
Because XGMAC_MTL_ECC_CONTROL uses active-high disable bits and clearing
XGMAC_DMA_ECC_INT_ENABLE only masks correctable-error interrupts, leaving
BIT(5) cleared in dwxgmac3_safety_feat_config() on cores with descriptor
cache ECC would allow uncorrectable or address-mismatch faults to assert the
safety IRQ during setup or link-down.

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
Should the status drain also run when safety_cfg is NULL?

All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() takes the else
branch in both dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config()
without draining stale status registers.

Because stmmac_hw_setup() starts the MAC and DMA after the initial drain
(and stmmac_xdp_release() frees IRQs without disabling safety hardware), any
fault latched before link-up stays pending and fires a spurious safety IRQ
or triggers a reset via stmmac_global_err() as soon as link comes up.
Assigning all_safety_feats before draining avoids this asymmetry.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..74f8eafc035bf 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_confi=
g *config, unsigned int mode,
>  	return 0;
>  }
> =20
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, b=
ool en)
> +{
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_dbg(priv->dev, "Enabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg);
> +		} else {
> +			struct stmmac_safety_feature_cfg disable_cfg =3D {};
> +
> +			netdev_dbg(priv->dev, "Disabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg);
> +		}
> +	} else {
> +		netdev_dbg(priv->dev, "No Safety Features support found\n");
> +	}
> +}

[Severity: Medium]
Can draining safety status registers in stmmac_safety_feat_configuration()
race with stmmac_safety_feat_interrupt() in hardirq context?

There is no lock shared with the safety ISR and no synchronize_irq() when
disabling safety features in stmmac_mac_link_down(), stmmac_mac_link_up()
(with non-NULL safety_feat_cfg), or stmmac_resume() -> stmmac_hw_setup():

CPU0 (kworker / process)            CPU1 (<hardirq>)
stmmac_mac_link_down()              stmmac_safety_interrupt()
  stmmac_safety_feat_config()         stmmac_safety_feat_irq_status()
                                        readl(MTL_SAFETY_INT_STATUS)
    val =3D readl(MTL_ECC_INT_STATUS)
    writel(val, MTL_ECC_INT_STATUS) <-- drains detail status
                                        handle_mtl_err()
                                          readl(MTL_ECC_INT_STATUS) =3D=3D 0
                                        returns non-zero (!corr)
                                      stmmac_global_err() <-- no fault logg=
ed

In the reverse order, draining before the ISR reads the summary status
silently drops an uncorrectable error and skips stmmac_global_err()
recovery.

Without synchronize_irq() in stmmac_mac_link_down(), an in-flight safety ISR
can also keep accessing safety registers across stmmac_mac_set(..., false)
or platform clock gating during stmmac_suspend().  In addition,
stmmac_suspend() leaves the safety IRQ registered, so stmmac_resume() ->
stmmac_hw_setup() runs DMA SW reset (re-enabling default FuSa interrupts)
and drains status while stmmac_safety_interrupt() is live.

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);
[ ... ]
> @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
> =20
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_feat_configuration(priv, true);
>  }

[Severity: Medium]
Does toggling safety features outside stmmac_mac_set() leave live traffic
running without hardware ECC, DPP, and FSM protection?

Both dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() disable
the hardware ECC, data-path parity, and FSM checkers themselves, not just
interrupt reporting.  Disabling them before stmmac_mac_set(..., false) on
link-down and re-enabling them after stmmac_mac_set(..., true) on link-up
(and after stmmac_start_all_dma() in stmmac_hw_setup()) lets frames traverse
the FIFOs while checkers are off, which can break safety coverage or trigger
spurious uncorrectable errors once checkers are turned back on.

Should safety features be disabled after stmmac_mac_set(..., false) in
stmmac_mac_link_down() and re-enabled before stmmac_mac_set(..., true) in
stmmac_mac_link_up()?

[ ... ]

> @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
> =20
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);

[Severity: Medium]
Does stmmac_xdp_set_prog() still hit the safety IRQ storm on XDP attach or
detach?

When toggling XDP on a running interface, stmmac_xdp_release() calls
stmmac_free_irq() and stops DMA/MAC without calling
stmmac_safety_feat_configuration(priv, false), and stmmac_xdp_open() later
calls stmmac_request_irq() without draining latched safety status.

In addition, phylink stays active during stmmac_xdp_set_prog(), so
phylink_resolve() can run stmmac_mac_link_up() ->
stmmac_safety_feat_configuration(priv, true) between stmmac_xdp_release()
and stmmac_request_irq(), re-arming safety interrupts right before IRQ
registration.

[ ... ]

> @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev,
> =20
>  	stmmac_init_coalesce(priv);
> =20
> -	phylink_start(priv->phylink);
> -
> -	stmmac_vlan_restore(priv);
> -
>  	ret =3D stmmac_request_irq(dev);
>  	if (ret)
>  		goto irq_error;
> =20
> +	phylink_start(priv->phylink);
> +
> +	stmmac_vlan_restore(priv);
> +
>  	stmmac_enable_all_queues(priv);
>  	netif_tx_start_all_queues(priv->dev);
>  	stmmac_enable_all_dma_irq(priv);

[Severity: Medium]
Can moving stmmac_request_irq() ahead of phylink_start() and
stmmac_vlan_restore() drop RX interrupt notifications on GMAC and MAC100?

At this point MAC Rx/Tx and DMA are already running from stmmac_hw_setup(),
while NAPI queues and DMA IRQs are still disabled.  On DWMAC_CORE_GMAC and
DWMAC_CORE_MAC100 in single-IRQ mode, any shared or MAC/PCS/LPI interrupt
firing during phylink_start() or stmmac_vlan_restore() enters
dwmac_dma_interrupt(), which unconditionally writes (intr_status & 0x1ffff)
to DMA_STATUS even when DMA_INTR_ENA_RIE is 0.

Any RX frame DMA'd during link bring-up has its DMA_STATUS_RI cleared
without scheduling NAPI, stalling reception until another packet arrives.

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
> +	u32 mrxpee;   /* enable MTL RX parser memory ECC */
> +	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
> +	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
> +	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
> +	u32 epsi;     /* GMAC4: enable parity port for external interface */
> +	u32 edpp;     /* enable data path parity protection */
> +	u32 prtyen;   /* enable FSM parity checking */
> +	u32 tmouten;  /* enable FSM timeout feature */
>  };

[Severity: Low]
Should the new XGMAC3 feature additions be split out of this Fixes-tagged
patch?

Because this commit carries Fixes: 5c2215167d12 ("net: stmmac: Add driver
support for common safety IRQ"), it is queued for stable backporting.
Adding unused mrxfee and hdmaee fields to struct stmmac_safety_feature_cfg,
exposing six new ethtool -S counters in dwxgmac3_mtl_errors[], and changing
XGMAC_RCWE handling in dwxgmac3_handle_mac_err() are unrelated to the IRQ
storm fix and widen the backport surface; feature additions belong in a
separate patch for net-next.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-stmmac-saf=
ety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com?part=3D2
