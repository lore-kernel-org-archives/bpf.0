Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706134;
	b=NsGD3NNwCFloYzxr/bV85QdDb/x8OmYjPpgia5mq4+kTEPct1VeDdhXfK8W5r7rOYOWm
	 QwgLJFUMz9ukpENi+UHLZhVGtxcLA82Btzv1okbKaKukdi1354agocoW0Awy2xt9ORHFk
	 wyVBKlq9lvcy7rvKI42IV18dmLZWNGN5F4wUZrOxIsrT7tcGyOj1WPMX80e3KjZKDh2jb
	 nrsbVZgEwYUtKP68fhgWbjgonnnQfXh8mDVjv7z6lkvtguTLPmwrkCHWdiPi85UBT8Myt
	 KcMY/SH86TrkOU7FSW4DsOLDBgx+mTjNA9YJK8mN1vQzryBW7gBbK4fJ4oXkIfXor0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GSWMRbLC7eSRJ8qUvmjf0qLFHMnMIur0vYUuEdYohB0=;
	b=35Gz1H7WDxYtX2BRgxWC7y3VE/vcycjwK7HD31sJ8Zs7mJM4KkdlN+fEncm/qaiCIAaP
	 gS5QVlZdxyg9GkXdLYBB9i0D/gjLI1kx+7lUWrlfaTtyt9iqSd34U3iza+0VJNBMXC/fa
	 3CknCyEGPuEW4yA5Lxb3EO3Ka2ROzmsm46CC5ZkSsbAWZ+GlpXSTp2nFESKbTcMSbSeGe
	 //00l/7kafpPfScbqiT7zEmuhksJLMLV6UCm5PVab8azYReHQiuS4oT6y9YKRhA9Is+R6
	 5Tt5bR6kwzFb06cJC4o0xpTNS22adse0r6rWTkKo2GG57aIA8315jJbBKhIUEIPL0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4Vy7Xvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92B8606A31F;
	Thu, 31 Dec 2026 08:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4Vy7Xvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2791F000DA;
	Thu, 31 Dec 2026 08:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706134;
	bh=GSWMRbLC7eSRJ8qUvmjf0qLFHMnMIur0vYUuEdYohB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4Vy7Xvhifa+szWjcV401q8gVvfIYsN2lJ/eWF4PdDsyoYok00jeG9LaSDQVOhUsn
	 3xTSOf3X0JrOdL1DPu6rtv+JcJZC43YsDLS3E0YIxNOGQR+b2+0w6A2aunh/00BgNU
	 Zs1t6sh51D5vPS9f9Xxz7oeGpQC07h2b391R5IZrBMn0m6378r5TzlBHfFYK0R/Fop
	 sAdOVl7L3MaAEaU8KeWRQXb02LHIishuw+ruseytY2N+PfgvidrkdW7u1Pp92kPiYr
	 zncBgTEpz7xm9yUPoZb1kDKUzg8R3tS6IH0vCYiF+gKT0ZjKknQergMSwQgCarv/qg
	 mAAAMCsVHRqkg==
Message-ID: <sashiko-outbox-293736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v11 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA
 reset timeout after safety error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261230-stmmac-safety-fixes-v11-1-d6d144db9c69@oss.qualcomm.com>
References: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
 <20261230-stmmac-safety-fixes-v11-1-d6d144db9c69@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 08:35:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: qcom-ethqos: pre_reset skips loopback if
  phy_mode becomes NA
--

commit f6fcce85f340816e55d9554a39de9d360024321e
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit adds a pre_reset callback to plat_stmmacenet_data, invoked by
stmmac_reset() before the DMA soft reset, and implements it in
dwmac-qcom-ethqos to re-enable SGMII TX-to-RX loopback and
RGMII_CONFIG_FUNC_CLK_EN.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..48633e0a36e90 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_pri=
v,
>  	ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE_SGMII=
);
>  }
> =20
> +/* The DMA soft reset needs an RX clock. When the external PHY provides
> + * none (e.g. CDR not yet locked right after serdes_powerup()),
> + * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
> + * ethqos_mac_finish_serdes() disables the loopback and only a runtime
> + * resume enables it again, which a quick close/open does not go through.
> + * Enable it, together with the functional clock, before every DMA reset.
> + * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
> + */
> +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat =3D priv->plat;
> +	struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +}

[Severity: Medium]
Can qcom_ethqos_set_sgmii_loopback() silently become a no-op here if
ethqos->phy_mode was overwritten with PHY_INTERFACE_MODE_NA?

ethqos_mac_finish_serdes() unconditionally sets ethqos->phy_mode =3D
interface, while qcom_ethqos_set_sgmii_loopback() returns early unless
ethqos->phy_mode is PHY_INTERFACE_MODE_2500BASEX or
PHY_INTERFACE_MODE_SGMII.

On a needs_sgmii_loopback platform with an AQR115C PHY,
aqr_gen1_read_status() sets phydev->interface to PHY_INTERFACE_MODE_NA
when status polling times out, and phylink_phy_change() saves it in
pl->phy_state.interface.

If phylink restarts before link recovery (for example via
stmmac_change_mtu()), phylink_mac_initial_config() passes
PHY_INTERFACE_MODE_NA to ethqos_mac_finish_serdes() without updating
pl->link_config.interface.

When the link returns at the original interface, phylink_resolve() sees
link_state.interface =3D=3D pl->link_config.interface and skips
phylink_major_config(), leaving ethqos->phy_mode stuck at
PHY_INTERFACE_MODE_NA.

On the next DMA reset without an external RX clock,
qcom_ethqos_dma_pre_reset() skips enabling loopback, dwmac4_dma_reset()
times out, and stmmac_open() fails before phylink_start(), leaving the
interface unable to recover without a rebind or reboot.

Only updating ethqos->phy_mode in ethqos_mac_finish_serdes() for valid
SerDes interface modes would keep the pre_reset loopback working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-stmmac-saf=
ety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com?part=3D1
