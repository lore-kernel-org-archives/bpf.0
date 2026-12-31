Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713822;
	b=uUysiNSh00D17DyyOAU+hNuXMZajN19t3gKMqhH1to2RT8EgUQk632rwpdl7IdutTpCv
	 Z71smHDs/Cv8m3tXURUgpw/vNyNq1qmsU2VpHFakXcq/oco8yS+k7As3wT4dKpNjfwRRK
	 gyoJ+2ZUwotVVp7MYi6uuALQ9nnZsbffm30PBvfKZ9McrUIQQeyFXsFAJ8dCV8wPAoxn/
	 5qFOIb63VJhhz2nRlL53GnXzya0UF/nidcW/4i8cTXzRaor0OtWFXpnFjJtlxZfCFaa6V
	 BT9AY64jfSFX8TY4lZ9w/Ynn7mUgRv/g6pAE2uezbZUfALAYy3lzpsfoa5s1cGKYAcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713822;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zdIgxAkSklc71pfzcwvwnib+Mma9bRK2mESie2IuTHY=;
	b=v8D+lY0pLRem16R4nCHRTKfIHkDUzpi/FARNl6Vr9WyVRZ6ZYzRKjXN22bhgSQeAi/7b
	 iwsfSoz9dXffBPZLEcPQsLUf0EiTDV4SJrx6EJj3BHoHXZlthlhtFbkpgGtH9FN9lrEsL
	 MZLfJfPBxUYJMuJDp/Gjntud11W4FyNRYjGxndmcrDSAf6F/bZhKEggChUQAAkGhBmXf0
	 AL67cdYqjieEsyJUYEyTgKIaXHNR77qJzyYCgojehKTWfZOmn52fiQw0IpjkgfEM3Mx9F
	 Wcq3bhGGjWVD2+sjM0LXB+tKX3fdMfR9K+pak02A8ZwiY6OKRBpCXpAGh0lCnruh8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu0xKu8G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DDC606A69F;
	Thu, 31 Dec 2026 10:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu0xKu8G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290351F000E4;
	Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713821;
	bh=zdIgxAkSklc71pfzcwvwnib+Mma9bRK2mESie2IuTHY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hu0xKu8GoIdezD/GO6tPWodyBJDiKrptXPpFdDGEifR3a1wsiMDQSXYy1a0skTbO7
	 Z8c7k5eV3ua0OtO7rIj66pMBNZ+xppvMLpGKLDC4BW5wCELBddIJ0GJQqFeACry90z
	 H52ahmPuQT9rsZfdLeDy0OD5LhGSo7g5MNE8X+H6r2+UkGOsR73sR7MDBoiuamGoFx
	 Km/fxnbSZruL1ed5zqGpG9uFCqimTc/iv5sNiGPZLJ3YgDPGRmkDZgIJfjJP8WjRNA
	 qh1Woh0CiMgSzfWArIjtGnv2HPDTRMPRf34WsisCprvwpmzyqLywdfpbGL7v3UFp/u
	 z5ammz3zbz+aQ==
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes
 the header length
From: netdev-bot+sashiko@kernel.org
To: valentin@devling.xyz
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 makita.toshiaki@lab.ntt.co.jp, toshiaki.makita1@gmail.com, lorenzo@kernel.org,
 tianyi@cloudflare.com, vladimir.oltean@nxp.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 31 Dec 2026 10:43:39 +0000
Message-ID: <179871381972.2435140.1568587232622044105@kernel.org>
In-Reply-To: <20261228224107.3297441-2-valentin@devling.xyz>
References: <20261228224107.3297441-2-valentin@devling.xyz>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix keys the reset in veth_xdp_rcv_skb()
  (drivers/net/veth.c:902-908) only on the net movement of xdp->data, so…
- [Low] The changelog justifies the reset with "as bpf_skb_adjust_room()
  does", but that helper lets the program opt out and XDP does not.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  veth_convert_skb_to_xdp_buff() (drivers/net/veth.c:803-812) can cause…
- [Medium] This problem wasn't introduced by this patch, but
  veth_xdp_rcv_skb() (drivers/net/veth.c:902-908) also leaves…

--

veth: reset a verified checksum when XDP changes the header length

This commit makes veth_xdp_rcv_skb() clear CHECKSUM_UNNECESSARY when an XDP
program returns XDP_PASS with a moved packet start. The aim is to stop the
stack from accepting an unverified inner checksum after the outer header has
been removed.

Link: https://lore.kernel.org/20260721183256.6f49d6e1@kernel.org [1]

> Reset it when the header length changes, as bpf_skb_adjust_room() does. A
> header replaced by one of the same length goes unnoticed. Other drivers
> still have this bug [1], and so does generic XDP.

[Severity: Low]
Is the comparison with bpf_skb_adjust_room() complete here? In
net/core/filter.c, that helper lets the program opt out of the reset:

bpf_skb_adjust_room() {
    ...
	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
		__skb_reset_checksum_unnecessary(skb);
    ...
}

A tc program can then fix the level with bpf_csum_level(). An XDP program has
no equivalent, since bpf_xdp_adjust_head() has no flags argument and
bpf_csum_level() only takes an sk_buff.

With this change, a program that only pops or pushes a VLAN tag and returns
XDP_PASS also loses CHECKSUM_UNNECESSARY in veth_xdp_rcv_skb()
(drivers/net/veth.c). The verified L4 checksum is still correct in that case,
and the stack has to checksum the packet again in software.

