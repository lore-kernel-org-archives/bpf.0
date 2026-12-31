Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680812;
	b=4KEjxMSEyHau/ebHKl+Gjs+ZTnyT20S4r0kKvv17MS4dreQU6vdCbD5QoIwZioHjFM3r
	 LkEyvgm+M8RehBfNCdNFqXtSAlASXzfuSwpUbKojixAQRlQmRXnKeEJNWeIUTGUUqEMj7
	 38QLStEZ+Jz9M2SLdk/RVka17WcgrQVqJoFgzwjZDU1Mu24N0pkIdJ95XAWvqfCNjIQIF
	 Db57TwCeo7rAk47yaBVAUMbZi0NjuMMTI7/BCpSlR8x1UD5uJ161x1hqsY/ZXmu5XlGB3
	 nNZVVip5K8Zo8y3TZPJZgToEMyrovz1nFHxNhOo7PoNXId2tchTo1VQnINHtmXU6MXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680812;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1Xtom0lqg+1eOR29JylFyiAIl1hr0RkkcMsGIZya3PA=;
	b=H3PTu42eSunC8+6C2ZBAWZVP7wtt+6xBueC+UADsTR5nsnJfsMB9ILth6s01ZFMGP9kL
	 YgvFKCoC3WnNEnWrAdfxchgJFJQzMY2WJePeLJafjrv5yfigDSp1iWUxnkkMJUkcWnL62
	 n5zcuYQ7rlbZGyQTyebnYowGGArJHZkIzFdFCQMcQewjJydNX4Jk35XdjuloS9n5BAH6z
	 AL/JqM0sGsSWd4sWicdBwLHNR52XspKbhyYB8wTZBZ1q3y265FNfho0ZORq2b6cHQcDvI
	 b95XAu6mbE2l8k+Jos9bJQuwnGCFkZH6ZsOUv9juNtbPVoqu8M8ZeXvhXXJumMxJV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh0yTJfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0641606A31F;
	Thu, 31 Dec 2026 01:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh0yTJfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7F21F000DA;
	Thu, 31 Dec 2026 01:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680812;
	bh=1Xtom0lqg+1eOR29JylFyiAIl1hr0RkkcMsGIZya3PA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mh0yTJfi6UYmJEvX+Zq3ITtNLMV3jD08tFvjT4pi6TYDd3p1uHNVrdRU//15c//FL
	 wodpUCjKbhrGhIrSXVJeUtMi+Isey2/KhpBEuA/FA2vhyJZQvDw7jusIqyzkuZKg45
	 V9PLgK36JDxwKdvRZsFuIoDThP3ytxyPdcXbDMX+kceCCiOxPQ5POn0qjln0sIeANR
	 FdylqkWMnpEF1i8mBwK/0qLDlx2MV4BtYvdun3x8tLLc1Hya5HVwxQo/vEpCzTHO98
	 kmHBjMGvkmTbHK5Y0VkVn0REBK1NL4nz8Dv4IRzZBzOe+XjQXYtGRqBE0skyJcRyEt
	 N2Usmn+AbwCUA==
Subject:
 Re: [PATCH net v3 2/3] seg6: fix transport header after End.BPF decapsulation
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, stefano.salsano@uniroma2.it,
 hangbin.liu@linux.dev
Date: Thu, 31 Dec 2026 01:33:31 +0000
Message-ID: <179868081106.2435140.7235901179119123302@kernel.org>
In-Reply-To: <20261228163024.2263747-2-leegun25@proton.me>
References: <20261228163024.2263747-2-leegun25@proton.me>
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

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The commit message says forwarded TCP GSO packets can be
  dropped with SKB_BAD_GSO after BPF End.DT6 decapsulation, but that…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the
  SEG6_LOCAL_ACTION_END_DT6 case in bpf_lwt_seg6_action()…
- [Medium] This problem wasn't introduced by this patch, but the BPF
  END_DT6 action cannot deliver decapsulated packets to an ordinary…
- [Medium] This problem wasn't introduced by this patch, but after BPF
  End.DT6 decapsulation a locally delivered inner IPv6 packet that…
- [Low] This problem wasn't introduced by this patch, but the uAPI
  documentation for bpf_lwt_seg6_action() does not list…

--

seg6: fix transport header after End.BPF decapsulation

This commit changes the End.DT6 action in bpf_lwt_seg6_action() so that the
transport header is set just after the inner IPv6 base header, instead of at
the start of the inner IPv6 header. It addresses locally delivered UDP packets
being dropped and forwarded TCP GSO packets being dropped with SKB_BAD_GSO.

Link: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@kernel.org

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 77019262a2126..d226b753a92f3 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7131,7 +7131,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
>  		__skb_pull(skb, hdroff);
>  		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
>  		skb_reset_network_header(skb);
> -		skb_reset_transport_header(skb);
> +		skb_set_transport_header(skb, sizeof(struct ipv6hdr));

[Severity: Medium]
The commit message says:

    Forwarded TCP GSO packets can also be dropped with SKB_BAD_GSO,
    as noted by Andrea Mayer.

Can that drop still happen when the inner IPv6 packet has an extension header
in front of TCP?

ipv6_gro_receive() skips Routing, Destination Options and Hop-by-Hop headers
through ipv6_gro_pull_exthdrs(), so TCP GSO packets with inner extension
headers can reach bpf_lwt_seg6_action() in net/core/filter.c. The fixed offset
then points at the extension header, not at TCP.

Since skb->encapsulation is also cleared, the transmit path reads a TCP header
from that offset:

