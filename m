Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529000;
	b=pxa6T5C6iJX+bv3vY/IwwEQGXvC5LJsiUd/Sg+i4EEgItS0gFeqWhVcX4GdrlWz9zGct
	 G7fvMVVugozKTZQnPdwliULWOqx9A1y8dvWEcrF3YUAMGol8UdtzXVZ7l4uXBVx+kUbOx
	 uYZlonjWjr2oOtPheDUI4t2gsnIprL6oH2AJiyfK5mQLPBXUpFKQaVT8UE+o3rq1nIDNt
	 4P8s0SCalVMlhuLaojCs3WsHk8wTsD3eHNXZjbCqadzroVJ5YSFvWHYXUmHUP90VCXrQd
	 hpxNfz86jH9oroJ4ek/7auV8PsD63MpfAqp8EfC2pGPNzlhJQh4L+bEoRoZgYhQseBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aD72/cdyn7/NmhLHYfmEYWxp7ziAJvK8gfrPMoq4oUU=;
	b=M/4UjUEJPnzpz1RjfA1/kpBZUSm2xf0bbG9qQCuSqvdHVyHI6INboA3Lpomy0HMGtkoN
	 OAF9UK4z9FLXGY9gBOIalNW6XiC8/pWOplGI4L1AAfD7v7Q5qHqNHFj0uF0l75noNZ/A+
	 tmzIk7EZgYzfllXAbOUfv7L1JcmzTjm8PAa0QxdPPJDQtcCI8vI6v9AFAT5OUZYrCAuyH
	 fWDeIfaVbXgmwj9hMMGujvT1hhNIAn9JoC/ldIL0G/XxowNA3ImfxwPy9OnsM7aYkqtwC
	 4s+ZPr4p9ygm6XErVzEZhA8/yPIHJRzPwYiLEs0z7T9Kh4bAt1IkZUH7DWnoqVhu4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT4pNmqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D46606A32F
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT4pNmqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32FA1F000D9;
	Thu, 17 Dec 2026 17:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529000;
	bh=aD72/cdyn7/NmhLHYfmEYWxp7ziAJvK8gfrPMoq4oUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jT4pNmqSo0g1vTj431svV0/0zoMSb+WU5TcXvOf7qUiEo7BY0UXjvu7HhsVVpmX48
	 C/QC7fhMfuHOBKEdv5kr3zGEB0vX5RIXmftswG2WCGzgclLTF1rMfVMLm4znShzirt
	 5Sz245mG9h0/PVuXaoO+hkLqSNzipbZMc515KppzpwmZR3TZgl11XXYSzrT/NRK3ZE
	 +TLI0aCt/Ur1Iqh1d4VtctuNQsKcapv2iGqAlMBsQMpPtKQn6AtNTbhKWoJpZK4EJx
	 jVO8A4/ql6LbWECaSAAITi5OwcG4fizE4u8E6oQUQdCVsRg4kDuWRoYYu0ZD+A2r8v
	 7bBafEM14RrdQ==
Message-ID: <sashiko-outbox-275789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/6] bpf: tcp: Prefetch sk storage cache[]
 before TCP transmit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-sk_storage_prefetch-v2-4-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-4-20d342ea2f4f@meta.com>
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
Date: Thu, 17 Dec 2026 17:36:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: prefetchw() on read-mostly cache[] in
  bpf_sk_storage_prefetch_cache()
--

commit 4d29f2e5e4ed05dff81e4c941b3adafbc9f8c485
Author: Mykyta Yatsenko <yatsenko@meta.com>

bpf: tcp: Prefetch sk storage cache[] before TCP transmit

This commit adds bpf_sk_storage_prefetch_cache(), gated by a static key
updated from delayed work when sk storage maps are allocated or freed,
and calls it from tcp_sendmsg_locked() and __tcp_transmit_skb() to
prefetch sk_bpf_storage->cache[] before TCP transmit.

Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
Link: https://github.com/llvm/llvm-project/pull/248194

> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
> index 2926f1f00d656..c97cbc299bbb2 100644
> --- a/include/net/bpf_sk_storage.h
> +++ b/include/net/bpf_sk_storage.h

[ ... ]

> @@ -29,6 +31,29 @@ struct sk_buff;
>  struct nlattr;
> =20
>  #ifdef CONFIG_BPF_SYSCALL
> +DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
> +
> +/*
> + * Prefetch cache[] of the storage of sk before a TCP transmit, so that =
an
> + * egress program does not wait for it. There is no RCU read lock: the s=
torage
> + * can be freed at any time, so only prefetch it and never load from it.
> + * On x86-64, clang emits no instruction for prefetch(), so use prefetch=
w().
> + */
> +static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
> +{
> +	const void *storage;
> +
> +	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
> +		return;
> +	storage =3D rcu_access_pointer(sk->sk_bpf_storage);
> +	if (!storage)
> +		return;
> +	/* cache[] is at the start of the storage: one or two cache lines */
> +	prefetchw(storage);
> +	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
> +		prefetchw(storage + SMP_CACHE_BYTES);
> +}

[Severity: Medium]
Can prefetchw() on sk_bpf_storage->cache[] cause unnecessary cache-line
invalidations across CPUs?

bpf_local_storage_lookup() only reads local_storage->cache[], so those
lines normally stay Shared across CPUs.  On x86-64 CPUs with
X86_FEATURE_3DNOWPREFETCH, prefetchw() requests exclusive ownership and
invalidates Shared copies held by other cores.

On multi-core TCP flows where RX softirq runs on a different CPU than
sendmsg(), tcp_v4_rcv() -> tcp_filter() reads storage->cache[]
concurrently with TX prefetchw() calls in tcp_sendmsg_locked() and
__tcp_transmit_skb(), turning Shared hits into coherency misses.

Using prefetchw() in generic code also forces non-x86 architectures such
as arm64 to emit store-intent prfm pstl1keep, even though arm64
prefetch() already uses read-shared inline assembly (prfm pldl1keep) and
is unaffected by the x86-64 clang -mno-sse issue.

Fixing read-intent prefetch() for x86-64 or adding a read-intent
prefetch helper would avoid penalizing both shared readers on x86-64 and
non-x86 architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sk_storage=
_prefetch-v2-0-20d342ea2f4f@meta.com?part=3D4
