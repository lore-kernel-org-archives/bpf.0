Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779664;
	b=T6/sevDTeFW7X+gA1Zh9TH2u5tfBCo83Fwqdb469WqInztxiZ2o7T3DnO3tiX1A/bd7q
	 yMLG1KtvDMqaC+F0KC5Akrc6Pul1rz31HSUDSJe/g2wru/2iRwdl424bq/fZxqbo1BZQC
	 Llet8s1rVUbwVynGUn9GB7m/8r7R08hZVHP9wy2/aGpaV+93SKeDZTCQ4LD5wFka+/Tyb
	 g7bQXlhGwLGBmv6pUp1evFBFHXyB1qX7lTaa1rcVauiS27PDsB5veIsLUxhL+fH+yt5ks
	 Mrr9bEwMiZ5FSSIWHoFYNRVXitBklHMirWbyztG2GYWWFGEC+ciL1faduf+zqEG5t4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pIq99C+4rnPlNwjgXsv3hb2xcsmQhJ2WdZeU19tkG2U=;
	b=TdFQsjqMqH/ordhI8RKSqActHapvMNvR68dq/sEJfi8YvA0lCY2slMzN7UrXc+Yab7gY
	 tCO8lx0pFFfesOcXsf85pS0LyXX0MGPsCYjVICLCupnnHNAyk22O/UNOU3lKDVbQeXOZL
	 bdOxe9DmVENwoq/x7ii7JN8GuG+JRJmgwJWasCfdrgqLWymg7GUYEDgnp+5nGEqSSs4b+
	 3lWDuwzmfaHtFAhw9j88cZ4Db5ti5zf9qDDyyeKO3h1dAxHQd0XWR34tAhBcPatcFqIyp
	 Em5XmNOfWBcx5R1UJgrsLF8c6mRk6mSrsqlkUUn71AT/ntul+VRbc0THGAt5XOMXDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8pyyG3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074DD606A684;
	Fri,  1 Jan 2027 05:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8pyyG3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26551F000D2;
	Fri,  1 Jan 2027 05:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779663;
	bh=pIq99C+4rnPlNwjgXsv3hb2xcsmQhJ2WdZeU19tkG2U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b8pyyG3nev8xRsgzPXkw7ySdl7rNc9IpO8/4kzdbM7NYaTBXR0UIlmImvuDoOoAk/
	 T9QqbQBbiW4PmJd02FbilI8NivkSSytq7vNv04ppIMDFd+cbD3iWKs2rezUMAjg/gm
	 yxsSaOxN6+TmIj4Cu23zZgIJ+5P1909B7+CZ1H38sYFssVG2p/MLPfVDJM8k/RomoT
	 +42FZ0ASbTmoe9TpVOF/Moz9f5FNSd1hj7lmOM7dwXLbNhjvCZgbiKi1bVCcSE/Ydn
	 dp7AwcFmB4qqXxd5O17ptxBAOuh7b8Nxf+D0JS6amrC+ZHcr1oFvW8UzGptRl7iN9D
	 9ZEZcsR5hs1YA==
Subject:
 Re: [PATCH net 08/11] net: enetc: honour XDP buffer adjustments on XDP_TX
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:01:02 +0000
Message-ID: <179877966223.2435140.11371598033296411473@kernel.org>
In-Reply-To: <20261229020022.2017011-9-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-9-wei.fang@oss.nxp.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 1 (1) · High: 0 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] At this commit, enetc_rx_swbd_to_xdp_tx_swbd() walks every
  original RX BD of the frame.
- [Medium] After this patch, XDP_TX can post TX descriptors with buf_len
  and frm_len as small as 14 bytes.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but at this
  commit a frag released by the BPF program is still used by the driver.
- [High] This problem wasn't introduced by this patch, but XDP_TX and
  ndo_xdp_xmit() can enqueue on the same XDP TX ring from two CPUs at…
