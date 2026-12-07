Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684688;
	b=SrMFqJDumyz7wAhfUJaZrPwblOipAeJmjpLZ6EuZ+2fk7SblqWnNPeTQMVojIIks4G2K
	 H954ZnyM7OC8vMFpjw0tqj5rN2Ig+tf8H13o/bajsDQ7teykSYaJGXao5bAQxmyCxhmUw
	 TJXs+zbcnKbnOk88ZIBCoRGWjdX/JdRQ+JYnEs7bnmFOIcBgmfxFNzbwbm/TeFcFcoYp9
	 z+EksNnlCGdVnwCXS9rVXbcs+kA7NVAs6M+Vbvj27SxHgYvo/O+VKRvuQuOGKasMYbuBs
	 Rjw1vr/ES4+N+ejvykkXFVSqijnIbY08vObGB/GHD1kiQFPrjjyhw4ZfFkmFBAJD2lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nlie1TPJVaavxGZEckwnvQOx5jkJTyGfFvEqz9wbOZU=;
	b=Kuqa6/rjCjedRKaf7R8IQslLrhMViPflV6fm1AFZJO+02PbmV9KXS4dS7MFce6JQ8ioB
	 jK1o5p6UMu7WMFo1IzZno6ruYrnrOM7o7YCqGyncu1zxX4oLOoAapkF5d4+U5GgBzJfe5
	 hslZYuZm+M0UrnC4JGprJ8KK+acSwJFytSU9GB55ouIRWml3htHpCEqNL58CcBTgAs4dv
	 YYdgGmTvMAWfWzXtrBMIcduS+cqFAwDfXPHtR/cpAzcAyFWD0mNSn0lHTxHLZmESSF/JD
	 f7OzgPHyPVfbrAXPnjhZTg9UFGrXDR40LPjgphsy3tMrD83L7nahSiqMaqtXFgsK2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWCPj6C4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090CA606A31D;
	Mon,  7 Dec 2026 23:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWCPj6C4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDD31F00936;
	Mon,  7 Dec 2026 23:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684687;
	bh=nlie1TPJVaavxGZEckwnvQOx5jkJTyGfFvEqz9wbOZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWCPj6C4TXC4/SKgcZ9HOFJ+fQUzvIn4m3b0XmlfE3Lg682i8Al9CuiDE386BVFYv
	 tRRfdo8XFAXRoLzXtOSAy0w1vM7b6GfVxb3Qg4E6S0KB3eJWQDIgvGlg9xzU2MIjJA
	 DDN+7LEZ1yKcRGvoUKt/XlwJh4MLnpPgqPOxp26/EJPw3+OLpc/eHc8yVoOQnV8L6B
	 KTbcXH7ywbYTg4liqVFpjItPYSzUEzPKLlUwpSxMHedihyt1zFv1+0THPyHBz2rp+y
	 qzxe+KADkfhbIg0l02yF/cSNAFHH7WpD42DYUPMTfAHoh0yFkMu4/OQNbgZN8qUpmV
	 fViXgFBfLYSSw==
Message-ID: <sashiko-outbox-255351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 05/12] net: bpf_nic: Register the struct_ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-6-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-6-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:04:47 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: bpf_nic: synchronous resets and ops hold global
  update_mutex up to 130s
- [Medium] net: bpf_nic: bpf_nic_reg_ok() omits access size from BAR 0
  bounds check
--

commit b6ae1b1c1173ae117613e899ff30473a7b8fceb3
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Register the struct_ops

This commit registers the bpf_nic_ops struct_ops and its kfuncs for
register access, DMA barriers, and sleeping, allowing a bpf_link to
attach, update, and detach a BPF NIC driver on a PCI function.

> diff --git a/drivers/net/bpf_nic/struct_ops.c b/drivers/net/bpf_nic/struc=
t_ops.c
> new file mode 100644
> index 0000000000000..c8cbe91b5f9ee
> --- /dev/null
> +++ b/drivers/net/bpf_nic/struct_ops.c
> @@ -0,0 +1,331 @@

[ ... ]

