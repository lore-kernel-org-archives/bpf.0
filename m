Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855412;
	b=evkm2bjOvuQ+A7w7PMkN4nMnPZBWR00DwmlvtYeHyvGUQ1zLwHJvlkX/PEFUHmKnZh68
	 HcW58F/qmD+giD/Lxx8rOCRNTP9gPIQt2hB6/pnDK4OVlg+d4McI2UzBDaectdUgSqWRB
	 RxobP/Bq8Jsn6LCquOEB2Xyu5hzPpZO91ekFdIcWEfYX3zFfyDf1vPXaBihkiBtwAbCfz
	 U0HMlVwvyhJZ7eBaYpD647iBxl8nQOWs5fQXfRQ3oJuQm1RvTFgIjnI53GiMo0Nyei0YR
	 jk9kl5uGcbnLVDJJr5iaLoI6jux5UuDBeFX+0IaSXP3p1FFDbCJPc3P0oTa6qVMy94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855412;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ty1cUJrFyDmZTJf2yjjakmXFdNinp6z8OVaUCpfg2mU=;
	b=j5j9SqdMZoms6lcIcbv1QzcgHLe7nQdDTKeFFwRWVch886qj9Gvnl5H8BkcSueJXIb1I
	 AUiAYMLeBurmNVKeAHxDupprWIyDjbHQYL+Gl7phtz+JwSrvUe7OA+Pw7zMpoIoCZmShA
	 6ZkGaulseuyeuvxg81wCb/a7WSgg5Vx1NS68ST886Pmeqri2vRCkC/57yppHvyowbeDyz
	 4+S3upx4naJlFE/s7E/5dZdp86b/XH0KrzEdkKuk52aM5Eiv2MlBFp2lTsEbYnPpFOQtN
	 APWLKyuwpKQcNuXyr6Ex3j6P/4f8S+HeOtCFh9ydKN0ztb5HxPgiYySHMv7DH72QRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQRz95Qu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD619606A327;
	Wed,  9 Dec 2026 22:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQRz95Qu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844D51F00936;
	Wed,  9 Dec 2026 22:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855412;
	bh=Ty1cUJrFyDmZTJf2yjjakmXFdNinp6z8OVaUCpfg2mU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fQRz95Qu/+nkkhPcTMxj8sfNryRC1RfXrkxrVfs7M10ZFHwsaVocIlQ2eRJ4kHwuy
	 qAodTRfP3+fH1Qp7XyHsL6gx4JDglolDckGdP1nPEpwQy4VsdVK+e11HLfxRBWaMQU
	 N2Sm5FXYwxzXOmCFjMBYTAPde3MhJJ1sIknS/guxTsfdJIcd0ZlVS8c0NxmD3VW2oa
	 YwYd/yzHC7oOiZpDXVoYA55vs8bl2Z95/KLw/ShuxOPApxNpRqC3K6R8wXrFGq+dTQ
	 fVc+bvoDyqQJo05e9Fli2UUQ8naGH/gUzUaUXG/rqPMHvdXfwW/+qnaVNNgaj+SCKp
	 ngJSLs7UbGlkQ==
Subject: Re: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de, michal.kubiak@intel.com,
 dtatulea@nvidia.com
Date: Wed, 09 Dec 2026 22:30:10 +0000
Message-ID: <179685541005.3148.1714060539827476595@kernel.org>
In-Reply-To: <20261209065904.1420738-5-bjorn@kernel.org>
References: <20261209065904.1420738-5-bjorn@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes every XSk buffer resolve
  xdp_get_shared_info_from_buff() to one skb_shared_info per pool…

--

xsk: Keep the shared info of zero-copy buffers in kernel memory

The skb_shared_info of zero-copy XSk buffers used to live in the UMEM
tailroom, which userspace can write. This commit moves it into a single
sinfo embedded in the xsk_buff_pool. Every XSk buffer now carries a new
XDP_FLAGS_SINFO_EXT flag, and for those buffers
xdp_get_shared_info_from_buff() returns rxq->ext_sinfo.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f82..d0269a995b16e 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h

