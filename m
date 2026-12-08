Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734700;
	b=p9TavGqxe2Zv3UzVZ65/lD+cT0OYkcLFKpRKZewOWQpT6AZyZJxOl/Or3dQyjJYBjrXC
	 9Eb1RkdasphLwQIcT+DqBRcNQT68yC26f7nSSymdcsgDC5YyR8ARnsb/MgU8EGZuDZAWZ
	 Ff4gR/DGNU8tj3ukZIKCc7z6woCHcgGrooSrb377oOdX4NbhhsIYPNhA55oaKECxdvlqI
	 uDxLAiz5ensXwCCg/lIpct/X9aUcPI3FzpfGMDC8ZjwbLhMPr+YN/+ga+dFX6zBDOpvqK
	 aUzc/7RVdQaPo6xK3YCmJmBI8GiS7y+a66J0U03K4DZ7SKHUGmFGcZL5OMjuAxjghdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uSFjb1xpjP1SSfytOzFW8paYyHdAfKyKafFxOr2nE2Y=;
	b=XF9Za+q1ZiL7V53KR0GYv4tH7nFl2taf3jwHm066S6tsrgbSij1vrJ/HW/EYVcLqHB3f
	 9CaTKHP4B5J7wdA1tDLmf3Uni5N+F7fY0+6ZQp60ZrpbfPZo/Va7WtRulmt2fWMeTY/pI
	 tJX7CFU18EJGCy8plOYRwI3X5rwP1xO4ud3nHjxAdqKo5lAbIBgsw2exlyRJOQ5moPXfR
	 vZ14Gxzwqi9gMPJ1uBM1i/K6RSQATE8sTzk6xG749z4GqCHyJv+N96xv2ZEXJwGiIAHwR
	 Aj/oFzB7okYPssn8VmZtfsZ3qYgH2kKHOIfbjosIFGBJ2+KTU1/Bl2geAcwEf/kfhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdXUrWHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57867606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdXUrWHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD391F0092B;
	Tue,  8 Dec 2026 12:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734699;
	bh=uSFjb1xpjP1SSfytOzFW8paYyHdAfKyKafFxOr2nE2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TdXUrWHhvyOoSzNuT3aHUvKXAsPH5XXkR1nAZpYshezF8WQ2OgnzJIpF6b1LMjW17
	 trNdHWHXad2EWzSB3nwGixGaReIma4Vmmn52Zkb1eWqYr3iciKyC7SRwDCoagS//B7
	 C960YVebA4Q8AsBR61lerrQ1yvL3aUzfrvfXnUZl+vGaJvp2mUUgJYfSfQMaXxvVNj
	 PqOQJ4ONHij2oQ7XENXmw2DTyeHPBXa3rpSmidvRXjjSgSf83JNQFUE4LD6aW9nTO0
	 yjIcQb0U9JkhtAI4lqEKmg0rzIV9t9ZxSP4UZZOMeFb/BeE5NsaD6nO8+hAup0nG/9
	 NY8DJ2XOJ3aBg==
Message-ID: <sashiko-outbox-256545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 01/10] bpf: Add a conditional skb_release
 tracepoint for per-packet metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-1-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-1-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: skb_release_head_state() leaves skb->traced set after
  skb_release
--

commit de6f389e1a0190752c71b140aabfb8a7eec2e818
Author: Jakub Sitnicki <jakub@cloudflare.com>

bpf: Add a conditional skb_release tracepoint for per-packet metadata

This commit adds an skb->traced bit, the bpf_trace_skb() and
bpf_skb_is_traced() kfuncs, and a conditional skb_release tracepoint so
BPF programs can reap per-packet metadata stored in maps keyed by skb
address.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 07405863676a9..a072565bd4d58 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1181,6 +1181,8 @@ static void kfree_skbmem(struct sk_buff *skb)
> =20
>  void skb_release_head_state(struct sk_buff *skb)
>  {
> +	trace_skb_release(skb, __builtin_return_address(0));
> +
>  	skb_dst_drop(skb);
>  	if (skb->destructor) {
>  		DEBUG_NET_WARN_ON_ONCE(in_hardirq());

[Severity: Medium]
Should skb_release_head_state() clear skb->traced after firing
trace_skb_release()?

When skb_segment_list() reuses an unshared frag_list skb in place, it
calls skb_release_head_state(nskb) then __copy_skb_header(nskb, skb).
Since traced is outside struct_group(headers), nskb->traced stays set
after skb_release reaps its metadata, making bpf_skb_is_traced() stale.

Leaving skb->traced set also fires skb_release twice on cross-CPU
deferred frees: napi_consume_skb() calls skb_release_head_state() before
deferring, and alloc_cpu calls it again via __skb_defer_free_flush() ->
skb_release_all(), doubling BPF reaper work and map bucket contention.

Clearing skb->traced =3D 0 under an if (unlikely(skb->traced)) guard avoids
both issues without dirtying the skb cache line for untagged packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D1
