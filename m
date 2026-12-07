Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682927;
	b=vOyKZjss8iG811UC+L63NAvJQ5RA3FvRog8ixChZXvrlg61xm5R77bQ6pG5zXjk8cioB
	 O+XlB8sz/YdIeQyVssymCczdFrbBL0rt9Or7QR3s7AvDzHGoA5TQzdHYzvOPLrR0rDAl0
	 0WiMwJgze2bJYAWHVbjBQ9xANVKuGKEzKs95yvpXrSnpQY7OhexsmhKGfqUfBI9PZ++6P
	 LeawXL2QlZb8+45n7RC8jDAXyIeTePMPXMYZ32lzJzlQAHPuRc9NyqzydsuCL21DhAlPl
	 ck60uyYslALH+Ea1F0MoUgAMkK+zcUhNHXkYwRC47mkadKBZzszaqA+65FYXyuNB3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mrFqvyMT1lleLNfbFU7sColo2taIzCNJYMR93BBsmv8=;
	b=cIYTO/gCJuuIfT70cjoWBcTT9yBJnqIBzOTE+5db5KvMK63gu2F17dNkw+xbLUJcodlk
	 Bpko/cEjw7RHEUmWJkHe+7uofNxLKyM3oo/1pzfAzR+mPG9qwG+QiNYkTz5XoiSzWfxSI
	 LGXxJh5mym9YgbfPMmVYV7bWIKJwYih4cCZhPnzzrxiwm0+88LV3QAohDO5wwZackNSLC
	 kwh2CDlDrxCRl9OyHvLmxFzSL8SlajzMos6o33Wteans91b0IIUeXt36B/6i44Wc9CXzr
	 SBWhqFeGHUhnTb+MkLd06ih1F1/y9lxTG0PPHP2nrNh2K7cTF49WjYnig4crbhLngiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7WpuL7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B710606A31D;
	Mon,  7 Dec 2026 22:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7WpuL7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEB91F00936;
	Mon,  7 Dec 2026 22:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682926;
	bh=mrFqvyMT1lleLNfbFU7sColo2taIzCNJYMR93BBsmv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7WpuL7CYBdGAvxVnEZdzSfMXw8f6ugd6dh8+9kGkdzzeuZk8dSJDLWHqk9ylsUAI
	 ZeAu9R9Q7AE98w+0baNk+rvtl0KZTLCRAIW/4Y6Nk91l3n0rddDv94p2XpEOg/8XFk
	 ZENK57eycPbw4NC3KoaQC2t41wMEIkyYP6n3PQKVAt+Ek/Uim06kzuLkORwIE3Zs/F
	 If/Gn+n5jx56i4KLTX0gR59OIn1qHf4c/UHnLS4HG8FTfFeZr0YI0I5vnISrBGnGOs
	 /oKaFVg5L5QgoLs7a0jew34WnAFCxc78v9ooQBZ2X6anNmPUNgLS0CLccqyOzK+nlU
	 msBhu9GcB0Acg==
Message-ID: <sashiko-outbox-255304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:35:26 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: bpf_nic: bpf_nic_reset() resets bus without upstream
  bridge lock
- [Medium] net: bpf_nic: bpf_nic_probe() requests and enables legacy I/O
  BARs
- [Medium] net: bpf_nic: AER perm failure restart leaves MSI-X
  unprogrammed
- [Medium] net: bpf_nic: bpf_nic_reset_done() starts driver after failed
  reset
--

commit c0bcaaab885b77c31144cc5895f439453c814be9
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Add the PCI driver

This commit adds the PCI driver for bpf_nic, which binds through
driver_override, owns BAR 0 and MSI-X vectors, and drives attach,
replace, detach, and error recovery through PCI function resets.

> diff --git a/drivers/net/bpf_nic/pci.c b/drivers/net/bpf_nic/pci.c
> new file mode 100644
> index 0000000000000..2a3cae17ca529
> --- /dev/null
> +++ b/drivers/net/bpf_nic/pci.c

[ ... ]

> +static void bpf_nic_reset_done(struct pci_dev *pdev)
> +{
> +	struct bpf_nic *nic =3D pci_get_drvdata(pdev);
> +
> +	if (!nic)
> +		return;
> +
> +	bpf_nic_dma_unmap_all(nic);
> +	if (!bpf_nic_can_start(nic))
> +		return;
> +	pci_set_master(pdev);
> +	bpf_nic_start(nic);
> +}