> +static bool bpf_nic_reg_ok(struct bpf_nic *nic, u32 offset, u32 size)
> +{
> +	return IS_ALIGNED(offset, size) &&
> +	       offset < pci_resource_len(nic->pdev, 0) &&
> +	       !pci_channel_offline(nic->pdev);
> +}

[Severity: Medium]
Can bpf_nic_write64() write 4 bytes past the end of BAR 0 here?

bpf_nic_reg_ok() checks offset < pci_resource_len(nic->pdev, 0) without
accounting for size.  PCI Enhanced Allocation (pci_ea_read()) allows fixed
BAR 0 resources with 4-byte granularity, so a length of 8*k + 4 lets
offset =3D len - 4 pass both IS_ALIGNED(offset, 8) and offset < len.

If BAR 0 starts 4-byte aligned and ends on a page boundary, the 8-byte
writeq() straddles into the unmapped VM_IOREMAP guard page and triggers a
kernel page fault.  Checking (u64)offset + size <=3D pci_resource_len(...)
would bound the full access and avoid u32 wraparound.

[ ... ]

> +static int bpf_nic_reg(void *kdata, struct bpf_link *link)
> +{
> +	struct device *dev =3D bpf_nic_get_device(kdata);
> +	int err =3D -EBUSY;
> +
> +	if (!dev)
> +		return -ENODEV;
> +
> +	if (!dev_get_drvdata(dev))
> +		err =3D bpf_nic_attach(to_pci_dev(dev), kdata, link);
> +	bpf_nic_put_device(dev);
> +	return err;
> +}
> +
> +static int bpf_nic_update(void *kdata, void *old_kdata, struct bpf_link =
*link)
> +{
> +	struct device *dev =3D bpf_nic_get_device(kdata);
> +	struct bpf_nic *nic;
> +	int err =3D -ENODEV;
> +
> +	if (!dev)
> +		return err;
> +
> +	nic =3D dev_get_drvdata(dev);
> +	if (nic && nic->link =3D=3D link) {
> +		err =3D bpf_nic_replace(nic, kdata);
> +		if (err) {
> +			/*
> +			 * Go back to the old driver. bpf_nic_work() starts it,
> +			 * since update_mutex is held here.
> +			 */
> +			bpf_nic_halt(nic);
> +			nic->ops =3D old_kdata;
> +		}
> +	}
> +	bpf_nic_put_device(dev);
> +	return err;
> +}
> +
> +static void bpf_nic_unreg(void *kdata, struct bpf_link *link)
> +{
> +	struct device *dev =3D bpf_nic_get_device(kdata);
> +	struct bpf_nic *nic;
> +
> +	/* The link outlives an unbind of the device */
> +	if (!dev)
> +		return;
> +
> +	nic =3D dev_get_drvdata(dev);
> +	if (nic && nic->link =3D=3D link && nic->ops =3D=3D kdata)
> +		bpf_nic_detach(nic);
> +	bpf_nic_put_device(dev);
> +}

[Severity: Medium]
Can running synchronous resets and driver ops here hold the global
struct_ops update_mutex long enough to stall unrelated callers and trip
the 120-second hung-task detector?

bpf_struct_ops holds the global update_mutex across reg(), update(), and
unreg().  While bpf_nic_attach(), bpf_nic_replace(), or bpf_nic_detach()
runs PCI resets and sleepable ops, other struct_ops link operations and
read-only link info queries (BPF_OBJ_GET_INFO_BY_FD, fdinfo) block.

When the netdev is up and the new driver fails in configure() during
bpf_nic_update(), the synchronous path runs old->close(), old->remove(),
new->probe() (70s), new->open(), new->configure(), bpf_nic_open()'s
cleanup new->close(), and bpf_nic_halt()'s new->remove() (10s each).

That totals 130s of op timeouts alone, plus PCI reset, synchronize_net(),
and per-op fsleep() overshoot, exceeding the 120-second hung-task limit
that BPF_NIC_PROBE_TIMEOUT and BPF_NIC_OP_TIMEOUT are sized to stay under.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D5
