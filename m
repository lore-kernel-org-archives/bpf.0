Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550841;
	b=rLsxAoO9zp24jJ4xBDFOKM4GHQ1NQ3hfKci+zrqyfWE0FE7uRoU7dOaf68JHbQVXYQuv
	 bNTJWyz0oqhEIGCGVm1prao9jK/TkblGDebXnYrFN1H0wD+VTxbVJmHy8rNTRH/6IVzOi
	 PHoJ9dH/GILbKRQ/HUTg2msxHX3CiE4UgHl+9B/7y/0BZLZTe9++CGzZTJeCY6t2p3hVa
	 tZDFiKOYKXaI7/HQvDspOIa7RfIjTglzwAN/S0oLkMlqwqmufmND7ZSRwIzsu9B2XbyUQ
	 L1l1PsWw5370NnxNXRdMG+MdcJ7Jhy6GTotmUAcLaBKyEJx+qhRbzcvC2zVycAxhEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fBhZFErJ5oGCjmb6+/lhA1BaOYuoSrAmKwBFR8qS6YE=;
	b=v3SZysIumjMO/Fq+L+kipoy5x+VsaKzrNOasQl2wA2k+kMSjE5Ler3q0tF/SBul9K996
	 gjg3F6BVWqSDrM04Z1LpRe8SdD7EfgW5s6FtvDOWpd1vAQHJnax5mMNe+1gENACMP2kJB
	 jRp6qu5KqJfzN4zZqIjBE+GgwxbV4QuhSNVwuVjEcL4V/HqXX6Xe7eydFKscBkWuuArKA
	 STSBxel4rsbWM13DziTgbesieGMFq/JBXGH51wdHRSenvUkDjDVw1/5Mn2bMtXndAIFWW
	 jAdi/V1z8J3Kc+vU8kU2U8dPwmx2lPOuww/0/mqorgCwFJV75/QlE7/7ZoH3xrx5vsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTXqYbPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2522A606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTXqYbPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B13D31F000D9;
	Thu, 17 Dec 2026 23:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550840;
	bh=fBhZFErJ5oGCjmb6+/lhA1BaOYuoSrAmKwBFR8qS6YE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mTXqYbPxJ+rqCh3b1kJqEBEsbYrFsTWMy8aOIFyn/7CBaFM/n1XZCyVm8W75+fILc
	 gYiM1BCrEv0eS5uso8Ag8yZCQo6vM+oHgPIq7Uzv8moA5Ks+/uKmAHbNPLephH1uQt
	 0J0A4nraS3oZITSp54WLdt7Jpg3zScdmS0i3bXSwzRfORTyZN5GAyN1yHy3CFoUsYh
	 RAotxhx1KJemKMQEh9zYGDHyUW5mQok03QxqkcYwKnHzu1jKdhb72IWEHWGABUlm5/
	 8wvKBo7WNrYm7v2OyL9HQUPgbL5fUYdRajpcOW+YvpzyReaQEoAlyt1UI1yuQmKHyd
	 97SfgAfIvLeZg==
Message-ID: <sashiko-outbox-276397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 4/4] selftests: net: veth: test native XDP
 with a kmalloced head
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <0bfdefbc8354c71d6ebe9b1d752215f5f1c29b22.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
 <0bfdefbc8354c71d6ebe9b1d752215f5f1c29b22.1797463846.git.tianyi@cloudflare.com>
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
Date: Thu, 17 Dec 2026 23:40:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: net: veth.sh xdp_pass fails without
  tx_extra_headroom
- [Low] selftests: net: veth.sh ping exit check misses partial packet
  loss
--

commit ca73df38cc0831d3cc52e9d134c12ff6de37d59d
Author: Tianyi Gao <tianyi@cloudflare.com>

selftests: net: veth: test native XDP with a kmalloced head

This commit adds a veth selftest checking that native XDP_PASS does not
copy locally generated skbs via page_pool allocations, and extends the
existing XDP_TX test to verify that sent-back frames are copied.

> diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftest=
s/net/veth.sh
> index a7aa1a677916a..94bb307c806f7 100755
> --- a/tools/testing/selftests/net/veth.sh
> +++ b/tools/testing/selftests/net/veth.sh

[ ... ]

> @@ -482,6 +490,32 @@ ip netns exec $NS_DST ethtool -K veth$DST rx-udp-gro=
-forwarding on
>  chk_gro "        - aggregation with TSO off" 1
>  cleanup
> =20
> +create_ns
> +ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=3D1
> +ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=3D1
> +ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} section xdp
> +# ARP packets get no XDP headroom and are copied, so use static neighbou=
rs
> +mac=3D`ip netns exec $NS_DST cat /sys/class/net/veth$DST/address`
> +ip -n $NS_SRC neigh replace $BM_NET_V4$DST lladdr $mac dev veth$SRC
> +mac=3D`ip netns exec $NS_SRC cat /sys/class/net/veth$SRC/address`
> +ip -n $NS_DST neigh replace $BM_NET_V4$SRC lladdr $mac dev veth$DST
> +ip netns exec $NS_SRC ping -qc 5 -i 0.01 -W 1 $BM_NET_V4$DST >/dev/null
> +rc=3D$?
> +allocs=3D`get_pp_allocs $DST`
> +printf "%-60s" "xdp_pass of locally generated packets"
> +if [ $rc -ne 0 ]; then
> +	echo " fail - ping did not get 5 replies"
> +	ret=3D1

[Severity: Low]
Does checking only ping's exit status miss partial packet loss?

ping with -c 5 exits 0 as soon as at least one reply arrives, so dropping
1 to 4 of the 5 packets on the xdp_pass path still passes despite the
"ping did not get 5 replies" message.  Checking the received count (or
ethtool counters as in the xdp_tx test below) would catch partial drops.

> +elif [ -z "$allocs" ]; then
> +	echo " skip - no page_pool stats"
> +elif [ $allocs -ne 0 ]; then
> +	echo " fail - $allocs copies, expected 0"
> +	ret=3D1

[Severity: Medium]
Will this test always fail with CONFIG_PAGE_POOL_STATS=3Dy because the
tx_extra_headroom prerequisite is not in the tree?

veth_xdp_set() does not update peer->needed_headroom, so locally generated
ping skbs arrive at veth_convert_skb_to_xdp_buff() with only 2 bytes of
headroom and always hit skb_pp_cow_data() before XDP runs, failing the
test under tools/testing/selftests/net/config.

For the same reason, the extended xdp_tx check below passes vacuously
from that pre-XDP headroom copy without exercising veth_xdp_copy_head().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797463846.gi=
t.tianyi@cloudflare.com?part=3D4