[ ... ]

> @@ -81,6 +85,12 @@ enum xdp_buff_flags {
>  	 * XDP program is not attached.
>  	 */
>  	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
> +	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
> +	 * the frame, as userspace may write the frame. The pool builds one
> +	 * such buffer at a time, so a consumer that uses the shared info
> +	 * later must copy what it needs.
> +	 */
> +	XDP_FLAGS_SINFO_EXT		= BIT(3),
>  };
>  
>  struct xdp_buff {
> @@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
>  static inline struct skb_shared_info *
>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>  {
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
> +
>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>  }

[Severity: Medium]
Does the "one multi-buffer packet at a time" premise hold for libeth XSk
XDP_TX? In one path a head buffer seems to keep XDP_FLAGS_HAS_FRAGS after
its packet is done. It is then freed later, while the pool is building a
different packet.

In libeth_xsk_tx_queue_bulk(), only the !xdp exit clears the frags flag
on the head:

include/net/libeth/xsk.h:libeth_xsk_tx_queue_bulk() {
    ...
		if (!xdp) {
			...
			xdp_buff_clear_frags_flag(&head->base);
			break;
		}

		if (unlikely(bq->count == LIBETH_XDP_TX_BULK) &&
		    unlikely(!flush_bulk(bq, LIBETH_XDP_TX_XSK))) {
			ret = false;
			break;
		}
    ...
}

If the XDPSQ fills up partway through a frame, the flush-failure exit
leaves HAS_FRAGS set on the head. At that point the head is either still
in the bulk or already on the XDPSQ ring from an earlier partial flush.
A partial flush is possible because __libeth_xdp_tx_flush_bulk() returns
true as long as anything was sent.

That head is freed later in one of two ways:

- libeth_xsk_tx_return_bulk(), when idpf_xsk_finalize_rx() flushes with
  LIBETH_XDP_TX_DROP.
- Its LIBETH_SQE_XSK_TX completion, through
  idpf_xsk_tx_prep()->idpf_xsksq_complete() or the XDPSQ timer.

Both end in libeth_xsk_buff_free_slow()->xsk_buff_free(), which does:

include/net/xdp_sock_drv.h:xsk_buff_free() {
    ...
	if (likely(!xdp_buff_has_frags(xdp)))
		goto out;
    ...
	xdp_get_shared_info_from_buff(xdp)->nr_frags = 0;
    ...
}

Before this patch, that write landed in the stale head's own tailroom.
With XDP_FLAGS_SINFO_EXT it now lands in pool->sinfo.

In idpf_xsk_clean_rx(), idpf_xsk_finalize_rx() can run while xdp (later
stored as rxq->xsk) is a partial multi-buffer packet whose state is in
pool->sinfo. Would this zero that packet's nr_frags and leave
xdp_frags_size and xdp_frags_truesize unchanged?

If so, the next __xdp_buff_add_frag() on that head sees HAS_FRAGS with
nr_frags == 0. It overwrites frags[0] and keeps adding to the old
xdp_frags_size.

On XDP_PASS, xdp_copy_frags_from_zc() copies only nr_frags frags but
passes xinfo->xdp_frags_size to xdp_update_skb_frags_info(). The skb's
len and data_len would then claim more bytes than its frags hold.

The new comment says "a consumer that uses the shared info later must
copy what it needs". A deferred xsk_buff_free() is such a later consumer,
and it writes to the shared info. The earlier patch in this series,
"libeth: xsk: Count each XDP_TX buffer on its own", appears to change
only the stats accounting.

The same path was already broken before this patch. The stale head's
xsk_buff_free() also releases whatever is on pool->xskb_list, including
the frags of the in-progress packet. This patch adds the cross-packet
nr_frags corruption on top of that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209065904.1420738-1-bjorn%40kernel.org
