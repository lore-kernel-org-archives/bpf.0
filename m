Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078844;
	b=Sa4GbR4kS+9i9YksCp0T8L0VZeygxjv7gR9slmxrEqi1C+55PsdEEs8Vkry7dOmd0O/q
	 p9doBv6QA1gfcaOnD3SbAMhdKyYPGGhVjLmK/1jZkpqcMVVGkq/b4So/s4yCLZMKwVoq0
	 VdA4gPbSlpAsg6u0V1T2TlHnRv3vWDdTSwofm3FEzgfVivv8tBlcEARSEnNoqqBoymoPh
	 Uf+3fePehWEJQ5YVnhuu5tD0O87nFGL+1gF3RQMQycAH57lvHAztrNcHxTxvr4uzN85rq
	 FU4c3bVzyX1uYjuuC9G4L/3rrhZdBA4MLKHBFORLdnLvhjA44RlmvZpU8okW4/Y1vlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078844;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8UTfBPZkWAuDbMfgmhBtrH6R1dJn+sG7NPyesArJQYI=;
	b=iK2PPZIdsSl6Avfahg5BRGPPDm6ZyzDLOUmHiYvbVTvJWQUhmm0z4DawSs+hED66E3mO
	 QFhv+QQo2IzZbzCBAJ8letwzifEGD/zWIbdKbR4CXsmUav+A8DY/Y8iX7pqd2rMfepVEG
	 uJKhbmkdvvLC47UR0vn+hJXEjVVX/JnY7TiGp7YG3KAFlzNPiOrFlWE80s+4qme3eS+ji
	 h6xBypIRSXq5mHxD342z7JkcF696X/vK1QXGEUAwOfm5vRBbuf5NbFso+80YKSCQDJbVx
	 93AukZSOMB8ABLQwTIcAcc+dyuyNNWezH3f2oV6Iz5iQ6oaHS3XdNtXV3EJ6OjYIhuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz9Ypoyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3CD606A31F;
	Thu, 24 Dec 2026 02:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz9Ypoyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0771F000D9;
	Thu, 24 Dec 2026 02:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078844;
	bh=8UTfBPZkWAuDbMfgmhBtrH6R1dJn+sG7NPyesArJQYI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Hz9YpoyhiyzuPR7FEoigBBKSdlK+1vxkRWr3ayu5FnPdBG4cWseYALbQ617ujCBej
	 iCA/ZdG9RiwT6WzRzygxqpRm/hdb45UsnMg2F0M7IorlgI3tISvCrFgginh5Rw8z17
	 c6bni5PYFE5zE0k7af9RQ/spyTztfPX6bffysBNu52/Nl8NB7A/aA45tu0gH5+8QKX
	 9ZtSuPLImzkRpv/xB/8nr1rSGdEyfL4PXq1uyqvjHx6kF8BXfBC/PHYniMm1w3gWh0
	 8UM26V8H0+bnRrYy0VDh9AMCaRXwC1MRo3Qeo4btvJHZIzNn3vfTAQCQ8hNDp/DUl5
	 CEtO8bWWym5lQ==
Subject: Re: [PATCH net v4 5/6] bpf: drop a stale inner header record when
 popping header bytes
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 hangbin.liu@linux.dev, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, andrew+netdev@lunn.ch, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, nhudson@akamai.com, mtottenh@akamai.com,
 aglasgal@akamai.com, m.xhonneux@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, ipsec@lists.linux.dev
Date: Thu, 24 Dec 2026 02:20:41 +0000
Message-ID: <179807884181.179043.2756822976161564960@kernel.org>
In-Reply-To: <09f5a79a613afbc5543c0cac04eb3ad3cd61e1a9.1797722463.git.kyuwoncho18@gmail.com>
References: <09f5a79a613afbc5543c0cac04eb3ad3cd61e1a9.1797722463.git.kyuwoncho18@gmail.com>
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

- [High] The fix in bpf_skb_net_hdr_pop() (net/core/filter.c) only covers
  pops done while skb->encapsulation is already clear.
- [Low] The new skb_clear_encap() call in bpf_skb_net_hdr_pop()
  (net/core/filter.c:3466-3467) goes against the kernel-doc of…

--

bpf: drop a stale inner header record when popping header bytes

This patch makes bpf_skb_net_hdr_pop() call skb_clear_encap() whenever
header bytes are popped from a skb that has skb->encapsulation clear. The
goal is to drop a stale inner header record that skb_mpls_push() and
ovs_fragment() would otherwise trust later.

Closes: https://lore.kernel.org/netdev/179752403189.3147.17573078481350931796@kernel.org/

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 7cf8d9d813467..f2fd74b931b20 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -3463,6 +3463,8 @@ static int bpf_skb_net_hdr_pop(struct sk_buff *skb, u32 off, u32 len)
>  		if (skb->encapsulation &&
>  		    (s16)skb_inner_transport_offset(skb) < (int)off)
>  			skb_set_inner_transport_header(skb, off);
> +		if (!skb->encapsulation)