net/core/dev.c:qdisc_pkt_len_segs_init() {
	...
	if (!skb->encapsulation) {
		...
		hdr_len = skb_transport_offset(skb);
	...
		th = (const struct tcphdr *)(skb->data + hdr_len);
		tlen = __tcp_hdrlen(th);
		if (tlen < sizeof(*th))
			return SKB_DROP_REASON_SKB_BAD_GSO;
	...
}

With an inner SRH, the TCP data offset is taken from a byte of segments[0].
For a segment such as fd00::1 that byte is 0, so tlen is 0 and
__dev_queue_xmit() drops the packet.

With an 8-byte Destination Options header, the byte comes from the TCP
sequence number, so the result varies from packet to packet.

The new offset looks right for local delivery, and it matches ip6_rcv_core()
and the legacy mode of input_action_end_dt6().

Would it make sense to handle the extension headers in the transmit-side
parsing, or otherwise to limit the GSO statement in the commit message to
inner packets without extension headers?

[Severity: Medium]
This is a pre-existing issue, but what happens on local delivery when the
inner IPv6 packet starts with a Hop-by-Hop Options header?

The transport header now points at the Hop-by-Hop header, and
input_action_end_bpf() in net/ipv6/seg6_local.c resets IP6CB so that nhoff
refers to the IPv6 nexthdr field. It then calls dst_input() directly, which
skips this step:

net/ipv6/ip6_input.c:ip6_rcv_core() {
	...
	if (hdr->nexthdr == NEXTHDR_HOP) {
		if (ipv6_parse_hopopts(skb) < 0) {
	...
}

Neither transport_header nor nhoff is moved past the options, so
ip6_protocol_deliver_rcu() uses NEXTHDR_HOP as the protocol:

net/ipv6/ip6_input.c:ip6_protocol_deliver_rcu() {
	...
	nexthdr = skb_network_header(skb)[nhoff];
	...
	ipprot = rcu_dereference(inet6_protos[nexthdr]);
	...
}

No handler appears to be registered for Hop-by-Hop there. Is the packet then
discarded with SKB_DROP_REASON_IP_NOPROTO, unless a raw socket accepts it,
without reaching its upper-layer protocol?

The legacy mode of input_action_end_dt6() also calls dst_input() without
parsing these options.

>  		skb->encapsulation = 0;

[Severity: Medium]
This isn't a bug introduced by this patch, but should the End.DT6 case in
bpf_lwt_seg6_action() also clear the tunnel bits in skb_shinfo(skb)->gso_type
here?

A GRO-aggregated SRv6 packet arrives with those bits set:

net/ipv6/ip6_offload.c:ip6ip6_gro_complete() {
	skb->encapsulation = 1;
	skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP6;
	...
}

Only skb->encapsulation is cleared by the helper, so the packet leaves as a
plain TCPv6 GSO skb that still has SKB_GSO_IPXIP6 set.

On an egress device with TSO6 but without NETIF_F_GSO_IPXIP6, net_gso_ok()
would then fail and the packet would fall back to software segmentation.
i40e_tso() and ice_tso() also select tunnel handling from gso_type without
checking skb->encapsulation.

The native path does this cleanup in decap_and_validate(), in
net/ipv6/seg6_local.c, by calling iptunnel_pull_offloads():

include/net/ip_tunnels.h:iptunnel_pull_offloads() {
	if (skb_is_gso(skb)) {
		...
		err = skb_unclone(skb, GFP_ATOMIC);
		if (unlikely(err))
			return err;
		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
					       NETIF_F_GSO_SHIFT);
	}

	skb->encapsulation = 0;
	return 0;
}

Could the BPF path call iptunnel_pull_offloads() as well, and handle its error
return?

>  		srh_state->reset_ip6cb = true;
>  

[Severity: Medium]
This is a pre-existing issue, but can the BPF End.DT6 action deliver a
decapsulated packet to an ordinary local address, outside of a VRF?

Just after this hunk, bpf_lwt_seg6_action() does its lookup with:

	return seg6_lookup_nexthop(skb, NULL, *(int *)param);

seg6_lookup_nexthop() in net/ipv6/seg6_local.c always passes false for
local_delivery, which has this effect:

net/ipv6/seg6_local.c:seg6_lookup_any_nexthop() {
	...
	if (!local_delivery)
		dev_flags |= IFF_LOOPBACK;

	if (dst && (dst_dev(dst)->flags & dev_flags) && !dst->error) {
		ip6_rt_put_flags(dst_rt6_info(dst), flags);
		dst = NULL;
	}
	...
}

ip6_rt_get_dev_rcu() returns the loopback device for local routes unless an L3
master is involved, so the route is replaced by ip6_blk_hole_entry. If the
program returns BPF_OK, input_action_end_bpf() repeats the lookup through
seg6_lookup_nexthop_noref(), which also passes false.

The native input_action_end_dt6() passes true instead. The end_dt6_local
selftest uses a VRF master, so it would not show this difference.

Commit fd1fef0c453d ("seg6: allow local packet processing for SRv6 End.DT6
behavior") says that DT* should be able to deliver to local addresses. It kept
seg6_lookup_nexthop() restrictive for compatibility, mentioning DX6 but not
the BPF helper.

Is the restriction intended for the BPF helper? If so, could it be documented?

[Severity: Low]
This isn't a bug introduced by this patch, but the helper documentation for
bpf_lwt_seg6_action() does not list SEG6_LOCAL_ACTION_END_DT6.

The list following "*action* can be one of:" in include/uapi/linux/bpf.h has
only END_X, END_T, END_B6 and END_B6_ENCAP. The copy in
tools/include/uapi/linux/bpf.h has the same omission.

The action was added by commit 486cdf21583e ("bpf: add End.DT6 action to
bpf_lwt_seg6_action helper"), and the helper requires param_len to be
sizeof(int) for it.

Could both copies gain an END_DT6 entry that mentions the decapsulation and
has "Type of *param*: **int**"?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228163024.2263747-0-leegun25%40proton.me
