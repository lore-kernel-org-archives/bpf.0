Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764193;
	b=xKVDSo5lM61Mzww2RnJpzkopiCK3n1fC4VcjHROxHurE3MSZ0qNWiNcgabXfSPOgKDEO
	 YjBUE6wBbgk8YJzqXAD5G42Os94ehowAlv8hvE1TBdDmBIAnYXMdpNmW7ONvP9rwwmUZq
	 qqF5Jc/IIHmwmncKUATRV/iUzLJubFfCMUWMuJtiGcVYswi09K8XcnBHJXbgpV2Bf6DXJ
	 e1A048ptkIxL2UEInQpJGQhM7W+ZeY/bcBVyxH2tSAR+eKaOan4GjibnR/nMYkyEF8UAZ
	 g4O0MXeu69QEfYr/4q2mfV+YmOiuNLbwMWo0MN+VSLUjNFjz47bRCbDJtUsndgzl6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764193;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nsaar0qNNVLfPUIh6M0zg2FXFag+Tlyh170W5ndvjAE=;
	b=mgoMFQj1F+R8yd+uxUe8xTxwya+feuc3QQnTre/jDc4kgeg2BbKfrx/YMGTQTg2ffZGv
	 SgQOYz3G1rWmwiDmILVmrlHsW5qnNbRO9wTVEoLb9SlB+/LjwB5eiEF2aJ8DM9wYBxtZm
	 ihb5ZfPdEMDQlP3n52dAbxo2H30hXVX/0uhY/yi8iERkP3dHpL0huuA6gWErXtReIgCsi
	 TdNBGlBUCdHjTzyMeZVbyhamfEfLBfFjRXM1TVch/0cZ5uVLyj4dl9aFWaD/NBTUT0evs
	 4Jy6Z8d9exzG/gZ44+uA2UEJaymEN/a5Jtps9doaHnlNy0uXHWaGbTTMhdvXn/Lzqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcsMBsby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF7A606A31F;
	Fri,  1 Jan 2027 00:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcsMBsby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992B51F000CA;
	Fri,  1 Jan 2027 00:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764193;
	bh=Nsaar0qNNVLfPUIh6M0zg2FXFag+Tlyh170W5ndvjAE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BcsMBsby2DVMUBpEucyYuzYoXxWzk/eXkRa709ys3D+VU+3bPoYJ9v7/YVOrlxa05
	 QArlrTX0t9snm6RWeHxRh/6PyDgKM84nOQDDn1sy68EIpDFCXEnMqToe40UtkCAwWA
	 HknX1iyDtHi8ft6EbLzwzh4YWCT8TuAuCQCboTF3KXiI+DUN7crQccLV6Mba6jJ12T
	 yznFRH7n7XThq3txodx93Xuqt4FtDr7afWVqoaxrhJAjbjYqY7Hiiz9g7kA6qxURrd
	 JlRp550LQGIlJlIv1E64h4rQ066Mt19tTdsIz7DeE1WZq88HQavQPnE3MgzkvH2rXS
	 TbT8Tra4IMjFQ==
Subject: Re: [PATCH net v11 3/6] veth: use the frame mem type when running XDP
 on an xdp_frame
From: netdev-bot+sashiko@kernel.org
To: sst@poczta.fm
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 netdev@vger.kernel.org, jiayuan.chen@linux.dev, phx0fer@gmail.com,
 maciej.fijalkowski@intel.com, tianyi@cloudflare.com, mfleming@cloudflare.com,
 tavip@google.com, toke@redhat.com, aleksander.lobakin@intel.com,
 lorenzo@kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 ihor.solodrai@linux.dev, andrew+netdev@lunn.ch, willemb@google.com,
 horms@kernel.org, andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, memxor@gmail.com,
 emil@etsalapatis.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Fri, 01 Jan 2027 00:43:11 +0000
Message-ID: <179876419118.2435140.11307683033779815023@kernel.org>
In-Reply-To: <20261229094117.425334-4-sst@poczta.fm>
References: <20261229094117.425334-4-sst@poczta.fm>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

New issues:
- [Low] At this commit, the comment 'Save original mem info as it can be
  overwritten' in veth_enable_xdp_range() no longer matches the code.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  the skb branch of veth_xdp_rcv() still has the mismatched free that…
- [High] This problem wasn't introduced by this patch, but
  rq->stats.syncp in drivers/net/veth.c has several concurrent writers…

--

veth: use the frame mem type when running XDP on an xdp_frame

This patch makes veth_xdp_rcv_one() run the XDP program with an on-stack
xdp_rxq_info whose mem type is set from the frame before the program runs.
Frags freed by the program are then released according to the frame's own mem
type, and rq->xdp_rxq is no longer modified on this path.

Link: https://lore.kernel.org/all/DN3QVHST3PUQ.3NINFUW0FL9IW@gmail.com/

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2374..285f3049366fc 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c

[ ... ]

