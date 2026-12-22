Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897628;
	b=K+48hFCgBbOsGIc2iEXM8C7Nx7E37I1YIH2M0LN6MWeNgO1iOVRQY1eZoWD88BNwFd6C
	 BKHHfbAfCw+zu8EfeT21Ke5D2FE8KAl8awpmMGkJgRKm5d7a1xdxxlp7uUmPc1ypFL29P
	 ha60Qqy1UwDYTmX4DRDwpTia2H+kQrs7GkkKfr5bnTqsDTSWfHDmLhILZsjeTf42VYRsG
	 xJ3XPqpa+PHC4q8nYEDmmayUhrz77KDvPewiFHYd8DnoTXnCOJqb5Q/dY0JBmZAUZ+MBT
	 OjEc6xDm/B95yUpW3Xzn+NbuWt6j0LrAfldKAYm0QKg+SxrwG20MjT36DQxjph/yshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897628;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HKUwjqGRitGsmPSVt6xDI3QIq3AFP46w6HmKju1X4Ao=;
	b=pZf2woQTWTkUvbHAJYpkH9QefP2ZxzqYaHglVwAkSxUln4PHF7aotQJRypcujxpqariq
	 K6oiYlRaGMNmBe7EDIYmwRpqYOTMRdhhlbWpNhe60my4SEqyshlO25Hvq33mB0wt16Lm+
	 AV6dT79iWaArSYJLMYEtrRbZ3IAGmXtJE5gpxx4hvCEqFgQcHqq1jDagFtE4spf7601LO
	 kCSLZM0+gRLqYxp3WtK0lNiZ3hAyxUTqZHVzzciuk2nKQRYZa1wWhKJl/cg5Ywu/Devfp
	 i4hn+6NTItMIfX607peqQ7RhdvPZUr04fO7BPGOHn82MndbKAinpa/GLVbsIff2yjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIwOPuvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1BE606A31A;
	Tue, 22 Dec 2026 00:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIwOPuvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E711F000DB;
	Tue, 22 Dec 2026 00:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897628;
	bh=HKUwjqGRitGsmPSVt6xDI3QIq3AFP46w6HmKju1X4Ao=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KIwOPuvC5blBY7xgOmFqpTwIg+VyG4WYDjmCbTrkMU8FOon0IZlP30U0PdcaFJ7IH
	 1D3CwRSAhaZD3cEbRBITttSSmXT64CRlziHmh7uCm/MwdjzWJZrtK7/rcrWNqX20iK
	 lPw863+juSEdI4TqSJdmXi+N6js5UX0j8Bph37dOKEVo8zBWogqMXxSdI7gQ1yZIe6
	 jSdbAMzE8SRa0YOKMQPbTNCJ0vYCb1cYV3Rc0qu2H11WzsinEYmI+lxRtZUSiBiB9g
	 gqa96PQ595dsnLlOL8YsHQk2CFmuQMGk88ekaluMBxOpgponMn+b6IdPjzdDH8KI/r
	 n78bRFKL3lnCw==
Subject: Re: [PATCH net] seg6: reset IP6CB after BPF End.DT6 decapsulation
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me
Date: Tue, 22 Dec 2026 00:00:26 +0000
Message-ID: <179789762672.3133.8399021972368326013@kernel.org>
In-Reply-To: <179755031766.264047.2738421551197204319@proton.me>
References: <179755031766.264047.2738421551197204319@proton.me>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The BPF End.DT6 fix brings back only half of the header state
  that native End.DT6 sets up.
- [Low] No in-tree selftest exercises the path this patch fixes.

--

seg6: reset IP6CB after BPF End.DT6 decapsulation

This patch makes bpf_lwt_seg6_action() record an End.DT6 decapsulation
in the per-CPU seg6_bpf_srh_state. input_action_end_bpf() then resets
IP6CB(skb) after the BPF program returns. The IP6CB setup code from
decap_and_validate() moves into a new seg6_reset_ip6cb() helper that both
paths use.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..79952830f7294 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7178,6 +7178,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
>  		skb_reset_network_header(skb);
>  		skb_reset_transport_header(skb);
>  		skb->encapsulation = 0;
> +		srh_state->reset_ip6cb = true;

[Severity: High]
Is this fix complete if the transport header is not moved as well?

seg6_reset_ip6cb() sets IP6CB(skb)->nhoff to
offsetof(struct ipv6hdr, nexthdr). That value assumes the ip6_rcv_core()
layout, where the transport header is sizeof(struct ipv6hdr) past the
network header.

Here, though, skb_reset_transport_header() puts the transport header at
the same offset as the network header. Nothing in input_action_end_bpf(),
seg6_lookup_nexthop() or dst_input() moves it later.

The native decap paths in net/ipv6/seg6_local.c set the transport header
alongside the IP6CB reset:

	skb_set_transport_header(skb, sizeof(struct ipv6hdr));

They include input_action_end_dt6() in legacy mode, end_dt_vrf_core()
and End.DX6.

The inner packet can be delivered locally, for example through a VRF
table, or for a multicast inner destination via ip6_mc_input(). In that
case ip6_input_finish()->ip6_protocol_deliver_rcu() does:

	nhoff = IP6CB(skb)->nhoff;
	if (!have_final) {
		if (!pskb_pull(skb, skb_transport_offset(skb)))
			goto discard;
		nexthdr = skb_network_header(skb)[nhoff];
	}

With a transport offset of 0 the pskb_pull() removes nothing. Handlers
such as udpv6_rcv(), tcp_v6_rcv(), icmpv6_rcv() or ipv6_destopt_rcv()
would then get skb->data and the transport header pointing at the inner
IPv6 header.

Wouldn't udp_hdr(skb) then read the version and flow label bytes as
ports, and payload_len as the UDP length?

The skb_reset_transport_header() call itself comes from 486cdf21583e.
However, this patch follows the native End.DT6 path, and the commit
message says the inner packet was delivered.

Should the transport header also be set to sizeof(struct ipv6hdr), the
way input_action_end_dt6() does it?

[ ... ]

> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 27157a4456b54..306a5a1d93ba9 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c

[ ... ]

> @@ -1650,6 +1656,8 @@ static int input_action_end_bpf(struct sk_buff *skb,
>  
>  	if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
>  		goto drop;
> +	if (srh_state->reset_ip6cb)
> +		seg6_reset_ip6cb(skb);
>  	local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);

[Severity: Low]
This isn't a bug, but does any selftest reach this branch? The commit
message says:

    The existing lwt_seg6local BPF selftest also passed.

The programs under tools/testing/selftests/bpf call bpf_lwt_seg6_action()
only with SEG6_LOCAL_ACTION_END_X and SEG6_LOCAL_ACTION_END_T. None of
them use SEG6_LOCAL_ACTION_END_DT6.

As a result, that test never sets reset_ip6cb = true in
bpf_lwt_seg6_action() and never calls seg6_reset_ip6cb() here.

Could a test be added where an End.BPF program calls End.DT6 and the
inner packet is delivered locally? That test would also cover the
transport header problem above.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179755031766.264047.2738421551197204319%40proton.me
