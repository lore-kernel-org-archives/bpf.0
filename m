Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889952;
	b=eUu+2cNpBgCAa4JSB6UpWLO2r0QrUy5NZa2SJpJMmwybmaDsWBvQHFCNe4SLGedzV7UL
	 9CjuewWO48juDSr01VmRlRDGAD2uDDDpHUusGKRasblxyH2WaRR5PTdQBm4NBI8zvAJGD
	 3EAbuLreKh0DeVXs5jzayTEoI0iL6jimlcBkMip55fap6xgY9hAKFkJnf55nytYbL0YIr
	 x2oDzIY0Alzn6bGh8nLOremlPkW547TJovd2peORJ4z2MW2XCdxYRqLHDYwd6e3ayntwy
	 X0Y9RHTQjzUH68YKWWwILYZdAhBOuG7bDWco2UcMHW1Y3tLX4XP9fI8kXmdkoengzJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
	b=Wo64PsfvN84lUXb0csJuj/n6Af7W9sUYp6sXBAZ2BpXdEfRUwBb8PcADhAOs2oIU+NRS
	 bHhUOPOCXsmQ1dHLygRJ7W1S19hsOKMzcMmWFGlMEKGAAtKMdJKfdSmNRRoNkxooYaoQp
	 5U6DIGDF/PBUFc2d49uXVQablq/sf9Y3a9bxcbL9aqRGTn+0QB71HzBXfxF50NVH99+Sb
	 HhqdBJIsnHBgcxX+pjdqZN2nuZtzib1r88YLc1bJZCRNb+qUkKDsob30tB2haJQ1ex3/J
	 jzkZOf+j/0GlncIwd2TrdaohXJVkpHGjPdU86O1MKzgHFq0ZMhmTLnxnYAejSe9aqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMiwLvm;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC64606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMiwLvm
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1712431c88.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889950; x=1797494750; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
        b=fMMiwLvmLqRHLEHlUI8QX9MiXc4Wxyo1SpnzJ8ur68Z3R7fHjp/MERxUgaJ8OhrdIj
         caRTeRbPIZZjfJFDF6fQYykD4WFQXVhruGE1DRUkJCr/s8Adah+ekkbAAjQklsx8FCQG
         WlT8xNmvip+bvW2fSzAEQRJ1Gg6ySOAAlpef3w2ciJrPUBJOaow8KZTLczhCbLgFes3G
         3SDrpvfx8UI3y13Rd90RgdRN8TFsJwb4M/yhKnrsP7JyQeFa16cPUpimiHnSyvlScVd6
         NuZ7IrlPVmvvZrJsBAU40pIigchlvKhWQMa3j5P2pwpAo2AcGdcQolWTYAseLBasmP7T
         4xIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889950; x=1797494750;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBlxxhBGuUg0EvnKDZtQtoqt1veRwa4NTMxYufmyRqA=;
        b=SeMO+MziO6peKyPli/ru/19vnQrQtZSv365YzLQGqPSrr1IAKWdbpSCYjbqoy4BgkM
         I6vxIxeaavMwDmGOQ4m6S9S55zXfA76VjgyXh8o5suvy22+IXuehTwRsnNyBfIYc2TcG
         yAKuX/aw8CjNggTBRDe8mipHvy/Nzmp6I0LtRqZ9bFqnGp9HjhCssWjd1aR27M1r8s6r
         FQPQMKFiSoKl7qlzGBQvoW4Kz/CwEZnCipiiZBxzmHx7W3DY5BuRBHXHDFytHQLf0nT2
         TMPrMiFlzXZIGQ5g3FDxLL7oY5N1OyJlRKaIhHYrVRtS1nviKiDeG3t2oMPYQeLCL4ix
         fmww==
X-Forwarded-Encrypted: i=1; AL+hErGyg7g++khp32TvgvU54wxJ6qUlbYr7Nk+UaH8+T+6wKIATKAtLN7rKwMti5Y86sUqv6iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeNyem1RF3z8S0+dHJNHeAZLxFDvIMg6l2GgC2qitmQS8UoO/X
	RpSzJtehbsZewvFQy23HpyF6rde+tnPx7H9j7FAI3cRhsC2UKKU3/QL4
