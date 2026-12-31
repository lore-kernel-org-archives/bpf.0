Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706135;
	b=HMrd4rbA+7Lj/vgCOUw+LFkGuBSQJoSSaPadMS1EekitLDf4IAEocfvgPTwsvYWJGfmf
	 wNFAd4fzO+kRKeFmCccNdlJ+Y0cPAGhy9ZCqHoMGT2iIeMy//rlUeMYphcP7PIoiaF5K+
	 d9wHycrlaZC5EYP8vvfZfnJHTw9mC3Tbwt6bgPFa3mf47Q+1ApUcoBmaTqRnV2vZ8QraD
	 Dy37V8xhZ14JYEwmb0gDlfB45SsFtwWTMtF5URIrCLiN1vZ6EbT/zWK+54DLh3epKCC45
	 MvNxCi3KG/1ARPpSRSy881yIKhTdJObage6eD6m5XTAMac6yjLOBDbX8i3TOz1rwwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S99oPyu8zTDwnZNkZll22T+v4l84LQ7YkByVhjQ34t8=;
	b=gZtONliPLbeo705HoVANiChEcqsp8m4qHdnOA0Yqua+irL8+lIBfrWqucWFvkrER/huS
	 aHUF8N4tpguipA4UP1fEURVOi1v9mWoZROi5N4gPFg4uILWsyrLB0igBeDULOOngEpKiL
	 V2n+ycYLal78B4/huZISEjCe7qHsS1oiULNzyYjiOstXC3unxE8jBGL3dPFtU/Mn8/t++
	 RWNUUH0sHO1ovOghjeBalBUI0LtD9SCqW42NUYcB7hA63ob4XfTIzT4bC6oXwfuCG+cQh
	 +g/+JIUM83br6psnIFfz7zZ36VfLdp2iC4CyV+hSAFsiCKMLgm3pevoF8f0tSlagd+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0rBjAM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504CC606A68F;
	Thu, 31 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0rBjAM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B925C1F000DB;
	Thu, 31 Dec 2026 08:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706135;
	bh=S99oPyu8zTDwnZNkZll22T+v4l84LQ7YkByVhjQ34t8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0rBjAM5y2p5RWtYxVhq1T2aLHZPJ4GSTng31v3m2zd+a9dybMg0OTmhTheZyYR3H
	 CuiuMMtlJywwWzzM70gPhe91w8eP5J+z2JmsAhW5ve2jppJmpJucSOqZD3IpTniTKy
	 fTNsP77jWFhRJU33QBeVKIDsdeyQZ5LnQkowUFM7t39oBQD8AIsbzGqmZn0neulD/U
	 QEF5aRhNMaUvKnUFMQ9Ek18lSqwLnQJLQuG/Jb0NyL8UrDgY1s8Q6uqtsYLrviBeiO
	 IkMosBtCIlXXlV1VCTTXVu6Ui9mMxp5i/qFIvs5Gmi/l1PvozdXoJFDivmIhk3lwDm
	 es8uNB7dzDdSA==
Message-ID: <sashiko-outbox-293737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v11 2/2] net: stmmac: fix MAC safety IRQ storm
 before handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261230-stmmac-safety-fixes-v11-2-d6d144db9c69@oss.qualcomm.com>
References: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
 <20261230-stmmac-safety-fixes-v11-2-d6d144db9c69@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 08:35:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: XDP reload cycles safety IRQs and races with
  mac_link_up()
- [Medium] net: stmmac: stmmac_xdp_open() carrier_on leaves safety
  checkers off
- [Medium] net: stmmac: unsynchronized safety status drain races with
  safety ISR
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits DCACHE ECC
  disable bit
--

commit ad0e5aeee966b15d10dec74acd205b122cf98835
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit disables and drains the FuSa safety checkers during
stmmac_hw_setup() and stmmac_mac_link_down(), re-enabling them in
stmmac_mac_link_up(), and moves phylink_start() in __stmmac_open() after
IRQ registration.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index 0107c15e1d390..c1db3f34b862f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -279,6 +279,14 @@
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
> +/* BIT(5) is reserved */
> +#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disabl=
e */
> +#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Check=
er Disable */
>  #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4

[Severity: Medium]
Does leaving BIT(5) unset in XGMAC_MTL_ECC_CONTROL leave the DMA Descriptor
Cache (DCACHE) ECC checker enabled on DWXGMAC3 cores synthesized with it?