[Severity: Medium]
Can bpf_nic_reset_done() restart the driver on a device whose reset
failed?

pci_reset_function_locked() invokes pci_dev_restore() -> reset_done()
even when __pci_reset_function_locked() returns an error, such as
-ETIMEDOUT.  bpf_nic_reset_done() then enables bus mastering and calls
bpf_nic_start(), clearing nic->failed and reopening the netdev.

bpf_nic_reset() returns that error without halting the driver or
clearing bus mastering, and bpf_nic_restart() ignores the return value.
Because nic->iova reuses the same dma_base, stale DMA engines on the
un-reset device can access newly mapped arena pages.

> +
> +/* The caller holds the device lock */
> +static int bpf_nic_reset(struct bpf_nic *nic)
> +{
> +	int err;
> +
> +	pci_cfg_access_lock(nic->pdev);
> +	err =3D pci_reset_function_locked(nic->pdev);
> +	pci_cfg_access_unlock(nic->pdev);
> +	if (err)
> +		return err;
> +	return READ_ONCE(nic->failed) ? -EIO : 0;
> +}

[Severity: Medium]
Is it safe to call pci_reset_function_locked() here without locking the
upstream PCI bridge?

When a device falls back to bus reset (e.g. no FLR/PM reset or bus in
sysfs reset_method), pci_reset_function_locked() calls
pci_bridge_secondary_bus_reset() without bridge->block_cfg_access held.
That triggers pci_warn_once() and races on PCI_BRIDGE_CONTROL.

Compare pci_reset_function(), which locks pci_upstream_bridge(dev)
before locking dev.  Since callers of bpf_nic_reset() already hold the
child device lock, the upstream bridge must be locked before the child
to preserve parent-before-child lock order.

[ ... ]

> +static int bpf_nic_probe(struct pci_dev *pdev, const struct pci_device_i=
d *id)
> +{
> +	int err;
> +
> +	err =3D bpf_nic_check_isolation(pdev);
> +	if (err)
> +		return err;
> +	err =3D pcim_request_all_regions(pdev, "bpf_nic");
> +	if (err)
> +		return err;
> +	err =3D pci_enable_device(pdev);
> +	if (err)
> +		return err;
> +	pci_save_state(pdev);
> +	dma_set_mask(&pdev->dev, DMA_BIT_MASK(48));
> +	return 0;
> +}

[Severity: Medium]
Should bpf_nic_probe() enable and request only memory BARs instead of
all regions?

bpf_nic only uses MMIO space, but pcim_request_all_regions() and
pci_enable_device() also claim legacy I/O BARs.  On ARM64 systems
without a PCI I/O aperture, probing a NIC with an unassigned I/O BAR
(such as igb) fails with -EBUSY or -EINVAL.

Using pci_enable_device_mem() followed by memory-only region requests
would match drivers like igb and avoid this failure.

[ ... ]

> +static pci_ers_result_t bpf_nic_error_detected(struct pci_dev *pdev,
> +					       pci_channel_state_t state)
> +{
> +	bpf_nic_suspend(&pdev->dev);
> +	if (state !=3D pci_channel_io_perm_failure)
> +		return PCI_ERS_RESULT_CAN_RECOVER;
> +
> +	/*
> +	 * The PCI core does not call resume() after this. But another device
> +	 * can be the one that failed, so let bpf_nic_work() try a restart.
> +	 */
> +	bpf_nic_resume(&pdev->dev);
> +	return PCI_ERS_RESULT_DISCONNECT;
> +}

[Severity: Medium]
Does restarting after pci_channel_io_perm_failure leave MSI-X vectors
unprogrammed?

When pcie_do_recovery() fails because another device under the bridge
cannot recover, pdev->error_state remains pci_channel_io_frozen.
pci_device_is_present() still returns true in that state, so
bpf_nic_can_start() allows bpf_nic_work() to reset and restart the NIC.

During pci_reset_function_locked() -> __pci_restore_msix_state(),
__pci_write_msi_msg() and pci_msix_write_vector_ctrl() check
pci_channel_offline(pdev) and silently skip programming and unmasking
the MSI-X table.

The netdev then comes back up with dead interrupts, causing TX timeouts
and repeated restart loops.  Checking !pci_channel_offline(nic->pdev)
in bpf_nic_can_start() would prevent restarting while the channel is
offline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D4