Could the changelog mention this cost and the missing opt-out, given that the
Fixes: tag makes a backport likely?

> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2374..9dcc723b072ba 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -904,6 +904,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,

[Severity: Critical]
This isn't a bug introduced by this patch, but can
veth_convert_skb_to_xdp_buff() in drivers/net/veth.c, called from
veth_xdp_rcv_skb(), lead to a use-after-free of page_pool pages?

When the skb needs copying, its new head and fragments come from
rq->page_pool, but the xdp_buff is set up with &rq->xdp_rxq:

veth_convert_skb_to_xdp_buff() {
    ...
		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
			goto drop;
    ...
	xdp_init_buff(xdp, frame_sz, &rq->xdp_rxq);
    ...
}

At that point rq->xdp_rxq.mem.type is still MEM_TYPE_PAGE_SHARED, as
registered in veth_enable_xdp_range(), or a value left behind by
veth_xdp_rcv_one().

If the program then calls bpf_xdp_adjust_tail() with a shrink that consumes a
whole fragment, the fragment is released using that type:

xdp_buff_shrink_tail()
  xdp_frags_shrink_tail()
    xdp_buff_shrink_data()
      __xdp_return(netmem, mem_type, false, zc_frag)
        page_frag_free()

page_frag_free() in mm/page_frag_cache.c only looks at the page refcount:

	if (unlikely(put_page_testzero(page)))
		free_frozen_pages(page, compound_order(page));

This bypasses pp_ref_count and the inflight accounting of the pool. If the
fragment was sub-allocated by page_pool_alloc_frag_netmem(), pool->frag_page
and any other live fragments still point to the freed page.

Should mem.type describe the page_pool memory before bpf_prog_run_xdp() is
called on the converted skb?

>  		__skb_push(skb, off);
>  	else if (off < 0)
>  		__skb_pull(skb, -off);

[Severity: Medium]
This is a pre-existing issue, but does veth_xdp_rcv_skb() in
drivers/net/veth.c also leave skb->csum stale for CHECKSUM_COMPLETE packets
when bpf_xdp_adjust_head() moves the packet start?

The head is moved with bare __skb_push() and __skb_pull(), and the helper
added below only handles one state:

__skb_reset_checksum_unnecessary() {
	if (skb->ip_summed == CHECKSUM_UNNECESSARY) {
		skb->ip_summed = CHECKSUM_NONE;
		skb->csum_level = 0;
	}
}

So skb->csum still covers the removed bytes, or lacks the added ones.

One way to get here is a CHECKSUM_COMPLETE skb that a tc ingress program
redirects to veth, where the XDP program strips UDP + VXLAN + inner Ethernet
and returns XDP_PASS. If the removed bytes don't sum to zero, a valid inner
packet fails the fast check. The software recomputation then succeeds, and
netdev_rx_csum_fault() reports a false "hw csum failure".

bpf_skb_adjust_room() avoids this on shrink, because bpf_skb_generic_pop()
calls skb_postpull_rcsum(). The mlx5 driver disables CHECKSUM_COMPLETE while
XDP is attached.

At this patch, CHECKSUM_PARTIAL has a similar gap when csum_start lies in the
removed header. The later patch "veth: turn off the peer's checksum offload
while XDP is attached" resolves that part, but the CHECKSUM_COMPLETE handling
is unchanged at the end of the series.

Could CHECKSUM_COMPLETE be adjusted or cleared here as well?

> +	if (off)
> +		__skb_reset_checksum_unnecessary(skb);

[Severity: High]
Is the net movement of xdp->data enough to detect a removed outer header in
veth_xdp_rcv_skb() (drivers/net/veth.c)? There seem to be two ways for an XDP
program to remove one, return XDP_PASS and still have off == 0.

In the first, the program replaces the outer header with one of the same
length that has no L4 checksum of its own, for example IPv4 + UDP (28 bytes)
with IPv4 + GRE with a key (28 bytes). The changelog mentions the same-length
case.

In the second, the program copies the inner packet forward over the outer
header and trims the end with bpf_xdp_adjust_tail(-N). The packet is shorter,
but xdp->data has not moved. The changelog doesn't mention this case.

The length change is seen further down in veth_xdp_rcv_skb(), but the
checksum state isn't touched there:

	off = xdp->data_end - orig_data_end;
	if (off != 0) {
		skb_set_tail_pointer(skb, xdp->data_end - xdp->data);
		skb->len += off; /* positive on grow, negative on shrink */
	}

The same applies to fragment length changes, which are picked up through
xdp_frags_size.

In both cases the CHECKSUM_UNNECESSARY mark set for the outer UDP checksum
survives and is consumed by the inner L4 header:

__skb_checksum_validate_needed() {
	if (skb_csum_unnecessary(skb) || (zero_okay && !check)) {
		skb->csum_valid = 1;
		__skb_decr_checksum_unnecessary(skb);
		return false;
	}
    ...
}

Doesn't the stack then accept an inner checksum that nobody verified, which
is the failure described in the changelog?

This code is the same at the end of the series, and the later patch "veth:
turn off the peer's checksum offload while XDP is attached" itself says that
a same-length replacement on a second veth, after GRO, hides a wrong inner
checksum.

Would it work to also reset when the tail or fragment length changes for the
second case, and to use a reset that doesn't depend on off for the first,
at the cost of more software checksumming?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228224107.3297441-1-valentin%40devling.xyz
