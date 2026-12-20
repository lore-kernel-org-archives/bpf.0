Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727759;
	b=t9BG8bm/SE2f417AEo3b8i1spbrJj0PwTGmyuCvtlYk42rncFCkxToRzBt3bmI+KJ0pW
	 u9Dt5nBiLAUi235JcsBct6Jk/BS9M0kB6hNo4mFzeBP2+WcWyTjsLvbyMBmTL8BugiZ25
	 M+AzuKm3c3i2dsC5m2tJqtek6mpHMwSAC2d19qm32v5OmXWo0ydNWTB3iePMzyY7PdmiP
	 rmAlytM2jGyztuZCjYvwdd7yy0YWSCXjxaUaU3oHirZqO39OFpPJS3Xz7PXCNXWBLrQhm
	 VINeFumQS4fQhZAROpHWYK9ap6eqYKXmOElrpfM3y3KyTClQuDfGbo0gZkitE1G+f7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727759;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jLJVSlD1lY1bzCHqOc1IAOdA6OW62xb6zPuZjBHGpMg=;
	b=zZcOAvwT4iSprI/LcWWfb2k2Uj8pmYjlitIDDKXTeaxT08aR/BfGOnE3S2V2te8CJsgy
	 x5/CjLG6VVmPF6FjgnSmEJ+zcmL9HyfuxFJGDiam9KJz0XC3QeWAxzKgbuRY4WOtrTOhB
	 5LHA719CsS29BuPSFUmIQ3/SnA6WujmVCqsYWUXh/MV2w9BVot9EQROudYH0u6QbCarrX
	 Zyvs+uVHJphTLKB3kcMEu00a8kK5HBLJmap9C5blJc5punnEWZDNrV/M4CXqBI+Nuvbd7
	 tp9sJaK/WZfZY0xy3yLiouQp2pfiR9n6RL0wjlwGlev/1tMjzb3xUdzgeY+TPgg7b7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/VU7m/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493D6606A33B;
	Sun, 20 Dec 2026 00:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/VU7m/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A9B1F000D9;
	Sun, 20 Dec 2026 00:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727759;
	bh=jLJVSlD1lY1bzCHqOc1IAOdA6OW62xb6zPuZjBHGpMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a/VU7m/LszeMsGMbfQw4QFbQmzT9zhRkSgsuFYxbmqsr87fJbmtANUK39mF73mSxt
	 JkDeyd808rVbcI31iUM7b98CWzipxFVKMOi4OCqnyWWGCyTQQth+NpU1GGLXJX7Jtl
	 YMa03uMTe/yBGu2tAKaKR+D2qziW+VshU9CMWsdog+MQiLDLant91gHJPPGUXuOsJp
	 f+ld+UAiYnMnPoFlpP7r0OF904haKpjKOoBmmbZXfV4vcY5nqp7EciChK8pOTGEUUe
	 HYoW6aSkuNNWKtjUyZNaMdhWNu5LO7BhwmM2c/Ybom2h6/2vhWq9GP0sTj7C1W68b6
	 ptR2a6ciI0qFw==
Subject:
 Re: [PATCH net-next v10 3/4] net: stmmac: Add PCI glue driver for BCM8958x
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
Date: Sun, 20 Dec 2026 00:49:17 +0000
Message-ID: <179772775720.3147.10387244848220848167@kernel.org>
In-Reply-To: <20261218015600.162555-4-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-4-jitendra.vegiraju@broadcom.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: stmmac: sleeping readl_poll_timeout() in hardirq TX error
  path
- [Medium] brcm_register_swnodes()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c) names the root…
- [Medium] brcm_register_swnodes() throws away the return value of
  device_add_software_node(&pci_dev->dev, parent) and returns 0.
- [Medium] brcm_pci_resume() rewrites only
  XGMAC_PCIE_MISC_MII_CTRL_OFFSET, then calls stmmac_pci_plat_resume().
- [Medium] net: stmmac: unsynchronized DW25GMAC indirect DMA register
  accesses
- [Low] brcm_config_multi_msi() registers its own devres action,
  brcm_free_irq_vectors(), which calls pci_free_irq_vectors().
- [Low] The commit message says the driver "uses common dwxgmac2 code
  where applicable" and that "functionality specific to this MAC is…
- [Low] brcm_drv_init() asserts MII_CTRL PAUSE_RX|PAUSE_TX|LINK_UP, which
  signals XGMII link-up to the integrated switch, and sets PCIESS_CTRL…
