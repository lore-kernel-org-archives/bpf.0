Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779667;
	b=B6G8QF51IS8ssd03+3DDWmf0bAozcx7gOBNUMlOousL9NBhACEc3ZZ9ancPHGKVxrkdG
	 CKedoUokaUrTHKc6Xat2J1xLE8V6lhk17WxW8OhG2SX9fX+dIbc40xHqL771NcmuP8fwy
	 qCZQeDDQN3xUqH4p9SMZqbIwOYeY49cDtD8jT2CaFILL6moVn9NvqBNhwqs8/YatObqCx
	 uuEGE+ed2YPZWaG7XlvfGVQXCZz1XWE6nN6ChnRyB6CHpSaJsh+YJQHC0u1+7okAP1ycn
	 NsEQ+ZRPaADV/CQ5O8nZZ5/JrjSiYym5XyYXYQVS73vJJGJ7DVSHmhGEnVBODh5bnwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779667;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jz3Emcxb7Xu3ckfj2IYO9iW5DV/KHgEgRnP7vXYaDWY=;
	b=hmnkfLQsFzvP2Lkaq0t1CKHmIV0FJzxRbJ9U0IB43zNWamiwiBwfccoqMUXcgP0cbwis
	 NNOAVQf7+W8T1QwOiYY7JD7YSi0Dn9f9mb/bd4QZDI7fnTOUACYIt0CkV5mzFoI5lglwg
	 BqofcfBA1rOsRZmEERToY6h6jrm2HN6kXPUd2L4cw4i8VideOcyupYst21mgwyy7QwRR+
	 v5FiOxplVzJEsRURv7F0PFdJqMRLt2gHhWIYC0mNFBP+GffS7aN922c53sWkQVRWasDae
	 qg0ot+YLXlRbecHwKVYM96VJ/qmBW6IWACM98WsO186hEZNUJFecDVEKnjlKWxs35xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn87iuNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B75606A684;
	Fri,  1 Jan 2027 05:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn87iuNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4181F000CA;
	Fri,  1 Jan 2027 05:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779666;
	bh=Jz3Emcxb7Xu3ckfj2IYO9iW5DV/KHgEgRnP7vXYaDWY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Hn87iuNieDbchIHZEG+PEuWOU9B2f90SFzWYxyBhHVyzk2urlAXb4uRPuFrWc/5lO
	 MhmvOOziHOGdWRvo2dQ2cTHBXFm+wNjGsM+CXn04rcRF0SixN6CYdgQAVeRbG33Ad/
	 9yMlFFTSSkcQ1Y51M+5CWa811MupNc+llrPpVoj2FHOFGS0jJs3suGIeD0jpTu1RXB
	 jUnAwMIbU0jJBwYhzQjh24kx6WeAjTdtzM53VA1czxBDav0gc+iBIYaK9Fdk+xGhnN
	 KKnDVv1lvT6t6EAgsZMne9ATbnTmQ+V9OT/zXd75xtee24MsNIINcKPIyK/qyzBTF2
	 G8mTPGn/WXasA==
Subject: Re: [PATCH net 11/11] net: enetc: forget XDP frags released by the
 BPF program
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:01:05 +0000
Message-ID: <179877966536.2435140.9428074506228689907@kernel.org>
In-Reply-To: <20261229020022.2017011-12-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-12-wei.fang@oss.nxp.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes XDP_DROP depend on successful page allocation
  when the BPF program has released frags.
- [Medium] net: enetc: per-frag atomic page refcount ops on 1500B XDP
  frames
- [Low] The commit message says that in both release paths
  "bpf_xdp_shrink_data() calls __xdp_return() on the frag".

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the use-
  after-free it fixes in enetc also exists in the aquantia atlantic…
- [High] This problem wasn't introduced by this patch, but
  enetc_add_rx_buff_to_xdp() never initializes…
- [High] This problem wasn't introduced by this patch, but the XDP_TX
  path and ndo_xdp_xmit can use the same TX ring from two CPUs with no…

--

net: enetc: forget XDP frags released by the BPF program

This commit takes a temporary extra reference on the frag pages of
multi-buffer XDP frames while the BPF program runs, so that a frag released
by the program is not freed while it is still DMA-mapped. After the program
returns, released buffers are unmapped and removed from the RX software BDs,
and the verdict handlers skip them. The refill path then allocates new pages
in their place.

> A frags-aware BPF program can release some of these frags, either from
> the tail using bpf_xdp_adjust_tail() with a negative offset, or from the
> front using the bpf_xdp_pull_data() kfunc. In both cases,
> bpf_xdp_shrink_data() calls __xdp_return() on the frag, which for
> MEM_TYPE_PAGE_SHARED means page_frag_free(), i.e. put_page().

