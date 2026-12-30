Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616566;
	b=Od0wAZDoh+4EHR9pKoXG+2LqUY9KJRBzlFhF8DzS2J4Gb4QexSn1MDEBMlw+Fkw6fEQ2
	 6wztSIkwMvOIoDrrOmhJbSfoBNNeGp006YE4PD0FViuzOnJYbANMyXBaW5rary0ChFO2u
	 alEP0Rs+5DNKfxMuWJXd2gIE9x5jn7/SzU55wNGejDFwmgN9vNZR2YGKIgYCU3BTxdIPA
	 mRJNloNE+eX1eVqBtSvaktI7EeyEYsmmDAqBFBNON5pkPPgZHW/w9nFqYrFFddLlOZJjZ
	 z1ntDeodCaNzizkagOhEPC+br3ZCurBN3vYOVyxorC7yhjLMdQJcmSu3RKmmomgWusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WQw2cWQWTcnmlvorO+/Dp22vkU7FtJuPXLiffBHHmfg=;
	b=njJyTBjiogs7qqmYDVkq49FjrvGi0TBBbe+lzqxqpHmzvenAAw7tHLS9WdaDZCFn23w/
	 yxeRz9NQ2frJd77x6Ju+ZOyWKZp2k8XGMcyf9/kKF4PO8Jg7W9WRKfgVmPsGij5XcxzKA
	 x7SpW3mNMuXQs6SGFHFjpgIwpfwxmbxg2wC3iG5eQrt7+d7r3d7t7RYBXj46lQJz0B4Rs
	 2xoy3YnI5BW1M59urtwfTug1f0quqGoaMYwzfoS+Clog72yJ9y7w0ZvDEs3e4DPtTLRi7
	 yTYXz77ojmu/xgbOdz1Og3NKm8q3I96yQUiIyMIakHYX79dKsZJMVloSe2SfELrQL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPPz4O1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467FA606A31F;
	Wed, 30 Dec 2026 07:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPPz4O1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E769D1F000D9;
	Wed, 30 Dec 2026 07:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616566;
	bh=WQw2cWQWTcnmlvorO+/Dp22vkU7FtJuPXLiffBHHmfg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cPPz4O1WDPL7vPkl5cjwjlPO91DSOzJuKwZ7wdJ8re4g/25oxEVH/tiaHZwITpn0y
	 93nrRV7RXeFP+Wckmr9V1C6BKvaPMItzrh4+syDFSpYZ8vLVe+hfFRniU+Z0oHfc1X
	 2QVal+8OAnHQzQiAAjGESRFV2BQroOFL4Wd4PoLWZjdov4kp11BZeVQwbF8CP6FGN5
	 62grZsuCEwKaMyfBoVFXX+0KAXaj89MbVyeorzEHRx0qpx3ONUl3zXYu+nMSn3qHMa
	 jZlo9aAIU+sAha9LUC49m/Qedr1WAJKMLWUNwGAI1n0+iCF6NLjdB1sHWzAkzDT1bI
	 3qyVxk7E488Sg==
Message-ID: <sashiko-outbox-292441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 2/2] net: stmmac: fix MAC safety IRQ storm
 before handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com>
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
 <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 07:42:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: XDP reload cycles safety IRQs and races with
  mac_link_up()
- [Medium] net: stmmac: unsynchronized safety status drain races with
  safety ISR
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
  ECC disable mask
- [Medium] net: stmmac: __stmmac_open() runs phylink_start() before
  enabling NAPI/DMA IRQ
--

commit f4bddc2b5935222930d31a1a0995db1f950bdaa9
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit disables and drains the FuSa safety checkers during
stmmac_hw_setup() and stmmac_mac_link_down(), re-enables them in
stmmac_mac_link_up(), and moves phylink_start() after
stmmac_request_irq() in __stmmac_open().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index 0107c15e1d390..331f5eb92ed4c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -279,6 +279,13 @@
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
>  #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
>  #define XGMAC_MEUIS			BIT(1)
>  #define XGMAC_MECIS			BIT(0)

[Severity: Medium]
Should BIT(5) of XGMAC_MTL_ECC_CONTROL also be set on the disable path
in dwxgmac3_safety_feat_config() to disable the DMA Descriptor Cache
ECC checker?