- [High] This problem wasn't introduced by this patch, but
  enetc_recycle_xdp_tx_buff() changes RX ring state (next_to_alloc,…

--

net: enetc: honour XDP buffer adjustments on XDP_TX

This commit builds the XDP_TX buffer descriptors from the xdp_buff and
skb_shared_info geometry left by the BPF program, instead of the offsets and
lengths recorded before the program ran. It also recovers the RX buffer offset
from the TX offset when recycling pages, and removes the now unused
rx_swbd->len.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index ffb2e492163a0..dafb36f4b3523 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -1271,14 +1271,19 @@ static void enetc_recycle_xdp_tx_buff(struct enetc_bdr *tx_ring,

[ ... ]

>  	rx_ring = enetc_rx_ring_from_xdp_tx_ring(priv, tx_ring);
>  
> +	/* The BPF program may have moved the start of the TX data anywhere
> +	 * within the half page, so restore the RX buffer offset.
> +	 */
> +	rx_swbd.page_offset = ALIGN_DOWN(tx_swbd->page_offset,
> +					 ENETC_RXB_TRUESIZE) +
> +			      rx_ring->buffer_offset;
> +
>  	if (likely(enetc_swbd_unused(rx_ring))) {
>  		enetc_reuse_page(rx_ring, &rx_swbd);

[Severity: High]
This is a pre-existing issue, but can enetc_recycle_xdp_tx_buff() in enetc.c
run concurrently with the NAPI that owns this RX ring?

It updates next_to_alloc, rx_swbd[], xdp_tx_in_flight and the ring stats
without a lock, which is only safe if the XDP TX ring is cleaned by the same
NAPI that processes the RX ring.

The ring to vector mapping doesn't seem to guarantee that.
enetc_alloc_msix() picks the first XDP TX ring from the possible CPUs:

	first_xdp_tx_ring = priv->num_tx_rings - num_possible_cpus();

while enetc_int_vector_init() spreads the TX rings over bdr_int_num vectors:

	idx = priv->bdr_int_num * j + i;

and bdr_int_num follows num_rx_rings, which enetc_init_si_rings_params()
derives from the online CPUs.

For example, with 8 TX rings, 4 possible CPUs, 3 CPUs online at probe and at
least 3 RX rings, bdr_int_num is 3 and the first XDP TX ring is 4. RX ring 0
then transmits on TX ring 4, which belongs to vector 1 (4 % 3):

CPU A (vector 0)                  CPU B (vector 1)
enetc_clean_rx_ring_xdp()         enetc_recycle_xdp_tx_buff()
  works on RX ring 0                enetc_reuse_page() on RX ring 0
  xdp_tx_in_flight += ...           xdp_tx_in_flight--

Could two recycled pages land in the same rx_swbd[] slot here, leaking one
page and its DMA mapping, and could xdp_tx_in_flight drift and break the
refill calculation?

Configurations where num_tx_rings - num_possible_cpus() is a multiple of
bdr_int_num are not affected, but nothing in the driver appears to check for
that. The mapping is unchanged at the end of the series.

[ ... ]

> @@ -1997,30 +1996,48 @@ static void enetc_build_xdp_buff(struct enetc_bdr *rx_ring, u32 bd_status,

[ ... ]

>  	for (; rx_ring_first != rx_ring_last;
>  	     n++, enetc_bdr_idx_inc(rx_ring, &rx_ring_first)) {
>  		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
>  		struct enetc_tx_swbd *tx_swbd = &xdp_tx_arr[n];
> +		unsigned int page_offset, len;
>  
> -		/* The BPF program may have written to the buffer */
> +		if (n == 0) {
> +			page_offset = xdp_buff->data -
> +				      page_address(rx_swbd->page);
> +			len = xdp_buff->data_end - xdp_buff->data;

[Severity: Medium]
Can enetc_rx_swbd_to_xdp_tx_swbd() in enetc.c now lead to TX descriptors with
buf_len and frm_len as small as 14 bytes?

If a program shrinks a frame with bpf_xdp_adjust_tail() or
bpf_xdp_adjust_head() and returns XDP_TX, the helpers only require ETH_HLEN
bytes of linear data to remain. For example, in xdp_buff_shrink_tail():

	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))

enetc_xdp_tx() then sums the lengths, and enetc_xdp_map_tx_buff() writes the
result to the descriptor with no padding or minimum length check:

	txbd->frm_len = cpu_to_le16(frm_len);

Before this patch, XDP_TX always sent the received length, so a program
couldn't shorten the frame.

enetc_pf.c enables MAC padding with ENETC_PM0_CMD_TXP, but for ENETC v4
PM_CMD_CFG_TXP is defined and never set by the driver. How the hardware
handles such a short frm_len couldn't be determined from the source tree. Is
there a documented minimum?

The commit message says short frames "will be handled by a separate patch",
but no patch in this series appears to do that, and the code at the end of
the series still has no padding or length check. Could that handling come
before or with this patch?

> +		} else {
> +			skb_frag_t *frag = &shinfo->frags[n - 1];
> +
> +			page_offset = skb_frag_off(frag);
> +			len = skb_frag_size(frag);
> +		}

[Severity: Critical]
What happens in enetc_rx_swbd_to_xdp_tx_swbd() in enetc.c when the BPF program
releases a whole frag and then returns XDP_TX?

The loop walks every original RX BD and pairs its page and DMA address with
shinfo->frags[n - 1], without checking nr_frags or that the frag belongs to
that page.

bpf_xdp_pull_data() compacts the array when it consumes whole frags:

	memmove(sinfo->frags, sinfo->frags + n_frags_free,
		(sinfo->nr_frags - n_frags_free) * sizeof(skb_frag_t));

and bpf_xdp_adjust_tail() only lowers nr_frags, leaving stale entries behind.

With a head and frags A, B and C, pulling all of A leaves [B, C, stale C] and
nr_frags = 2, but the loop still emits four descriptors:

	A's page with B's offset and length
	B's page with C's offset and length
	C's page with the stale entry

Does this corrupt the transmitted frame?

The mismatched offset also reaches enetc_recycle_xdp_tx_buff():

	rx_swbd.page_offset = ALIGN_DOWN(tx_swbd->page_offset,
					 ENETC_RXB_TRUESIZE) +
			      rx_ring->buffer_offset;

Since each page flips halves independently, can this select the half page the
RX ring doesn't own, and post it for RX DMA while an skb from an earlier
XDP_PASS still uses it?

The commit message mentions the frame corruption and defers it to a
follow-up. This is resolved later in the series by "net: enetc: forget XDP
frags released by the BPF program", but would it make sense to order the
patches so that this intermediate state doesn't exist?

> +
> +		/* The BPF program may have written to the buffer, including
> +		 * to the headroom, which was never synced for the CPU.
> +		 */
>  		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
> -						 rx_swbd->page_offset,
> -						 rx_swbd->len, rx_swbd->dir);
> +						 page_offset, len,
> +						 rx_swbd->dir);
>  
>  		/* No need to dma_map, we already have DMA_BIDIRECTIONAL */
>  		tx_swbd->dma = rx_swbd->dma;
>  		tx_swbd->dir = rx_swbd->dir;
>  		tx_swbd->page = rx_swbd->page;

[Severity: Critical]
This isn't a bug introduced by this patch, but can rx_swbd->page already have
been released when enetc_rx_swbd_to_xdp_tx_swbd() in enetc.c queues it here?

When bpf_xdp_adjust_tail() or bpf_xdp_pull_data() fully consumes a frag, the
page reference is dropped without the driver being told:

enetc_clean_rx_ring_xdp()
  bpf_prog_run_xdp()
    xdp_buff_shrink_data()
      __xdp_return()                  <- drops the RX ring's reference
  enetc_rx_swbd_to_xdp_tx_swbd()
    tx_swbd->page = rx_swbd->page     <- still points to the released page

On TX completion, enetc_recycle_xdp_tx_buff() either puts the page back into
the RX ring with enetc_reuse_page(), or calls __free_page() on it again. If
the enqueue fails, enetc_xdp_drop() also reuses it.

Does this result in DMA to and from a freed page, or a second put of the same
page?

The commit message defers the handling of released frags. This is also
resolved later in the series by "net: enetc: forget XDP frags released by the
BPF program", which holds temporary references across the program run and
clears rx_swbd->page for released frags.

[ ... ]

> @@ -2147,6 +2164,7 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
>  
>  			xdp_tx_bd_cnt = enetc_rx_swbd_to_xdp_tx_swbd(xdp_tx_arr,
>  								     rx_ring,
> +								     &xdp_buff,
>  								     orig_i, i);
>  
>  			if (!enetc_xdp_tx(tx_ring, xdp_tx_arr, xdp_tx_bd_cnt)) {

[Severity: High]
This is a pre-existing issue, but is anything serializing this enetc_xdp_tx()
call in enetc_clean_rx_ring_xdp() against the one in enetc_xdp_xmit(), both in
enetc.c?

The two producers select the ring differently. In enetc_clean_rx_ring_xdp():

	tx_ring = priv->xdp_tx_ring[rx_ring->index];

and in enetc_xdp_xmit():

	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

The driver only sets an initial affinity with irq_set_affinity_hint(), so the
NAPI for RX ring 0 can end up running on CPU 1, for example after an affinity
change, or with threaded NAPI or busy polling. If CPU 0 redirects frames to
this netdev at the same time:

CPU 0                             CPU 1
enetc_xdp_xmit()                  enetc_clean_rx_ring_xdp()
  enetc_xdp_tx(xdp_tx_ring[0])      enetc_xdp_tx(xdp_tx_ring[0])
    i = tx_ring->next_to_use          i = tx_ring->next_to_use
    writes tx_swbd[i] and BD i        writes tx_swbd[i] and BD i
    tx_ring->next_to_use = i          tx_ring->next_to_use = i

enetc_lock_mdio() doesn't exclude the other side, since it is either a no-op
or a read_lock().

Can this lose one frame's software BDs, leaking its pages or xdp_frame along
with the DMA mappings? If the lost frame came from XDP_TX, would
xdp_tx_in_flight stay inflated and permanently reduce the RX refill?

The ring selection dates from commit 7eab503b11ee. The race is still there at
the end of the series, where "net: enetc: consistently track dropped frames in
enetc_xdp_xmit()" acknowledges it and leaves the serialization to a separate
patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