dwxgmac3_safety_feat_config() enables XGMAC_DCEIE alongside XGMAC_TCEIE in
XGMAC_DMA_ECC_INT_ENABLE, and dwxgmac3_dma_errors[] decodes uncorrectable
and address-mismatch DCACHE errors (DAMS, DUES) right after TSO errors.
Because clearing XGMAC_DMA_ECC_INT_ENABLE only masks correctable errors,
uncorrectable DCACHE faults can keep asserting the safety IRQ during
stmmac_hw_setup() and while the link is down, defeating the IRQ-storm fix.

Synopsys coreConsultant databooks mark control bits for unsynthesized
memories as reserved, so it may be worth checking whether BIT(5) (or
another bit) disables the DCACHE ECC checker on DCACHE-enabled cores.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 725479c0fdc67..02d9616b544d4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c

[ ... ]

>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev));
> =20
>  	stmmac_mac_set(priv, priv->ioaddr, false);
> +
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);

[Severity: Medium]
Can the W1C safety status drain in stmmac_safety_feat_configuration() race
with the safety interrupt handler while safety IRQs are still active?

stmmac_mac_link_down() (as well as stmmac_mac_link_up() when
plat->safety_feat_cfg is non-NULL, and stmmac_resume() -> stmmac_hw_setup())
drains the detail W1C status registers in dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() without a lock shared with the safety ISR or
a synchronize_irq() barrier:

CPU0 (workqueue/process)          CPU1 (<hardirq>)
stmmac_mac_link_down()            stmmac_safety_interrupt()
  stmmac_safety_feat_config()       stmmac_safety_feat_irq_status()
                                      mtl =3D readl(MTL_SAFETY_INT_STATUS)
    val =3D readl(MTL_ECC_INT_STATUS)
    writel(val, MTL_ECC_INT_STATUS) <-- clears detail status
                                      handle_mtl_err()
                                        reads 0 (no log, no sstats)
                                      ret |=3D !corr
                                      stmmac_global_err() <-- unlogged reset

When this happens during __stmmac_release() -> phylink_stop() ->
stmmac_mac_link_down() (before stmmac_free_irq()), stmmac_reset_subtask()
runs after rtnl_unlock() and calls dev_close() and dev_open() without
checking netif_running(), unexpectedly reopening a closed interface.

If CPU0 drains a latched uncorrectable fault before a pending ISR reads the
summary register, the fault is silently dropped without logging, sstats
accounting, or recovery.  Without synchronize_irq(), an in-flight safety
ISR can also keep running after stmmac_mac_link_down() returns while
stmmac_suspend() proceeds to clock or power gating.

Serializing safety register accesses with an IRQ-safe spinlock shared with
the safety ISR and synchronizing the safety IRQ before power-down would
avoid these races.

> @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
>  				   phy_modes(interface), speed, ERR_PTR(ret));
>  	}
> =20
> +	stmmac_safety_feat_configuration(priv, true);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, true);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, true);

[Severity: Medium]
Can stmmac_mac_link_up() re-enable the safety checkers while
stmmac_xdp_set_prog() has unregistered the safety IRQs?

stmmac_xdp_set_prog() cycles stmmac_xdp_release() and stmmac_xdp_open()
under rtnl_lock() without stopping phylink, while phylink_resolve() runs
stmmac_mac_link_up() asynchronously without rtnl_lock():

CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq()
    netif_carrier_off(dev)
                                  stmmac_mac_link_up()
                                    stmmac_safety_feat_configuration(...,
                                                                     true)
                                      <-- arms checkers without safety IRQ
  stmmac_xdp_open()
    stmmac_request_irq()          <-- safety IRQ can storm immediately

As noted in the commit message, stmmac_xdp_release() also already frees the
safety IRQs without disabling active checkers when the link is up, and
stmmac_xdp_open() re-requests them without masking or draining latched
status first.

[ ... ]

> @@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			goto clk_unblock;
>  	}
> =20
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);
> =20
>  	ret =3D stmmac_rx_ipc(priv, priv->hw);

[Severity: Medium]
Does disabling safety features in stmmac_hw_setup() cause a regression where
all FuSa checkers stay permanently disabled after an XDP program is attached
or detached while the link is down?

With stmmac_mac_link_up() now the sole place that enables safety checkers,
attaching or detaching an XDP program on a running interface while the
physical link is down runs stmmac_xdp_open(), which unconditionally calls
netif_carrier_on(dev).  When the physical link later comes up,
phylink_resolve() checks phylink_link_is_up() (which reads
netif_carrier_ok(pl->netdev)), sees cur_link_state already true, and skips
stmmac_mac_link_up(), leaving all safety checkers off until a later
link-down/link-up transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-stmmac-saf=
ety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com?part=3D2
