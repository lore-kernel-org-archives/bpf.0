Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581185;
	b=m/VynQmLstw0OAfXc4xVa52ZXDsZ5JFLKG5ACNs+STHE04ICowDqV3M4pdP3cBEsgI4X
	 PYOjwlI3/IS1mye/AYAUptvQ+Gbm5DB80m1A5CGx5C5j4rstiVI1iVF2ThUx2452gtt0X
	 flZCJdYVukoia5N6uergZsSSXj4+0S5NpEDk6ph0IV9STZRI6KMiQQeIrUuFo75+Iw5FE
	 wpxkBd1+Kyj0p5H1aIFR5cPFdOHzJHWmK4+ZVg+MGDzk6U0/FO+e6V2ER/IqNhkT+MYe7
	 afoM22VfbYmCTrambOAN+NwoIB6/yyzIYR9fVGxPEJ8F93WdiI5mZ+TB5es5Kye+gdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581185;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HQpNE707dJDFnrvP0dGMvRGWDwxh/ib9totEDTZqUK0=;
	b=IcwVzAHI86CAYrWB8NJ7/QumY2nsmdQ/geV7Eu3utgBTjb75LLFNfCrkDJPBa5tu9kMD
	 Kw/gEpejFCjPTUg+ddC/4dW6pGvLv+T67cxf942x2D4ucn4yF0W1DGLWrOsaE+56MXj6v
	 gwCvOa9rgJk007BS61hlasfXUgiRwbtS0QvQlB0EOrszV9PGY+7PiJK5d/wOrT9y+Eb9j
	 2sczK8Murhp/V1bg9/8r9XyR3br7RptrwdF4NNGwQ4PEbdMCpjVsm3oUFt94fsc2grqfS
	 tsh3Sx5SwUEx7VCJI9N6rO2WjyecpToHdpzx565uXlGQVrL2gaKf62HSfCHVbGHdiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JjM2Jj48;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E1D606A684
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 08:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E1D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JjM2Jj48
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CeuDC7XBghLKSHEkBGvE5/2ARDaZH5viPEoTvThVJcg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797581182; v=1; x=1798185982;
 b=JjM2Jj4850H/iM/mFB9CkPframIdjABBDcSUCMxdh/wRA2Q0sZPfqC9zVfh8OGtxRu4z3hy1
 nJQKrP8uHdzRl4T6XyBrE3uzqWVmodiyz3j9RCuUFZzqspl519D6PeCfBntK+VesQJGK5FlYurr
 +9iNXx1W5S1aoIVKG3X/ruPE=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id aa566b79a34dd555;
	Fri, 18 Dec 2026 08:06:22 +0000
X-Mizu-Trace-ID: aa566b79a34dd555
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 16:05:59 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
	john.fastabend@gmail.com, sdf@fomichev.me
Subject: Re: [PATCH net] seg6: reset IP6CB after BPF End.DT6 decapsulation
Message-ID: <ayTpZzh_lzAckVaA@fedora>
References: <179755031766.264047.2738421551197204319@proton.me>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179755031766.264047.2738421551197204319@proton.me>

