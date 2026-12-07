Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681460;
	b=C9JPhazNuYBOJjzJdmOVnx6/GNuML4T/J8QFl95+XwpkT7PItVEWj+rbxuz6VktYgXAw
	 Ns7rW4qzKy56ZaXO1S8ALrtnv8oeu1+farfit+du88EoLcDXNRSK/24hmcmUrHXo53I96
	 BeQN0u9sS47svD3R5tZfZZMcuWYUNW3IPcfkogB38U+EW0H/e7Z5pmgn4KGcP0f5l1aiw
	 GVWnhxbQg1ZcUNUBMEAnptG5voh5Yu2Njoy2MZ0DCiCdcbQ+dBvxAcdOGrTtQp0J8O4GU
	 ZsHFZQ8jAi8zbGFVV1TZBsAeNsgzhzeYFvrU2Abso4ioOtJ/8RLKqYVZBsoFAIdERIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0gajAVGb6DhPL3gKca110NeJiGZOtj/G9odct1/IN54=;
	b=cbSJR7srXJDwgvt7D7U9ohLH4uL6y/yDkZ2YwSVp55MuqTRTAdUUPuusgdy8WcNS46RZ
	 j8JPP5sr/6CDcTqlC4VdZqRVDriH9vuPHJUL6NUC0x94qLK7Zg6IGgkgVXsLf87+9mVZG
	 JbYJFUlsJaXpmP6PTOMAY8Z6/Utrqo+D+q7x85gx2gmBb8MBsS9DFGMpnlspqzqKvtARF
	 teW6ZWv3MGcbE5rYW3Vb13qhncF/+XPcp2JkslmeYbHEl/vdEFTkhFpwSUV0awmC0vx3T
	 HpcUG02uusFkbNspw6NClMfPiTj5z6UyJMvCQo1ez//S6FcPU3EuIcxtMz9nEWGTJJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsH7Gle0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50881606A32D;
	Mon,  7 Dec 2026 22:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsH7Gle0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEF81F00936;
	Mon,  7 Dec 2026 22:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681459;
	bh=0gajAVGb6DhPL3gKca110NeJiGZOtj/G9odct1/IN54=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsH7Gle0L3ZAaJNx1653CWesxGDrAwea8Y0lAiQ42gSlcKGXsQPb28JspoIzngGva
	 1EL/66JdfhU2x9dnIfP97u2zdpRaaJbmeRdDBmVDD8MCa1aw6YvprgcOeV/lthQ9Y1
	 tGGQHiE4NI07M5uF7zIB/kq0Czo3S7CBLKxpRX9/8TDZ8s5wNP4EWKnbPosVgIOKN3
	 72dxhDCFxFzaFKd5C4xA7jSB0T1JekjEMSKj/VA7t4UGDLLZTEcDw81IDtntY/C/h5
	 afxVTb9cpg/325x4FQS2uRrp34IoMgSgsgfZjIE8FMmTolPwwJS+J9FxIkV0PGK7UW
	 Tk2nn/bUjtZwg==
Message-ID: <sashiko-outbox-255249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 03/12] net: bpf_nic: Add the netdev and the
 data path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-4-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-4-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:10:59 +0000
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
- [Medium] net: bpf_nic: bpf_nic_rx() defers pinning tail pages of
  multi-page frames
- [Medium] net: bpf_nic: bpf_nic_configure() omits nic->failed check
  before op call
- [Low] net: bpf_nic: bpf_nic_rx_busy() bypasses per-poll page cap on
  busy pages
- [Low] net: bpf_nic: bpf_nic_tx_complete() wakes stopped txq when
  frames is 0
- [Low] net: bpf_nic: race between bpf_nic_set_link() and
  bpf_nic_result()
--

commit fcd145e6adf0bf6df858bbf25b21ffa8a564633e
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: Add the netdev and the data path

This commit adds the netdev lifecycle, NAPI polling, and TX/RX data path
for bpf_nic, along with the kfuncs used by BPF NIC drivers to pass frames
and link state between the driver and the kernel.

> diff --git a/drivers/net/bpf_nic/netdev.c b/drivers/net/bpf_nic/netdev.c
> new file mode 100644
> index 0000000000000..c40888d3e05f6
> --- /dev/null
> +++ b/drivers/net/bpf_nic/netdev.c
> @@ -0,0 +1,352 @@
[ ... ]
> +static int bpf_nic_configure(struct bpf_nic *nic, const u8 *addr, u32 mt=
u)
> +{
> +	struct bpf_nic_config *cfg =3D &nic->config;
> +	struct net_device *dev =3D nic->dev;
> +	struct netdev_hw_addr *ha;
> +
> +	if (!nic->opened)
> +		return 0;
[ ... ]
> +	nic->deadline =3D jiffies + BPF_NIC_OP_TIMEOUT;
> +	return bpf_nic_result(nic, "configure", nic->ops->configure(nic, cfg));
> +}

[Severity: Medium]
Should bpf_nic_configure() check READ_ONCE(nic->failed) before calling
nic->ops->configure()?

In bpf_nic_open(), NAPIs are enabled and scheduled before
bpf_nic_configure() runs.  If ops->poll() or ops->irq_enable() fails
immediately and sets nic->failed, bpf_nic_configure() still invokes
ops->configure(); if it returns 0, bpf_nic_open() skips bpf_nic_close(),
wakes the TX queues, and returns 0 on a failed device.