[Severity: High]
What happens when the pop runs while skb->encapsulation is still set?

In that case only inner_transport_header is clamped to off.
inner_network_header and inner_mac_header can stay in front of skb->data,
and the new skb_clear_encap() is skipped.

Here is one way to reach that from a TC program on a non-GSO IPv4 skb:

bpf_skb_adjust_room(skb, 20, BPF_ADJ_ROOM_MAC, BPF_F_ADJ_ROOM_ENCAP_L3_IPV4)
    bpf_skb_net_grow()
        encapsulation = 1, inner_network_header = N

bpf_skb_adjust_room(skb, -60, BPF_ADJ_ROOM_MAC, 0)
    bpf_skb_net_shrink()
        bpf_skb_net_hdr_pop()
            only inner_transport_header is fixed up

The non-GSO shrink path clears encapsulation only for the DECAP_L4 and
IPXIP flags:

net/core/filter.c:bpf_skb_net_shrink() {
    ...
		if ((flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
			      BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) &&
		    (!xo || (xo->flags & CRYPTO_DONE)))
			bpf_skb_clear_encap(skb, off);
    ...
}

So encapsulation stays 1, and inner_network_header ends up 26 bytes before
skb->data. The length checks in bpf_skb_adjust_room() allow this for a
packet with 80 bytes or more past the MAC header.

Suppose the program then redirects to an ipip device.
iptunnel_handle_offloads() sees that encapsulation is already set and
skips skb_reset_inner_headers(). For a non-GSO skb that is not
CHECKSUM_PARTIAL, it then clears only the bit:

net/ipv4/ip_tunnel_core.c:iptunnel_handle_offloads() {
	if (likely(!skb->encapsulation)) {
		skb_reset_inner_headers(skb);
		skb->encapsulation = 1;
	}
    ...
	if (skb->ip_summed != CHECKSUM_PARTIAL) {
		skb->ip_summed = CHECKSUM_NONE;
    ...
		skb->encapsulation = 0;
	}
}

ipip_tunnel_xmit() then calls skb_set_inner_ipproto(), so inner_protocol
is non-zero again. The result is encapsulation clear, inner_protocol set,
and inner_network_header before skb->data. The commit message says this
patch removes exactly that state.

The outer IP header, an Ethernet header and an MPLS label are then
pushed, and inner_network_header is still before skb->data.
skb_mpls_push() keeps the stale offset:

net/core/skbuff.c:skb_mpls_push() {
    ...
	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
		skb_set_inner_protocol(skb, skb->protocol);
	}
    ...
}

ovs_fragment()->prepare_frag() then uses that offset as a length:

net/openvswitch/actions.c:ovs_fragment() {
    ...
	if (eth_p_mpls(skb->protocol)) {
		orig_network_offset = skb_network_offset(skb);
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {
    ...
}

net/openvswitch/actions.c:prepare_frag() {
	unsigned int hlen = skb_network_offset(skb);
    ...
	memcpy(&data->l2_data, skb->data, hlen);
    ...
}

The negative offset passes the signed MAX_L2_LEN check. It then becomes a
huge unsigned hlen, used for the memcpy() into the per-CPU l2_data buffer
and for skb_pull().

This needs a privileged TC BPF program and an OVS datapath doing MPLS push
and fragmented output. Those are the same downstream conditions the commit
message relies on. As far as I can tell, the xfrm patch later in this
series does not touch this path either.

Could inner_network_header and inner_mac_header also be clamped or zeroed
when they fall in front of off, whatever the value of skb->encapsulation?

> +			skb_clear_encap(skb);

[Severity: Low]
Does this call follow the contract that this series documents on
skb_clear_encap()?

include/linux/skbuff.h:
/*
 * Invalidate the encapsulation state once the outer headers it describes are
 * gone.  inner_protocol_type goes back to its zero value; a later
 * encapsulation sets it again.  The inner header offsets are left alone, and
 * callers that destroy the bytes they point to must reset them as well.
 */

The pop removes len bytes at off. According to the commit message, these
can be the bytes a stale inner_network_header or inner_mac_header points
to. In the !encapsulation branch, none of the three inner offsets are
reset.

The other caller, skb_carve_reset_headers(), zeroes them first:

net/core/skbuff.c:skb_carve_reset_headers() {
    ...
	skb->inner_mac_header = 0;
	skb->inner_network_header = 0;
	skb->inner_transport_header = 0;
	skb_clear_encap(skb);
    ...
}

skb_inner_network_header_was_set() only checks inner_network_header > 0.
So after this patch the record still looks set to consumers that test the
offset, such as mpls_gso_segment(). I could not find a consumer where this
faults today.

Should the inner offsets be zeroed or clamped here, or should the comment
on skb_clear_encap() be relaxed? Zeroing or clamping the offsets that fall
in front of off would also cover the encapsulated case above.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797722463.git.kyuwoncho18%40gmail.com