On Thu, Dec 17, 2026 at 11:32:09PM +0000, Lee Keon-Hyeong wrote:
> The End.DT6 action in bpf_lwt_seg6_action() removes the outer IPv6
> headers but leaves IP6CB(skb) containing offsets and flags from the
> outer packet.
> 
> When the inner packet is delivered locally, ip6_protocol_deliver_rcu()
> can use the stale nhoff to access data beyond the skb head, resulting
> in a KASAN slab-out-of-bounds report.
> 
> Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
> fixed this issue in decap_and_validate(), but does not cover the
> End.BPF path.
> 
> Record the decapsulation in the per-CPU SEG6 BPF state and reset
> IP6CB after the BPF program returns, since bpf_prog_run_save_cb()
> can restore stale control block fields. Reuse the initialization
> logic from decap_and_validate() to preserve iif and IP6SKB_L3SLAVE.
> 
> Found during an LLM-assisted code review. Reproduced with a
> standalone userspace program on v7.4-rc7 and net/main
> (f6d1bb828be5), both built with KASAN and BPF enabled.
> 
> On patched net/main, the inner packet was delivered without a KASAN
> report. The existing lwt_seg6local BPF selftest also passed.
> 
> No kernel source modifications or fault injection were required
> to reproduce the issue.
> 
> Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
>  include/net/seg6_local.h |  1 +
>  net/core/filter.c        |  1 +
>  net/ipv6/seg6_local.c    | 24 ++++++++++++++++--------
>  3 files changed, 18 insertions(+), 8 deletions(-)
> 
> diff --git a/include/net/seg6_local.h b/include/net/seg6_local.h
> index 888c1ce6f..0431b2797 100644
> --- a/include/net/seg6_local.h
> +++ b/include/net/seg6_local.h
> @@ -23,6 +23,7 @@ struct seg6_bpf_srh_state {
>  	struct ipv6_sr_hdr *srh;
>  	u16 hdrlen;
>  	bool valid;
> +	bool reset_ip6cb;
>  };
>  
>  DECLARE_PER_CPU(struct seg6_bpf_srh_state, seg6_bpf_srh_states);
> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b710..79952830f 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7178,6 +7178,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
>  		skb_reset_network_header(skb);
>  		skb_reset_transport_header(skb);
>  		skb->encapsulation = 0;
> +		srh_state->reset_ip6cb = true;
>  
>  		bpf_compute_data_pointers(skb);
>  		bpf_update_srh_state(skb);
> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 27157a445..306a5a1d9 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> @@ -250,6 +250,18 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct sk_buff *skb)
>  	return srh;
>  }
>  
> +static void seg6_reset_ip6cb(struct sk_buff *skb)
> +{
> +	bool l3slave = ipv6_l3mdev_skb(IP6CB(skb)->flags);
> +	int iif = IP6CB(skb)->iif;
> +
> +	memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
> +	IP6CB(skb)->iif = iif;
> +	IP6CB(skb)->nhoff = offsetof(struct ipv6hdr, nexthdr);
> +	if (l3slave)
> +		IP6CB(skb)->flags |= IP6SKB_L3SLAVE;
> +}
> +
>  static bool decap_and_validate(struct sk_buff *skb, int proto)
>  {
>  	struct ipv6_sr_hdr *srh;
> @@ -286,14 +298,7 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
>  		if (l3slave)
>  			IPCB(skb)->flags |= IPSKB_L3SLAVE;
>  	} else if (proto == IPPROTO_IPV6) {
> -		bool l3slave = ipv6_l3mdev_skb(IP6CB(skb)->flags);
> -		int iif = IP6CB(skb)->iif;
> -
> -		memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
> -		IP6CB(skb)->iif = iif;
> -		IP6CB(skb)->nhoff = offsetof(struct ipv6hdr, nexthdr);
> -		if (l3slave)
> -			IP6CB(skb)->flags |= IP6SKB_L3SLAVE;
> +		seg6_reset_ip6cb(skb);
>  	}
>  
>  	return true;
> @@ -1631,6 +1636,7 @@ static int input_action_end_bpf(struct sk_buff *skb,
>  	srh_state->srh = srh;
>  	srh_state->hdrlen = srh->hdrlen << 3;
>  	srh_state->valid = true;
> +	srh_state->reset_ip6cb = false;
>  
>  	rcu_read_lock();
>  	bpf_compute_data_pointers(skb);
> @@ -1650,6 +1656,8 @@ static int input_action_end_bpf(struct sk_buff *skb,
>  
>  	if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
>  		goto drop;
> +	if (srh_state->reset_ip6cb)
> +		seg6_reset_ip6cb(skb);
>  	local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);
>  
>  	if (ret != BPF_REDIRECT)
> 
> base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
> -- 
> 2.55.0
> 
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
