Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766617;
	b=yyJCaQPCWdS5qx9zLGR/fbZLwY5yUH4CHUukiZB4M8wlaKcchEckuWFWvq2gGp3oIa/C
	 56QBoxdI0GpJKXq79YejVdV1JSkOkUxuraNhxHhHXj/KWViSqVz00FLKmr/5tnTasbDTH
	 4w4NkI2x9QYEe0u2ExMH+P6S185e+a8GcPrk8Dzs8Xl/v0v/KindOxgXb82OyvrHAa/nF
	 Mflz/tx++uyUinNd/tR+Bsm5KczkZbg2KPXWdmqJjM8SOHX2p9FedF9nxA7kLgNXULLm2
	 T9+iRuGpc449SK11vMG43lbRlk2sVBd5wlaFlmY9+aEEzFY0o4bRrBgWD2SA9/BOYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8NH4589NygXNQ3BgOSfmj6g2+sm+gk494CkS4g67qGE=;
	b=1lnW5OiO7zT9jtu/1AaUkyUfULhKIsvpPOnhyymAu0iOAA/a2glp/XDGWmyFVxsb1Y+R
	 VjC88Z+VBkDvUIYp/mgS7G7iXks8g6QPapDRinnZ2+lzjciHdC4d8q7nYsaFsLI07qKQ1
	 gsM5Ow/icQfc4faP/NDOqUU81Y4qzKVNxlrtrLjwPamdsykWuUnvJ3l26ZmSBnVmrkbIa
	 1soO5Ghm4DcbG7Pl1b+iVutCu01TODSIiTpzTERful4HvNihYQC8x1/rC4zdejkzOkZZn
	 YDpjHSTyPgc2Q9ZaDFMH/6jDXjbdhbzr5oiWU5wE0Z3blTImmM/ZfXrLsKaiYkleXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txuz6ZlD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813AD606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Txuz6ZlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41CD51F0092B;
	Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766617;
	bh=8NH4589NygXNQ3BgOSfmj6g2+sm+gk494CkS4g67qGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Txuz6ZlDNxyJJWdT0hqscxMVYu2+1WpozXpb1+fl1XUppaSJ+G1bA7LC/33IXmU8Q
	 y7kMzrOao0KZsZ7gPLixG9ish8QbIfxRWLVzhPvZGO4B3ouY3mLwjcpqJ2LPz+0JD8
	 DE7o3gc+e98LpsXCiQ8mxi/qfPkhnhnSAKKVRAAmqECttz18alsk60Uw54wmdcS0UX
	 4cKm4H+LbYaOn/hYAI/92lILTGaljdJ43mj97cgNeletcBOVXt5xEdUpyEWoKBljfZ
	 Jm/lWUtKGAiyYO1X1/sfU/BS83IviS0xnNptADCA21rMZ1DKdK7JjZUSvJ2S8oqy0n
	 cPBhdoIehIxuQ==
Message-ID: <sashiko-outbox-257561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 6/6] e1000e: add .ndo_xdp_xmit support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-7-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-7-technoboy85@gmail.com>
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
Date: Tue, 08 Dec 2026 21:50:16 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] e1000e: multi-frag xdp_frame freed before fragment DMA unmap
- [High] e1000e: deferred TDT update in e1000_xdp_xmit() triggers BUG_ON
  on down
- [High] e1000e: missing carrier check in e1000_xdp_xmit() causes reset
  loop
- [Medium] e1000e: e1000_xdp_xmit_frame() omits 17-byte minimum Tx
  length check
- [Medium] e1000e: e1000_xdp_tx_buff() omits 17-byte minimum Tx length
  check
- [Medium] e1000e: unconditional txq_trans_cond_update() hides Tx hangs
- [Medium] e1000e: missing write barrier before next_to_use in
  e1000_xdp_xmit_frame()
- [Medium] e1000e: e1000_xdp_xmit_frame() does not split buffers by
  tx_fifo_limit
