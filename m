Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682082;
	b=CNnrxfzAiS/3hERNm4k69iIqEH8o7BxWYcVLJnq1Ju62IYM00wuXvCmWUepEP5gTjzw9
	 H2KLGFWmpUpDrPC6IX/meejPc2JpNiARhM002U4vNtbKWIC9Hq/XVh0k9aG7mt7A5vHww
	 6GkIRYWCt3hTeYMBZDMfAXEMqkCB1JPXAz/U8BCHLTMg+GDu+mvjw+8ggjAKVLjZUAZO/
	 VoxBNdm1nATdJkx/RHyAMafI17CkDNEr3wiULidg9HkyQe0U1OwrC/zxzvtFgbrzoWVMa
	 oVFyid7v7+7lNbRivO6H82zuf3DyMXIRULPloe8py0PcHS+izVUVvXzKxd8JOufo6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+SOknLKzT7B4K94y0I+GKH7Pr99dpqgGb9xsHbmrbk4=;
	b=PL1jFvVG/H/vqTak4UJVyY/qmPSlA74i4AWARjjwE+fq7eZ8Ndchk6QTWY47fkvm/9ra
	 4QIIfgX5XWyep2xovsV6CyTv6Kf9ggV6eenxUxN5MoEF7Xq+TuuRTA00O5bVFE0k8A+v9
	 GYYlwh997jQmmL4eH0JUWsuGI4nLw3DQjMa98G6uzuKYOlZqrWxWG8hFZbhbgffIghN0T
	 RZYuJCVPRGjrGO+/SD1bM8qs6yDmwm/LtUxbj4btp1kUaCzJw7Hv/yTEerCoZIMQVdIgK
	 zKbJC7/nN/iiin+SDqoB6CocR/UJtNMWEdF2iaQuVNT8sTy3w57u0mcP4MIhXJGSKDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWU9gT4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01740606A336
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 22:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWU9gT4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7331F00A17;
	Mon,  7 Dec 2026 22:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682081;
	bh=+SOknLKzT7B4K94y0I+GKH7Pr99dpqgGb9xsHbmrbk4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TWU9gT4UXPRY0qONu1itA/EDEQJlxob/ncVonDT6YIVm3EuvFmlB0MxwogfVlaAdv
	 7bgjQKOec1UsxEdY/d8myDDjC3SxXjqQou+lg3N7ueaBOrp9ZR23uszuCHn9d2jZL0
	 om9fZxauPBhIjEFDCaYKqqttNOdyJPh7SxCaJWMNgbGJg4HbQGfbjLlAsv+JQOPgnp
	 jjcBUouf68uWBsUWyZSbUog3YJT5RNoOcnEyMweCcCz2uIwUhK/tc1iJ34eGm6FVw3
	 k8WGcGkniZqHtdeAx/y45MhPrn28E89IQHXfu3tcJ2HFyxwUahKokjbQo0DfKLbUhC
	 Aj+xa/kJbaoBw==
Message-ID: <sashiko-outbox-255270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2] bpf: Restore transport_header from csum_start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261207213431.15950-1-mason@kernel.org>
References: <20261207213431.15950-1-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:21:21 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] bpf: bpf_skb_net_hdr_push() csum_start heuristic corrupts
  transport_header
- [Medium] bpf: bpf_skb_net_hdr_push() breaks encapsulated skb transport
  headers
- [Medium] bpf: bpf_skb_net_hdr_push() misses restore when pop clears
  CHECKSUM_PARTIAL
- [Low] bpf: commit message misstates tunnel handling and omits known
  regressions
- [Low] bpf: missing skb_transport_header_was_set() check in
  bpf_skb_net_hdr_push()
--

commit 9269e5d1b1456546044430add61f7092f8c7657c
Author: Chris Mason <mason@kernel.org>

bpf: Restore transport_header from csum_start

This commit restores skb->transport_header from skb->csum_start in
bpf_skb_net_hdr_push() when a prior bpf_skb_net_hdr_pop() appears to
have removed part of the transport header on a CHECKSUM_PARTIAL skb.

> Packets that aren't CHECKSUM_PARTIAL have no csum_start, so they stay as
> they are. So do tunnel packets.

[Severity: Low]
Does the commit message accurately describe tunnel handling?  Because
trans_removed in bpf_skb_net_hdr_push() does not check
!skb->encapsulation, encapsulated CHECKSUM_PARTIAL packets still enter
the trans_removed branch and have their outer transport_header modified.

