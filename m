Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620058;
	b=Eyl2D/J+aXYuLyNwaAi2TJxlyWqB+l67SntWl+AHM8NL+3UpKY8m0JqeedFlcOsLVJ1I
	 1b8j3/9WYGL8uiHO0+vFukHg6HIuRisq0YpTa1BGnSQvRnjFYNgV7gcPCq/G5BD5fy+Rr
	 2+pTTMflKZKQv4sTV7QKims75yeqgp/R6xeRZ2blzJHNl2XtEyn8golNEpyuCftl5jxFv
	 MYG5Hh0TLl4cFIV1i02TLxPDzkhDdsHqju4bNLmhE3SYefBPv497q2TlCCIl5w24AnYT/
	 WMeypZ9R9syUoQsgWo5u2UlMFKNPpiFwpJU/GqzmzmYUAP8FuX4DNBtEAp2EIa11UBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KjbBltYZR56T9UQeV8A7QhHYY086VbY38Cn+36Ix4IM=;
	b=3bAEz7MPRnCiuwVA4It27q4wLvsxzqjlRJ519q5P7wHKnTaOQIpQemXOSb589XTtp5++
	 jbCpOV/Fy2T1+A7/dEV2tJhQW71UFP1qsANtZPgWz6ibU9IiJVnQsD0pV+/QqjBfAudny
	 JFtJU3TymkRmQ8k5sOt6Es4qoqBQJUcROdyD1Oa+FgFiSayv9IbU+T2kSpUdvXvPIAL/i
	 Xkzk841dkEb6/I8HNliAD8BtUDVPP794CwRNLHJCXOM9rKWqSWn816LxCY/iya8nzWP2G
	 ozE/FN/4nJ//PVH0EEeDO0g5E7Ljju2GI4fWT0Z0ZRiI9WGorna9gex+pzPXl/QM/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg9rpVKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B17606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 18:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg9rpVKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3D91F000D9;
	Fri, 18 Dec 2026 18:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620057;
	bh=KjbBltYZR56T9UQeV8A7QhHYY086VbY38Cn+36Ix4IM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Zg9rpVKUrY5jmLgr0eowadniZmgMWNCH7dcwxy926Cku1II8G/N7DEiF6c1Q7/ajH
	 uxA4pJi6gAvful1y6ZjypFDdx9p6AqLrSOSIJ1Sctb1vVf+ktYFfK97V5YBpksDWBq
	 4q4y+1uywYhCIFiJpv2cjG/4w51cS/iWMOR6YzB0UFpCEvqNabdbZgBTBaTk1xb46n
	 Wb6K//upoT6HyPy7m2XrCk+SbK5Rs1c2PSLgk7qJmsgpPkz6Mj6uj2B0LADdxOKohi
	 i2o6gYh/l5AsM//4PGZ/qzFdXa5M5v12LonNgzIxzc4lFCvwuElef3jdAxwECaI7tL
	 bLTLcJ2Z+6G/Q==
Message-ID: <sashiko-outbox-278456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/3] selftests/bpf: lwt_ip_encap: cover IPIP
 and a forwarded tunnel packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, bpf@vger.kernel.org
In-Reply-To: <20261218184532.1340667-4-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
 <20261218184532.1340667-4-julius@bairaktaris.de>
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
Date: Fri, 18 Dec 2026 18:54:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: test_lwt_ip_encap_tunnel() disables GRE GSO on
  veth3 not veth7
- [Low] selftests/bpf: multi-line comment style violation in
  configure_ns3()
--

commit 5b3a87dfd38dce487176e5ab0ee638b9d5de5eea
Author: Julius Bairaktaris <julius@bairaktaris.de>

selftests/bpf: lwt_ip_encap: cover IPIP and a forwarded tunnel packet

This commit adds an encap_ipip BPF program with egress/ingress subtests
and a new test_lwt_ip_encap_tunnel() test that forwards IPIP tunnel TCP
GSO packets through an LWT xmit GRE encapsulation route.

> diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c b/tool=
s/testing/selftests/bpf/prog_tests/lwt_ip_encap.c
> index 5c5560d45c5b4..88e6fee4cd204 100644
> --- a/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c
> +++ b/tools/testing/selftests/bpf/prog_tests/lwt_ip_encap.c

[ ... ]

> @@ -318,6 +320,16 @@ static int configure_ns3(const char *ns3)
>  	SYS(fail, "ip link set gre6_dev up");
>  	SYS(fail, "ip a add %s dev gre6_dev", IP6_ADDR_GRE);
> =20
> +	/* Configure IPIP and SIT devices for the IPv4 and IPv6 packets that
> +	 * encap_ipip sends to IP4_ADDR_GRE
> +	 */

[Severity: Low]
BPF code uses the modern multi-line comment style with the opening /* on
its own line, even in tools/testing/selftests/bpf/.  Should this comment
start on the next line?

[ ... ]

> +void test_lwt_ip_encap_tunnel(void)
> +{

[ ... ]

> +	/* NS2 reaches the tunnel end in NS3 only through the GRE encap */
> +	SYS(out, "ip netns exec %s ethtool -K %s tx-gre-segmentation off",
> +	    ns2, "veth3");
> +	SYS(out, "ip -n %s route del %s/32 dev veth3", ns2, IP4_ADDR_DST);
> +	SYS(out, "ip -n %s route add %s encap bpf xmit obj %s sec %s dev veth3",
> +	    ns2, IP4_ADDR_DST, BPF_FILE, "encap_gre");

[Severity: Medium]
Should tx-gre-segmentation be disabled on veth7 instead of veth3?

encap_gre pushes a GRE header destined for IP4_ADDR_GRE and returns
BPF_LWT_REROUTE, so bpf_lwt_xmit_reroute() replaces the veth3 dst with
the IP4_ADDR_GRE route installed by setup_network(), which egresses
veth7.

Because veth7 still has NETIF_F_GSO_GRE enabled via VETH_FEATURES,
tcp_gso_segment() sees skb_gso_ok() as true and skips software
segmentation in skb_segment().  As a result, the test passes without
exercising the software GSO segmentation path it intends to cover.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218184532.1340=
667-1-julius@bairaktaris.de?part=3D3
