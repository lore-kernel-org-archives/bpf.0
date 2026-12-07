Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654110;
	b=B6hd/frS2zOMuybu62BQWQ07cRZQCG8WZKGJGKuJTr3uJ/w+mKTcQ5wjHeFhWSkZzOUV
	 /4ldPA7MUKSfqZAtPioj3YvQa6wx9uGQbQqyapUrSKSmskTHu7NviFJ2ZOZ6k0YnZD2ad
	 GU5wowmUlTuTB+TJ29Nh8Lrx9E5Lltj3zA2OzWWnSTSlcUsHEP/URqo2ZRpa6T76pCK7f
	 meFVEp8y1WjPrbISuDYCXAPOccOE3Yo4T3omtLask+vO/GUIuI0DAZypAbFXKXOP/yHqE
	 M+qed7EhOcRPkniAnH5tqYKXki12NP1K7hl6hr3gPnkhZkk1O+IHREcOw0o5YxPvgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W1URJCDg6z+CfJ+5r8ZTcaKve0nCAt1yLbw09xAhWRY=;
	b=v1s0ixTJaOk6pS5jRPT+tyMFkGI9lE9UZdwf1g+pNAnBmTvus9qMKmL2SyXI9qWPglJE
	 6uAVtFRNxyQx8l7oCr8AYR3pvK7bCHkpQxNM7SY1UoeJe611mP8yqKzo0gYflbwyyA68v
	 BooHuoTbR4gq3MqB5OdD5j3JoGbfjYO0idpO8s17A0QBPJYK7wV2McLiXQt3Qtv40PS+K
	 5W0N40t2i2cGuLUG5hH3hCk3S/nOfyhs4Jd2q38U6Id53xC3ANJZOeg76aJlz/YJ5qXfT
	 XBkdwoCyFnlKR98WquWpXAGOh0QBfpZrjsgkO/95T9W8Yf0+mXPX672e/Y/eRcmnNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOqyVXb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AAD606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 14:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOqyVXb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083501F00A11;
	Mon,  7 Dec 2026 14:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654110;
	bh=W1URJCDg6z+CfJ+5r8ZTcaKve0nCAt1yLbw09xAhWRY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jOqyVXb1SFrRWu2DE8cXuw/PDcmErkcGkc9hqjXDUwpJr7p+9ZqK5On5/4UYJ9/gs
	 oyUFxi6pfymS9KI3uNZLKnKNwk522ukVMIycDNWubh6qU41sjJPlWMsQO8Au3WtTcu
	 89ho6xMfcdPy2xuvPI25xHPseaEsL1Da9XaK20gmbj3JI5Fjd6ekXlrCZKs9ucYVN4
	 PIkerfUOHy9km9+7L0zUQaTzkmcOleC2AhJn8KWRORv6J/rrqNnnYsw4+8q8VuQSdl
	 gdWG5YvoWCMdyN7sBAMBlHr70z4VpteDGbq3Jh76NkB7VPnl7PPqz9WwnFmbXjAC7u
	 YxOKZ5ZncJPzg==
Message-ID: <sashiko-outbox-254254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: Restore transport_header from csum_start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261206235046.15950-1-mason@kernel.org>
References: <20261206235046.15950-1-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:35:09 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: bpf_skb_adjust_room() skips inner_transport_header
  restore on encap GSO
- [Medium] bpf: bpf_skb_adjust_room() loses CHECKSUM_PARTIAL on large
  pop before restore
- [Medium] bpf: bpf_skb_adjust_room() copies unbounded csum_start to
  transport_header
--

commit 2f75231b1363bc67bcc6a6a4d0e1a18126f9b7a5
Author: Chris Mason <mason@kernel.org>

bpf: Restore transport_header from csum_start

This commit restores skb->transport_header from skb_checksum_start_offset()
at the end of bpf_skb_adjust_room() for non-encapsulated CHECKSUM_PARTIAL
GSO skbs.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..866b75dbeb389 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4029,6 +4029,14 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, =
skb, s32, len_diff,
>  	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
>  		__skb_reset_checksum_unnecessary(skb);
> =20
> +	if (!ret && skb_is_gso(skb) && skb->ip_summed =3D=3D CHECKSUM_PARTIAL &&

[Severity: Medium]
Can transport_header still stay shifted when the shrink call clears
CHECKSUM_PARTIAL?

During shrink, bpf_skb_generic_pop() pulls len bytes before calling
skb_postpull_rcsum().  If len exceeds the original csum_start offset
(e.g. removing a 32-byte TCP header on an L3 IPv4 device),
skb_postpull_rcsum() downgrades ip_summed to CHECKSUM_NONE.

On the following grow call, ip_summed is no longer CHECKSUM_PARTIAL, so
transport_header is not restored and qdisc_pkt_len_segs_init() drops the
packet with SKB_DROP_REASON_SKB_BAD_GSO.

> +	    !skb->encapsulation) {

[Severity: Medium]
Should this also restore inner_transport_header when skb->encapsulation
is set?

bpf_skb_net_hdr_pop() clamps inner_transport_header to off for
encapsulated skbs, and bpf_skb_net_hdr_push() never restores it.  On an
encapsulated CHECKSUM_PARTIAL GSO skb (such as IP-in-IP TCP), shrinking
into the inner TCP header and growing back leaves it shifted.

Because this guard skips encapsulated skbs, qdisc_pkt_len_segs_init()
reads the shifted inner_transport_header and drops the packet with
SKB_DROP_REASON_SKB_BAD_GSO.  validate_xmit_skb() restores
inner_transport_header from csum_start when skb->encapsulation is set.

> +		int thoff =3D skb_checksum_start_offset(skb);
> +
> +		/* While the header is removed, csum_start is in front of off. */
> +		skb_set_transport_header(skb, max_t(int, thoff, off));
> +	}

[Severity: Medium]
Can this overwrite a valid transport_header with an out-of-bounds
csum_start offset?

bpf_prog_run_generic_xdp() pulls the skb on positive
bpf_xdp_adjust_head() without skb_postpull_rcsum(), leaving csum_start
behind skb->data.  Redirecting through loopback to generic XDP again lets
skb_pp_cow_data() -> skb_headers_offset_update() underflow u16 csum_start.

ip_rcv_core() then restores a valid transport_header before forwarding,
but bpf_skb_adjust_room() replaces it with the wrapped csum_start because
thoff is not bounded by skb_headlen(skb).

A subsequent bpf_skb_check_mtu() with BPF_MTU_CHK_SEGS reaches
skb_gso_transport_seglen() -> tcp_hdrlen(skb), causing an out-of-bounds
read past the linear buffer.  Validating thoff < (int)skb_headlen(skb)
before setting transport_header would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206235046.1595=
0-1-mason@kernel.org?part=3D1