dwxgmac3_safety_feat_config() enables XGMAC_DCEIE right after
XGMAC_TCEIE, and dwxgmac3_dma_errors[] handles DCES/DAMS/DUES right
after the TSO errors, which mirrors the BIT(5) gap between TSOED and
HDMAED.  If BIT(5) controls DCACHE ECC on XGMAC3 cores synthesized with
it, leaving it cleared keeps that checker active during
stmmac_hw_setup() and stmmac_mac_link_down(), so an uncorrectable
DCACHE error can still assert the safety IRQ before stmmac_request_irq()
or while the link is down.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 725479c0fdc67..77468002d6e05 100644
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
Can the write-1-to-clear status drain in dwmac5_safety_feat_config() and
dwxgmac3_safety_feat_config() race with the safety ISR while IRQs are
still registered?

CPU0 (kworker / close)            CPU1 (<hardirq>)
stmmac_mac_link_down()            stmmac_safety_interrupt()
  stmmac_safety_feat_...()          stmmac_safety_feat_irq_status()
                                      readl(MTL_SAFETY_INT_STATUS)
    writel(v, MTL_ECC_INT_STATUS)       /* uncorrectable bit set */
                                      handle_mtl_err()
                                        readl(MTL_ECC_INT_STATUS) =3D=3D 0
                                      return ret |=3D !corr
                                    stmmac_global_err()  <-- reset

When this happens during __stmmac_release() -> phylink_stop() ->
stmmac_mac_link_down() (before stmmac_free_irq()), stmmac_global_err()
schedules stmmac_reset_subtask(), which unconditionally calls
dev_close() and dev_open() after rtnl_unlock() and reopens a closed
interface with no error logs or priv->sstats counters.

In the reverse ordering, draining a latched uncorrectable fault before
the ISR reads the summary register silently drops the error without
logging or recovery.  Also, returning from stmmac_mac_link_down()
without synchronize_irq() lets an in-flight safety ISR keep accessing
safety MMIO registers after stmmac_suspend() gates clocks.

Serializing the status drain against the safety ISR with an IRQ-safe
spinlock and calling synchronize_irq() after disabling would close
these races.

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
Can stmmac_mac_link_up() race with stmmac_xdp_set_prog() and re-arm the
safety checkers while no safety IRQ handler is registered?

phylink_resolve() invokes stmmac_mac_link_up() without holding
rtnl_lock(), whereas stmmac_xdp_set_prog() cycles stmmac_xdp_release()
and stmmac_xdp_open() under rtnl_lock() without stopping phylink:

CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq(...)
                                  stmmac_mac_link_up()
                                    stmmac_safety_feat_configuration(true)
                                      <-- armed with no IRQ handler
  stmmac_xdp_open()
    stmmac_request_irq()

Even if the link was down before XDP reconfiguration started, a link-up
in that window enables the safety checkers while the safety IRQ is
unregistered, and stmmac_xdp_open() then calls stmmac_request_irq()
without masking or draining safety status first.

[ ... ]

> @@ -4301,14 +4316,14 @@ static int __stmmac_open(struct net_device *dev,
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
stmmac_vlan_restore() lose RX interrupts on legacy GMAC, MAC100,
Loongson, and sun8i controllers in single-IRQ mode?

phylink_start() and stmmac_vlan_restore() perform sleeping MDIO
operations and enable integrated PCS interrupts while NAPI and DMA
interrupts are still disabled.  If any interrupt fires on dev->irq
during that window (from a shared IRQ, integrated PCS, or EEE LPI),
stmmac_interrupt() invokes dwmac_dma_interrupt() (or the Loongson/sun8i
equivalent), which unconditionally clears DMA_STATUS_RI even when
DMA_INTR_ENA_RIE or NAPI is disabled.  If incoming traffic fills the RX
ring during this window, RX reception can wedge permanently as
described in 087a7b944c5d ("net: stmmac: only enable DMA interrupts
when ready").

Calling stmmac_vlan_restore() before stmmac_request_irq() and moving
phylink_start() after stmmac_enable_all_dma_irq() (matching
stmmac_resume()) keeps phylink_start() after stmmac_request_irq()
without widening this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-stmmac-saf=
ety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com?part=3D2
