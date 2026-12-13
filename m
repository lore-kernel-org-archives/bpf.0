Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137498;
	b=f7VpgrFGPX6f54raGEnabGb2OXs5w7CP5VJcIiECe0GI8NHbAqDM6qpbYIl0BtHfE4h1
	 2G3CrO+qOCL0TxkPwc5mAZJmRqBhQxffcAWXfy6Kj1+4XfV7DJeaV0ZPcVl0lHL+vU090
	 SF/r8GuKy6EgqyneZcmneb6R5W5h/LsITrBr029CpVkOum0ur74OQoovroqASbIUcSwYs
	 TpShzEKZdhukC6DHAwCmEpEdan3aLVpZvgVAbFftyhzgufsWw/AvrpS4+T8qsGuAY2t4z
	 hZR3UW2f7GhH/3Dtkw3NfKw5rCRuagEXvrAKPIsXQNFwBlvl/YI5hXZC43Ai6M2ZAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137498;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=evQt35tOawqKpmcil5sTy4UFvyDvYALnu82dkH6CtZE=;
	b=Iw8CTSEL3WyE/OwvGCCcp8UFbPTyESHL16VExcKDTywPG4xTs3zhI7U6JsVPB+UeS9ex
	 UduL4WyjTYuKq4zSf16oQ66TPY8EX4xlc+v9I9y3nU2HPksIARX1XHSX9NPTGqgQJdNBk
	 sKfGPyeB1cBdMgD+o9YrTcoHKZmFmOEHSTm02JXJqSYepXX797CCNFl/eCE5XV3jGBp4Q
	 JR2cMF8id0EB+RC2dkJcdTftQs8SIo8rSMx+L8q5p/3ErWOUcmzu03spBzCwNjEoY8eCd
	 Wgx6MfGyZQfr2UWv8GFrftjFVGwpuft9T3jfKYCZ5CQFirqz2iTFOCzYE38kw8EDojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUkUr4+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C34606A31D;
	Sun, 13 Dec 2026 04:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUkUr4+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239DA1F00936;
	Sun, 13 Dec 2026 04:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137498;
	bh=evQt35tOawqKpmcil5sTy4UFvyDvYALnu82dkH6CtZE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bUkUr4+ZfKbMsW9pwMuka1NE7heLVOxFRQyv3k86qxDx+HoH00GW4WlBZSMuTeHYm
	 Mh037TDTWao4OvnDPrVaAMWWu+HTbMP19XuovkNpkwV7Dnh9ducr739sZhBw9Pyv/N
	 CBT3STsQDFVrGeTlm+xgGnR1SUxLuPhPV+a64kt7I8sx8Q79xAyO+HqUJlsqLSY7nf
	 wzFzUNOvr3EYA7BzGm4ghqrvlam1VQrah76/awFCTwtU+NropJtEA2NhW9ZzMGfODL
	 Lmsyr5J14uH2inWX74bAKZWbkO1DTXh1YtVo43UmgjVji0u+e3td2aPs9t6oCn+/QR
	 tENIqf7dqqjPw==
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 04:51:36 +0000
Message-ID: <179713749667.3136.9344929303110074347@kernel.org>
In-Reply-To: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
References: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch changes what skb->unreadable means and does not say
  so.
- [Low] The new helper skb_recompute_unreadable()
  (include/linux/skbuff.h:4244-4263) treats skb_frag_is_net_iov() as…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the IPv4/IPv6
  fragmentation slow path calls BUG() when it copies unreadable data.
- [High] This problem wasn't introduced by this patch, but the rewritten
  TX validator skb_devmem_xmit_dev_ok() (net/core/dev.c:4171-4196) keeps…

--

inet: frag: propagate unreadable flag during fragment reassembly

