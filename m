Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280871;
	b=EIhzJK/B0XfnKNmQcqfbZBSJgIfVLOMPcejYPilUOVq47hi5sHdw/3bE/MYLtyhoet98
	 Wy9LL4aSHpelAwqf1L3EgqNY8sguR+VFWV0fzmeMvfY7yiKOIbDN3Iqy/ZIF7ez4TXg03
	 5iyyNgLITQyccPWLHDj4FeXt9vDfZXzyzum+ID2lu7v6xYLKahPhXliX3btEo5tA3UVEl
	 RNhlz8T3ly2b/SrQiRrJkScqH4kTSu5ipXOtb0rvUI7ViWnenGV6B236wAzT01k8dC/w9
	 dstVIMx2ETZET8ZYkNWeU+2O8m1vSKXXAciQrfNaU/fk+0/uYT9Pp0f0cmC6wfm/KYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pXAjzvxcWcfNnz1agt6n6aI5NkxhgCnlUfXUZ+kYhbE=;
	b=sVIO7nRGmnpdF/KRo8VG30Ettd3skCInO/1KS7AewQUp5P5V04sgkBSuovuoz84LS6DV
	 UBlN8hJKI/ySqBqj5XcXcQ192PgB8xpqC1SFlkMrU5AUSrkfnSHoP0+1r+4vLYj79B9FW
	 hbZDF58+akC+HAGcsxiirbILrDuqo7GR6B9Ld9pPs+O6t0iovMUNsj+a1B3jFc4imgMok
	 yZR/ERhKqVmgOGsJdZxxTyCH2alyE+U3jOvpZNVW39GyFEUn9sUVu/Kr2UgyOeTGzsCJN
	 1ON0g7Mgk57MvCBvBgn0TEezNqFloSZ4XXz5RAQG9Li46hESlfIjulJ5r4B70OSvGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZf2vQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C339606A31A;
	Sat, 26 Dec 2026 10:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZf2vQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6791F000D9;
	Sat, 26 Dec 2026 10:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798280870;
	bh=pXAjzvxcWcfNnz1agt6n6aI5NkxhgCnlUfXUZ+kYhbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFZf2vQY4rCC/BOlEh8MHU1ZBF6OH6PhuY3pN7f9wiTzKHsgxqYf9Wzp59Uz4fhMi
	 AiXsDRnA8jOCkAmmVDH6OX78djBJ3MSnzvRtT9DP6WGCYjJzV+ECItPGdSA6mWKP0X
	 UECq6KBGbyvCPSbTNQplRvRqFJGIurJLAQlBUSkd8wogcmW1hXzdEMu65etaMYLfBZ
	 HVuxBglSHjCUw6/g3kI510PfrLXdQl4zk/VCyUYzB5S/5OrtTCJrw7OXD0eZoGA0Zg
	 3PD6VTfl2b6leSpRMIaYbrS4uucBx1WNh/L32+bbneBh8XSPqOPpKWmCCSvvRW33pv
	 zvJm3i0U3Zssg==
Message-ID: <sashiko-outbox-288814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v9 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
 <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 10:27:50 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() never disables
  XGMAC_CPEN
- [Medium] net: stmmac: XGMAC_RXFCEIE enabled without
  dwxgmac3_mtl_errors[] entry
- [Medium] net: stmmac: unsynchronized safety status drain races with
  safety ISR
- [Medium] net: stmmac: XDP reopen cycles safety IRQs and races with
  mac_link_up()