X-Gm-Gg: AZFdTZfIoLvYFEx7wgR1NTqmWuGE+pwgXXWW9Ib29GNbY03cM+/BfV/CPMynisa4TwF
	ke9PEaD1ZEq/A6LjHfqFFeahomZ6suEz/QBDjvn11r6WpXa5QSRKp9AxdpHk2qqu+7135WH721p
	L7lKnuxsAiJ2ULrlPrTGATye8qPTTaKHoxWi4ziw3ZLzhOm/BquF/ag+nZETBkXAygM0OpTTBO3
	A6aKbxjcTPU9Ax5OCBFFfpM99w3hIlyyTngFg2nnTvAY9eIABaq2sWmfVA5DAZ65LuY45lysTOs
	N7+NH35dH41btCRimn+5/sQ8UU2ix4ttzFxaKFP3FXVsFGRegCMjvJAVHM0FVv2qK5iCNSyaXeM
	V5/ZpfSCMhrJ8F8qr0fi2eAHzEZRzBdXbNGrxERo32y+iHCXJLOmBjYRKB3o2B1aUBjTA1sM36n
	ZDG2cp41C+o5skep1T41NMgcy+XbYsEM3C+Fd5vg2EftGLMPVNAoQZrRq/cYjU5JyI0be+YxNjS
	0DF0IDzkqTUJfpPP0IOvQ3gs1vmcYvpNGBHbbVKj7AxDfW8cixjZTnUMvv98/qCwnFrvDQZ97+/
	CZ6Sqf4cNk9pr2e6TgbPhBewRI4R3Q==
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id 5a478bee46e88-389bc373b67mr4979738eec.23.1796889950312;
        Thu, 10 Dec 2026 00:05:50 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm17804167eec.5.2026.12.10.00.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:05:49 -0800 (PST)
Date: Thu, 10 Dec 2026 00:05:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
Message-ID: <axpdWwq4nqH9uY9l@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:06:59AM +0000, Octavian Purdila wrote:
> When IP fragment reassembly combines fragments that land on different RX
> queues (for example a readable first fragment followed by an unreadable
> net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
> head skb keeps head->unreadable clear while chaining the unreadable
> fragment onto head->frag_list. Subsequent callers that check
> skb_frags_readable(head) before pulling or copying data -- notably
> __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
> unreadable frag_list member.
> 
> Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
> already carries an unreadable frag_list into a freshly allocated clone
> skb, clone->unreadable was left clear.
> 
> Propagate fp->unreadable onto head->unreadable in
> inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
> skb_try_coalesce() declines mismatched readability), and compute
> clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
> Unlike rejecting mixed-readability fragments outright, this preserves
> fragmented datagrams for consumers such as io_uring zcrx that handle
> readable and unreadable fragments individually.
> 
> Because head->unreadable can now be set solely due to an unreadable
> frag_list member while head's own frags[] hold readable pages (or vice
> versa):
> 
> - Recompute skb->unreadable via skb_recompute_unreadable() when
>   frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
>   after trimming in ___pskb_trim(), and after carving in
>   pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
>   remains on a readable skb, causing spurious -EFAULT on trimmed or
>   extracted datagrams or allowing skb_try_coalesce() to mix readable
>   and unreadable frags.
> - Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
>   via skb_frag_net_iov() instead of unconditionally dereferencing
>   frags[0], and walk unreadable frag_list members as well.
> 
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/linux/skbuff.h   | 21 +++++++++++++++++++++
>  net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
>  net/core/skbuff.c        |  4 ++--
>  net/ipv4/inet_fragment.c |  7 +++++++
>  net/ipv4/ip_output.c     |  1 +
>  net/ipv6/ip6_output.c    |  1 +
>  6 files changed, 61 insertions(+), 13 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