Similarly, after bpf_nic_halt() sets nic->failed before taking
netdev_lock(), concurrent ndo_set_rx_mode_async or ndo_change_mtu
callbacks still see nic->opened and can stall in ops->configure() for up
to BPF_NIC_OP_TIMEOUT under netdev_lock() and RTNL.  Returning -EIO when
READ_ONCE(nic->failed) is set matches the other non-teardown ops.

[ ... ]

> +__bpf_kfunc void bpf_nic_set_link(struct bpf_nic *nic, bool up, u32 spee=
d)
> +{
> +	nic->speed =3D speed <=3D SPEED_1600000 ? speed : 0;
> +	if (up && !READ_ONCE(nic->failed) && nic->opened)
> +		netif_carrier_on(nic->dev);
> +	else
> +		netif_carrier_off(nic->dev);
> +}

[Severity: Low]
Can bpf_nic_set_link() leave the carrier asserted after bpf_nic_result()
marks the device failed?

bpf_nic_set_link() runs under netdev_lock(), while bpf_nic_result() runs
locklessly from bpf_nic_xmit(), bpf_nic_napi_poll(), and
bpf_nic_tx_timeout():

CPU0                                CPU1
bpf_nic_set_link()                  bpf_nic_result()
  !READ_ONCE(nic->failed) =3D=3D true
                                      WRITE_ONCE(nic->failed, true)
                                      netif_carrier_off(nic->dev)
  netif_carrier_on(nic->dev)  <-- carrier left on while failed

This leaves netif_carrier_ok() true while nic->failed drops TX frames and
skips NAPI polling until the restart work runs bpf_nic_halt().
Re-checking READ_ONCE(nic->failed) after netif_carrier_on() and calling
netif_carrier_off() if set would close the window.

[ ... ]

> diff --git a/drivers/net/bpf_nic/txrx.c b/drivers/net/bpf_nic/txrx.c
> new file mode 100644
> index 0000000000000..da9ea08f10596
> --- /dev/null
> +++ b/drivers/net/bpf_nic/txrx.c
> @@ -0,0 +1,483 @@
[ ... ]
> +	frames =3D min(q->tx_done, q->tx_head - q->tx_tail);
> +	for (i =3D 0; i < frames; i++) {
> +		skb =3D q->tx_skbs[q->tx_tail++ % BPF_NIC_TX_FRAMES];
> +		bytes +=3D skb->len;
> +		dev_dstats_tx_add(dev, skb->len);
> +		napi_consume_skb(skb, budget);
> +	}
> +	q->tx_bytes -=3D bytes;
> +	netdev_tx_completed_queue(txq, frames, bytes);
> +	if (netif_tx_queue_stopped(txq) && !bpf_nic_tx_full(q))
> +		netif_tx_wake_queue(txq);

[Severity: Low]
Can bpf_nic_tx_complete() wake a stopped TX queue prematurely when frames
is 0?

On a driver restart, bpf_nic_close() stops all TX queues via
netif_tx_disable() and purges in-flight skbs, and bpf_nic_open() then
schedules NAPI before bpf_nic_configure() completes.  If ops->poll()
reports spurious completions via bpf_nic_tx_done() while no frames are in
flight, frames evaluates to 0, but netif_tx_wake_queue() still wakes the
queue and lets bpf_nic_xmit() race with bpf_nic_configure().  Returning
early when !frames would avoid waking queues when nothing was completed.

[ ... ]

> +	if ((flags & BPF_NIC_RX_LEND) &&
> +	    min(len, PAGE_SIZE - offset) > BPF_NIC_RX_HEAD)
> +		f->page =3D bpf_nic_rx_page(q, f);
> +	if (f->page) {
> +		get_page(f->page);	/* the buffer is busy from now on */
> +		net_prefetch(page_address(f->page) + offset);
> +		return;
> +	}

[Severity: Medium]
Does bpf_nic_rx() leave trailing pages of a multi-page lent frame unpinned
until ops->poll() returns?

Only the first page is pinned here with get_page(f->page); subsequent
pages of a jumbo frame or a frame straddling a page boundary are not
pinned until bpf_nic_rx_frags() runs after ops->poll() returns.  During
the rest of that poll(), those trailing pages still have
page_ref_count(page) =3D=3D 2, so bpf_nic_rx_busy() returns false for them.

A driver checking RX buffers at page granularity can therefore repost or
overwrite a trailing page for DMA before bpf_nic_rx_frags() delivers it to
the stack, silently corrupting the packet payload.

[ ... ]

> +__bpf_kfunc bool bpf_nic_rx_busy(struct bpf_nic_poll *poll, void *buf__a=
rena,
> +				 u32 size)
> +{
> +	void *mem =3D PTR_ALIGN_DOWN(buf__arena, PAGE_SIZE);
> +	struct bpf_nic_queue *q =3D poll->q;
> +	struct page *page;
> +
> +	for (; mem < buf__arena + size; mem +=3D PAGE_SIZE, q->rx_pages--) {
> +		page =3D bpf_nic_dma_page(q->nic, mem);
> +		/* The arena has one reference, and the mapping has one */
> +		if (!q->rx_pages || !page || page_ref_count(page) !=3D 2)
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Low]
Does this loop bypass the 1024-page per-poll cap in bpf_nic_rx_busy() on
busy or unmapped pages?

Because q->rx_pages-- runs in the loop increment, every early return true
for a busy or unmapped page leaves q->rx_pages unchanged, letting a buggy
driver spin on repeated XArray lookups in NAPI context.  Even after
q->rx_pages reaches 0, bpf_nic_dma_page() still runs once on every
subsequent call before !q->rx_pages is checked.  Checking and decrementing
q->rx_pages before calling bpf_nic_dma_page() would enforce the cap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D3