- [Medium] e1000e: missing acquire/release ordering on __E1000_DOWN in
  e1000_xdp_xmit()
- [Medium] e1000e: missing write barrier before next_to_use in
  e1000_xdp_xmit_frame()
--

commit f8835d3ab54a3395f0a50fc48e8b39e8213ce948
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: add .ndo_xdp_xmit support

This commit implements .ndo_xdp_xmit for e1000e so the device can be a
target of XDP_REDIRECT, including multi-buffer frames, sharing the Tx ring
with the regular transmit path under the Tx queue lock.  It also switches
e1000e_down() to netif_tx_disable() so Tx ring cleanup waits for concurrent
.ndo_xdp_xmit calls, and advertises the XDP features via
libeth_xdp_set_features().

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 9926cd84ce21f..607da8121d42d 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -6875,6 +6884,138 @@ static int e1000_xdp(struct net_device *netdev, s=
truct netdev_bpf *xdp)

[ ... ]

> +	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
> +		return false;
> +
> +	first =3D tx_ring->next_to_use;
> +	i =3D first;
> +
> +	for (u32 f =3D 0; f <=3D nr_frags; f++) {
> +		dma_addr_t dma;
> +		u32 len;
> +
> +		if (!f) {
> +			len =3D xdpf->len;
> +			dma =3D dma_map_single(dev, xdpf->data, len,
> +					     DMA_TO_DEVICE);
> +		} else {
> +			const skb_frag_t *frag =3D &sinfo->frags[f - 1];
> +
> +			len =3D skb_frag_size(frag);
> +			dma =3D skb_frag_dma_map(dev, frag);
> +		}

[Severity: Medium]
Can a linear buffer or fragment exceed adapter->tx_fifo_limit here?

e1000_xmit_frame() and e1000_tx_map() split buffers into chunks of at most
adapter->tx_fifo_limit bytes (6048 bytes on ICH9/ICH10 with jumbo frames,
1952 bytes at default MTU, and capped at 24 KB across all variants).  A
redirected jumbo frame on ICH9/ICH10, or a frame grown by a devmap egress
XDP program via bpf_xdp_adjust_tail() after xdp_ok_fwd_dev(), can exceed
tx_fifo_limit and overrun the Tx FIFO or hang the Tx unit; if a segment
ever exceeds 65535 bytes, assigning len to u16 buffer_info->length also
truncates the unmap length and ORs upper bits into lower.data in
e1000_xdp_tx_desc().

Splitting buffers by adapter->tx_fifo_limit and accounting for the
resulting descriptor count before placing the frame on the ring would match
the regular Tx path.

[Severity: Medium]
Does e1000_xdp_xmit_frame() need to enforce the 17-byte minimum packet
length required by e1000e hardware?

As documented in commit 6e97c170db38 ("e1000e: Minimum packet size must be
17 bytes") and enforced by skb_put_padto(skb, 17) in e1000_xmit_frame(),
hardware with TCTL.PSP set requires at least 17 bytes before hardware
padding and FCS insertion.  XDP programs can shrink frames down to ETH_HLEN
(14 bytes) via bpf_xdp_adjust_tail(), which would violate that limit and
risk corrupted transmissions or Tx hangs.

> +
> +		if (dma_mapping_error(dev, dma))
> +			goto unmap;
> +
> +		buffer_info =3D &tx_ring->buffer_info[i];
> +		buffer_info->type =3D E1000_TX_BUF_XDP_XMIT;
> +		buffer_info->xdpf =3D f ? NULL : xdpf;

[Severity: High]
Does storing xdpf on the first buffer free fragment pages before they are
DMA-unmapped?

e1000_clean_tx_irq() walks descriptors forward from first to last, calling
e1000_put_txbuf() on each slot.  On the first descriptor, e1000_put_txbuf()
calls xdp_return_frame(buffer_info->xdpf), which immediately returns all
fragment pages in sinfo->frags[] to their page_pool or allocator while
subsequent descriptors still hold active DMA_TO_DEVICE mappings and have
not yet called dma_unmap_page().

Storing xdpf on buffer_info[last] (like skb in e1000_tx_map()) fixes
e1000_clean_tx_irq(); e1000_clean_tx_ring() also iterates from index 0 to
count - 1, so it would still need to unmap before freeing for wrapped
multi-frag frames.

[ ... ]

> +		e1000_xdp_tx_desc(tx_ring, i, dma, len, f =3D=3D nr_frags);

[Severity: Medium]
Does e1000_xdp_tx_buff() (added earlier in this series by commit
"e1000e: add XDP support") have the same missing 17-byte minimum length
check before calling e1000_xdp_tx_desc()?

An attached XDP program can shrink a received packet to 14-16 bytes with
bpf_xdp_adjust_tail() and return XDP_TX, submitting a sub-17-byte frame to
hardware with TCTL.PSP enabled.

[ ... ]

> +	/* the frame is completed when its last descriptor is done */
> +	tx_ring->buffer_info[first].next_to_watch =3D last;
> +	tx_ring->buffer_info[last].segs =3D 1;
> +	tx_ring->buffer_info[last].bytecount =3D xdp_get_frame_len(xdpf);
> +
> +	tx_ring->next_to_use =3D i;

[Severity: Medium]
Is a write barrier missing before publishing tx_ring->next_to_use?

Unlike e1000_tx_queue(), which runs wmb() before updating next_to_use,
e1000_xdp_xmit_frame() updates next_to_use directly while
e1000_clean_tx_irq() can run locklessly on another CPU.  On weakly-ordered
architectures, e1000_clean_tx_irq() can observe the new next_to_use before
buffer_info[first].next_to_watch and buffer_info[last] metadata are
visible, reading a stale next_to_watch from a previous ring wraparound and
misaccounting Tx packets/bytes or BQL state.

[ ... ]

> +	/* e1000e_down() takes the lock after setting the flag, so the Tx ring
> +	 * can't be cleaned while the frames are being placed on it
> +	 */
> +	if (unlikely(test_bit(__E1000_DOWN, &adapter->state))) {
> +		__netif_tx_unlock(nq);
> +		return -ENETDOWN;
> +	}

[Severity: High]
Should this also check netif_carrier_ok(netdev)?

e1000_configure_tx() leaves E1000_TCTL_EN disabled until
e1000_watchdog_task() brings the link up, and both e1000e_open() and
e1000e_up() clear __E1000_DOWN while carrier is still off.  If redirected
XDP traffic queues frames before link comes up (or after link drops),
e1000_watchdog_task() sees !netif_carrier_ok(netdev) with descriptors on
tx_ring, sets FLAG_RESTART_NOW, and schedules adapter->reset_task in a
continuous reset loop, repeatedly holding rtnl_lock() and preventing link
recovery.

[Severity: Medium]
Can weakly-ordered CPUs reorder loads of tx_ring fields ahead of
test_bit(__E1000_DOWN, &adapter->state) when e1000_set_ringparam() resizes
the ring?

CPU0                                  CPU1
e1000_set_ringparam()
  e1000e_down()
  e1000e_free_tx_resources()
  memcpy(adapter->tx_ring, ...)
  e1000e_up()
    clear_bit(__E1000_DOWN, ...)
                                      e1000_xdp_xmit()
                                        __netif_tx_lock(nq, ...)
                                        test_bit(__E1000_DOWN, ...)
                                        e1000_xdp_xmit_frame()
                                          read tx_ring->buffer_info
                                            <-- stale NULL or freed pointer

e1000_set_ringparam() replaces adapter->tx_ring while IFF_UP remains set
and without taking nq->_xmit_lock, and e1000e_up() / e1000e_open() clear
__E1000_DOWN with an unordered clear_bit().  Because a control dependency
does not order loads, a weakly-ordered CPU can speculatively load a stale
buffer_info, desc, or count before seeing __E1000_DOWN cleared.  Pairing
clear_bit_unlock() in e1000e_up()/e1000e_open() with test_bit_acquire()
here (or clearing __E1000_DOWN under nq->_xmit_lock) would close the race.

> +
> +	txq_trans_cond_update(nq);
> +
> +	while (nxmit < n && e1000_xdp_xmit_frame(tx_ring, frames[nxmit]))
> +		nxmit++;

[Severity: Medium]
Does calling txq_trans_cond_update(nq) unconditionally mask Tx hangs?

When a hardware Tx hang occurs, e1000_print_hw_hang() only stops the queue
and relies on dev_watchdog() timing out nq->trans_start to trigger
e1000_tx_timeout() -> reset_task.  If the Tx ring is hung and full,
e1000_xdp_xmit_frame() returns false (nxmit =3D=3D 0), yet every incoming
redirect still refreshes trans_start and prevents recovery.  Updating
trans_start only when nxmit > 0 avoids suppressing dev_watchdog().

[Severity: Medium]
In this batching loop, can advancing tx_ring->next_to_use without paired
acquire/release ordering cause e1000_clean_tx_irq() to clean across an
intervening SKB and leak BQL inflight bytes?

CPU0                                  CPU1
e1000_xdp_xmit()
  e1000_xdp_xmit_frame() [slot 10]
    buffer_info[10].next_to_watch =3D 10
    tx_ring->next_to_use =3D 11
                                      e1000_clean_tx_irq()
                                        if (i =3D=3D tx_ring->next_to_use)
                                        eop =3D buffer_info[10].next_to_wat=
ch
                                          <-- sees stale eop =3D 12
  [slot 11 SKB, slot 12 queued, TDT]
                                        while (eop_desc->upper & DD)
                                          cleans slots 10..12 as one frame
                                          <-- SKB freed without BQL update

e1000_put_txbuf() does not clear buffer_info->next_to_watch, and
e1000_clean_tx_irq() checks tx_ring->next_to_use and loads
buffer_info[i].next_to_watch without a paired smp_load_acquire() /
smp_rmb().  If a stale next_to_watch spans across a subsequent SKB from
e1000_xmit_frame(), e1000_clean_tx_irq() frees the SKB without accounting
its bytes in netdev_completed_queue(), permanently leaking BQL inflight
bytes.  Pairing smp_store_release() on tx_ring->next_to_use with
smp_load_acquire() in e1000_clean_tx_irq() (or clearing next_to_watch on
reclaim) would prevent cross-frame cleaning.

> +
> +	if (flags & XDP_XMIT_FLUSH)
> +		e1000_xdp_ring_update_tail(tx_ring);
> +
> +	__netif_tx_unlock(nq);

[Severity: High]
Can skipping e1000_xdp_ring_update_tail() when XDP_XMIT_FLUSH is not set
trigger BUG_ON(tdt !=3D tx_ring->next_to_use) in e1000_flush_tx_ring()?

CPU0                                  CPU1
bq_enqueue() [count =3D=3D 16]
  e1000_xdp_xmit(..., flags=3D0)
    next_to_use advances
    [TDT(0) not updated]
    __netif_tx_unlock(nq)
                                      e1000e_down()
                                        set_bit(__E1000_DOWN, ...)
                                        netif_tx_disable(netdev)
                                        ...
                                        e1000_flush_tx_ring()
                                          tdt =3D er32(TDT(0))
                                          BUG_ON(tdt !=3D next_to_use)
                                            <-- kernel panic

bq_enqueue() calls .ndo_xdp_xmit with flags =3D=3D 0 at DEV_MAP_BULK_SIZE a=
nd
defers XDP_XMIT_FLUSH until __dev_flush() at the end of the ingress NAPI
poll (and a devmap egress program can drop the trailing batch so the flush
never arrives).  Once e1000e_down() sets __E1000_DOWN, any later
XDP_XMIT_FLUSH returns -ENETDOWN without updating TDT(0), so PCH SPT and
newer (I219+) devices panic in e1000_flush_tx_ring() during down, reset, or
suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D6