- [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
  ECC disable mask
- [Low] net: stmmac: dwxgmac3_safety_feat_config() programs FSM timer
  without tmouten
- [Low] net: stmmac: safety_feat_config() uses fragile all-zero struct
  sentinel
- [Low] net: stmmac: Fixes patch enables unmapped XGMAC_RXFCEIE and
  unused fields
- [Low] net: stmmac: dwxgmac3_safety_feat_config() does not disable
  XGMAC_CPEN
--

commit f98594bb526d8d3d0fa89d71159093237791d957
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: fix MAC safety IRQ storm before handler registration

This commit disables and drains the FuSa safety checkers during hardware
setup and on link-down, and only re-enables them on link-up after safety
IRQs have been requested.  It also adds per-field safety_cfg gating and
RXF/HDMA ECC fields for XGMAC3.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/e=
thernet/stmicro/stmmac/dwmac5.c
> index 1d1a36930ddff..72ce95641b2bb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,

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
Could safety_feat_config() take an explicit bool enable argument (or use a
separate disable callback) instead of overloading an all-zero struct as a
sentinel?

stmmac_safety_feat_configuration() already receives bool en and is the only
caller of this driver-private callback.  Both dwmac5_safety_feat_config()
and dwxgmac3_safety_feat_config() now duplicate long field-by-field zero
checks that can easily fall out of sync whenever struct
stmmac_safety_feature_cfg changes.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index 0107c15e1d390..3114806fe8cdb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -279,10 +279,18 @@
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
Does XGMAC_MTL_ECC_CONTROL omit BIT(5) for DMA descriptor cache ECC?

Both XGMAC_DMA_ECC_INT_ENABLE (XGMAC_DCEIE after XGMAC_TCEIE) and
dwxgmac3_dma_errors[] (DCES/DAMS/DUES after TCES/TAMS/TUES) place DMA
descriptor cache ECC immediately after TSO ECC.  On XGMAC3 cores where
BIT(5) controls that checker, the disable-and-drain path in
dwxgmac3_safety_feat_config() leaves BIT(5) cleared (enabled).  Since
clearing XGMAC_DMA_ECC_INT_ENABLE only masks correctable errors,
uncorrectable (DUES) or address-mismatch (DAMS) faults could still assert
the safety IRQ before stmmac_request_irq() or while the link is down.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 7f94b92125c35..032546abf0d88 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -851,26 +851,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, =
unsigned int asp,

[ ... ]

> +		/* 2. Disable and drain FSM/DPP interrupt sources */
> +		if (asp !=3D 0x4) {
> +			value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +			value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +			value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +			value |=3D XGMAC_DPP_DISABLE;
> +			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> +
> +			value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +			writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +
> +			value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +		}

[Severity: Medium]
Does this disable-and-drain block omit clearing XGMAC_CPEN in
XGMAC_MAC_SCSR_CONTROL before draining XGMAC_MAC_DPP_FSM_INT_STATUS?

If CSR parity checking is enabled at boot or from a prior link-up, leaving
XGMAC_CPEN set allows uncorrectable CSR parity errors (CPI) to keep
asserting the safety IRQ while the link is down or before
stmmac_request_irq().  Step 7 below also enables XGMAC_CPEN unconditionally
with no gating field in struct stmmac_safety_feature_cfg.

[ ... ]

> +	/* 4. Enable MTL Safety Interrupts */
>  	value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> -	value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> -	value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> -	value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> -	value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> +	if (safety_cfg->mrxfee)
> +		value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> +	if (safety_cfg->mrxpee)
> +		value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> +	if (safety_cfg->mestee)
> +		value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error */
> +	if (safety_cfg->mrxee)
> +		value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> +	if (safety_cfg->mtxee)
> +		value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);

[Severity: Medium]
Should XGMAC_RXFCEIE be enabled here when dwxgmac3_mtl_errors[] has no
valid entry for it?

Because all_safety_feats sets mrxfee =3D 1, this newly enables XGMAC_RXFCEIE
on every ASP-capable XGMAC3 platform (contradicting the commit message
statement that a NULL cfg enables all features as before).  Entries 16
through 31 in dwxgmac3_mtl_errors[] are all marked invalid UNKNOWN, so an
RXF correctable ECC interrupt logs "UNKNOWN: Unknown Error" in
dwxgmac3_log_error() and dwxgmac3_safety_feat_dump() hides the counter from
ethtool -S.

> @@ -879,10 +963,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, u=
nsigned int asp,
>  	if (asp =3D=3D 0x4)
>  		return 0;
> =20
> -	/* 4. Enable Parity and Timeout for FSM */
> +	/* 6. Enable Parity and Timeout for FSM */
>  	value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> -	value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> -	value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> +	if (safety_cfg->prtyen)
> +		value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> +	if (safety_cfg->tmouten)
> +		value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
>  	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);

