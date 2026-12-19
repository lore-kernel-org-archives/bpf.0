Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645383;
	b=KyxN4hyRchJ21jpRg/fCEsoZaVJZ2zCJtC3neWnUnzNYVB4qwtioIwq/sfrmSekx3cnI
	 tsF0Kgx75xdToKB9q3wFC1GTLUqAJ1yqoH4xQ8WRXk7aEIFIkkOao1C/0s89/ZCyjoZdu
	 sj6tLnheVPD+Rt/xnAEcYEp1WWLIqLfqTCwJtK7Es46PHDkGf8tsoMqCiPpkfT84K02Tt
	 WElTqqJNZ5+ujnv7NWVMkxSulsrfjk7FBZX3zLmsuwnWdd1ubZQOVU77dK1bNzaKHdGZT
	 da4My9FyFDPKY/R5FuXSW815G6uICU7KzoFF0AWhEPkAfPcBSBauRwMJJOUiRVhHyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vf3EwNQicq49dZ1SEzCxx2HTremn/sGqqGU09OT/MZw=;
	b=HWyNiOd6DJ7A6x6Qfjg8hrqjH1jNy5cN9M7sj7YocjDpCsG7LlBYKxVxEU2yRbO7A6H5
	 4aCqbmTSwlKK4AT20S/EiM4DlVoRYzCebqhpRerNYH5jsi+qH49SDmi0GsujQ8NCieQeE
	 pFcR/as4JRv8DT3xXfeoyGBX4bUhyaWaOa+jmGMIWgpFBMBQ3M+reRdkOmeBkbumi0oT1
	 LEDGwKGZFp3TVru2kOupRu9z6NZWOIdIa1uCXdGB7Xx5YA3F9y2VaCIKpGIwLMbR8S4QN
	 4jLBv878QRdDJqBAaYJJ5aQQ6AC4a3kFLhdGPlJfc6gO2JNGHlr5FHSoiGq56YBN8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZdMRr1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53141606A338
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 01:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZdMRr1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21641F000DA;
	Sat, 19 Dec 2026 01:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645383;
	bh=Vf3EwNQicq49dZ1SEzCxx2HTremn/sGqqGU09OT/MZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZdMRr1eeboQIWZZ7DJZdXMQOM1X7DnpqnhaVjXAgfKnqX2KVgdmvlQnATI1GxdRn
	 DZEzBk5m+4EkuTdIpWWhYw7c9uS9W+hBufn2l1twM21BZ5WTt6CzsmKbIjqaUkT+Aq
	 otJl4YqHnJvf3ieksgKK61QnKdDoNIsufRGPfqwLCgDmAYBRMzZYLCROE4ifUHg2f5
	 cjWEG1Rxhq6/2Iknv/E0/Fa9p+oUsv6qcyCvabDZC2yFTxdRuNebzs0MzVbDeKRl0y
	 CdwTmgK2q+Pyl1QJJkkkb0+xrakAY/ul74pWbkv7ADZG6Bes6IRMhKjc6sib6J5uIB
	 mj1m2pDUP3OYQ==
Message-ID: <sashiko-outbox-278900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 3/4] net: stmmac: Add PCI glue driver for
 BCM8958x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218015600.162555-4-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
 <20261218015600.162555-4-jitendra.vegiraju@broadcom.com>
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
Date: Sat, 19 Dec 2026 01:56:22 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: stmmac: MMIO write before PCI resume in brcm_pci_resume()
- [High] net: stmmac: missing MSI-X and PCIe config restore in
  brcm_pci_resume()
- [High] net: stmmac: TX/RX queue mode_to_use left as MTL_QUEUE_AVB in
  dwmac-brcm
- [High] net: stmmac: sleeping readl_poll_timeout() in hardirq TX error
  path
- [Medium] net: stmmac: non-unique swnode name and unchecked kasprintf
  in dwmac-brcm
- [Medium] net: stmmac: ignored device_add_software_node() return in
  dwmac-brcm
- [Medium] net: stmmac: stmmac_phylink_setup() ignores secondary swnode
  on OF hosts
- [Medium] net: stmmac: unsynchronized DW25GMAC indirect DMA register
  accesses
