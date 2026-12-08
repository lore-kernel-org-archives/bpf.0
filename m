Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760544;
	b=vhRaoA23G6H+2LoDwyBHtbNxB/xAAY+55sQKslSjJLU23bCGl8ViLtQ6WH8RHUmLGYwC
	 mX8wVrdGn1X3MG0zH+WWRmaityUkJIY96BUYQR2goF3arVfL8ATMtJ9gkm/qoa0FBUV92
	 GcZOruQua2PjtPgMneNYb07raf2nkbY1+j6z/ZQqVdD4ulXni64iGic313CY66K6+6piZ
	 pQfEklRsDzTvVsW22PMU3lAonYdwlD5WXWeVisEKqLl/jby2s5NYNWaJrnpSL1hdsXGhi
	 SSLTzGcJEPwPv2sWVo3WFhxTGwZO1zdMop4QqewysRvmXLIT0KpR11GdCxocLCoNTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iOe5H5wzOzUom2koynsBquXWgvcvDmy99RKuWqf9TlI=;
	b=Z53JVnBXizpTHLiaEdQ8bLF0YrG6iBukP+Nlm42kq69WlOWbIohob32SfX/vcjg7MjSg
	 3jsKa+kVhz5uULaUTvp1Q8DA9H0MaFQ2rocLZCBiEb0TxRDdykDxsF1lq3u3NdK9+BQ8p
	 4hy5jy8Q+Jr66PejPtowISyreWzcG/RdpMyOXBiZTzAP/KVc6bgncc2/GqqmzYD8ac8aK
	 r++FhcdsVdp5dNyBEK5R6ElYX35iHIjyZ9Y596y6es7ITujkpQ9VNPQqb3lhguXqxA+3J
	 c1MTQDHC6YGrY0PT7KLv4GU0rob0FqIo2lAFV7lFsih8eoTZbcdS2SvVAOdEUq/6G1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m43cbxm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B057606A33E
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m43cbxm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AD71F0092B;
	Tue,  8 Dec 2026 20:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760544;
	bh=iOe5H5wzOzUom2koynsBquXWgvcvDmy99RKuWqf9TlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m43cbxm6AmtgpzA81GvH474sgmaXJNOxfJe1+9fN+wbyJwhV7bftfz1V+nHs0ENb9
	 IkCPLYYpyT3jkalJSXrMvfTk8lOqxkKYHqyuNCy99H3Ofz1ZoUNPqKwZ1ZsTcHNEkF
	 1YPFmlRlzevkXih3USI9ldzOsbcSlTVaA7K9aIxzB5suXNX7iJcCF86f0uoz3wqwKk
	 KSGsychxdi5vde9XUUQfZliWil8SayaFmKrA28hxfueu5d4dAj1pz4vg+9J2VBNqU/
	 Ih8y+4NsbkTG/oEacPRG4nObRrpBpupJZ2NDJWMvAixmBSdyCyVYOFnJix0c4FoMXP
	 /1M0U3p18fKqw==
Message-ID: <sashiko-outbox-257389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
References: <cover.1796673102.git.tavip@google.com>
 <fa7f6e2bdd27a01981bcb64eb192c489822e02a5.1796673102.git.tavip@google.com>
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
Date: Tue, 08 Dec 2026 20:09:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] inet: frag: stale head->unreadable on frag_list detach and
  frags[0]-only check
--

commit 2c8fc9bf85f229ffb837d9e05d0dfb42e02334b8
Author: Octavian Purdila <tavip@google.com>

inet: frag: propagate unreadable flag during fragment reassembly

This commit propagates the unreadable flag from frag_list members onto the
head skb during IP fragment reassembly and updates
validate_xmit_unreadable_skb() to check skb_frag_net_iov() and walk
frag_list.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..0614d616569d0 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> @@ -710,6 +711,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q=
, struct sk_buff *head,
>  				head->data_len +=3D fp->len;
>  				head->len +=3D fp->len;
>  				head->truesize +=3D fp->truesize;
> +				head->unreadable |=3D fp->unreadable;

[Severity: High]
Can setting head->unreadable from frag_list leave a stale unreadable flag
when frag_list is later detached while head still has readable pages in
shinfo->frags[]?

During conntrack defrag and refragmentation, ip_fraglist_init() (and
ip6_fraglist_init() for IPv6) detaches frag_list via skb_frag_list_init()
without recomputing skb->unreadable.

If those fragments are then forwarded over a NETMEM_TX_NO_DMA netkit
device and reassembled with try_coalesce enabled, skb_try_coalesce() sees
unreadable =3D=3D 1 on both skbs and appends an unreadable net_iov into
shinfo->frags[1..] behind the readable page at frags[0].

Because skb_devmem_xmit_dev_ok() only inspects shinfo->frags[0], a devmem
net_iov at frags[1..] then bypasses cross-device TX validation, allowing a
different NETMEM_TX_DMA NIC to DMA a foreign device's DMA address.

Similarly, ___pskb_trim() drops frag_list without clearing skb->unreadable
whenever nr_frags > 0, causing a trimmed UDP datagram whose remaining
payload is entirely in readable pages to fail recvmsg() with -EFAULT in
__skb_datagram_iter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796673102.gi=
t.tavip@google.com?part=3D4