- [Low] brcm_drv_init() maps the EP2HOST0 (0x700), EP2HOST1 (0x704) and
  EP2HOST doorbell (0x728) interrupt sources to MSI-X vector 1 (their…

--

net: stmmac: Add PCI glue driver for BCM8958x

This commit adds a PCI glue driver for the Broadcom BCM8958x automotive
SoC. On this SoC an XGMAC 4.00a based PCIe endpoint MAC is attached to an
integrated switch over XGMII. There is no device tree on this platform, so
the driver registers a software node describing a fixed-link for phylink.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c
> new file mode 100644
> index 0000000000000..06c2fa521cbb0
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-brcm.c
> @@ -0,0 +1,420 @@

[ ... ]

> +	plat->flags |= STMMAC_FLAG_MULTI_MSI_EN;
> +	plat->flags |= STMMAC_FLAG_TSO_EN;
> +	plat->flags |= STMMAC_FLAG_SPH_DISABLE;
> +
> +	return devm_add_action_or_reset(&pdev->dev,
> +					brcm_free_irq_vectors, pdev);
> +}

[Severity: Medium]
Are the DW25GMAC indirect DMA channel accesses safe against
concurrency now that this driver enables per-queue MSI-X?

rd_dma_ch_ind() and wr_dma_ch_ind() in dw25gmac.c each do a
multi-step sequence on the single device-wide register pair
XXVGMAC_DMA_CH_IND_CONTROL and XXVGMAC_DMA_CH_IND_DATA. They write
the data or command, poll for XXVGMAC_OB to clear, then read the
data back. Neither the helpers nor their callers hold a lock.

brcm_config_multi_msi() hands four TX vectors to stmmac.
stmmac_request_irq_multi_msi() then spreads them across CPUs with
irq_set_affinity_hint(). Two TX hard errors on different queues can
therefore run stmmac_tx_err() -> dw25gmac_dma_init_tx_chan() on two
CPUs at the same time.

stmmac_xdp_enable_pool() and stmmac_xdp_disable_pool() have the same
problem. They stop only the target queue, then call
stmmac_enable_rx_queue() and stmmac_enable_tx_queue() from process
context. Meanwhile the other TX queues are still live. They can take
the hard error path above, either on another CPU or by interrupting
the process context access on the same CPU.

If two of these sequences interleave, one access can read back the
value meant for another channel. The read-modify-write in
dw25gmac_dma_init_tx_chan() would then program a channel's descriptor
cache size, prefetch threshold or PDMA-to-TC mapping from another
channel's settings.

Would an IRQ-safe spinlock around each indirect transaction be the
right way to serialize these? Because some callers run in hardirq,
the lock would also need readl_poll_timeout_atomic().

[Severity: Low]
Is the brcm_free_irq_vectors() devres action needed here? The device is
enabled with pcim_enable_device() in dwxgmac_brcm_pci_probe(). That means
pci_alloc_irq_vectors() has already installed pcim_msi_release() to free
the vectors.

The kerneldoc for pci_free_irq_vectors() in drivers/pci/msi/api.c says:

 * WARNING: Do not call this function if the device has been enabled
 * with pcim_enable_device(). In that case, IRQ vectors are automatically
 * managed via pcim_msi_release() and calling pci_free_irq_vectors() can
 * lead to double-free issues.

On remove, or on a probe failure after this point, devres runs
brcm_free_irq_vectors() and then pcim_msi_release(). The vectors are freed
twice. The second call is a no-op today only because the msi/msix enabled
flags are already clear.

Could this action and brcm_free_irq_vectors() be dropped?

> +static int brcm_register_swnodes(struct pci_dev *pci_dev, struct brcm_priv_data *brcm_priv)
> +{
> +	struct software_node *parent, *fixed_link;
> +	struct device *dev = &pci_dev->dev;
> +	int ret;
> +
> +	parent = devm_kzalloc_obj(dev, *parent);
> +	fixed_link = devm_kzalloc_obj(dev, *fixed_link);
> +	if (!parent || !fixed_link)
> +		return -ENOMEM;
> +
> +	parent->name = devm_kasprintf(dev, GFP_KERNEL, "brcm-swnode-%d",
> +				      pci_dev->bus->number);

[Severity: Medium]
Is this name unique enough? The parent node has no parent of its own. So
swnode_register() adds its kobject straight under the global
/sys/kernel/software_nodes/ kset, using node->name as the kobject name.

A second BCM8958x with the same bus number would get the same name, for
example "brcm-swnode-1". That happens with another PCI domain where each
host bridge enumerates its endpoint on bus 1, or with another devfn on the
same bus. For that device:

dwxgmac_brcm_pci_probe()
  stmmac_dvr_probe()
    brcm_drv_init()
      brcm_register_swnodes()
        software_node_register_node_group()
          swnode_register()
            kobject_init_and_add() returns -EEXIST

The second device then fails to probe, with a sysfs duplicate filename
warning.

Would pci_name(pci_dev), which includes domain:bus:dev.fn, work better
here?

The devm_kasprintf() result also isn't checked. If the allocation fails,
swnode_register() quietly falls back to an anonymous "node%d" name.

> +	fixed_link->name = "fixed-link";
> +
> +	fixed_link->parent = parent;
> +	fixed_link->properties = fixed_link_properties;
> +
> +	brcm_priv->nodes[BRCM_SWNODE_PARENT] = parent;
> +	brcm_priv->nodes[BRCM_SWNODE_FIXED_LINK] = fixed_link;
> +
> +	ret = software_node_register_node_group(brcm_priv->nodes);
> +	if (ret)
> +		return ret;
> +
> +	device_add_software_node(&pci_dev->dev, parent);
> +	return 0;
> +}