- [Medium] net: stmmac: EP2HOST/doorbell IRQs collide with RX0 MSI-X
  vector 1
- [Low] net: stmmac: redundant pci_free_irq_vectors() devm action in
  dwmac-brcm
--

commit c50f1a3f3fc619d8fc3206024220a6907db0796d
Author: Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>

net: stmmac: Add PCI glue driver for BCM8958x

This commit adds a PCI glue driver for the Broadcom BCM8958x automotive
switch SoC ethernet controller, configuring multi-MSI-X interrupts, a
fixed-link software node for phylink, and DW25GMAC core parameters.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c b/drivers/n=
et/ethernet/stmicro/stmmac/dwmac-brcm.c
> new file mode 100644
> index 0000000000000..06c2fa521cbb0
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c

[ ... ]

> +static int brcm_config_multi_msi(struct pci_dev *pdev,
> +				 struct plat_stmmacenet_data *plat,
> +				 struct stmmac_resources *res)
> +{
> +	int vector;
> +	int ret;
> +	int i;
> +
> +	ret =3D pci_alloc_irq_vectors(pdev, BRCM_VECTOR_MAX, BRCM_VECTOR_MAX,
> +				    PCI_IRQ_MSI | PCI_IRQ_MSIX);
> +	if (ret < 0) {
> +		dev_err(&pdev->dev, "%s: multi MSI enablement failed\n",
> +			__func__);
> +		return ret;
> +	}
> +
> +	vector =3D BRCM_XGMAC_MSI_MAC_VECTOR;
> +	res->irq =3D pci_irq_vector(pdev, vector++);
> +	for (i =3D 0; i < BRCM_RX_Q_COUNT; i++, vector++)
> +		res->rx_irq[i] =3D pci_irq_vector(pdev, vector);
> +	for (i =3D 0; i < BRCM_TX_Q_COUNT; i++, vector++)
> +		res->tx_irq[i] =3D pci_irq_vector(pdev, vector);
> +
> +	plat->flags |=3D STMMAC_FLAG_MULTI_MSI_EN;

[Severity: Medium]
Can concurrent per-queue TX interrupts race on the shared DW25GMAC indirect
DMA registers?

With STMMAC_FLAG_MULTI_MSI_EN set, stmmac_request_irq_multi_msi() spreads
the four TX MSI-X handlers across CPUs.  In
drivers/net/ethernet/stmicro/stmmac/dw25gmac.c (added in commit "net:
stmmac: Add DW25GMAC support in stmmac core driver"), rd_dma_ch_ind() and
wr_dma_ch_ind() access the device-wide XXVGMAC_DMA_CH_IND_CONTROL and
XXVGMAC_DMA_CH_IND_DATA register pair without any lock:

CPU0                                CPU1
stmmac_msi_intr_tx() [queue 0]      stmmac_msi_intr_tx() [queue 1]
  stmmac_tx_err()                     stmmac_tx_err()
    dw25gmac_dma_init_tx_chan()         dw25gmac_dma_init_tx_chan()
      wr_dma_ch_ind()
        writel(val0, ..._IND_DATA)
                                          wr_dma_ch_ind()
                                            writel(val1, ..._IND_DATA)
        writel(ctrl0, ..._IND_CONTROL)      <-- writes val1 to queue 0

The same race occurs if stmmac_xdp_enable_pool() reinitializes one queue
while another TX queue takes a hard-error interrupt, corrupting per-channel
DMA configuration.  Serializing indirect accesses with an IRQ-safe spinlock
would prevent this.

> +	plat->flags |=3D STMMAC_FLAG_TSO_EN;
> +	plat->flags |=3D STMMAC_FLAG_SPH_DISABLE;
> +
> +	return devm_add_action_or_reset(&pdev->dev,
> +					brcm_free_irq_vectors, pdev);
> +}

[Severity: Low]
Is this devm_add_action_or_reset() for brcm_free_irq_vectors() redundant?

dwxgmac_brcm_pci_probe() enables the device with pcim_enable_device(), so
pci_alloc_irq_vectors() already registers pcim_msi_release() via devres to
free the IRQ vectors automatically.  The comment on pci_free_irq_vectors()
in drivers/pci/msi/api.c warns against calling it on pcim_enable_device()
managed devices.

[ ... ]

> +	parent->name =3D devm_kasprintf(dev, GFP_KERNEL, "brcm-swnode-%d",
> +				      pci_dev->bus->number);
> +	fixed_link->name =3D "fixed-link";

[Severity: Medium]
Can parent->name collide when more than one BCM8958x endpoint is present?

Root software nodes with a non-NULL name are registered in the global
swnode_kset namespace, so two devices on the same PCI bus (or on matching
bus numbers in different PCI domains) both generate the same name and fail
probe with -EEXIST in kobject_init_and_add().  In addition, the return
value of devm_kasprintf() is not checked for NULL.

Formatting the name with pci_name(pci_dev) and checking for NULL, or
leaving parent->name NULL so swnode_register() assigns unique IDA-backed
names, would avoid both issues.

[ ... ]

> +	ret =3D software_node_register_node_group(brcm_priv->nodes);
> +	if (ret)
> +		return ret;
> +
> +	device_add_software_node(&pci_dev->dev, parent);
> +	return 0;
> +}

