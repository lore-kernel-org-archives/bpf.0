Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427402;
	b=jtn1aaHp3VG/0D97uQtpKZp6IBCDNi9F60jNWF49Nnc2lWI4bBbBYXnWcASflaJb7vdA
	 6eoErUxukeSY+vjAXm9BAZC4XBUd4tTwEOGqtYOBxB3Sc8u65WHQvzfQIGmvWmXdEGLqx
	 fj6DfvDwTS6Wt1Z7NbZMNp3pmEb926gAOSPRvfQDQYVqbFgK+PMGl5Y4TiTjJEIM6tUin
	 rexF66/J3Q6pCsu253eQRddi1deOA+XVgIWn3LOKtI99nRDMevELw5D+atASXI4rb3a85
	 AhYfihAoujf8JbKkxFlQSgjD8ZkaLfA3Zera/UhHx48422NahnuELRKBSbNM0HbLlvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427402;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=DgUiUfr4KDEyKVBY17SLrOgXt4SGOm11RHB1DUS1sg8=;
	b=k9NrJNfxe7l4MYvvOPPkL81FehhicFCiJZM1n5UBHu46JlzwANTo6HWu0Kq1CTmpVBlF
	 JylpcfyD3gwoL+XYKNEsJYcsqMcmfFWZvo1LTM6e/m6WzWWff0k3FtO/gLINvtUoTqtp4
	 +v6l7NYyigcVBDKdERCEP12BEVqZpaO3bwekh2N4nsStYLpuGg4nZpakyEKeOIf3WCw13
	 PDQjqiYv+QThBAbO27uDWFTVe448LDDPqtT1y6cahm8IywPADd/GIjSja9xTr9X0S3LDT
	 F6+wUs/9pef8K4IULClkhGIMP3GpX8MFrUFfdm7I6R1Dott1VApteyKTX1cfnXBfgjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=Zy0V1slU;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=e9gSIh+z;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CC12606A31F;
	Mon, 28 Dec 2026 03:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=Zy0V1slU;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=e9gSIh+z
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BS38lUr004683;
	Mon, 28 Dec 2026 04:08:52 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id A027B1227F3;
	Mon, 28 Dec 2026 04:08:41 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798427323; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DgUiUfr4KDEyKVBY17SLrOgXt4SGOm11RHB1DUS1sg8=;
	b=Zy0V1slU3pXzsa97vJhaNtpHwgO3zZvJJOi/6ODmzZNV+uoGE1bJQ718QXuWnB9CNL1GWL
	a8Bup0wRkjQ5PUAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798427323; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DgUiUfr4KDEyKVBY17SLrOgXt4SGOm11RHB1DUS1sg8=;
	b=e9gSIh+zgJjQVIPIFdrrvk3S8eS+ZtyfYUVRBaknEg/Pk6JOL1DGjGS63TPQw2YWYA/fnM
	7LSI+szbE5TWl0DC3OZXC+sfRp6/CL97cG9iuGyCWoykUYAgZ48TELMi8IY47sMDbnibrw
	em69ECM8Y59TfFtyLZ/7dqfYpP54qnlPZlRdmsnO7n7jYsIM3YrHl4cBJCiC/kRoJCArlU
	IQuHSijMH5DGmil1KTyo4g9EN2Rer03CpfSZTsCJU94w5evKowY4zkfU3IL8ooWQRi4tgB
	9ghSZOD+yqVNQFtsZD4TMKPUxEe9QfYzBnYPIiE+4KUKAfax0f9TNGr6AYDtCg==
Date: Mon, 28 Dec 2026 04:08:41 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, ast@kernel.org,
        daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
        memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com,
        sdf@fomichev.me, stefano.salsano@uniroma2.it, hangbin.liu@linux.dev,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 1/2] seg6: fix IPv6 receive state after BPF
 End.DT6 decapsulation
Message-Id: <20261228040841.314c281ea0f76e8c0f2d09c9@uniroma2.it>
In-Reply-To: <20261222190943.162435-1-leegun25@proton.me>
References: <20261222190943.162435-1-leegun25@proton.me>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Tue, 22 Dec 2026 19:09:52 +0000
Lee Keon-Hyeong <leegun25@proton.me> wrote:

> The End.DT6 action in bpf_lwt_seg6_action() removes the outer IPv6
> headers but leaves IP6CB(skb) containing offsets and flags from the
> outer packet. It also leaves the transport header at the network header.
> As a result, upper-layer protocol handlers can interpret the inner IPv6
> header as a transport header.

Hi Lee,

Thanks for the patch and for adding the trace.

>
> An outer packet with Hop-by-Hop, Destination Options and an SRH reaches
> a local End.BPF SID through ipv6_rthdr_rcv(), lwtunnel_input() and
> seg6_local_input(). The BPF program calls bpf_lwt_seg6_action() with
> SEG6_LOCAL_ACTION_END_DT6, which decapsulates the inner multicast
> packet. After End.BPF returns, dst_input() follows the non-loopback
> multicast route selected by seg6_lookup_nexthop() to ip6_mc_input();

Nit: "After the BPF program returns" would be more precise here.
input_action_end_bpf() calls dst_input() itself.

> local delivery then calls ip6_input(), ip6_input_finish() and
> ip6_protocol_deliver_rcu(). The last function reads
> skb_network_header(skb)[nhoff] using the stale nhoff relative to the
> inner IPv6 header, beyond the skb head.

Nit: reading this, it looks like the bug only happens with an inner
multicast packet, but it also happens with a unicast one delivered locally,
e.g. with a local route in a VRF. It would help to say that multicast is
just the case in the trace below.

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

I can reproduce the KASAN report here without the patch, and I no longer
see it with v2.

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

As I see it, this patch fixes two separate issues:
 i) the stale IP6CB causes the out-of-bounds read in the trace;
ii) the wrong transport header can cause UDP packets to be dropped on
    local delivery, and forwarded TCP GSO packets to be dropped
    (SKB_BAD_GSO). With only the IP6CB reset, as in v1, the drops are
    still there.

The commit message explains the wrong transport header, but not the drops
it causes. I think it would be worth splitting this patch in two, each one
explaining and fixing its own issue. WDYT?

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

The patch does not apply to the current net/main, because 53e0a84a417d
("seg6: discard CHECKSUM_COMPLETE after the End.BPF program") changed the
code next to it in input_action_end_bpf(). v3 needs a rebase.

> - Drop the v1 Reviewed-by tag due to code changes.
> [snip]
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

Sashiko reports that gso_type keeps the tunnel bits here [1]. This
predates your patch and looks like a separate issue.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222190943.162435-1-leegun25%40proton.me

> +		srh_state->reset_ip6cb = true;
>  
>  		bpf_compute_data_pointers(skb);
>  		bpf_update_srh_state(skb);
> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 27157a445..306a5a1d9 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> [snip]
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

Nit: a short comment here would help, to say why the reset is not done
in bpf_lwt_seg6_action().

> [snip]

Thanks,
Andrea