[Severity: Medium]
Should the return value of device_add_software_node() be checked? It
returns -EBUSY when the device already has a software node:

drivers/base/swnode.c:device_add_software_node() {
	/* Only one software node per device. */
	if (dev_to_swnode(dev))
		return -EBUSY;
    ...
}

In that case probe carries on without the fixed-link node attached to the
device, and the node group stays registered.

Later, brcm_drv_exit_cleanup() calls device_remove_software_node()
unconditionally. That function detaches whatever swnode is attached to the
device and calls swnode_put() on it.

If that node belongs to another owner, wouldn't this drop a reference this
driver never took and detach the other owner's node?

On failure, could this unregister the node group and return the error?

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
> +	vector = BRCM_PER_CH_INT_VECTOR_START;
> +	for (int i = 0, offset = XGMAC_PCIE_MISC_MSIX_VECTOR_MAP_RX0_PF0_OFFSET;
> +	     i < BRCM_RX_Q_COUNT; i++, vector++, offset += 4)
> +		misc_iowrite(brcm_priv, offset, vector);

[Severity: Low]
Are the EP2HOST0, EP2HOST1 and doorbell sources meant to share MSI-X
vector 1 with RX queue 0? All three *_VALUE constants are 1. This loop
also maps RX0 to vector 1, and brcm_config_multi_msi() passes that vector
to stmmac as res->rx_irq[0].

The driver never services or acknowledges these mailbox sources.
BRCM_XGMAC_IOMEM_MBOX_REG_OFFSET is defined but never used.

Any such event would run stmmac_msi_intr_rx(), which only checks DMA
channel 0:

	stmmac_napi_check(priv, chan, DMA_DIR_RX);

	return IRQ_HANDLED;

The real event source is never cleared.

The commit message says switch management isn't done over PCIe, so these
sources may never fire. Would it still be safer to leave them unmapped, or
route them to a vector that handles them?

> +	/* Enable Switch Link */
> +	misc_iowrite(brcm_priv, XGMAC_PCIE_MISC_MII_CTRL_OFFSET,
> +		     XGMAC_PCIE_MISC_MII_CTRL_PAUSE_RX |
> +		     XGMAC_PCIE_MISC_MII_CTRL_PAUSE_TX |
> +		     XGMAC_PCIE_MISC_MII_CTRL_LINK_UP);
> +	/* Enable MSI-X */
> +	misc_iowrite(brcm_priv, XGMAC_PCIE_MISC_PCIESS_CTRL_OFFSET,
> +		     XGMAC_PCIE_MISC_PCIESS_CTRL_EN_MSI_MSIX);
> +	return 0;
> +}
> +
> +static void brcm_drv_exit_cleanup(struct device *dev, void *bsp_priv)
> +{
> +	struct brcm_priv_data *brcm_priv = bsp_priv;
> +	struct pci_dev *pdev = to_pci_dev(dev);
> +
> +	device_remove_software_node(&pdev->dev);
> +	software_node_unregister_node_group(brcm_priv->nodes);
> +}

[Severity: Low]
Should the exit path undo the MII_CTRL link-up and the PCIESS_CTRL
EN_MSI_MSIX writes made in brcm_drv_init()?

brcm_drv_exit_cleanup() runs on probe failure after init and on remove,
but it only removes the software nodes. stmmac_pci_plat_suspend() also
leaves both bits set.

After unbind, after a failed probe, or during suspend, the switch would
still see an active, flow-control-enabled port. On the other side is a MAC
whose DMA is stopped.

MSI generation itself is covered, because the PCI core clears MSI-X enable
and bus mastering on teardown.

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

[Severity: Medium]
Rewriting MII_CTRL here suggests the MISC block loses its state across
system sleep. If so, doesn't it also lose the rest of the interrupt
routing that brcm_drv_init() programs only at probe?