This patch copies the unreadable bit from frag_list members onto the
reassembled head skb in inet_frag_reasm_finish(), and onto the clone skb
in inet_frag_reasm_prepare(). It adds skb_recompute_unreadable() to clear
a stale bit after trim, carve and fraglist detach. It also extends
validate_xmit_unreadable_skb() to check all frags and frag_list members.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b4031..b7e0307a42c82 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4241,6 +4241,27 @@ static inline void skb_frag_list_init(struct sk_buff *skb)
>  #define skb_walk_frags(skb, iter)	\
>  	for (iter = skb_shinfo(skb)->frag_list; iter; iter = iter->next)
>  
> +static inline void skb_recompute_unreadable(struct sk_buff *skb)
> +{
> +	const struct skb_shared_info *shinfo;
> +	const struct sk_buff *iter;
> +	int i;
> +
> +	if (likely(skb_frags_readable(skb)))
> +		return;
> +
> +	shinfo = skb_shinfo(skb);
> +	for (i = 0; i < shinfo->nr_frags; i++)
> +		if (skb_frag_is_net_iov(&shinfo->frags[i]))
> +			return;

[Severity: Low]
This isn't a bug today, but this loop treats any net_iov frag as
unreadable. Documentation/networking/netmem.rst ("Decouple net_iov from
unreadability") says new code "must not assume net_iov implies unreadable
memory (check readability via netmem_address() or skb_frags_readable()
instead)".

Every in-tree net_iov is unreadable today, so nothing changes now. If a
readable net_iov provider is added later, the unreadable bit would stay
set after trim, carve or fraglist detach. Readable data would then see
spurious -EFAULT or pull failures.

Could this check readability directly instead of using
skb_frag_is_net_iov()?

> +
> +	skb_walk_frags(skb, iter)
> +		if (!skb_frags_readable(iter))
> +			return;
> +
> +	skb->unreadable = 0;
> +}

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 3202166848563..22990226848de 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -4168,12 +4168,36 @@ static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
>  	return skb;
>  }
>  
> +static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
> +				   const struct net_device *dev)
> +{
> +	const struct skb_shared_info *shinfo = skb_shinfo(skb);
> +	const struct sk_buff *iter;
> +	int i;
> +
> +	for (i = 0; i < shinfo->nr_frags; i++) {
> +		const struct net_iov *niov =
> +			skb_frag_net_iov(&shinfo->frags[i]);
> +
> +		if (niov && net_is_devmem_iov(niov) &&
> +		    READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev)
> +			return false;
> +	}

[Severity: High]
This is a pre-existing issue, but since this check is being rewritten:
should it also reject io_uring zcrx net_iovs and RX-direction devmem
net_iovs?

Only devmem niovs whose binding->dev differs from dev are rejected. Two
cases still get through.

(a) io_uring zcrx net_iovs (NET_IOV_IOURING). io_zcrx_map_area() maps
their DMA addresses against ifq->dev with DMA_FROM_DEVICE:

	ret = dma_map_sgtable(ifq->dev, &mem->page_sg_table,
			      DMA_FROM_DEVICE, IO_DMA_ATTR);

This check never rejects them, so they pass on any NETMEM_TX_DMA device.

(b) devmem RX-binding net_iovs. struct net_devmem_dmabuf_binding records
its direction ("FROM_DEVICE for Rx binding, TO_DEVICE for Tx"), but this
check never looks at it. These net_iovs pass whenever they are sent back
out the device they arrived on.

For any net_iov frag, __skb_frag_dma_map() ignores its dev argument and
returns the stored address:

	if (skb_frag_is_net_iov(frag)) {
		addr = netmem_dma_addr_decode(
			netmem_get_dma_addr(frag->netmem));
		return addr + offset + frag->offset;
	}

A forwarded RX skb, or a frag_list member sent out through
ip_fraglist_init() / ip6_fraglist_init(), can take this path:

ip_forward()
  dev_queue_xmit()
    validate_xmit_skb()
      validate_xmit_unreadable_skb()
        skb_devmem_xmit_dev_ok()     /* accepts the frag */
driver xmit
  skb_frag_dma_map()
    __skb_frag_dma_map()             /* returns stored RX-side address */

The TX descriptor then gets either a DMA_FROM_DEVICE IOVA or an IOVA from
another device's IOMMU domain. With an IOMMU in translated mode, can this
cause TX DMA read faults? Could the NIC also transmit whatever memory that
IOVA maps to in its own domain?

> +
> +	if (unlikely(skb_has_frag_list(skb))) {
> +		skb_walk_frags(skb, iter) {
> +			if (!skb_frags_readable(iter) &&
> +			    !skb_devmem_xmit_dev_ok(iter, dev))
> +				return false;
> +		}
> +	}
> +
> +	return true;
> +}

[ ... ]

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..e9e8bb4169fd0 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> @@ -710,6 +716,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
>  				head->data_len += fp->len;
>  				head->len += fp->len;
>  				head->truesize += fp->truesize;
> +				head->unreadable |= fp->unreadable;

[Severity: Medium]
With this change, head->unreadable can be set because of a frag_list
member even when head's own frags[] are ordinary readable pages. The same
applies to the clone OR in inet_frag_reasm_prepare(), and to
skb_recompute_unreadable() keeping the bit set. Is that safe for consumers
that treat the flag as a property of this skb's own frags[]?

For example, __pskb_pull_tail() returns early on the flag alone:

net/core/skbuff.c:__pskb_pull_tail() {
    ...
	if (!skb_frags_readable(skb))
		return NULL;
    ...
}

