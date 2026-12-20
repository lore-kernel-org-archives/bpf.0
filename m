Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727761;
	b=JwsOJunE5LB7JMGaaeF4eElDaMZDtvj7lMRsrgySeNSwE4rqdPLDvyyFp4jVyInDXAYt
	 BNFavGesTEd9F4U/KcwYB/Jh0uHFSbq/+/zVvyZiyt9kcRjjptGQoQNPRBMRq6zeF1l9e
	 THJojj4fkqU+qCHU1q9PkpMoDWgHRCvvj3Nr0wBS+gkSfFbfI6oAjMbJ/Guhoo4KZK9cr
	 /IJGchHmqbC+ZfFZcrKK0EriGPHAvkGhFjGjYPN21WJjpHgM45HA+XIGYYA0czoagi3ZR
	 lOTcp5AfE0zo4X5DHJDcvNIL9oTK8y0EXv29Cyo70gNZq5oSa3jkcPK3tb8MqA1ZPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727761;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=91iJ2HyBpu1ss4Tiie+F+y9LccmigqVtK9qgq0cWZ/g=;
	b=cANfV0DPLiUeLUsOBoWrmNK4/dFo+6YTO3jLN2jcVv/Xj+EkSzzII2O5wba+1M8m5ZpW
	 7RXD1MFJ2QhAbhCukwMDS4z8hy311a9Dzy3oRnjRKuaJ+mY+2dSizaDeNwKvmzZU2E9XM
	 ORDO2Qe+Gi1dYjUgtporxANmzsXG26XFj2gkrLcCG/Xs9MWOf7153EMd0oh2DCcyoXLML
	 xti3OwCESYfGUPDoBXMoMaDyQBSX/eIVxw6mft0g7ik9aGaZcyrOp39zfEptui9xS7cOH
	 tbHy3ak3nxFaxiKpx7X4Zzrb50ibb1HgtGbeoYdCe4aE0FJLHBK9Ka7bB1dZLXxl7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ716upG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C819606A334;
	Sun, 20 Dec 2026 00:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ716upG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C066B1F000DA;
	Sun, 20 Dec 2026 00:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727761;
	bh=91iJ2HyBpu1ss4Tiie+F+y9LccmigqVtK9qgq0cWZ/g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CJ716upGo6Siu8OTC7ZlXY4MH0qWndYQijblZKon55Av4rxN8y/756q3YsuuAq79N
	 +o19NCk86Q/FF6BssfCoYk0cCHLtCTOJ6jWm6Tmg35+TvkDfm8Ntx2QZT1Y7G5ohPb
	 Lw/vHwsWuQb2WutultcF5RjJPk109y/DcWRAOHDHMGm21rBqiCKqFlZrvwXTZJ4MmC
	 hXK79fT8akFzerwUq4zNGiACD1E8ivtTLHcy52GVZmx7KNNYu6em4G2ofOH0qmhVzB
	 /f+8zm7TYSCBWE7rz2RAdt8rTNeqzV+vrI3SCijM2vVZRvxuHYcclzScK132vxNz9U
	 kqhedMrKy/H7A==
Subject:
 Re: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to build system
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
Date: Sun, 20 Dec 2026 00:49:19 +0000
Message-ID: <179772775932.3147.7426570943164310572@kernel.org>
In-Reply-To: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] `config DWMAC_BRCM` declares `depends on COMMON_CLK` (Kconfig
  line 427), but the driver it builds never uses the clock framework.
- [Low] `config DWMAC_BRCM` depends only on PCI (and COMMON_CLK), but the
  driver cannot work without MSI or MSI-X.

--

net: stmmac: Add BCM8958x driver to build system

This adds a DWMAC_BRCM Kconfig entry and a Makefile rule so the BCM8958x
PCI glue driver (dwmac-brcm.c) gets built. It also adds a MAINTAINERS
entry for the new driver files.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> index c3346b686999e..6f482ba87ead4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -421,6 +421,17 @@ config DWMAC_LOONGSON
>  	  This selects the LOONGSON PCI bus support for the stmmac driver,
>  	  Support for ethernet controller on Loongson-2K1000 SoC and LS7A1000 bridge.
>  
> +config DWMAC_BRCM
> +	tristate "Broadcom XGMAC support"
> +	depends on PCI

[Severity: Low]
Should this also depend on PCI_MSI?

brcm_config_multi_msi() in dwmac-brcm.c asks for exactly BRCM_VECTOR_MAX
vectors and has no INTx fallback:

	ret = pci_alloc_irq_vectors(pdev, BRCM_VECTOR_MAX, BRCM_VECTOR_MAX,
				    PCI_IRQ_MSI | PCI_IRQ_MSIX);

With CONFIG_PCI_MSI=n, the pci_alloc_irq_vectors_affinity() stub in
include/linux/pci.h does this:

	if ((flags & PCI_IRQ_INTX) && min_vecs == 1 && dev->irq)
		return 1;
	return -ENOSPC;

PCI_IRQ_INTX is not set and min_vecs is 9, so this always returns
-ENOSPC. dwxgmac_brcm_pci_probe() then fails with "failed to configure
IRQ".

In that configuration the module builds, loads and binds to the device,
but probe can never succeed. Would adding depends on PCI_MSI, or an INTx
fallback, be the better choice here?

> +	depends on COMMON_CLK

[Severity: Low]
Is the COMMON_CLK dependency needed?

dwmac-brcm.c includes <linux/clk-provider.h>, but it never calls a clk
consumer or clk-provider API. Its only clock-related code is two fixed
rates in brcm_plat_data_setup():

	plat->clk_ptp_rate = 125000000;
	plat->clk_ref_rate = 250000000;

stmmac_libpci.c has no clk usage either, and STMMAC_ETH does not depend
on COMMON_CLK. DWMAC_MOTORCOMM is a similar PCI glue driver. It also
sets plat->clk_ref_rate and uses only depends on PCI and select
STMMAC_LIBPCI.

As written, this hides the driver on PCI kernels built with
COMMON_CLK=n. Could the dependency and the unused clk-provider.h
include be dropped?

> +	select STMMAC_LIBPCI
> +	help
> +	  Support for ethernet controllers on Broadcom BCM8958x SoCs.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015600.162555-1-jitendra.vegiraju%40broadcom.com