[Severity: Low]
Should the XGMAC_MAC_FSM_ACT_TIMER programming immediately below this check
safety_cfg->tmouten && csr_clk_mhz instead of only csr_clk_mhz?

When safety_cfg->tmouten is 0, XGMAC_TMOUTEN is left disabled, yet the
active timer is still programmed, unlike dwmac5_safety_feat_config().

> @@ -899,15 +985,15 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, u=
nsigned int asp,
>  		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
>  	}
> =20
> -	/* 5. Enable CSR Parity Protection */
> +	/* 7. Enable CSR Parity Protection */
>  	value =3D readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
>  	value |=3D XGMAC_CPEN; /* CSR Parity Feature */
>  	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);

[Severity: Low]
Once stmmac_mac_link_up() sets XGMAC_CPEN here, does __stmmac_release() ->
phylink_stop() -> stmmac_mac_link_down() leave CSR parity checking active
after stmmac_free_irq()?

Because the disable path in dwxgmac3_safety_feat_config() never clears
XGMAC_CPEN, a CSR parity mismatch after close or suspend can trigger an
unexpected stmmac_global_err() reset while the link is down or an unhandled
interrupt on a shared IRQ line after the handler is freed.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index c311f4e5d2d5d..fdaa3eccfc3c4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_confi=
g *config, unsigned int mode,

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

[Severity: Medium]
Can the W1C status drain in stmmac_safety_feat_configuration() race with
stmmac_safety_interrupt()?

CPU0 (kworker)                    CPU1 (<hardirq>)
stmmac_mac_link_down()            stmmac_safety_interrupt()
  stmmac_safety_feat_config()       stmmac_safety_feat_irq_status()
                                      readl(MTL_SAFETY_INT_STATUS)
    readl(MTL_ECC_INT_STATUS)
    writel(val, MTL_ECC_INT_STATUS)
                                      dwxgmac3_handle_mtl_err()
                                        readl(MTL_ECC_INT_STATUS) -> 0
                                      stmmac_global_err() <-- no error logg=
ed

If CPU0 drains a latched uncorrectable fault before CPU1 reads the summary
status, the fault and adapter reset are silently dropped instead.  In
addition, returning from stmmac_mac_link_down() without synchronize_irq()
allows an in-flight safety ISR to keep accessing registers across suspend
or teardown.  Sharing an IRQ-safe lock with the safety ISR and calling
synchronize_irq() after disabling on link-down would avoid both races.

> @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_confi=
g *config,
>  				   phy_modes(interface), speed, ERR_PTR(ret));
>  	}
> =20
> +	stmmac_safety_feat_configuration(priv, true);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, true);

[Severity: Medium]
Can phylink_resolve() call stmmac_mac_link_up() and arm safety interrupts
while stmmac_xdp_set_prog() is cycling the interface with no safety IRQ
handler registered?

CPU0 (rtnl_lock)                CPU1 (phylink_resolve)
stmmac_xdp_set_prog()
  stmmac_xdp_release()
    stmmac_free_irq(...)
                                stmmac_mac_link_up()
                                  stmmac_safety_feat_configuration(..., tru=
e)
  stmmac_xdp_open()
    stmmac_request_irq(...)     <-- safety IRQs already armed

stmmac_xdp_set_prog() leaves phylink running and phylink_resolve() does not
hold rtnl_lock().  Even without a concurrent link-up, stmmac_xdp_release()
frees the safety IRQ while safety sources are still enabled and
stmmac_xdp_open() requests it again without masking or draining them first
(as noted in the commit message), reproducing the safety IRQ storm.

> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index d01ab35bc7124..780b419cad638 100644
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

[Severity: Low]
As reported by Maxime Chevallier on v8 [1], should these new XGMAC3 fields
and per-field safety_cfg gating be split out of this Fixes-tagged patch
for net-next?

No in-tree XGMAC platform populates plat->safety_feat_cfg, and bundling
these additions together with the unmapped XGMAC_RXFCEIE enable widens the
backport surface beyond the safety IRQ storm fix.

[1] https://lore.kernel.org/r/00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-stmmac-saf=
ety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com?part=3D2
