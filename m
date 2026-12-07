Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687899;
	b=PedELfSqRm3zqkfbRyuk+i2HA49db7VoOlCA77OyJg4gQNStVmrlhoikkL9LqXAjVZM2
	 2YkMUrW2y6+ZMgCL3DeUdII6pdGMA6cWuausEH/dATo+hM83LY9I7FvmkaRs2sdkjV5sL
	 pOsRgfHcthQPAx4952gPUmH+OAfOadkAUIyB+0bvxeK+T8e9ApBlBffQgPMT7RD4sIFgy
	 gx35hRfHUUKO8n7lnpr+RR5kJo+RyL5pPCglQApdDXWQ1COTT+Nqh2a6Samp7zDr5Sg23
	 /2rhc2Pz9dVrG49C0+tVHtzQipSLap6k9AaZ9Bj6eZgEBDaZoTcmBkicK091puA5xoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/sP8Vkfs8RFKUFGiBshRzY13BigWnKSLQp5/SFy1PZI=;
	b=bEDNu2QcsKf7W2LgNAZTQ3Y1qYkO2q/Zp35Ncebqo12eSYBjmpYablgwFMsIM50owga8
	 9OzRMb2jm1FJzn8IIHztlCm/SriPG0S0ioi/QQRm6cJldQN8hpS+0hXxX5WGqDGOn+aWh
	 2tAAKHXCXZ2VJCa71dBz6/qw/s07RQLSshAhp+LERv2Dv2wTUDro4s6V6xNMUmuLy1pQ7
	 SKPfcRwyOCyWpmw0H9mMBXiEbiGA414ahDvhXdSB45mI2hcE9SQvKBoMzqoDh9mra3KTH
	 3ByLpJJrCZ9fjgpl+EjPKOWAIW1EKImTfrXFv/+Fx2jXylWLt1OFFK9vzRYMFt51xfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y05xVtGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B98606A32F;
	Mon,  7 Dec 2026 23:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y05xVtGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7581F00936;
	Mon,  7 Dec 2026 23:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687899;
	bh=/sP8Vkfs8RFKUFGiBshRzY13BigWnKSLQp5/SFy1PZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y05xVtGnGq0kwfMihd9ZUEwjZucpc/K8PRzZsSnHBBQ+u4SNH41GgKR0r3CH1uRW9
	 eJe5a68NQWYQ3ZS4CwjEFDlvYBjxwxed08ZkT4y1xkje4srq4SA0VK5+uSmewakQ6x
	 OcMuqi21O+3+ErANWdasFAGpvOwzp/MPUqQe22jPbHv/16pOwiHs8PVrFj15JkdMYQ
	 ymZjjcCpLT6rXuh6FzaJ+munaIu2ypt8KJ47OPmXu6gbVxlTrGR6/KnG/pGn+qZ+9Y
	 NKNl58prHjD9pk8T3lMIPH28cMdgScUcO/ZFmKAMpPTnpcNiQs9MahtBsu49KFJKao
	 MHTTTMYYsl7Xw==
Message-ID: <sashiko-outbox-255424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:58:18 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: bpf_nic: igb injects multi-descriptor RX tails and sets
  RLPML too late
- [Medium] net: bpf_nic: igb_own_phy() ignores SMBI timeout and corrupts
  regs on U32_MAX
- [Medium] net: bpf_nic: igb_reset() omits PCIe master disable, flush,
  and ICR clear
- [Medium] net: bpf_nic: unaligned IGB_RX_BUF causes shared-page RX copy
  fallback
- [Medium] net: bpf_nic: igb_clean_rx() writes E1000_EICS on every
  full-budget poll
--

commit b65f0a375966248f02721b4f55d99a932538b743
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Add a driver for igb

This commit adds a BPF NIC driver for the Intel 82576 (igb) as an example
driver supporting 4 queues with RSS, checksum offload, TSO, jumbo frames,
promiscuous mode, and link state.

> diff --git a/drivers/net/bpf_nic/progs/igb.bpf.c b/drivers/net/bpf_nic/pr=
ogs/igb.bpf.c
> new file mode 100644
> index 0000000000000..2fd66159f1e4e
> --- /dev/null
> +++ b/drivers/net/bpf_nic/progs/igb.bpf.c
> @@ -0,0 +1,564 @@

[ ... ]

> +#define IGB_MAX_QUEUES	4
> +#define IGB_RX_RING	256
> +#define IGB_RX_BUF	(10 * 1024)

[Severity: Medium]
Can the non-page-aligned IGB_RX_BUF stride silently demote RX zero-copy
lending to full-frame copies?

igb_probe() passes IGB_RX_BUF (10240 bytes) to rx_bufs_alloc(), which packs
adjacent rx_buf mem and spare regions back-to-back without PAGE_SIZE
alignment.  On 4 KiB pages every even/odd pair shares a boundary page, and
on 16 KiB or 64 KiB pages several consecutive buffers share each page.