> @@ -693,7 +694,8 @@ static struct xdp_frame *veth_xdp_rcv_one(struct veth_rq *rq,
>  		u32 act;
>  
>  		xdp_convert_frame_to_buff(frame, xdp);
> -		xdp->rxq = &rq->xdp_rxq;
> +		rxq->mem.type = frame->mem_type;
> +		xdp->rxq = rxq;
>  		vxbuf.skb = NULL;
>  
>  		act = bpf_prog_run_xdp(xdp_prog, xdp);

[ ... ]

> @@ -717,7 +718,6 @@ static struct xdp_frame *veth_xdp_rcv_one(struct veth_rq *rq,
>  			goto xdp_xmit;
>  		case XDP_REDIRECT:
>  			orig_frame = *frame;
> -			xdp->rxq->mem.type = frame->mem_type;

[Severity: Low]
This isn't a runtime bug, but is the comment in veth_enable_xdp_range() in
drivers/net/veth.c now stale?

		/* Save original mem info as it can be overwritten */
		rq->xdp_mem = rq->xdp_rxq.mem;

With the XDP_TX and XDP_REDIRECT stores in veth_xdp_rcv_one() gone, nothing
puts a different mem type into rq->xdp_rxq any more.

The remaining writers only write back the value that is already there. In the
XDP_TX and XDP_REDIRECT cases of veth_xdp_rcv_skb():

		xdp->rxq->mem = rq->xdp_mem;

and in veth_disable_xdp_range():

		rq->xdp_rxq.mem = rq->xdp_mem;

The two in veth_xdp_rcv_skb() also still write to the registered rxq info
during the NAPI poll, while include/net/xdp.h says its contents "must not be
updated during driver NAPI/softirq poll".

The next patch in the series, "veth: use the page_pool mem type when running
XDP on an skb", removes xdp_mem together with the comment, the save and all
three restores, so this only applies at this point in the series.

>  			if (xdp_do_redirect(rq->dev, xdp, xdp_prog)) {
>  				frame = &orig_frame;
>  				stats->rx_drops++;

[ ... ]

> @@ -972,7 +977,7 @@ static int veth_xdp_rcv(struct veth_rq *rq, int budget,
>  			struct xdp_frame *frame = veth_ptr_to_xdp(ptr);
>  
>  			stats->xdp_bytes += xdp_get_frame_len(frame);
> -			frame = veth_xdp_rcv_one(rq, frame, bq, stats);
> +			frame = veth_xdp_rcv_one(rq, &rxq, frame, bq, stats);

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can the skb
branch of veth_xdp_rcv() still free page_pool pages with page_frag_free() at
this commit?

The on-stack rxq is passed only to veth_xdp_rcv_one(). The ndo_start_xmit
branch still calls:

			skb = veth_xdp_rcv_skb(rq, skb, bq, stats);

which reaches veth_convert_skb_to_xdp_buff() in drivers/net/veth.c. For a
non-linear skb, that function copies the data into page_pool memory and then
attaches the registered rxq info:

		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
			goto drop;
	...
	xdp_init_buff(xdp, frame_sz, &rq->xdp_rxq);

veth_enable_xdp_range() registers rq->xdp_rxq as MEM_TYPE_PAGE_SHARED.

If a frags-capable program then shrinks a whole frag away with
bpf_xdp_adjust_tail(), the call chain is:

veth_xdp_rcv_skb()
  bpf_prog_run_xdp()
    bpf_xdp_adjust_tail()
      xdp_buff_shrink_data()
        __xdp_return(MEM_TYPE_PAGE_SHARED)
          page_frag_free()

Would this bypass the page_pool reference accounting, and either trigger the
"page_pool leak" bad page report or return a page to the allocator while the
pool or other fragments still use it?

The next patch in the series, "veth: use the page_pool mem type when running
XDP on an skb", resolves this. It passes the on-stack rxq into
veth_xdp_rcv_skb() and sets MEM_TYPE_PAGE_POOL before the program runs.

This patch alone does not fix the skb path, so should backports take both
veth patches together?

>  			if (frame) {
>  				/* XDP_PASS */
>  				xdpf[n_xdpf++] = frame;

[Severity: High]
This isn't a bug introduced by this patch, but are the writers of
rq->stats.syncp in drivers/net/veth.c mutually exclusive, as u64_stats_sync
requires?

veth_xdp_xmit(), when called through ndo_xdp_xmit, updates the peer rq's
stats from the redirecting CPU after dropping xdp_ring.producer_lock:

	spin_unlock(&rq->xdp_ring.producer_lock);
	...
	if (ndo_xmit) {
		u64_stats_update_begin(&rq->stats.syncp);
		rq->stats.vs.peer_tq_xdp_xmit += nxmit;
		rq->stats.vs.peer_tq_xdp_xmit_err += n - nxmit;
		u64_stats_update_end(&rq->stats.syncp);
	}

The NAPI poll of the same rq updates the same syncp in veth_xdp_rcv() and
veth_xdp_flush_bq(), possibly on another CPU.

Several redirecting CPUs can also pick the same rq, because veth_select_rxq()
does:

	return smp_processor_id() % dev->real_num_rx_queues;

and veth_init_queues() sets one RX queue by default.

On 32-bit SMP the sequence increment is not atomic, so could two overlapping
writers leave it odd?

CPU0                                 CPU1
u64_stats_update_begin()             u64_stats_update_begin()
  reads 0, stores 1                    reads 0, stores 1
u64_stats_update_end()
  stores 2
                                     u64_stats_update_end()
                                       stores 3

Readers in veth_stats_rx(), called from veth_get_stats64(), and in
veth_get_ethtool_stats() would then spin in u64_stats_fetch_begin(), without
end if no further writer runs.

On 64-bit the syncp is a no-op, but can the plain += on peer_tq_xdp_xmit and
peer_tq_xdp_xmit_err still lose updates when two CPUs transmit to the same
rq?

Would a separate syncp for the peer_tq_* counters, updated under the ring
producer_lock, or per-CPU counters work here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229094117.425334-1-sst%40poczta.fm