[Severity: Low]
This isn't a bug, but should bpf_xdp_shrink_data() be xdp_buff_shrink_data()
here? There is no function named bpf_xdp_shrink_data() in this tree. The
helper that calls __xdp_return() in both cases is xdp_buff_shrink_data() in
net/core/xdp.c.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index f71ca8e7612b7..55253b3935bed 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c

[ ... ]

> @@ -2060,12 +2066,86 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,

[ ... ]

> +static void enetc_xdp_get_frags(struct enetc_bdr *rx_ring, int rx_ring_first,
> +				int rx_ring_last)
> +{
> +	/* Skip the head buffer */
> +	enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
> +
> +	while (rx_ring_first != rx_ring_last) {
> +		page_ref_inc(rx_ring->rx_swbd[rx_ring_first].page);
> +		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
> +	}
> +}

[Severity: Critical]
This isn't a bug introduced by this patch, but does the aquantia atlantic
driver have the same use-after-free that is being fixed here for enetc?

atlantic also registers its RX queues with MEM_TYPE_PAGE_SHARED, and
aq_add_rx_fragment() in aq_ring.c places ring-owned pages in the frags
without taking an extra reference:

		skb_frag_fill_page_desc(frag, buff_->rxdata.page,
					buff_->rxdata.pg_off,
					buff_->len);

aq_xdp_run_prog() then runs the program. If the program releases a whole frag
with bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), can this sequence happen?

aq_xdp_run_prog()
  bpf_prog_run_xdp()
    xdp_buff_shrink_data()
      __xdp_return()            <- drops the ring's only reference

aq_ring_rx_fill()
  aq_get_rxpages()
    page_ref_count(rxbuf->rxdata.page) > 1 is false
                                <- freed page is reposted for RX DMA

Nothing seems to clear rxdata.page for the released buffer in between.

There is also a related question for i40e. On I40E_XDP_CONSUMED,
i40e_process_rx_buffs() in i40e_txrx.c does:

		else if (i++ <= nr_frags)
			rx_buffer->pagecnt_bias++;

This credits the first nr_frags + 1 buffers, which looks correct only if
frags were released from the tail.

With a head and two frags, if bpf_xdp_pull_data() consumes all of the first
frag and the program returns XDP_DROP, nr_frags is 1. Would the released
buffer then get its pagecnt_bias incremented, while the kept second frag does
not?

Would follow-up fixes, or a note to the maintainers of those drivers, make
sense?

[ ... ]

>  static void enetc_xdp_drop(struct enetc_bdr *rx_ring, int rx_ring_first,
>  			   int rx_ring_last)
>  {
>  	while (rx_ring_first != rx_ring_last) {
> -		enetc_put_rx_buff(rx_ring,
> -				  &rx_ring->rx_swbd[rx_ring_first]);
> +		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
> +
> +		/* Skip frags released by the BPF program */
> +		if (rx_swbd->page)
> +			enetc_put_rx_buff(rx_ring, rx_swbd);
>  		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
>  	}
>  }

[Severity: High]
Can XDP_DROP now lead to enetc_clean_rx_ring_xdp() walking past next_to_use
when page allocation keeps failing?

With released frags skipped here, a dropped frame recycles fewer buffers than
the descriptors it consumed, and enetc_refill_rx_ring() has to allocate the
rest. If that allocation fails, the loop breaks before the old completion
status is cleared:

		if (unlikely(!rx_swbd->page)) {
			if (unlikely(!enetc_new_page(rx_ring, rx_swbd))) {
				rx_ring->stats.rx_alloc_errs++;
				break;
			}
		}
		...
		/* clear 'R" as well */
		rxbd->r.lstatus = 0;

For a two-buffer frame whose frag was released, each drop consumes two
descriptors and reposts one, so the posted range shrinks for as long as
allocation keeps failing.

The RX walk in enetc_clean_rx_ring_xdp() stops only on the work limit or on a
zero status:

		bd_status = le32_to_cpu(rxbd->r.lstatus);
		if (!bd_status)
			break;

Once all posted descriptors are consumed in one poll, would the slot at
next_to_use, with its stale non-zero lstatus, be taken as a new frame?

If its page is NULL, enetc_map_rx_buff_to_xdp() or enetc_xdp_get_frags()
would use a NULL rx_swbd->page. If it holds a page recycled earlier in the
same poll, stale data would be processed as a received frame.

The missing boundary check is older than this patch, and it can already be
reached from XDP_PASS or XDP_REDIRECT when pages are not reusable. This change
adds XDP_DROP as a new way to get there. Should the RX walk stop at
next_to_use regardless of the descriptor status?

[ ... ]

> @@ -2131,8 +2215,15 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
>  			rx_byte_cnt += VLAN_HLEN;
>  		rx_byte_cnt += xdp_get_buff_len(&xdp_buff);
>  
> +		nr_frags = enetc_xdp_buff_nr_frags(&xdp_buff);
> +		if (unlikely(nr_frags))
> +			enetc_xdp_get_frags(rx_ring, orig_i, i);
> +
>  		xdp_act = bpf_prog_run_xdp(prog, &xdp_buff);
>  
> +		if (unlikely(nr_frags))
> +			enetc_xdp_put_frags(rx_ring, &xdp_buff, orig_i, i);
> +