When a neighbor slot lends a frame above RX_COPYBREAK, the shared page's
refcount rises above 2.  bpf_nic_rx_busy() aligns down to PAGE_SIZE and
checks page_ref_count(page) !=3D 2 on every overlapping page, so the adjace=
nt
slot falsely sees its spare buffer as busy and falls back to
napi_alloc_skb() + skb_put_data().  Aligning the RX buffer stride to
PAGE_SIZE (while keeping SRRCTL BSIZEPKT within hardware limits) would avoid
these false-busy copy fallbacks.

[ ... ]

> +static u32 igb_rx_flags(u64 lo, u64 status)
> +{
> +	u32 flags =3D 0;
> +
> +	if ((status & E1000_RXDEXT_ERR_FRAME_ERR_MASK) ||
> +	    !(status & E1000_RXD_STAT_EOP))
> +		return BPF_NIC_RX_ERROR;
> +
> +	if (BIT(lo & 0xf) & E1000_RSS_L4_TYPES_MASK)
> +		flags |=3D BPF_NIC_RX_HASH_L4;
> +	if ((status & (E1000_RXD_STAT_TCPCS | E1000_RXD_STAT_UDPCS)) &&
> +	    !(status & (E1000_RXD_STAT_IXSM | E1000_RXDEXT_STATERR_TCPE |
> +			E1000_RXDEXT_STATERR_IPE)))
> +		flags |=3D BPF_NIC_RX_CSUM_OK;
> +	return flags;
> +}
> +
> +static void igb_clean_rx(struct bpf_nic *nic, struct bpf_nic_poll *poll)
> +{
> +	struct igb_queue __arena *q =3D &queues[poll->queue];
> +	u32 i;
> +
> +	for (i =3D 0; i < poll->budget; i++) {
> +		struct igb_desc __arena *desc =3D &q->rx_ring[q->rx_next];
> +		struct rx_buf __arena *buf =3D &q->rx_bufs[q->rx_next];
> +		u64 status =3D READ_ONCE(desc->hi);
> +		u16 len =3D status >> 32;
> +
> +		if (!(status & E1000_RXD_STAT_DD) || !len)
> +			break;
> +		bpf_nic_dma_rmb();	/* read the frame after DD */
> +		rx_buf_pass(buf, poll, 0, len, desc->lo >> 32,
> +			    igb_rx_flags(desc->lo, status));

[Severity: Medium]
Can igb_clean_rx() deliver the trailing fragment of a multi-descriptor RX
frame to the stack as a standalone Ethernet frame?

igb_open() enables RX with E1000_RCTL_LPE and activates the RX queues
without programming E1000_RLPML, which stays at its post-reset default
(larger than the 10240-byte IGB_RX_BUF).  In bpf_nic_open(), NAPI is
enabled and scheduled before bpf_nic_configure() -> igb_configure() clamps
E1000_RLPML to max_frame.

If a peer on the segment sends a frame larger than IGB_RX_BUF during that
window, igb_rx_flags() rejects the leading non-EOP descriptor with
BPF_NIC_RX_ERROR, but igb_clean_rx() has no state to discard the remaining
descriptors of the frame.  The closing descriptor has E1000_RXD_STAT_EOP
set, so rx_buf_pass() passes the trailing payload bytes as a new Ethernet
frame, potentially with BPF_NIC_RX_CSUM_OK inherited from the split packet.
Programming E1000_RLPML in igb_open() before enabling RX and tracking a
drop-until-EOP flag per queue in igb_clean_rx() would handle both issues.

> +		desc->lo =3D dma_addr(rx_buf_post(buf));
> +		desc->hi =3D 0;
> +		q->rx_next =3D (q->rx_next + 1) % IGB_RX_RING;
> +	}
> +	if (i)
> +		bpf_nic_write32(nic, E1000_RDT(poll->queue),
> +				(q->rx_next - 1) % IGB_RX_RING);
> +	/*
> +	 * More frames may be left, but their interrupt can be cleared already.
> +	 * Set it again. It fires when igb_irq_enable() unmasks it.
> +	 */
> +	if (i =3D=3D poll->budget)
> +		bpf_nic_write32(nic, E1000_EICS, BIT(poll->queue + 1));
> +}

[Severity: Medium]
Does writing E1000_EICS on every full-budget poll add unnecessary MMIO
writes and guarantee a spurious interrupt when a burst drains?

bpf_nic_napi_poll() stays in polling mode without calling igb_irq_enable()
for up to BPF_NIC_BUSY_ROUNDS (1024) consecutive full-budget rounds, so
1023 of every 1024 E1000_EICS writes happen while EIMS is still masked,
doubling RX-poll MMIO writes (and QEMU VM exits) under sustained traffic.

In addition, E1000_EICR is never cleared by igb_poll() or igb_irq_enable(),
so the bit latched by E1000_EICS remains pending after a burst of 64 or more
packets finishes draining on a subsequent partial-budget round.  Unmasking
E1000_EIMS in igb_irq_enable() then fires a spurious MSI-X interrupt and an
empty NAPI poll.  Recording (i =3D=3D poll->budget) in struct igb_queue and
writing E1000_EICS in igb_irq_enable() only when set avoids both.

