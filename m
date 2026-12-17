Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524034;
	b=rNLQyc/yd+goReJG5gvSm3bgDxyd7o/wODJ3XqQ6mshW6x/bjVhWhdkweB8Egc5sUtLP
	 LTSEbmGbDTq1rEzewYYSXJBH3gpXEIts2jmcxjfvn159awQQgBMNsNXv3kM29R+u7TQrx
	 /PffsJYLNhGukgP/xWf4zjfJhAkbAe6EzELFETSwZ+uVjoSAboA9/V5jQdjvwE55/wC5D
	 0Pdlp4ixm5fJ25RGyp5V5WlSHsVfEJ2S1JpIIQR8uh5L+vuDWcw1PPxwcSi8GnRxBoSN/
	 XO4Hd2p2FyYneF5umS1+1E+IWIfFKSwOE3D8PTI1UBBOBbfb59qFgmo6UGIwLVcYbmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524034;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HUPdkBLImtv8ixTduO+qZEaOd1F2tUtCsWgYphPGmqg=;
	b=PPN5lbOsq4CHSrBN8ubKprLG5mwdn/4cmp4UaVKPkITVnJ+B73eVZ4lxsbE0pZA9S8yx
	 ksFgsUv60Gu+SG8Q0loUn8EfC8ua1nc3Xl0B3R9Nu4kT4cpFEJbNGx2Zp0Ld5pFzDF+kQ
	 3gxNj8alu4rKtBeojN8ZEE7mvVGWJszXy5DvLEpNUegKlzRRwsoPoe3wK/xCMmzlWppYO
	 503mR6mJ0Gh5bgprZyYXXc9sp9fJoCGp8/FBE61j8qqG0l2BI/zdCNCS3U0PoJ8LQge3/
	 QlnN3MD4bu8D85K3jbR9JZfFTDunnD2AaI6apV5EB4X7oJAc02pHdMAkm+C+ruviKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbquOChV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C25B60A3803;
	Thu, 17 Dec 2026 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbquOChV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6B11F008B5;
	Thu, 17 Dec 2026 16:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524034;
	bh=HUPdkBLImtv8ixTduO+qZEaOd1F2tUtCsWgYphPGmqg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PbquOChV/YlsJQBuWXKMMGw7LPTxQ1ITXIU5km0WfThnWJuVG9VqcwZ6b45ILsSZw
	 2xbqIS5nBGofGHWi/D8Sd8YfZbQyEdBLzPZjWIEA5HZZubDFvtmFqI9hUTWmOnYnhe
	 6ufBbtwpnaDF4hdhVbUNng2BNFASNTWHtYrfMKUiN6gtF8W3PJhu+4stOSyuvQ92ae
	 74XrYGt3ltSzX5pUV+3Z4NyoigjYTc3nICjmOVAQvMMKCAu5G6DXv6IYFikxA2/4nZ
	 pi5u1bu95UjW0QfbcU8akWTNcNgdMZVfi+dBo9ZYe+8+bcOz09k4T22MMVRWe+2ZEy
	 GHY6GTxeNdCjA==
Subject:
 Re: [PATCH net v3 5/5] bpf: clear encapsulation metadata after decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Thu, 17 Dec 2026 16:13:51 +0000
Message-ID: <179752403189.3147.17573078481350931796@kernel.org>
In-Reply-To: <3e51e024c5bf5dd4846b440df46011e0c166326c.1797260836.git.kyuwoncho18@gmail.com>
References: <3e51e024c5bf5dd4846b440df46011e0c166326c.1797260836.git.kyuwoncho18@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The Fixes: tags do not cover where the unflagged-shrink defect
  came from.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the commit
  names this sink explicitly and its producer-side fix leaves it…

--

bpf: clear encapsulation metadata after decapsulation

This patch replaces the bare skb->encapsulation = 0 in bpf_skb_clear_encap()
and in the End.DT6 path of bpf_lwt_seg6_action() with skb_clear_encap(). It
also drops any stale inner header record in bpf_skb_net_shrink() when the
skb has no active encapsulation. The goal is to stop a negative offset from
reaching OVS fragmentation after an MPLS push.

Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

> Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")

[Severity: Low]
Is this the right commit for the unflagged-shrink part of the fix?

The new clear in bpf_skb_net_shrink() covers shrinks with no decap flags,
or with only BPF_F_ADJ_ROOM_DECAP_L3_*. The commit message says those
shrinks "never touch" the stale record. That has been true since the shrink
path was added in 2be7e212d541 ("bpf: add bpf_skb_adjust_room helper").
ec20dee2f2c4 only added the DECAP_L4/IPXIP flag handling.

The 486cdf21583e tag will still get this patch selected for current stable
trees. The first hunk, though, depends on bpf_skb_clear_encap() from
33be492c2e239d and will not apply there.

Should there also be a Fixes: tag for 2be7e212d541? Without it, a
backporter could drop the unflagged-shrink hunk as specific to
ec20dee2f2c4.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..8faca16950f8a 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -3826,6 +3826,9 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
>  	if (unlikely(ret < 0))
>  		return ret;
>  
> +	if (!skb->encapsulation)
> +		skb_clear_encap(skb);
> +

[Severity: High]
Does this cover every shrink of a packet without active encapsulation, as
the commit message says? The clear is only in bpf_skb_net_shrink(). Two
other helpers remove header bytes through the same bpf_skb_net_hdr_pop()
primitive, and neither of them clears the record:

bpf_skb_change_proto(ETH_P_IP)
  bpf_skb_proto_xlat()
    bpf_skb_proto_6_to_4()
      bpf_skb_net_hdr_pop(skb, off, len_diff);  /* off = mac_len, 20 bytes */

bpf_lwt_seg6_adjust_srh() with a negative len
  bpf_skb_net_hdr_pop(skb, offset, -1 * len);

bpf_skb_net_hdr_pop() only touches inner state when the skb is
encapsulated:

net/core/filter.c:bpf_skb_net_hdr_pop() {
    ...
		if (skb->encapsulation &&
		    (s16)skb_inner_transport_offset(skb) < (int)off)
			skb_set_inner_transport_header(skb, off);
    ...
}

So inner_protocol and inner_network_header survive these pops unchanged.

Here is one way to reach this. An MPLS lwtunnel xmit in mpls_xmit() calls
skb_set_inner_protocol() and skb_reset_inner_network_header(), which
records the IPv6 header. A penultimate-hop pop in mpls_forward() leaves
inner_protocol set. skb_scrub_packet() on a veth crossing does not clear
it either.

A tc program then calls bpf_skb_change_proto(ETH_P_IP). After the 20-byte
pop, inner_network_header sits 6 bytes before skb->data.

skb_mpls_push() re-records the inner header only when the field is zero:

net/core/skbuff.c:skb_mpls_push() {
    ...
	if (!skb->inner_protocol) {
		skb_set_inner_network_header(skb, skb_network_offset(skb));
    ...
}

So the stale offset is kept. ovs_fragment() then copies it into
network_header, and prepare_frag() memcpy()s the negative length, cast to
unsigned, into the per-CPU ovs_frag_data.l2_data.

Could the !skb->encapsulation clear go into bpf_skb_net_hdr_pop() instead?
That function already handles the inner transport header, and the change
would cover all three callers.

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Since the
commit message names the OVS fragmentation sink, though: should
ovs_fragment() also check for a negative network offset?

net/openvswitch/actions.c:ovs_fragment() {
    ...
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {
    ...
}

skb_network_offset() returns a signed int, so a negative offset from a
stale inner record passes this check. prepare_frag() then does:

net/openvswitch/actions.c:prepare_frag() {
	unsigned int hlen = skb_network_offset(skb);
    ...
	memcpy(&data->l2_data, skb->data, hlen);
    ...
}

The negative offset becomes a copy length near 4 GiB into the fixed-size
per-CPU ovs_frag_data.l2_data.

Any producer that is still unfixed reaches this sink, such as
bpf_skb_proto_6_to_4() or bpf_lwt_seg6_adjust_srh() above. Would a
skb_network_offset(skb) < 0 check here close the whole class, whichever
producer leaves the stale record behind?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797260836.git.kyuwoncho18%40gmail.com