[Severity: Medium]
Should the return value of device_add_software_node() be checked here?

If pci_dev->dev already has a software node attached,
device_add_software_node() returns -EBUSY.  Ignoring that error leaves
brcm_priv->nodes registered without being attached, and later
brcm_drv_exit_cleanup() calls device_remove_software_node(&pdev->dev) and
detaches the unrelated pre-existing node.

Because stmmac_dvr_probe() does not call plat->exit() when plat->init()
fails, this error path also needs to call
software_node_unregister_node_group(brcm_priv->nodes) before returning.

[Severity: Medium]
Will phylink find the fixed-link child node on Device Tree platforms where
the PCI endpoint already has a primary OF fwnode?

device_add_software_node() attaches parent to dev->fwnode->secondary when a
primary fwnode is already present.  In stmmac_phylink_setup(), only an ACPI
primary fwnode unwraps fwnode->secondary:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_phylink_setup() {
	...
	fwnode =3D dev_fwnode(priv->device);
	if (is_acpi_device_node(fwnode) && is_software_node(fwnode->secondary))
		fwnode =3D fwnode->secondary;
	phylink =3D phylink_create(config, fwnode,
	...
}

Because fwnode_get_named_child_node() only queries the primary fwnode,
phylink_create() will not see the secondary software node's fixed-link
child on OF hosts, causing stmmac_init_phy() to fail probe with -ENODEV.

[ ... ]

> +	/* EP_DOORBELL Interrupt */
> +	misc_iowrite(brcm_priv,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST_DBELL_OFFSET,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST_DBELL_VALUE);
> +	/* EP_H0 Interrupt */
> +	misc_iowrite(brcm_priv,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST0_OFFSET,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST0_VALUE);
> +	/* EP_H1 Interrupt */
> +	misc_iowrite(brcm_priv,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST1_OFFSET,
> +		     XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST1_VALUE);
> +
> +	vector =3D BRCM_PER_CH_INT_VECTOR_START;
> +	for (int i =3D 0, offset =3D XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_RX0_PF0_OF=
FSET;
> +	     i < BRCM_RX_Q_COUNT; i++, vector++, offset +=3D 4)
> +		misc_iowrite(brcm_priv, offset, vector);

[Severity: Medium]
Do the EP2HOST and doorbell vector mappings collide with RX queue 0?

XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_EP2HOST_DBELL_VALUE, EP2HOST0_VALUE, and
EP2HOST1_VALUE are all 1, and BRCM_PER_CH_INT_VECTOR_START is also 1, so
all three unused sources share MSI-X vector 1 with res->rx_irq[0].  If
endpoint firmware raises any of those interrupts, stmmac_msi_intr_rx() runs
for RX queue 0, never acknowledges the mailbox or doorbell source, and
unconditionally returns IRQ_HANDLED.

[ ... ]

> +static int brcm_pci_resume(struct device *dev, void *bsp_priv)
> +{
> +	/* Enable Switch Link */
> +	misc_iowrite(bsp_priv, XGMAC_PCIE_MISC_MII_CTRL_OFFSET,
> +		     XGMAC_PCIE_MISC_MII_CTRL_PAUSE_RX |
> +		     XGMAC_PCIE_MISC_MII_CTRL_PAUSE_TX |
> +		     XGMAC_PCIE_MISC_MII_CTRL_LINK_UP);
> +
> +	return stmmac_pci_plat_resume(dev, bsp_priv);
> +}

[Severity: High]
Does brcm_pci_resume() write to BAR0 before the PCI device is re-enabled?

stmmac_pci_plat_suspend() disables the device, and stmmac_pci_plat_resume()
is what restores PCI state, moves the device back to D0, and calls
pci_enable_device().  Writing XGMAC_PCIE_MISC_MII_CTRL_OFFSET beforehand
can drop the link-enable write (leaving the XGMII link down after resume)
or trigger a PCIe bus error, and runs even if stmmac_pci_plat_resume()
fails.  Calling stmmac_pci_plat_resume() first and checking its return
value, as motorcomm_resume() does, avoids this.

[Severity: High]
Does brcm_pci_resume() also need to restore the MSI-X routing and vendor
PCIe config registers programmed in brcm_drv_init()?

Standard pci_save_state() and pci_restore_state() do not preserve the
vendor extended config registers (XGMAC_PCIE_CFG_MSIX_ADDR_MATCH_LOW and
HIGH) or the MISC MSI-X address match, vector map, and enable registers.
Because stmmac_simple_pm_ops wires resume and hibernation restore to
brcm_pci_resume() without re-running plat->init(), MSI-X interrupt delivery
is left unconfigured after hibernation restore or D3hot state loss.

[ ... ]

> +	plat->tx_queues_to_use =3D BRCM_TX_Q_COUNT;
> +	plat->rx_queues_to_use =3D BRCM_RX_Q_COUNT;
> +	plat->tx_sched_algorithm =3D MTL_TX_ALGORITHM_SP;
> +	plat->rx_sched_algorithm =3D MTL_RX_ALGORITHM_SP;

[Severity: High]
Should tx_queues_cfg[i].mode_to_use and rx_queues_cfg[i].mode_to_use be
initialized to MTL_QUEUE_DCB?

stmmac_plat_dat_alloc() zero-initializes plat, leaving every queue's
mode_to_use at 0 (MTL_QUEUE_AVB).  During stmmac_mtl_configuration(),
stmmac_configure_cbs() sees MTL_QUEUE_AVB on TX queues 1..3 and calls
dwxgmac2_config_cbs() with zeroed slopes and credits, overwriting Strict
Priority with CBS and stalling transmission on those queues.

On the RX side, dwxgmac2_dma_rx_mode() skips enabling XGMAC_EHFC and
RFA/RFD flow control thresholds whenever qmode is MTL_QUEUE_AVB.

[ ... ]

> +	priv->synopsys_id =3D DW25GMAC_CORE_4_00;
> +	priv->dev_id =3D DW25GMAC_ID;

[Severity: High]
Can binding to DW25GMAC sleep in hardirq context on a TX DMA hard error?

Setting DW25GMAC_ID selects dw25gmac400_dma_ops, whose init_tx_chan
callback is dw25gmac_dma_init_tx_chan().  When a TX DMA hard error fires,
the non-threaded TX MSI-X handler reaches the sleeping poll helper in
dw25gmac.c (added in commit "net: stmmac: Add DW25GMAC support in stmmac
core driver"):

stmmac_msi_intr_tx() [hardirq]
  -> stmmac_tx_err()
    -> stmmac_init_tx_chan()
      -> dw25gmac_dma_init_tx_chan()
        -> rd_dma_ch_ind() / wr_dma_ch_ind()
          -> readl_poll_timeout(..., 100, 10000)

Calling readl_poll_timeout() with a 100 us sleep interval in hardirq
triggers a sleeping-while-atomic bug.  Using readl_poll_timeout_atomic()
in rd_dma_ch_ind() and wr_dma_ch_ind() avoids sleeping in interrupt context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015600.1625=
55-1-jitendra.vegiraju@broadcom.com?part=3D3
