Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380781;
	b=SMdh2MmKaR6Zre3zo0dAJtFoHulT3DKmw8XWNLM3smg+DeD9MjN2LuV/JeukupjSKUHj
	 +KVwIAJf9uBFXx8LZKGPKGRTiY/zvm498NcnUKK0MS6nUuDtDrxdJDbOwwwkRKRXTdjkl
	 aMX+jbU07yNSrl1yPR7+uDrAIf3H56frqSWH0Tlypcnn+WzadoQtxTsLE5fq1oC/+vhQo
	 9TVsRevJct5BtAqQTxrnMYN9WkTCMkSnNFpUpie3FXRjWbFo6SlLslghuaqSzWJKvVHiA
	 isoZPoF9hObasQRvRacN51pANfIjU0Fl7fxD109FPjNQh29Frllyswnyi63Boku+pWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NvMqtwTJ0gPIXlQ2cGXtbbpJEcWjV1pfZphOh2t3qU8=;
	b=Mb6SXwJ2VOu4v4xU//fYFFBHP59OlgwX4c7ZynvsAhFTUoIuQU5XW8nIL4IdeL9+1rgo
	 1TlkJlTUOzkmsEe7qHUYHf9ExXEzqjlBO6ua9Xp1szrwvbpMTRxaKRGDqwrbTDnK18AMv
	 +5VDIIKyfg1zIu6CruLfWrUdI0QrVdt8WNhjbf9/5i1Y6IlvANMjanLnPan8hgn0KUZUK
	 SaQWtC7jBY2oFdkxzz32IAxxPOZWWLwXGvoZR8kcsEpM0dVxo11iKcQS+0N23qKoHlu3I
	 7VgnK3q4i9SbUBwNd0cMBkKVEO1oQU9Q+W+HFl2NuzqkQKGye5h5Wx3DVUmPTiSIo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9uB26Y6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C88606A332;
	Fri,  4 Dec 2026 10:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9uB26Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE9E1F000CE;
	Fri,  4 Dec 2026 10:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380781;
	bh=NvMqtwTJ0gPIXlQ2cGXtbbpJEcWjV1pfZphOh2t3qU8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F9uB26Y6d9D2IB8pyuZ8ZPDzAzaNyvjZULAmbKtb8yO2d9YaSQGqawNn0K4CYKyjC
	 hDCF9mrSVRP3YGPpygG9WLffJiy3xxEWdfXUM54jWp5W8rCCjs9Ha+aIToPEDhuSTf
	 WL3/rGA4+p3SQZ0ckvFM87D7yC7ygpcyO6ZmZXl6y2daBw/D3T4SYIeWWjQB+prtfO
	 2HkuQYWCRTv/YA2xujQ8UbZCVrGkL+WJnFTl4FPCiMhE78UJWo2LiIkU9/lDwSp/Zv
	 8UQGbSe3sIqyzkqVp9i8PZuKvVJYyzhFdqDydSP/E99+RxRn97CZLA4VmpFUoh/nd/
	 ez+3weobvMYZA==
Subject: Re: [PATCH net v3 4/4] xsk: Keep the shared info of zero-copy buffers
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
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de
Date: Fri, 04 Dec 2026 10:39:39 +0000
Message-ID: <179638077906.3146.4204032299868924468@kernel.org>
In-Reply-To: <20261203095647.3448925-5-bjorn@kernel.org>
References: <20261203095647.3448925-5-bjorn@kernel.org>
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

- [Low] The commit message understates the bug it fixes.
- [Low] The AF_XDP selftests still model the old UMEM layout, in which ZC
  multi-buffer pools reserved skb_shared_info tailroom at the end of…

--

xsk: Keep the shared info of zero-copy buffers in kernel memory

This moves the skb_shared_info of zero-copy multi-buffer packets out of the
user-writable UMEM chunk tailroom and into the xsk_buff_pool. A new
XDP_FLAGS_SINFO_EXT flag tells xdp_get_shared_info_from_buff() to use
rxq->ext_sinfo, and xdp_data_hard_end() then reserves no tailroom. The
UMEM headroom limit in xdp_umem_reg() is relaxed to match.

> A packet that a driver receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the
> tailroom of the UMEM chunk of its head. Userspace may write the UMEM
> at any time, also while the kernel walks the fragments, and a
> rewritten list or count makes the kernel read and write out of bounds.

[Severity: Low]
Does "read and write out of bounds" fully describe the impact?

Before this patch, xdp_get_shared_info_from_buff() returned a pointer into
the UMEM chunk tailroom for a zero-copy head. Each skb_frag_t stored there
holds a netmem_ref plus len and offset. That means userspace could forge
the page pointer, the length and the offset, not just nr_frags.

The consumers use those values directly. xdp_copy_frags_from_zc() does:

	memcpy(page_address(page) + offset, skb_frag_address(frag),
	       len);

This copies from a kernel address that userspace chooses into an skb that
is passed up the stack. bpf_xdp_frags_increase_tail() does:

	memset(skb_frag_address(frag) + skb_frag_size(frag), 0, offset);

This writes at an address that userspace chooses.

__xdp_buff_add_frag() also reads nr_frags back from the UMEM. It only
rejects nr_frags == MAX_SKB_FRAGS, so a forged count of up to 255 sends
the frags[] write far past the chunk.

This gives userspace a kernel read and write at addresses it picks, not an
access limited to the area next to the chunk. To reach it you need
ns_capable(CAP_NET_RAW) in xsk_create(), a netdev that supports zero-copy,
and an AF_XDP socket bound with XDP_USE_SG in zero-copy mode.

Could the commit message state the real impact and the privilege needed?
Stable reviewers and backporters use that to triage. The patch also relaxes
the headroom check in xdp_umem_reg(), so they need it to weigh that change.

> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f82..0524027669882 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h

[ ... ]

> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,

[ ... ]

> -#define xdp_data_hard_end(xdp)				\
> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *xdp)
> +{
> +	u32 tailroom = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
> +
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		tailroom = 0;
> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
> +}

[Severity: Low]
Should the AF_XDP selftests be updated along with this layout change?

They still assume that zero-copy multi-buffer chunks reserve
skb_shared_info tailroom at the end. test_xsk() in prog_tests/xsk.c and
main() in xskxceiver.c both compute:

	/* 48 bytes is a part of skb_shared_info w/o frags array;
	 * 16 bytes is sizeof(skb_frag_t)
	 */
	umem_tailroom = ALIGN(48 + (max_frags * 16), cache_line_size);

In prog_tests/test_xsk.c, testapp_adjust_tail_grow_mb() still has the
comment "4k is truesize, 3k payload, 256 HR, 320 TR". It also subtracts
umem_tailroom from grow_size.

testapp_stats_rx_dropped() subtracts umem_tr when it sets frame_headroom.
That lands exactly on the old xdp_umem_reg() limit
(4096 - 256 - 128 - 320 = 3392).

These sizes are conservative, so the tests still pass. However, no test
covers a zero-copy bpf_xdp_adjust_tail() grow up to the end of the chunk.
No test uses a UMEM headroom above the old limit either.

Wouldn't these tests pass just the same if the kernel still reserved the
tailroom?

>  
>  static inline struct skb_shared_info *
>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>  {
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
> +
>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203095647.3448925-1-bjorn%40kernel.org