[ ... ]

> +/* Take or drop the PHY, which is shared with the firmware */
> +static int igb_own_phy(struct bpf_nic *nic, bool own)
> +{
> +	u32 func =3D bpf_nic_read32(nic, E1000_STATUS) & E1000_STATUS_FUNC_MASK;
> +	u32 mask =3D func ? E1000_SWFW_PHY1_SM : E1000_SWFW_PHY0_SM;
> +
> +	for (int i =3D 0; i < 200; i++) {
> +		u32 sync;
> +		bool ok;
> +
> +		/*
> +		 * Ignore a timeout: an op that was cancelled can have left the
> +		 * semaphore taken.
> +		 */
> +		igb_wait(nic, E1000_SWSM, E1000_SWSM_SMBI, 0);
> +		igb_modify(nic, E1000_SWSM, 0, E1000_SWSM_SWESMBI);
> +
> +		sync =3D bpf_nic_read32(nic, E1000_SW_FW_SYNC);
> +		ok =3D (bpf_nic_read32(nic, E1000_SWSM) & E1000_SWSM_SWESMBI) &&
> +		     !(own && (sync & mask << 16));
> +		if (ok)
> +			igb_modify(nic, E1000_SW_FW_SYNC, mask, own ? mask : 0);
> +
> +		igb_modify(nic, E1000_SWSM,
> +			   E1000_SWSM_SMBI | E1000_SWSM_SWESMBI, 0);
> +		if (ok)
> +			return 0;
> +		bpf_nic_sleep(nic, 5000);
> +	}
> +	return -EBUSY;
> +}

[Severity: Medium]
Can igb_own_phy() corrupt E1000_SW_FW_SYNC and E1000_SWSM when nic->deadline
expires, or steal the hardware semaphore from a sibling PCI function?

Once nic->deadline (10s in bpf_nic_open()) expires, bpf_nic_read32() returns
U32_MAX while bpf_nic_write32() still issues writel().  If that happens
during igb_own_phy(nic, false), the ignored igb_wait() timeout leads into
ok evaluating to true (U32_MAX & E1000_SWSM_SWESMBI with !own), so
igb_modify() writes ~mask to E1000_SW_FW_SYNC and 0xFFFFFFFC to E1000_SWSM,
wedging PHY/NVM arbitration for firmware and the other port.  igb_start_phy=
()
also ignores the return value of igb_own_phy(nic, false).

Separately, ignoring a timeout from igb_wait(nic, E1000_SWSM,
E1000_SWSM_SMBI, 0) violates the 82576 semaphore protocol (compare
igb_get_hw_semaphore() in drivers/net/ethernet/intel/igb/e1000_mac.c): if
the sibling function holds SMBI and SWESMBI for more than 100 ms, this
proceeds without owning SMBI, treats the sibling's SWESMBI bit as ok,
modifies E1000_SW_FW_SYNC concurrently, and clears both semaphore bits
under the sibling.

[ ... ]

> +static int igb_reset(struct bpf_nic *nic)
> +{
> +	bpf_nic_write32(nic, E1000_RCTL, 0);
> +	bpf_nic_write32(nic, E1000_TCTL, E1000_TCTL_PSP);
> +	bpf_nic_sleep(nic, 10000);
> +
> +	igb_modify(nic, E1000_CTRL, 0, E1000_CTRL_RST);
> +	bpf_nic_sleep(nic, 1000);
> +	igb_wait(nic, E1000_EECD, E1000_EECD_AUTO_RD, E1000_EECD_AUTO_RD);
> +
> +	bpf_nic_write32(nic, E1000_IMC, ~0);
> +	bpf_nic_write32(nic, E1000_EIMC, ~0);
> +	return igb_wait(nic, E1000_CTRL, E1000_CTRL_RST, 0);
> +}

[Severity: Medium]
Can igb_reset() hang the PCIe bus on real 82576 hardware by asserting
E1000_CTRL_RST while DMA master requests are still enabled?

On interface down, bpf_nic_close() calls igb_close() -> igb_reset() with
PCIe bus mastering still active.  Unlike igb_reset_hw_82575() in
drivers/net/ethernet/intel/igb/e1000_82575.c, igb_reset() does not mask
interrupts, flush the posted RCTL/TCTL writes before sleeping 10 ms, or set
E1000_CTRL_GIO_MASTER_DISABLE and wait for E1000_STATUS_GIO_MASTER_ENABLE
to clear before resetting the MAC.

In addition, E1000_IMC and E1000_EIMC are written before waiting for
E1000_CTRL_RST to clear, which risks dropping those writes.  Neither
igb_reset() nor igb_open() reads E1000_ICR to clear stale causes either, so
a latched E1000_ICR_DRSTA bit will make the first igb_service() call after
open return -ENETRESET.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D7
