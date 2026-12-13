Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128976;
	b=LtngNUraUwOnJs/+NWg/xZfGxXG/6eRMkQrinIuvpmfnswH9pVWSnIH8OzI/zNUZNeEr
	 rnF08J/YZdLsIMZ9cr17yT7aYoKqVShhlylcKIP0282wVZJaGUmwHG2bFz7G5eSE/nCJI
	 3FYZKVo3qeWvIAqJJ7Hz9BcTtD9Sl+dOdK0mDAFyhLIesRO/Cz0KWnGeitge0nEPwCLC5
	 oXYCoJSXwJNu4vjcnFfsD/0TM0e9BljzqzX2sdvP7JXtVQ0Rp/ORYFlphFT2EGtf2goLD
	 Ky5891JJAP9BtlvtYD1sck5WMU8aBynpiBsVWhRv2qCXfM7jTkmuBRg+Uh+qQIFJRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GELbklQTRvhJpbkmNK4NS/i5CoXFBAuE2WUASeo5isI=;
	b=Y3BpRH0IThQxTdlWVzRDeiI+X3SP6LCrCzPgSKxBrPwOdIFscrsJlwONMxaTKRAFm5UW
	 FZal4kIrlm3HEhH0SkfTHjbcRjv7RAPJE75muH1CAu/8kPCvbr3Hahg8oxQEOXKBf5mbn
	 ME2bq/MC02TFohfL33wpFkcLsBP85JBd+BSRTNRjQ+IP7WKlq7gbwsdpvpPL3G4maafCC
	 fJgg7QBLvM0n4aDLTvEm06OoQw4M8SQbTk/IqsfxBzDVUBjLdqZwjiPsi+W65ZoZV8/KK
	 KkQ3ImXu4fAfKCtCwVO61+YwF5NjuOH8fTK/uumDGcXYEiiLXOYSpaCnqfjsUVAjNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz3LiB6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B427606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 02:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz3LiB6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304CC1F00936;
	Sun, 13 Dec 2026 02:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128976;
	bh=GELbklQTRvhJpbkmNK4NS/i5CoXFBAuE2WUASeo5isI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mz3LiB6ngTi1i/eJMZ4RFFgG7PXTnabZgXZ16eV3AiChJA6LjMYz/4LsaqhuVGwzv
	 v7ZPA2Fxt/G8jxqToiUorKgMQWO1IQFn6tBn9C+gF4espp5FDYpa6tESXywEZll75M
	 XUp9MzB+Sz35uoRXmdFWnFOnx16ZK4yrG429eouaNXOR+x3yK1Gur5MwET6JXbW1Z+
	 ddnlLm3oYJc62ahOHtRjLu4PGFkM4swq5XOkcI1lCWXxMxAgakF9xRL6j+jeijlYtJ
	 OALYjwZxn0/KrfVUPdj7d3CR1LAwzdZI+qd1Oy1WDR34TgkBTgDu8hMrGkKVI70EuN
	 dRs28PYci2zhA==
Message-ID: <sashiko-outbox-266225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 4/9] inet: frag: reject fragments with mismatched
 readability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
References: <cover.1797037761.git.tavip@google.com>
 <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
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
Date: Sun, 13 Dec 2026 02:29:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] inet: inet_frag_queue_insert() drops mixed-readability zcrx
  TCP fragments
--

commit 1ed85ace05a47eb1e82842a805a5c35810aba5b9
Author: Octavian Purdila <tavip@google.com>

inet: frag: reject fragments with mismatched readability

This patch rejects IP fragments in inet_frag_queue_insert() when their
readability differs from fragments already in the queue, and propagates
head->unreadable to the wrapper clone allocated in inet_frag_reasm_prepare(=
).

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..caf07cf1a411c 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q=
, struct sk_buff *skb,
>  {
>  	struct sk_buff *last =3D q->fragments_tail;
> =20
> -	/* The reassembled skb keeps the first fragment's secpath. */
> -	if (last && !secpath_equal(last, skb))
> -		return IPFRAG_MIXED_SECPATH;
> +	/* The reassembled skb keeps the first fragment's secpath and
> +	 * readability state.
> +	 */
> +	if (last) {
> +		if (!secpath_equal(last, skb))
> +			return IPFRAG_MIXED_SECPATH;
> +		if (skb_frags_readable(last) !=3D skb_frags_readable(skb))
> +			return IPFRAG_MIXED_READABILITY;
> +	}

[Severity: Medium]
As reported by Mina Almasry on v1 [1], can this regress io_uring zcrx for
fragmented TCP datagrams?

On CHECKSUM_COMPLETE-capable zcrx drivers such as fbnic, fbnic_enable_rcq()
clamps the header split threshold to 256 bytes.  A fragmented TCP datagram
then produces a large unreadable initial fragment and a small readable
trailing fragment.

Previously, reassembly chained the trailing fragment onto head->frag_list a=
nd
io_zcrx_recv_skb() walked frag_list, falling back to io_zcrx_copy_frag() for
readable frags in io_zcrx_recv_frag().

Returning IPFRAG_MIXED_READABILITY causes ip_frag_queue() and ip6_frag_queu=
e()
to kill the fragment queue and drop the datagram along with every identical
TCP retransmission, stalling affected zcrx connections.

Propagating head->unreadable |=3D fp->unreadable in inet_frag_reasm_finish()
alongside the inet_frag_reasm_prepare() change would keep
skb_frags_readable(head) accurate for core skb helpers without dropping
mixed-readability zcrx fragments.

[1] https://lore.kernel.org/r/CAHS8izPw=3DqOtHNvWQAA=3D2KwmaB97y4VmKhcMmyrr=
_3-hCA9=3D4A@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797037761.gi=
t.tavip@google.com?part=3D4
