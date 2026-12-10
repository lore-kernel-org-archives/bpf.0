Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890013;
	b=jwQnr58Hrmte6RC4XCk97fdGv/7hRqrELW95NudFip6+bg9dwxsJOteI3/GK2/zPOlW8
	 PXacp2Ikg1q4ZHV0I8KgH8vk6BP/2Y3dHaaH6paW1cZiT5M/1hj2Eo4EbGo5yS269VPxU
	 qMmRC4LuXHIENmX/AGFHpfwKLu62xDK2a+zkEWLZX8lsuGh/5m0+hVV4ZO7YK6pdZzqBL
	 CtEgA69knUq2x6xxzgWaqFjdhFQBEPJEw2PFvVrWTATh6lhGl/J9Bl9dtKu0TKqNeoFsy
	 CvZcHKxXQD1vUOBSqpRmUMEWJRyNDrem31YL4UpJ4faDlrEsdu+skwr2rsqjUVUP3OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
	b=bcacilHCuCmvtbzgn+B5GYp4C+MWEFOjK4T7N+hHLBhW43fTL3mZJ90tlOFpTbKUyLfZ
	 Egr+me7JDa1H0XvPHNgmUhzhZMvnSnMfoPXoGYYJxgrR/77hCVjx4BS787TdV/Lk3ixs5
	 XAFZq5kP/DWJ6iwDLlQ5Xe2GJx9KnX9QojBYjCrGw0RKH1qWTmovSW1z9PsqW1klVFx1y
	 VrfeFYGee7iGugJ9mT7haZOA4nFqLHdtRAA4GtvzVFG0Qo1GIkvGLT8CmUEHPKZ3d74Dg
	 7h8wt78IFUnKnp0iLGQE0pEAzUAORYCM3DmZ0+fIBHupHMbEYHrqBWSrWa7oTEMucAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNVyfdsH;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF2A606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNVyfdsH
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso802810eec.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890012; x=1797494812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
        b=XNVyfdsHN+0b3kHwznqQe3po9EODeIKdG6oo9mVFwyljV6pT7j2GtIM1f+/s1TD+ac
         +cApdd3kOyKEO5aktP6Wjshx77vOvbsBgGKcQ3lmM0EG2pTtwSyG2tIshc94EabkrGyW
         ANSgyU/FVyZsFj9WtKuQTL60RZTFj6PWzUPFuTTyJZYDH8G/jvOS0mTefm/poDKw7Fjd
         BsO8Z0jPT75y75AH865CpsVJ6+zzitQgcFHijYEhubb4HKnyPZydwIMs94agv+V4XoA7
         yLyfc942izCiXlMFr/4n0uUe+gxrE1RVHt/nTQ1HJrJ7VcdTZhhIg03xhZlM0aU1Gnmm
         DoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890012; x=1797494812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gq3ByLhiLWf/4d+PjR5fd5VlER082IrQcI1gKO4cn+4=;
        b=DR0ZFR0qjrptbp/kP/Jk2vG4rmEMyQt4+zs7ONE4W8wZbfm5D/kw64SXDqCAOnqvKd
         8NZkixfHK++KV9RrO8z91BE9ZRHq3j49I778V9TXXoBdU0wToG+q1MGLlB6/ykvwEPQr
         ODQLlQCV/HQh/H+275JJMU8U6o7RAPZdN+R+LqrH+fAnRP2O18EAFrvStVSiWoR52mWG
         Y6hSmpYsAzlfVukj+MWkjJHAQ0aK2XTQSL4xZMivG+Bks8LXcT4mB+w0NHvxOe/tCKF3
         2tv0B7VilWi6me3eWRJPNnK/tkN5Dv9TZQEIa5YX4uXnhNEzV2eBkT8S+OUqALcmc2Tf
         L6LQ==
X-Forwarded-Encrypted: i=1; AL+hErFlnB6FGc7gqx6HZhCgMcWrX3poOqlbsKwrnQeTGf0KvQkO76ETBb4gfPwj3vN5VZcw4wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY/kaqZu76wfJP8cP47cV5rv1oQG7xDQSxOLTOXf7Iur3ZgRyN
	2fUfkCBAVVFoef+jy2SdVC+FNPAt06zzx51eDi92tIBEqY7B9WtuPcPu
X-Gm-Gg: AZFdTZdCdEzUp9GKvMOrMXmSHra79bPdkFzM+b6O2t4pUlQCQLHNrGBHas7ba+ir5Md
	moWnxN94l9ZkALPL8MKXENkpZY6Nfu/i2hDGJP2e7vil3FnVarToKuF45YCZvu3/5pTHzFU66Tm
	K28YRjjrv3JMvINneObgUPoolIju2/sOJ4Nm29gCnWZUJfcjj7LkH+oBx57JcyeaadJGmDCP+/L
	oDeKvo4eNTKwi3AEXxR7H5K0HGB7aEj3J3meDGu0SZnz5RHohMh6l9m866IrXWfP5rW5qD3XiBf
	AWDWAi6ZHMojJpaE85se9W4jRUh1FbH6dlHHV8YPYcS6nxyx3NZ69eRBO3zsSZMXTlEh8gUM+3l
	lpqxL9iMcTcrbXJw9olFDI7y2PBaZvUbt7EA8otucT6d/fhQjyIOJCkl9ejd7dj9SvUwIeFdBZZ
	LGR8n47lBaxzAqAekS7xnX59R2Wil9SiwK+xEW5FY6/m9px1wGWANm8frsLc3Is96WZj6D6t9YD
	g9kpEf1e1wY6XyNwTCjhEKlejgVnZ0fjncgF7eC6E4wUoScLgLLzdWiQNPfWwCafr7vP2PALa7/
	amYhX/fDAMm8g3sDVjkHeTESRxAqAw==
X-Received: by 2002:a05:7300:1899:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389ccaf2674mr2772259eec.7.1796890011400;
        Thu, 10 Dec 2026 00:06:51 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm15094943eec.28.2026.12.10.00.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:06:51 -0800 (PST)
Date: Thu, 10 Dec 2026 00:06:48 -0800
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
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
Message-ID: <axpdmOrG8dI+n2Cc@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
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
In-Reply-To: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:00AM +0000, Octavian Purdila wrote:
> __skb_to_sgvec() and __skb_send_sock() assume paged fragments are
> CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
> and bvec_set_page().
> 
> With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
> unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
> sockmap attached to the receiving socket:
> 
> - kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
> - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
>   __skb_send_sock().
> - BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
>   sk_psock_backlog(), which retries skb_linearize() on any negative
>   return.
> - strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
>   re-queuing indefinitely, and does not propagate skb->unreadable onto
>   head when chaining onto head->frag_list.
> 
> Fix these paths as follows:
> 
> - Return -EFAULT from __skb_to_sgvec() when the requested range touches
>   unreadable frags.
> - Pre-validate the requested range in __skb_send_sock() so no linear
>   prefix is sent before returning -EFAULT.
> - In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
>   return -EFAULT before linearizing an unreadable skb.
> - In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
>   unreadable skb, and propagate head->unreadable across frag_list
>   appends.
> 
> Found by code inspection while developing per-socket devmem RX. The
> sockmap crash and livelock were reproduced on netdevsim, and the
> underlying helpers are covered by the accompanying net_test KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
>  net/core/skmsg.c          | 18 ++++++++++------
>  net/strparser/strparser.c |  6 ++++++
>  3 files changed, 61 insertions(+), 8 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
