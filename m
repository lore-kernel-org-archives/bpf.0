Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078723;
	b=I6VMMa4mo+8k5EOZ9IZlXXW9U5VMr5XM/IquGK8lfhfU1FDDkUsow2dSdHjxl+q4xpXb
	 LhoD94rjp4NHFkGwpU5m7sCd4UjkSx11FYMmoxPYKr558ZLEkVOgMuorIbBnO6Hcx/0pW
	 MZHpcerGhtH2VmatwecIO6/lF9gUE7YTP29bhSjL+RbNlRsKu0uVEWcJkyNu7T8IrxUC3
	 jTmhWor+Rr9oAVsNx0fJY7dfB70mE8Pxnc7M+T2nAWaDPTpo26Kh88XLp/n1RlVzhiewg
	 qj+XWU8AckCegODvtfZTGvw85PSgp9e5JotcCi6SlXr89w2a4NOk58ypHtIpLQptNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078723;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sYyEnNrnEjo2ATW+4MQkzSXqRvo9C3oQ5HbkBeZsD7Y=;
	b=Gm5DJmGLzEtDSZ0j2CKP3p282Tzhd1UoN4D7Lg471aE7eZn+E7cOgoqsIg1967HBLEaT
	 iXNErDnXiXhoedFxmmByKW4vrZR5PY3hiyw6DC+8g71mWxozrhRHtUDWP5n1MYa2aeb3p
	 lu7LNhM9qqlyP7x3wdYU5DRCVkNSW+1DTWP9TO1QUKiygY3sjpz8tCax1NCiXIl6vtxWw
	 P8ASyHFM0DbeXnENCXktRdX3M4Y9RcJNompQxfaTRG83M7C609PuZzZKQhvP+5tu6HuIh
	 tZHa2VkB2b+HpoHs/si6vns8raIK7JJa9G0ki0e0THOZYDrrJrbhW8zVF4Fx82lyk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C5AX5bZA;
	arc=none smtp.remote-ip=91.218.175.46
Received: from out-46.mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BA4606A31F
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 02:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C5AX5bZA
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ju/uzp6RUKVpxAdf7twqiNX9AHtjRlApvQXABLKhDXo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798078719; v=1; x=1798683519;
 b=C5AX5bZASJ3lplXn2fuvz+N7QVHdFfo9eJsqsEcI8ikKPFJ98JarILD+A5QOLnUyDiV63C5Z
 oedwbwCAzPuVdNN4jW/IBg7uDSkotOOrrwjbX4B31E1RFA6/3564/VwVCK9MlweWh5Lm300arNN
 NhOx93glvlgIhZ9/bpBKwLNw=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 4911be6ec6184169;
	Thu, 24 Dec 2026 02:18:39 +0000
X-Mizu-Trace-ID: 4911be6ec6184169
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:18:21 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
	john.fastabend@gmail.com, sdf@fomichev.me,
	stefano.salsano@uniroma2.it
Subject: Re: [PATCH net v2 1/2] seg6: fix IPv6 receive state after BPF
 End.DT6 decapsulation
Message-ID: <ayyA7TyevioDpNaV@fedora>
References: <20261222190943.162435-1-leegun25@proton.me>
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
In-Reply-To: <20261222190943.162435-1-leegun25@proton.me>

On Tue, Dec 22, 2026 at 07:09:52PM +0000, Lee Keon-Hyeong wrote:
> The End.DT6 action in bpf_lwt_seg6_action() removes the outer IPv6
> headers but leaves IP6CB(skb) containing offsets and flags from the
> outer packet. It also leaves the transport header at the network header.
> As a result, upper-layer protocol handlers can interpret the inner IPv6
> header as a transport header.
> 
> An outer packet with Hop-by-Hop, Destination Options and an SRH reaches
> a local End.BPF SID through ipv6_rthdr_rcv(), lwtunnel_input() and
> seg6_local_input(). The BPF program calls bpf_lwt_seg6_action() with
> SEG6_LOCAL_ACTION_END_DT6, which decapsulates the inner multicast
> packet. After End.BPF returns, dst_input() follows the non-loopback
> multicast route selected by seg6_lookup_nexthop() to ip6_mc_input();
> local delivery then calls ip6_input(), ip6_input_finish() and
> ip6_protocol_deliver_rcu(). The last function reads
> skb_network_header(skb)[nhoff] using the stale nhoff relative to the
> inner IPv6 header, beyond the skb head.
> 
> KASAN reports on 7.4.0-rc7-g9e74372f2d5d:
> 
>   BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu+0x123d/0x1270
>   Read of size 1 at addr ffff8880099210a0 by task poc/2069
>   Call Trace:
>    <IRQ>
>    ip6_protocol_deliver_rcu+0x123d/0x1270
>    ip6_input_finish+0x1db/0x3b0
>    ip6_input+0xd1/0x210
>    ip6_mc_input+0x355/0x990
>    input_action_end_bpf+0xc63/0xda0
>    seg6_local_input_core.isra.0+0xe3/0x1f0
>    seg6_local_input+0xc4/0x3c0
>    lwtunnel_input+0x258/0x360
>    ipv6_rthdr_rcv+0x4a6f/0x5aa0
> 
> Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
> fixed this issue in decap_and_validate(), but does not cover End.BPF.
> 
> Record End.DT6 decapsulation in the per-CPU SEG6 BPF state and reset
> IP6CB after the BPF program returns, since bpf_prog_run_save_cb() can
> restore stale control block fields.
> 
> Extract the IP6CB initialization from decap_and_validate() into
> seg6_reset_ip6cb() and reuse it in the End.BPF path, preserving iif and
> IP6SKB_L3SLAVE. Clear reset_ip6cb at each End.BPF entry.
> 
> Set the transport header to sizeof(struct ipv6hdr) after decapsulation,
> as in the native End.DT6 path.
> 
> Found during an LLM-assisted code review. Reproduced on v7.4-rc7
> and net/main (8092f60a2062) with KASAN and VRF enabled, without
> kernel modifications or fault injection.
> 
> On patched net/main, local delivery completed without a KASAN
> report. Both lwt_seg6local subtests passed.
> 
> Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> ---
> Changes in v2:
> - Fix the transport header offset.
> - Add a UDP local-delivery regression test.
> - Document the local delivery path and include the KASAN trace.
> - Rebase onto net/main (8092f60a2062).
> - Drop the v1 Reviewed-by tag due to code changes.
> 
> v1: https://lore.kernel.org/netdev/179755031766.264047.2738421551197204319@proton.me/
> 
>  include/net/seg6_local.h |  1 +
>  net/core/filter.c        |  3 ++-
>  net/ipv6/seg6_local.c    | 24 ++++++++++++++++--------
>  3 files changed, 19 insertions(+), 9 deletions(-)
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
> index 4e1e1b710..f8b8542dd 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7176,8 +7176,9 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
>  		__skb_pull(skb, hdroff);
>  		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
>  		skb_reset_network_header(skb);
> -		skb_reset_transport_header(skb);
> +		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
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
> base-commit: 8092f60a2062c617212ef365fc78259a89286a02
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