[Severity: Medium]
This isn't a correctness problem, but are multi-buffer frames really the
uncommon case here, as the unlikely() and the comment above
enetc_xdp_get_frags() suggest?

With 4 KB pages, ENETC_RXB_TRUESIZE is 2048, so ENETC_RXB_DMA_SIZE_XDP
is at most 1472 bytes once the skb_shared_info overhead and
XDP_PACKET_HEADROOM are subtracted. enetc_setup_rxbdr() programs that
value into ENETC_RBBSR whenever an XDP program is attached.

A full-size frame at the standard 1500 byte MTU is 1514 bytes, so it
already spans two RX BDs and has nr_frags = 1. A 9000 byte MTU frame
spans seven BDs and has six frags.

Each of those frames now walks its RX software BDs two more times, with
a page_ref_inc() per frag in enetc_xdp_get_frags() and a page_ref_dec()
per kept frag in enetc_xdp_put_frags(). That is two extra atomic
operations per packet at 1500 MTU and twelve for jumbo frames, even if
the BPF program never releases a frag.

XDP_DROP and XDP_TX previously recycled these pages without touching the
page refcount at all. For XDP_PASS and XDP_REDIRECT, the other half of
the page may be in use on another CPU, so the extra atomics can also add
cacheline bouncing on struct page.

Has the impact on XDP_DROP and XDP_TX packet rates been measured with
full-size frames on a 4 KB page kernel, for example on LS1028A?

If it is significant, could the references be taken in bulk instead?
i40e does this with page_ref_add(page, USHRT_MAX - 1) and a local
pagecnt_bias counter, so the ring already holds spare references when
the program runs. Converting the RX path to page_pool might be another
option, though probably not as a fix for net.

If the current approach is kept for net, could the comment at least stop
describing single-buffer frames as the common case, and the commit
message mention the cost for standard MTU traffic?

[Severity: High]
This is a pre-existing issue, but is shinfo->xdp_frags_truesize ever
initialized for these multi-buffer frames?

For the first frag, enetc_add_rx_buff_to_xdp() in enetc.c sets only two
fields:

	if (!xdp_buff_has_frags(xdp_buff)) {
		xdp_buff_set_frags_flag(xdp_buff);
		shinfo->xdp_frags_size = size;
		shinfo->nr_frags = 0;
	} else {

The page comes from dev_alloc_page() and is not zeroed by default, so
xdp_frags_truesize can hold stale page contents.

If the program returns XDP_PASS with at least one frag left,
xdp_build_skb_from_buff() in net/core/xdp.c trusts any non-zero value:

		tsize = sinfo->xdp_frags_truesize ? : nr_frags * xdp->frame_sz;

xdp_update_skb_frags_info() then adds it to skb->truesize. Can this corrupt
the socket memory accounting?

The generic __xdp_buff_add_frag() zeroes this field on the first frag. Should
enetc_add_rx_buff_to_xdp() do the same, or accumulate ENETC_RXB_TRUESIZE per
frag?

>  		switch (xdp_act) {
>  		default:
>  			bpf_warn_invalid_xdp_action(rx_ring->ndev, prog, xdp_act);

[Severity: High]
This isn't a bug introduced by this patch, but can the XDP_TX case of this
switch and ndo_xdp_xmit use the same TX ring from two CPUs at once?

The XDP_TX case in enetc_clean_rx_ring_xdp() picks the ring by RX ring index:

			tx_ring = priv->xdp_tx_ring[rx_ring->index];

while enetc_xdp_xmit() in enetc.c picks it by CPU:

	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

These stay separate only if the NAPI instance for RX ring N always runs on
CPU N. The only thing arranging that appears to be the
irq_set_affinity_hint() call in enetc_setup_irqs(). User space can change the
IRQ affinity, and threaded NAPI or busy polling can run enetc_poll() on
another CPU.

If NAPI for RX ring 0 runs on CPU 1, is this possible?

CPU 1                                  CPU 0
enetc_clean_rx_ring_xdp()              enetc_xdp_xmit()
  enetc_xdp_tx(xdp_tx_ring[0])           enetc_xdp_tx(xdp_tx_ring[0])
    i = tx_ring->next_to_use;              i = tx_ring->next_to_use;
    fill tx_swbd[i] and BD i               fill tx_swbd[i] and BD i
    tx_ring->next_to_use = i;              tx_ring->next_to_use = i;

Neither path takes a TX lock. enetc_lock_mdio() is only a read_lock(), taken
only when the enetc_has_err050089 static key is enabled, so it does not
serialize the two.

Would the overwritten entries leak the XDP_TX pages or the redirected
xdp_frame and its DMA mapping, and leave xdp_tx_in_flight permanently
elevated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
