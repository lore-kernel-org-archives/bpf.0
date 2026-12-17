Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529240;
	b=LP9bUJmxgC085HMmA6g132d2e9SiJI96QBV0tZDoaLIhV7Qgkx7Te/58cyGNIfAZtVlb
	 LT53pX3DT3qDwPF4Oz4KWoLQNL5yxQpOMOgZye9bQ2Zn3CW/Hr15Jhgf0ZheSdvG8sfKm
	 FQzvbyJ9AlHMdymTv05SdU3iLGdy5+j+NrQDOQ/R5X954NyfKS9KyhIgsYgiM3UIy0pEQ
	 IPEyU0la7kAd6OvhIun3OqphUdEJnoNW4ULLAuRbDSGshptvRAy3yCV1MaahoAuyNEGFC
	 kyFbfJ5JOMimZ8s9gkNqBj0ZZx2aN4M9LPAhsIEBuJiW0jvfjQStSLPWft/G1ul366w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=buwyPP1F777kWPH+0R4YXmpiqUrKXZWLPP5bo3GjzQ0=;
	b=eVMJT6U+LeCUycw+s6T1NTcIrlWfiAcmfxwf55bvJbEnXFSapa7y+mYwxyKN2ySGAXGN
	 V9+M0JHjPE92mzqOw4P/WxcGEoXqJpRXvVYGZIw3a8BrPDNQdipj8ZukfWcbadBZFpF7/
	 F6D4CJaEUxuf4NFF3qnUkDnPN7UHo0O9YegbIADA2nElXWVV5G3pWU03FZ+t1Xern4x9t
	 V0dYPlN3m97mmNpPTV4X5LBoVbeXMdELD7duGn71Wo9X44JsSnBllVyttMBEoe5GZV5wI
	 XKhDeBhcpyDJ7H8oJV9AVQq8kwDHFvHCdxpPbO0s/B+MIljURLKMGqoZw6Zk9UcrzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bVcn/GT1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8CD606A688
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVcn/GT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A23C1F000D9;
	Thu, 17 Dec 2026 17:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529240;
	bh=buwyPP1F777kWPH+0R4YXmpiqUrKXZWLPP5bo3GjzQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVcn/GT18mynsmkFAOPUPwgclMSvMj9gz5N8WBg8XraHzGwGhQZm6BAjM0EL9Dr+I
	 I6TZaips89ABxV2YdJzOmGmxymnmt6VGpH0CBW/ajGSmez23p0rAz0kYzrhCN1c8tG
	 gLSgPQvekiu7RN2Dd3OuxChri/DUiU7TYbyqbX+MIlnTf6kABtJz6BX43cd/d0eaVI
	 KEljuQueenyTWpNMKueqJ6BF2FZMfPXFTXIyjRuVpmTZySgATyq8JsGkFjqUDZmb1T
	 cvl6XXV/5luL9r5dOtZXEXfAiyLYZKHkr0Wx7JcVZXmI2v+rN+Nlq2zOefF2NuUuos
	 jaSBVSlluypPg==
Message-ID: <sashiko-outbox-275796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 5/6] bpf: tcp: Prefetch values of hot sk
 storage maps before transmit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
 <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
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
Date: Thu, 17 Dec 2026 17:40:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: RFO prefetchw() in TCP sk_storage prefetch hooks bounces
  shared lines
- [Medium] bpf: unfiltered sk_storage marking adds per-TX overhead for
  non-egress progs
--

commit 703e34748a6b72167d861da9d8f09b0969bedf3d
Author: Mykyta Yatsenko <yatsenko@meta.com>

bpf: tcp: Prefetch values of hot sk storage maps before transmit

This commit tracks per-CPU sk_storage cache[] slots accessed by
bpf_sk_storage_get() and prefetches the corresponding storage elements in
__tcp_transmit_skb() before ->queue_xmit(), clearing the per-CPU marks
every 256 transmits.

Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/

> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> index 875fff681869e..a98445e191e7f 100644
> --- a/net/core/bpf_sk_storage.c
> +++ b/net/core/bpf_sk_storage.c
> @@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *=
work)

[ ... ]

> +/* As in a lookup, the RCU read lock keeps the storage and the elements =
*/
> +void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long ho=
t)
> +{
> +	struct bpf_local_storage_data *sdata;
> +	struct bpf_local_storage *storage;
> +	int i;
> +
> +	guard(rcu)();
> +	storage =3D rcu_dereference(sk->sk_bpf_storage);
> +	if (!storage)
> +		return;
> +	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
> +		sdata =3D rcu_dereference(storage->cache[i]);
> +		if (sdata)
> +			prefetchw(sdata);
> +	}
> +}

[Severity: Medium]
Can prefetchw() here cause cross-CPU cacheline bouncing on read-only or
RX-only sk_storage elements?

On x86-64 with X86_FEATURE_3DNOWPREFETCH and on arm64 (prfm pstl1keep),
prefetchw() issues a write-intent RFO that invalidates shared copies on
other CPUs.  The same applies to prefetchw() on storage->cache[] in
bpf_sk_storage_prefetch_cache(), which is read-only in steady state.

In full-duplex multi-core TCP workloads where RX and TX run on different
CPUs, every TCP transmit steals exclusive ownership of these cachelines
from the RX CPU, defeating the prefetch and adding coherency traffic even
for maps that egress programs never modify or never read.

[ ... ]

> @@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map,=
 struct sock *, sk,
>  	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
>  		return (unsigned long)NULL;
> =20
> +	bpf_sk_storage_xmit_mark(map);
>  	sdata =3D bpf_sk_storage_lookup(sk, map, true);
>  	if (sdata)
>  		return (unsigned long)sdata->data;

[Severity: Medium]
Does unconditionally calling bpf_sk_storage_xmit_mark() from
bpf_sk_storage_get() add per-packet overhead to __tcp_transmit_skb() when
no egress BPF program uses sk_storage?

For example, a sock_ops program called from bpf_skops_write_hdr_opt()
just before bpf_sk_storage_prefetch_values() in __tcp_transmit_skb() keeps
bpf_sk_storage_xmit.seen permanently non-zero on that CPU even when no
egress program runs downstream of ->queue_xmit().

While seen is non-zero, every TCP transmit executes
this_cpu_inc_return(bpf_sk_storage_xmit.round) even on sockets without
sk_bpf_storage.  That disables and re-enables hard IRQs on architectures
using the generic per-CPU fallback (all except x86, arm64, and s390).

When sk_bpf_storage is present, every transmit also makes an out-of-line
call to bpf_sk_storage_prefetch_hot(), enters an RCU read-side critical
section, and synchronously loads storage->cache[i], which stalls transmit
when storage is cold rather than costing just one prefetch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sk_storage=
_prefetch-v2-0-20d342ea2f4f@meta.com?part=3D5
