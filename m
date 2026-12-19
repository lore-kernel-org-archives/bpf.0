Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645383;
	b=kTF/31vNRL1gr77D7moq2OnLDjqKLdVOuYgMLzDcr8wBdLTgAbNtmjkY7N/IZY2z+ON2
	 I1DsdLRjzQgjVMxmxVVl/P6prHs2eO7HeGmqDyvg0OI9/+NjLgdq9MXvyaqR+bPCWKVIT
	 jSlHqZFBi8+pfxDojdkRrhtndmGP9Uu23KJkfkbsbAjVIqQLrprze39OIdW5p0RjMJh4G
	 foTcEnz10MCixhG2qNU5s1G9ymzeZPbaotjJragftRkwc7IviiPWEYFKGcNgQHv5dSmKc
	 BR/zxQeqmb+I+X7wUxFBr+Yr85/QF38obrVP3IoNIXWmYgIJnRZCttxreDxT5Asoj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OaAW28ryJXOe39KUL5//gVp3IdaDJovMBmrNMZW0fvs=;
	b=pQbzQPQh/DD23BVBIqcOJW2b+Gn6fU01/qfMNq5A8hbIMCRWV/1DkHbl2n8N6yFtVKPo
	 J9zvwh0RD4AmbGITSoQwrGB9EHkuncue4NLqRmBzdGXKIKqWhg8knfuCQteUsI8r4HeGv
	 Q21MxZQwLaFKODvwpr1svSr0rDU9qGTMInRCdatZqdRqKs7/0zXOr43dGpP9soNIJnhTW
	 XU5P+5/XYAqh9x/Z/lOfPkiqi8uA3A96M4rkZUo7mhFGmQ7e1hl+taeZx5tkBYy0lT38c
	 TcwRQFmQqPbQGEyb303HnRuLAV1iqQiloBKFbOVO0ru9MqqYVKF1Ex8spA3ne1MLPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loajhhJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6EF606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loajhhJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766BF1F000D9;
	Sat, 19 Dec 2026 01:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645383;
	bh=OaAW28ryJXOe39KUL5//gVp3IdaDJovMBmrNMZW0fvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loajhhJz3d2+wG55L0/sFb3h7lJ5tH3RuPLScmDXIhsz1I+q9SyseO85qhszt43AR
	 H1sTZAzrBpSxe7adYEzGe4rt07wEmsXWHFAlIRMq9KiuDf+fuzFp0+zawyk0dE9Kjm
	 7sFPN7D97XqzoywDJ3dLmITTscRb1goOSobg1PmQhAn09jc/2RCAt6qlK6ZqZHEpSq
	 Qoyb1Mr3UCQVQUB2kopOQe+hrZ+maQePAslW+rbUYe0oTCrVZm95oTMJu9jg4OrnVf
	 DHKEt2c3Tx8kmjeANh2xb2eNfGFa//98z4QslM+hvkPMacDQyz0ZjtfN175rVMgcDi
	 MXQTCLS2zQapQ==
Message-ID: <sashiko-outbox-278901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to
 build system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
 <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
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
Date: Sat, 19 Dec 2026 01:56:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: stmmac: DWMAC_BRCM Kconfig omits required PCI_MSI
  dependency
- [Low] net: stmmac: DWMAC_BRCM Kconfig adds unnecessary COMMON_CLK
  dependency
--

commit b071de4c46a4cf7a736a396b5e955ed575449fa9
Author: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>

net: stmmac: Add BCM8958x driver to build system

This commit adds the Kconfig entry and Makefile rule for the Broadcom
BCM8958x PCI Ethernet driver and adds a MAINTAINERS entry for it.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/et=
hernet/stmicro/stmmac/Kconfig
> index c3346b686999e..6f482ba87ead4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -421,6 +421,17 @@ config DWMAC_LOONGSON
>  	  This selects the LOONGSON PCI bus support for the stmmac driver,
>  	  Support for ethernet controller on Loongson-2K1000 SoC and LS7A1000 b=
ridge.
> =20
> +config DWMAC_BRCM
> +	tristate "Broadcom XGMAC support"
> +	depends on PCI

[Severity: Low]
Should DWMAC_BRCM depend on PCI_MSI?

dwxgmac_brcm_pci_probe() calls brcm_config_multi_msi(), which requests
BRCM_VECTOR_MAX (9) MSI/MSI-X vectors with no PCI_IRQ_INTX fallback.
When CONFIG_PCI_MSI is disabled, pci_alloc_irq_vectors() returns
-ENOSPC, so the driver can be built but will always fail to probe.

> +	depends on COMMON_CLK

[Severity: Low]
Is the dependency on COMMON_CLK needed?

dwmac-brcm.c does not call any common clock framework APIs;
brcm_plat_data_setup() assigns fixed numeric rates directly to
plat->clk_ptp_rate and plat->clk_ref_rate.  This hides DWMAC_BRCM on
valid PCI host configurations that do not enable COMMON_CLK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015600.1625=
55-1-jitendra.vegiraju@broadcom.com?part=3D4
