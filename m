Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764191;
	b=1oJ+64zJMZSuYVOBRJsA/eqFGZGPgaECN2TwAdSvSnMq3C4k0+OFQyuEYJ6s3jzQGEj5
	 UcyyhkheLeA7jkdNY1NmoL0+XTfROp8i94Pvlx6Y+NxriB4C8mcv/HCnPyuGdDGBfggHR
	 FzanhMyadZiPWGJZTFN2QuYU91NNJmRt0z/C07eb3TSBn8NtGDeyPqQhvHxi5mU14P8oh
	 O5mxZLIkjOnsUwUgEzswGEK/gxRNfhxIyuKvwDkQBZAtU7nz6D5gHlqTmb4Te5nL/E15u
	 l2ZPyhGC48StYynyjqIq0w1wsVDmHx/d1gzb8TfRZOx8u4PqycUafTFmk0cMMPEBbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764191;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QEzBxoNLDGY1YxWcYynYQkQE6sm/TF+5XcoTt3ZQG+A=;
	b=WoO93WiFrRsDjVme5r7EcDaR2G6eb9ub1emThNXG/SGevYFYcIWWWdja00O/fQZytgW5
	 r+wICPq5XycR/I0tgGkmPZW5pSlQ5y9Ga/yd1Q/Wcjd8tG8JSfmvST5kht96o04O/Na9h
	 Qp7u+F1/GA0DzY8wTh2J7QI/7kNKpWd8+m0ulzgGmgVlrjEJOcq0U8p4hmX7x3J/xez5b
	 mZmpwqOn29+iVyh46WsQmiAVxOaFr3i/NTLO8oEZ8RSvsfUTa1/VrIwJ4V6uPlHhLetPi
	 PXdSA/raQKeMou2Aq04g18MU3pFdxKIEh2OW+8Y0+VCBJUqrdyO3xKsFyGu6S7r3qrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kt9xHQv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84555606A31F;
	Fri,  1 Jan 2027 00:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kt9xHQv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463601F000C4;
	Fri,  1 Jan 2027 00:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764191;
	bh=QEzBxoNLDGY1YxWcYynYQkQE6sm/TF+5XcoTt3ZQG+A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kt9xHQv+uH1TVLAfQFH7gTcWaPvYpznwqCbTI3gGqF4O18eAmf1JyAfmG5CYEDd3L
	 qa1qAZ9nZi1I4pIEUiH6DUJYG+/1RhRkrrrJAKJa9S536Rnegy2LgmIFTN1UeGRGEf
	 aSUyq+AmlkQUhhyrteAo3diT/t8UYso6uTwF+sBWc7GdQZhkbOqwYEYhB4sLDEZ9qR
	 5ilPyLx+26LFGmG/pad5C/WZRp6Q2dnXqfFLzwibJf7TbskZAucSwNcvcWEcoQXjss
	 FfuyZ6XcBpnwv85MRWCAuRgvUgFm6Af4fZdl35+kGA4Md2G++MRrwbD7UgFh+HoJRX
	 DmMuyDVX74DCg==
Subject: Re: [PATCH net v11 1/6] xdp: run generic XDP on frags with a copy of
 the rxq info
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
Date: Fri, 01 Jan 2027 00:43:08 +0000
Message-ID: <179876418884.2435140.1138674415881218309@kernel.org>
In-Reply-To: <20261229094117.425334-2-sst@poczta.fm>
References: <20261229094117.425334-2-sst@poczta.fm>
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

Critical: 0 · High: 0 (3) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The VETH_XFAIL table in
  tools/testing/selftests/drivers/net/xsk.py still says that veth and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  veth's native XDP path has the same mem type mismatch.
- [High] This problem wasn't introduced by this patch, but the new on-
  stack rxq copy in bpf_prog_run_generic_xdp() overrides only mem.type…
- [High] This problem wasn't introduced by this patch, but
  bpf_prog_run_generic_xdp() in net/core/dev.c sets the wrong skb tail…

--

xdp: run generic XDP on frags with a copy of the rxq info

Generic XDP copies a non-linear skb into page_pool memory, but ran the program
with an rxq info whose mem type is MEM_TYPE_PAGE_SHARED, so frags released by
bpf_xdp_adjust_tail() were freed with page_frag_free(). This patch runs the
program on such skbs with an on-stack copy of the rxq info set to
MEM_TYPE_PAGE_POOL. xdp->rxq is pointed back to the device rxq info after the
program ran.

