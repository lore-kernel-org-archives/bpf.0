Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512516;
	b=JlbRDq7G/xBFjPolp94uMcLWXpLxJNXNctdwOLbgEbZD1Q8rD3h7l/GanVH65Xt5jKqK
	 IjpKOO7wrQOUke5MKc+YBBFyWVIWesBxyLRaXstcw7Fl29Q8OpQihTeaFLh6yw5uwfpmw
	 CwXLcKB7oOwG33D7BQwvHPbmGrOKXbv2BmQM82EhZblW0Z9SAhCGs3Kx37Xu6yz5z3sI0
	 r2upFf7H/4SCEJT0c25PCZP+RDwVpHcnYu4uimqQ+U/+Xng9pjhfl55f1MrsNPkrIqCUn
	 /ybPZHpTJjusPLZu5Mil2J/VrZmCCSD1JfsBrKopw4CXWgBA/nOscE+pu4kwbhe2m4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kRSBOp6y/ROvHKFDHnld5qxCgQ7U50TL8iqq0MBuhPU=;
	b=GfHzrTxj+m7GiV/K8np3/9gvAsEyUbIQ1GbLgo+KHxCtczcH0HVxOszG3MLk/eykT9Jj
	 nvQ7l7l9FdmQcIrx7DchE7/JiXNlx9IFrkdYl6eNHTGeJX4Rjq1Ko7Ko+jtiqgmWh6adv
	 Uc7OpEYDD/yHyVigyc3k0swfPLE0yaurpFjGfhwY4GpHPx1+djAsFQExQGFWsmYrhgP+0
	 RabhgdZQgbJRX3fQyMVXrwNkmFKtGDjE7cg7vQrIhd1M/57ZS6NBHHgEtgrYHjSL1inEp
	 Oncx7WI01ihJPrb58/wtGHRih4qbmzwdI/zg/RYTjDoR9L1Vb2McYYU/5cbCsG/q7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/I+Focj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBB8606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/I+Focj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36AAC1F000D9;
	Tue, 29 Dec 2026 02:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512516;
	bh=kRSBOp6y/ROvHKFDHnld5qxCgQ7U50TL8iqq0MBuhPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/I+Focj+KHzB6RjQ6JjQGN9iIgxpSjUj238bdsmuMb9Wuk5JBPVXrOhXyvyt4w5Q
	 bZHyxyJHekC7xhCbxoQ+VuF/cA230jpmAQTGaMDBs4DSGX/EBjO4/EeDy1YLa8/24L
	 hC+/GQt+y0UNyqkUu4axz9tilOnolVva/dajziWSE1ilbFJfzpxSqkHgOhJNTJMkbs
	 WaY0rkiQw6v5DqaEFo4DjLzeFHQl2OB6+8A+LDeOcuUs+54JTxY+CZacaA2f6mH57O
	 G8b31S/zxjR/fvTvTm266czElQWk/HN7UEa+DeYrRdU57lDXrX7AbgKmPsnsEA6GFZ
	 4EvykqkDRZPvg==
Message-ID: <sashiko-outbox-291108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 1/5] net: update complete checksums in
 inet_proto_csum_replace*()
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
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
Date: Tue, 29 Dec 2026 02:48:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: skb_csum_is_seed() misclassifies nested complete
  checksums before csum_start
- [Medium] net: skb_csum_is_seed() misses outer UDP seeds on
  non-CHECKSUM_PARTIAL GSO skbs
- [Low] net: skb_csum_is_seed() loads skb_shinfo()->gso_type before
  cheap pointer checks
--

commit e9049e5a2d9711f17c07df0181bb7f14dc8e6920
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

net: update complete checksums in inet_proto_csum_replace*()

This commit adds skb_csum_is_seed() to identify checksum fields that hold
a pseudo-header seed under CHECKSUM_PARTIAL, and updates
inet_proto_csum_replace4(), inet_proto_csum_replace16(), and
inet_proto_csum_replace_by_diff() to update all other checksum fields in
place as complete checksums.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..23d1675b1e35e 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -3265,6 +3265,45 @@ static inline unsigned char *skb_checksum_start(co=
nst struct sk_buff *skb)
>  	return skb->head + skb->csum_start;
>  }
> =20
[ ... ]
> +static inline bool skb_csum_is_seed(const __sum16 *sum,
> +				    const struct sk_buff *skb)
> +{
> +	unsigned char *target =3D skb_checksum_start(skb) + skb->csum_offset;
> +	unsigned int gso_type =3D skb_shinfo(skb)->gso_type;
> +
> +	if (skb->ip_summed !=3D CHECKSUM_PARTIAL)
> +		return false;

[Severity: Medium]
Can an outer UDP tunnel header hold a pseudo-header seed even when
skb->ip_summed is not CHECKSUM_PARTIAL?

When fraglist GRO aggregates a UDP-encapsulated flow, udp4_gro_complete()
writes a pseudo-header seed into outer uh->check and sets
SKB_GSO_UDP_TUNNEL_CSUM, while inner tcp4_gro_complete() sets
SKB_GSO_FRAGLIST and leaves skb->ip_summed as CHECKSUM_UNNECESSARY.

On egress, __skb_udp_tunnel_segment() still consumes outer uh->check as a
seed regardless of skb->ip_summed.  Because both skb_csum_is_seed() and
inet_proto_csum_replace*() treat ip_summed !=3D CHECKSUM_PARTIAL as complet=
e,
rewriting the outer IP or port corrupts the checksum and drops the packets.

> +
> +	if (sum =3D=3D (const __sum16 *)target)
> +		return true;
> +
> +	return (gso_type & (SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) =3D=3D
> +		SKB_GSO_UDP_TUNNEL_CSUM &&
> +	       sum < (const __sum16 *)skb_checksum_start(skb);
> +}

[Severity: Medium]
Does checking sum < (const __sum16 *)skb_checksum_start(skb) misclassify
complete checksums in nested tunnels?

After partial GSO segmentation, __skb_udp_tunnel_segment() turns the inner
tunnel UDP checksum into a complete checksum and sets SKB_GSO_PARTIAL.
vxlan_build_skb() then clears SKB_GSO_PARTIAL via
udp_tunnel_handle_partial() and sets SKB_GSO_UDP_TUNNEL_CSUM.

Both the outermost UDP seed and the middle complete checksum now lie before
csum_start.  Updating that middle checksum via bpf_l4_csum_replace() ->
inet_proto_csum_replace*() then treats it as a seed, corrupting or dropping
the update so the peer drops the packet.

[Severity: Low]
Should the skb_shinfo(skb)->gso_type load be deferred until after the
pointer comparisons?

gso_type is read before the ip_summed and sum =3D=3D target checks, and tes=
ted
before sum < skb_checksum_start(skb) in the return expression.  That pulls
the cold skb_shared_info cacheline on CHECKSUM_PARTIAL hot paths where
sum >=3D csum_start (and on sum =3D=3D target under KASAN/KCSAN).

Checking ip_summed, sum =3D=3D target, and sum < start before reading
skb_shinfo(skb)->gso_type avoids touching skb_shared_info on those paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228024749.1312=
869-1-lvjunyu@cmss.chinamobile.com?part=3D1