That routing includes:

  - the vendor config dwords at 0x940/0x944 (MSI-X address match)
  - the MISC MSI-X address match registers at 0x90/0x94
  - the SBD, EP2HOST and doorbell vector maps
  - the per-queue RX/TX vector maps starting at 0x840 and 0x890
  - the PCIESS_CTRL EN_MSI_MSIX gate

pci_restore_state() restores only the standard header and known
capabilities, not vendor-specific dwords.

If these registers are lost, stmmac_resume() runs stmmac_hw_setup() and
stmmac_enable_all_dma_irq(), but the MAC and DMA interrupts would no
longer reach their MSI-X vectors. TX completion and RX NAPI would then
stall.

Could the routing setup be moved into a helper that both brcm_drv_init()
and brcm_pci_resume() call?

[ ... ]

> +static int brcm_mac_setup(void *priv_data, struct mac_device_info *mac)
> +{
> +	struct stmmac_priv *priv = priv_data;
> +
> +	/* The BCM8958X uses an early adopter version of XGMAC v4.00a.
> +	 * The MAC_Version register fields are reported by SoC as follows:
> +	 *     MAC_VERSION.SNPSVER : 0x32
> +	 *     MAC_VERSION.DEVID   : 0x76
> +	 * Override these values with first official DW25GMAC release
> +	 * versions so that the core driver treats this device as DW25GMAC.
> +	 */
> +	priv->synopsys_id = DW25GMAC_CORE_4_00;
> +	priv->dev_id = DW25GMAC_ID;
> +	dev_info(priv->device,
> +		 "Overriding MAC Versions: devid 0x%x, snpsver 0x%x\n",
> +		 priv->dev_id, priv->synopsys_id);
> +
> +	dev_info(priv->device, "\tDW25GMAC\n");
> +
> +	priv->dev->priv_flags |= IFF_UNICAST_FLT;
> +	mac->pcsr = priv->ioaddr;

[Severity: High]
Does this override put a sleeping poll into hardirq context? Setting
synopsys_id to DW25GMAC_CORE_4_00 and dev_id to DW25GMAC_ID makes
stmmac_hwif_init() select dw25gmac400_dma_ops. Its init_tx_chan is
dw25gmac_dma_init_tx_chan().

That function goes through rd_dma_ch_ind() and wr_dma_ch_ind() in
dw25gmac.c. Both wait for XXVGMAC_OB to clear using
readl_poll_timeout(..., 100, 10000). That helper calls might_sleep()
and sleeps with usleep_range() between polls.

brcm_config_multi_msi() sets STMMAC_FLAG_MULTI_MSI_EN, so the TX
vectors are serviced by stmmac_msi_intr_tx() as plain hardirq
handlers. When dwxgmac2_dma_interrupt() reports tx_hard_error (TPS or
FBE set in the channel status), the path is:

stmmac_msi_intr_tx()
  stmmac_tx_err()
    stmmac_init_tx_chan()
      dw25gmac_dma_init_tx_chan()
        rd_dma_ch_ind()
          readl_poll_timeout()

Any TX DMA hard error on this device would then hit a "sleeping
function called from invalid context" splat. If the busy bit is not
already clear on the first read, usleep_range() runs in hardirq and
we get a scheduling while atomic bug.

dw25gmac.c comes from an earlier patch in this series, but this
driver is the first one that reaches it. Could rd_dma_ch_ind() and
wr_dma_ch_ind() use readl_poll_timeout_atomic() instead? Or is there
a reason the indirect access needs to be able to sleep?

[ ... ]

> +	mac->num_vlan = BRCM_MAX_VLANS;
> +
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but the commit message says:

  This driver uses common dwxgmac2 code where applicable.
  Driver functionality specific to this MAC is implemented in dw25gmac.c.

brcm_mac_setup() is installed as plat->mac_setup, so stmmac_hwif_init()
skips entry->setup:

	if (priv->plat->mac_setup) {
		ret = priv->plat->mac_setup(priv, mac);
		if (ret)
			return ret;

		needs_setup = false;
	}

As a result, dw25gmac_setup() never runs on this device, which is its only
in-tree user. dw25gmac_setup() was added earlier in this series in "net:
stmmac: Add DW25GMAC support in stmmac core driver".

Instead, brcm_mac_setup() open-codes dwxgmac2_common_setup() and sets the
link caps itself.

The hook seems to exist only to override synopsys_id and dev_id. Could
that be done without duplicating the whole MAC setup, so that future fixes
to dwxgmac2_common_setup() and dw25gmac_setup() also reach this device?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015600.162555-1-jitendra.vegiraju%40broadcom.com