Take a reassembled datagram whose readable first fragment has its L4
header in frags[0], not in the linear area. Drivers using napi_gro_frags
produce this layout, as do header-split NICs that split IP fragments at
L3. Add a later fragment from a devmem/zcrx queue.

Before this patch, pskb_may_pull() of the TCP/UDP header in tcp_v4_rcv()
or __udp4_lib_rcv() succeeded. skb_copy_bits() only touched the readable
frags[] and never reached the unreadable frag_list member. Now:

ip_defrag()
  inet_frag_reasm_finish()
    head->unreadable |= fp->unreadable
tcp_v4_rcv() / __udp4_lib_rcv()
  pskb_may_pull()
    __pskb_pull_tail()
      returns NULL, datagram dropped

skb_copy_bits() likewise now refuses the readable bytes in head's own
frags[].

Does this match the commit message's claim that the approach "preserves
fragmented datagrams for consumers such as io_uring zcrx that handle
readable and unreadable fragments individually"? That seems to hold only
when the first fragment's L4 header is linear.

Several comments still describe the old meaning:

  struct sk_buff kernel-doc:
    "@unreadable: indicates that at least 1 of the fragments in this skb
     is unreadable."

  skb_frags_readable():
    "Return true if frags in this skb are readable by the host."

  skb_try_coalesce():
    "All frags in an skb must either all be struct page-backed or all
     belong to the same memory provider instance"

  tcp_recvmsg_dmabuf():
    "!skb_frags_readable() should indicate that ALL the frags in this skb
     are dmabuf net_iovs."

In tcp_recvmsg_dmabuf(), a reassembled TCP head with page frags[] would
now take the dmabuf path and end up here:

	if (!skb_frag_net_iov(frag)) {
		net_err_ratelimited("Found non-dmabuf skb with net_iov");
		err = -ENODEV;
		goto out;
	}

Should the new meaning of the flag be documented, and these users
audited? No later patch in the series changes __pskb_pull_tail() or these
comments.

>  
>  				*nextp = fp;
>  				nextp = &fp->next;
> diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
> index 94a40e7ed534e..5908ec2756918 100644
> --- a/net/ipv4/ip_output.c
> +++ b/net/ipv4/ip_output.c
> @@ -601,6 +601,7 @@ void ip_fraglist_init(struct sk_buff *skb, struct iphdr *iph,
>  
>  	iter->frag = skb_shinfo(skb)->frag_list;
>  	skb_frag_list_init(skb);
> +	skb_recompute_unreadable(skb);

[Severity: High]
This isn't a bug introduced by this patch, but the IPv4 and IPv6
fragmentation slow paths still crash if they copy unreadable data:

net/ipv4/ip_output.c:ip_frag_next() {
    ...
	if (skb_copy_bits(skb, state->ptr, skb_transport_header(skb2), len))
		BUG();
    ...
}

net/ipv6/ip6_output.c:ip6_frag_next() {
    ...
	BUG_ON(skb_copy_bits(skb, state->ptr, skb_transport_header(frag),
			     len));
    ...
}

ip_do_fragment() never checks skb_frags_readable() before it falls back
to the slow path. skb_copy_bits() returns -EFAULT once it moves past the
linear area of an unreadable skb, or when it recurses into an unreadable
frag_list member.

Two cases send an unreadable skb here. One is forwarding a DF=0 packet
larger than the egress MTU. The other is refragmenting after
conntrack/act_ct/OVS defrag.

In both cases one of the fast path checks has to fail: frag->len > mtu,
skb_cloned(), shared frags, or skb_headroom(frag) < hlen + ll_rs. The
headroom check always fails for the alloc_skb(0) clone that
inet_frag_reasm_prepare() puts on frag_list. The path is:

ip_forward()
  ip_output()
    __ip_finish_output()
      ip_fragment()
        ip_do_fragment()        /* slow path */
          ip_frag_next()
            skb_copy_bits()     /* -EFAULT */
            BUG()

IPv6 conntrack refragmentation goes through ip6_fragment() and reaches
the same BUG_ON() in ip6_frag_next().

This patch makes mixed-readability reassembled datagrams a supported
case. Should ip_do_fragment() and ip6_fragment() check
skb_frags_readable() and drop the packet before taking the slow path?
Neither later patch in the series ("net: skbuff, skmsg, strparser: reject
unreadable frags" and "tls: handle skb_copy_bits() errors in tls_strp")
touches ip_output.c or ip6_output.c.

>  
>  	iter->offset = 0;
>  	iter->iph = iph;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796769075.git.tavip%40google.com
