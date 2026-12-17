Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506517;
	b=q/ovEdpK6E7gl7eoPwG36uZ/wv19cMOPmk+zXX/xM53h4PBLTBEnpANtnZb3e+KS+TRV
	 CJcIPmA08aigyrRNK3c7I5cW7hR538xxD+WkrqPg6UdUy8OCfDOWuxoSXBoON/AeFj6+A
	 atswv6MuNknRzPXUepEwIcQjrSJxOmaX8mO3e7ztz8bXhy2vh1c/OY4834CLTwQzJjmhM
	 nyzvZ6/NWEOVnagxVXfIXdXj8owTw/r5gxZL9vo5kXmlJ/Ezfp5jQoLzZRssB6RCmYCnX
	 U1WVb8b8ALbaq+ZKx8MF9XXSacRExunRTyBMZor09XdN49lthTQRoVJScSTRz1acIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=euiafQd9RAX3W6b+aXUnculPU6RckuC21+b0q+ghW6E=;
	b=mQowVo3fT+UIb2zqDMKqqSDKyB84VdrDjcjPf9++0NB8sD4faFYW5UvO/PkOVkoO4eVQ
	 RYT5qPprK2W09Zrcc35KO2AHBcTNI08kr9px9B6ccCpgJzVmOTSt+w+ZV4j7MhxCWtKtE
	 HospS7yymno9gj6I7x9/+2IDgWtLteX9qL85nEv2URf8craSDcdxJCaKnHkp2x/k1dkoJ
	 sj9yxvOicA3/xS9O/WjbwN5MBKx5AHh20s56k2K0naZtn8/2AT0Gxv1OaJ3iqVAdPVdp+
	 qAUO/Pk6drjjkB3j5HPQAMrtCe29+2iJS1Y5VocIG2jEvaaUg5DmbejD2nrZBQhi4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMItN09i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B4C606A331;
	Thu, 17 Dec 2026 11:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMItN09i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40E51F00936;
	Thu, 17 Dec 2026 11:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506516;
	bh=euiafQd9RAX3W6b+aXUnculPU6RckuC21+b0q+ghW6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bMItN09iYHA5ixynG6q1e8vG7BlHOS02ZR/9D0SxeSV1MHvo/W9LM7P7gvtTIzp6x
	 Jbeb6VAhWq1vPOeRDJ6TQ+NNFe1fN0sjvb3H3VF6p5Lz/1OMUh3Q/+0HtkWPdcWtMq
	 CggDInQ0WnvdRF3pvnkNUuK1w6NCmhNm8iCkditLl9ZuBV4EnP3aQ2U3Y/s6zUMw4M
	 tUd026pTRE3A3PiOYxevMnH+2Qy1nAPYZeJhjxA2gU/dkecc+iFXfRoR0rJLB5Wtpt
	 KVFg2wFSZ9TQIiKrDI78TGvMsEo5uw8K393c4XrOqJZsgIK/lFFFzXusp5wT1vJFmv
	 D8PkJGQFLKxfg==
Date: Thu, 17 Dec 2026 11:21:51 +0000
From: Simon Horman <horms@kernel.org>
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org,
	Naman Gulati <namangulati@google.com>, kernel-team@cloudflare.com,
	tianyi.gao@linux.dev, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net] veth: wait for in-flight XDP before unregistering
 rxq with GRO on
Message-ID: <20261217112151.GP192805@horms.kernel.org>
References: <20261210185239.38424-1-tianyi@cloudflare.com>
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
In-Reply-To: <20261210185239.38424-1-tianyi@cloudflare.com>

On Thu, Dec 10, 2026 at 06:52:39PM +0000, Tianyi Gao wrote:
> veth_disable_xdp() clears rq->xdp_prog and then calls
> xdp_rxq_info_unreg(), which sets rxq->dev to NULL. RCU requires a grace
> period between the two steps. A NAPI poll may have loaded the old
> program before it was cleared, and the program still uses rxq->dev. With
> GRO off or the device down, veth_napi_del() calls synchronize_net() in
> between.
> 
> But when GRO is on and the device is up, veth_disable_xdp() skips
> veth_napi_del(), so nothing waits for a grace period. Then a program
> that reads ctx->ingress_ifindex, or calls a helper that uses rxq->dev
> such as bpf_fib_lookup(), dereferences a NULL pointer.
> 
> Call synchronize_net() in that case too.
> 
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
> Link: https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
> ---
> Sashiko reported this in [1], Jakub pointed out the same race in [2],
> and I also mentioned it in [3].
> 
> I reproduced the race with pktgen flooding one end of a veth pair while
> an XDP program was attached and detached on the other end 3000 times.
> The program reads rxq->dev through bpf_cast_to_kern_ctx() and counts the
> NULLs. It saw rxq->dev == NULL in 83 of 23.8 million runs without this
> patch, and in none of 12.5 million runs with it. Tested on net at
> 08d0d57c8b4e in an arm64 VM.
> 
> On net at d7f2d9b6c7d0, which has the same veth.c, and on 6.12 and 6.18,
> a program that reads ctx->ingress_ifindex crashes the kernel with a NULL
> pointer dereference. With this patch, the same test runs without a
> crash.
> 
> There is no selftest, as hitting the race needs a packet flood.
> 
> Naman Gulati's pending patch [4] changes the same veth_gro_requested()
> check. The two patches apply in either order with git am -3. With [4]
> alone, the test above still saw rxq->dev == NULL in 406 of 10.8 million
> runs.
> 
> In net-next, commit 774a5a756d20 ("veth: refactor NAPI enable paths")
> removed the last argument of the veth_disable_xdp_range() call after
> that check, so this patch does not apply there as is. git am -3 and the
> merge of net into net-next resolve it.
> 
> [1] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
> [2] https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
> [3] https://lore.kernel.org/all/20261105143356.17062-1-tianyi@cloudflare.com/
> [4] https://lore.kernel.org/all/20261210010619.2951903-1-namangulati@google.com/

Reviewed-by: Simon Horman <horms@kernel.org>