Also, the two regressions noted below the --- separator (permanent TCP
option removal followed by growing behind the IP header, and restoring an
IP header before calling bpf_skb_change_tail()) will be stripped by
git am rather than recorded in the commit message.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..a921ada402ef7 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -3422,6 +3422,10 @@ static bool bpf_skb_trans_hdr_moves(const struct s=
k_buff *skb, u32 off)
>  static int bpf_skb_net_hdr_push(struct sk_buff *skb, u32 off, u32 len)
>  {
>  	bool trans_moves =3D bpf_skb_trans_hdr_moves(skb, off);
> +	/* bpf_skb_net_hdr_pop() leaves a removed transport header at @off. */
> +	bool trans_removed =3D skb->ip_summed =3D=3D CHECKSUM_PARTIAL &&
> +			     skb->transport_header =3D=3D skb_headroom(skb) + off &&
> +			     skb->transport_header >=3D skb->csum_start;
>  	int ret;

[Severity: Medium]
Can trans_removed overwrite outer skb->transport_header on encapsulated
packets?

Without a !skb->encapsulation check, popping across outer UDP into inner
TCP and pushing the bytes back sets outer transport_header to inner
csum_start while leaving skb->inner_transport_header shifted, causing
qdisc_pkt_len_segs_init() to drop the GSO packet.

Similarly, when bpf_skb_net_grow() encapsulates a shrunk TCP GSO packet,
it snapshots inner_trans before bpf_skb_net_hdr_push() runs, leaving
skb->inner_transport_header shifted past the inner TCP header.

[Severity: Medium]
Will this miss restoring transport_header when bpf_skb_generic_pop()
clears CHECKSUM_PARTIAL on a TCP-only shrink?

bpf_skb_generic_pop() calls __skb_pull(skb, len) before
skb_postpull_rcsum(), which downgrades CHECKSUM_PARTIAL to CHECKSUM_NONE
whenever len exceeds the original csum_start offset.

On an L3 IPv4 device (mac_len =3D=3D 0, off =3D=3D 20), removing 24-32 byte=
s of a
TCP header with timestamps via BPF_ADJ_ROOM_NET clears CHECKSUM_PARTIAL.
When those bytes are pushed back, trans_removed is false, transport_header
stays shifted, and qdisc_pkt_len_segs_init() drops the GSO packet.

[Severity: Low]
Should trans_removed also check skb_transport_header_was_set(skb), like
bpf_skb_trans_hdr_moves() and bpf_skb_net_hdr_pop() do?

If a CHECKSUM_PARTIAL skb has transport_header unset to (u16)~0U (e.g.,
from gro_cells_receive() under CONFIG_DEBUG_NET) and skb_headroom(skb) +
off hits 65535, trans_removed matches the sentinel and sets
transport_header into newly zeroed bytes, causing GSO drops on redirect.

[ ... ]

> @@ -3432,7 +3436,10 @@ static int bpf_skb_net_hdr_push(struct sk_buff *sk=
b, u32 off, u32 len)
>  	if (likely(!ret)) {
>  		skb->mac_header -=3D len;
>  		skb->network_header -=3D len;
> -		if (trans_moves)
> +		if (trans_removed)
> +			skb_set_transport_header(skb,
> +				max_t(int, skb_checksum_start_offset(skb), off));
> +		else if (trans_moves)
>  			skb->transport_header -=3D len;
>  	}

[Severity: Medium]
Can this csum_start heuristic move transport_header into newly zeroed
bytes or the middle of an IP header?

skb_postpull_rcsum() leaves CHECKSUM_PARTIAL and a stale csum_start
intact whenever the popped length does not exceed the old csum_start
offset.  Permanently removing TCP options and then growing behind the IP
header with BPF_ADJ_ROOM_NET falsely triggers trans_removed.

That rewinds transport_header into the newly zeroed space, so
qdisc_pkt_len_segs_init() reads a zero TCP header length and drops the
GSO packet with SKB_DROP_REASON_SKB_BAD_GSO.

Popping IP plus part of TCP at BPF_ADJ_ROOM_MAC also keeps
CHECKSUM_PARTIAL, so restoring the IP header places transport_header
inside it and causes later bpf_skb_change_tail() calls to return -EINVAL.

Likewise, decapsulating an outer-CHECKSUM_PARTIAL UDP tunnel (where
bpf_skb_clear_encap() promotes inner_transport_header while outer
csum_start stays stale) before a BPF_ADJ_ROOM_NET grow rewinds
transport_header off the inner TCP header into the zeroed gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213431.1595=
0-1-mason@kernel.org?part=3D1