Link: https://lore.kernel.org/all/DN3QVHST3PUQ.3NINFUW0FL9IW@gmail.com/

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..bd48bd9f36822 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -5734,6 +5735,13 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
>  	if (skb_is_nonlinear(skb)) {
>  		skb_shinfo(skb)->xdp_frags_size = skb->data_len;
>  		xdp_buff_set_frags_flag(xdp);
> +		/*
> +		 * The frags came from skb_pp_cow_data(). xdp_rxq is shared
> +		 * with other CPUs and with BPF_PROG_TEST_RUN, so use a copy.
> +		 */
> +		rxq = rxqueue->xdp_rxq;

[Severity: High]
This isn't a bug introduced by this patch, but can the copy in
bpf_prog_run_generic_xdp() pick up a stale frag_size here? Only mem.type is
overridden, so frag_size still comes from dev->_rx[i].xdp_rxq.

At this commit, an XDP BPF_PROG_TEST_RUN writes to the shared rxq info of lo's
queue 0 and never restores it:

net/bpf/test_run.c:bpf_prog_test_run_xdp() {
	...
	rxqueue->xdp_rxq.frag_size = PAGE_SIZE;
	xdp_init_buff(&xdp, rxqueue->xdp_rxq.frag_size, &rxqueue->xdp_rxq);
	...
}

If a frags-capable generic XDP program on lo then calls bpf_xdp_adjust_tail()
with a positive offset, the check in bpf_xdp_frags_increase_tail() passes:

net/core/filter.c:bpf_xdp_frags_increase_tail() {
	...
	if (!rxq->frag_size || rxq->frag_size > xdp->frame_sz)
		return -EOPNOTSUPP;

	tailroom = rxq->frag_size - skb_frag_size(frag) -
		   skb_frag_off(frag) % rxq->frag_size;
	...
	memset(skb_frag_address(frag) + skb_frag_size(frag), 0, offset);
	...
}

The tailroom reaches the end of the page, but a small last frag from
skb_pp_cow_data() can be a sub-page page_pool fragment.

Can the memset() and the enlarged frag then overlap memory that belongs to
other skbs?

This appears to be resolved by the next patch in this series, "bpf: test_run:
Set frag_size on a copy of the rxq info".

> +		rxq.mem.type = MEM_TYPE_PAGE_POOL;

[Severity: Medium]
Should the VETH_XFAIL table in tools/testing/selftests/drivers/net/xsk.py be
updated along with this? It still describes the generic XDP behaviour that
this line changes:

    # bpf_xdp_adjust_tail() frees a frag that it trims off as the memory type
    # of the XDP RX queue, which veth and generic XDP leave at
    # MEM_TYPE_PAGE_SHARED for frames they copy into page_pool pages, so
    # page_frag_free() frees a page that its pool still owns. The endpoints
    # pass regardless, so running the case would only harm the kernel.
    (None, "XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF"): "trimmed frags leak",

When xsk.py runs over veth, _setup_veth() falls back to the (None, name) key
and raises KsftXfailEx, so the case is reported as an expected failure in both
skb and drv mode without being run.

No later patch in the series touches xsk.py, although the later veth patches
fix native mode as well.

Could the entry and its comment be removed once both paths are fixed, or be
narrowed to "drv" in this patch and dropped in the veth patch?

[Severity: High]
This is a pre-existing issue, but does veth's native XDP path have the same
mem type mismatch at this commit?

veth_convert_skb_to_xdp_buff() in drivers/net/veth.c copies a non-linear skb
into rq->page_pool, then uses an rxq info that veth_enable_xdp_range()
registered as MEM_TYPE_PAGE_SHARED:

drivers/net/veth.c:veth_convert_skb_to_xdp_buff() {
	...
		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
			goto drop;
	...
	xdp_init_buff(xdp, frame_sz, &rq->xdp_rxq);
	...
}

If a frags-capable program attached natively to veth releases a whole frag
with bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), can the page_pool page be
freed through the page allocator instead of going back to its pool?

veth_xdp_rcv_skb()
  bpf_prog_run_xdp()
    bpf_xdp_adjust_tail()
      xdp_buff_shrink_data()
        __xdp_return() with MEM_TYPE_PAGE_SHARED
          page_frag_free()

veth_xdp_rcv_one() has a related problem. It applies the mem type of the frame
only after the program ran, and only for XDP_TX and XDP_REDIRECT:

	act = bpf_prog_run_xdp(xdp_prog, xdp);
	...
	case XDP_TX:
		orig_frame = *frame;
		xdp->rxq->mem.type = frame->mem_type;

Both appear to be resolved later in this series by "veth: use the frame mem
type when running XDP on an xdp_frame" and "veth: use the page_pool mem type
when running XDP on an skb".

> +		xdp->rxq = &rxq;
>  	} else {
>  		xdp_buff_clear_frags_flag(xdp);
>  	}
> @@ -5746,6 +5754,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
>  	orig_eth_type = eth->h_proto;
>  
>  	act = bpf_prog_run_xdp(xdp_prog, xdp);
> +	xdp->rxq = &rxqueue->xdp_rxq;
>  
>  	/* check if bpf_xdp_adjust_head was used */
>  	off = xdp->data - orig_data;

[Severity: High]
This isn't a bug introduced by this patch, but is the skb tail set correctly
just below this hunk in bpf_prog_run_generic_xdp() when the program moves
data_end?

	/* check if bpf_xdp_adjust_tail was used */
	off = xdp->data_end - orig_data_end;
	if (off != 0) {
		skb_set_tail_pointer(skb, xdp->data_end - xdp->data);
		skb->len += off; /* positive on grow, negative on shrink */
	}

xdp->data starts at the MAC header, because the buffer was prepared with
mac_len taken off the headroom:

	xdp_prepare_buff(xdp, hard_start, skb_headroom(skb) - mac_len,
			 skb_headlen(skb) + mac_len, true);

skb_set_tail_pointer() adds the offset to skb->data, which is mac_len bytes
past the MAC header. Doesn't that leave skb->tail 14 bytes beyond the real end
of the data, while skb->len is adjusted correctly?

As an example, take a generic XDP program that strips a trailer from a linear
TCP segment, fixes up the IP length and checksums, and returns XDP_PASS.
skb_try_coalesce() can then append the next segment at the wrong place:

net/core/skbuff.c:skb_try_coalesce() {
	...
	if (len <= skb_tailroom(to) && skb_frags_readable(from)) {
		if (len) {
			if (unlikely(skb_copy_bits(from, 0,
						   skb_tail_pointer(to),
						   len))) {
	...
}

Would the socket then read 14 stale bytes in the middle of the stream and lose
the last 14 bytes of the appended segment?

Should the offset be xdp->data_end - xdp->data - mac_len instead? The code is
unchanged at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229094117.425334-1-sst%40poczta.fm
