Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775623;
	b=sMcN8kTNLtbGeFewEjWyiH7UlmInHARdytkRi6j5/E4h+oua7p3H1018wZTwlF6leHoP
	 bL8rRpUW33vxYjTiK5zsoheXW6x68Bc7OqLbHiQzYdnQiLjqwpPZMTvB8M5EXi+gxfqxh
	 2bQxMNFhV3VuFdANXw5UFrvCRBVpKJEd7sCEujiQu7R4kICqDJaPs9fZAXsggR4rAtQll
	 eN3x9sWvq8bfFKN/n0xXacZv7DD73VyhEUca7uqE9sNpVF9vCabZV5S98oq9vjgWZj3S0
	 7rO5Xf69K/E1fYEYWIl1QvKpsN7pgPVC+3jSKXawzeS3vj+xFSsSoYmnIPg0eF19DQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P/ulPkpzJKJHJKgwCFrayKMlqtde9A93qPMOOHUjFVU=;
	b=nQjXbJ4266zvYz9rbHVE8Fo/9mxrqsNuo3gc0hSasy14F2/f3Y83fEq5Ya+ag7EzF4S5
	 OnNW6Og3K3PvQsgj5sNamUvBguvveHRJh/nQUgj5fEfumsIlvXuPqxPrp7XEhGewhBrRN
	 UpdLyi/7/KC2HkomQn0Fu3YEIQbSP5s9MgU8LOffPhZ9rZp8Md3Df2B1YXdAizxz8m/BT
	 6Us4Cx7w/dj2jQYuODCrbWmmVheZBvlEDdj/ihFvfUW7bc72kUDIAV0AMZL1i6y87ubIB
	 7bIR1wft6z4xo8+ad/kXD+DQOcCb3LNaSlKj0Wb3i/4yRjTXcnPAmLNPqp1VE7aVxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVMlyZFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6382E606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 03:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVMlyZFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46D51F000CA;
	Fri,  1 Jan 2027 03:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798775622;
	bh=P/ulPkpzJKJHJKgwCFrayKMlqtde9A93qPMOOHUjFVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CVMlyZFi9MQA/K5g+30Bq3+fx+Mqv+A/DNoqCGQ1SXDuLLpaHeS/6Vs7I5GoK0iC1
	 VlxiXgziyBPk9CAcNuY+lyeBs5oZokSXDpNpPvzaSl9+AIm1lURQ+HTC2l3r7FcAsd
	 SGk2obnd26uTNt7KeVWYgcRXN7gBkf6bFg7m3lOPfS1nOEmtIG6PPOhi+atVdHISXs
	 fSbvAlCbutV7cE44Xt7qVs7y5nBKaFJT0ZpD6pkAP12Xf09rCdQH4wGzz2VHamGuRf
	 c716qbIw6DjJtuaCqAhxVeTOg0uETOSfLhZYDi8piGFP+BHyJ0/xTnTvhRAI+eT+dP
	 7Sp8TPxovyHsw==
Message-ID: <sashiko-outbox-294488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/3] seg6: fix transport header after End.BPF
 decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Keon-Hyeong" <leegun25@proton.me>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261231125250.989844-2-leegun25@proton.me>
References: <20261231125250.989844-0-leegun25@proton.me>
 <20261231125250.989844-2-leegun25@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 03:53:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] seg6: unpulled TCP header read in skb_gso_transport_seglen()
  after End.DT6
- [Low] seg6: u16 transport_header wraparound in bpf_lwt_seg6_action()
  multi-decap
--

commit 24c43e0cd6c1ff51d9e8c8376e1cc4000e8d9a19
Author: Lee Keon-Hyeong <leegun25@proton.me>

seg6: fix transport header after End.BPF decapsulation

This commit updates the End.DT6 path in bpf_lwt_seg6_action() to set the
transport header past the inner IPv6 header instead of resetting it to
the start of the inner IPv6 header.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 77019262a2126..d226b753a92f3 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -7131,7 +7131,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, s=
kb,
>  		__skb_pull(skb, hdroff);
>  		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
>  		skb_reset_network_header(skb);
> -		skb_reset_transport_header(skb);
> +		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
>  		skb->encapsulation =3D 0;
>  		srh_state->reset_ip6cb =3D true;

[Severity: Medium]
Can skb_set_transport_header() here leave tcp_hdrlen() reading past
skb->tail on forwarded TCPv6 GSO packets?

Earlier in the SEG6_LOCAL_ACTION_END_DT6 case, pskb_may_pull() only
ensures hdroff + sizeof(struct ipv6hdr) is linear.  On a non-linear GRO
skb where the inner TCP header stays in page frags, skb->data +
sizeof(struct ipv6hdr) points directly at skb->tail.

When the decapsulated skb is forwarded, ip6_finish_output_gso() ->
skb_gso_validate_network_len() -> skb_gso_transport_seglen() calls
tcp_hdrlen(skb) before anything pulls the TCP header.

That reads doff at skb->tail + 12 from uninitialized tailroom or
skb_shared_info, corrupting the GSO MTU check.

[Severity: Low]
Can skb->transport_header silently wrap around on repeated End.DT6 calls
in a single End.BPF program?

lwtunnel_input() only enforces SKB_MAX_RX_HEADROOM on tunnel re-entry,
not across repeated SEG6_LOCAL_ACTION_END_DT6 calls in one BPF program.
If headroom reaches [65495, 65535], skb_set_transport_header() adds 40
to the u16 offset without checking for overflow.

That either hits the ~0U unset sentinel or wraps skb->transport_header
behind skb->network_header, causing downstream drops or parsing of
already-pulled outer headers.  Enforcing SKB_MAX_RX_HEADROOM here or
using skb_set_transport_header_careful() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231125250.9898=
44-0-leegun25@proton.me?part=3D2
