Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512517;
	b=VasHblyPCU2NdrJ2RT1kmXR0AfYnXMSh8k7PBcMrNJ9tz5FBSNtF5jihssdQK9BkKKvW
	 AatjXX2C03HC31sd4D2tiOyNX5+34PTainzEPM+oN55YZUM2G6fIpgvbpXBNNDy8qOFfO
	 1YCzQd+er/YKUSpMESMry3kq1CPW/z5W6uGIX9IXHvp0KGx1evd/44+Q7uP0uY7hmYfUj
	 6hgI0qQrCYlUklImbDoRANP5f0nS2qy7x8YVgAEi4+nc67hHSIZOvqljc8LIB1S44OZsu
	 /kggRi+GyxYBlScG3VWEturkDunmU8z6uw7HxC2yyhSr+cv5Ru/9c7w6BumnhwyvpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1FZBKliiJL3765A6rgHdb9FvC9HO9LsdPORbU0NZvlU=;
	b=g2xgwoRO1ihB3zV7Z0T7rF5XnM4+W3TCoTg5eCvGFmPxtDasjs2EiALnGVVIsCJZY6SE
	 M4P5kdGwiBo+YMNOyOhJroyTPLNDXnmmkaO9fMIRPZwUC9dt15AEV29xjLvdVacUsZHzD
	 6cOPZ734/5pdzoUOoziaNSz7/mu1MUNkdqzM0iqShn41g7WhwFPVKqYztMuzjdYpOTvg5
	 VR4n13tPDG0B+GGu4JfPiwjyw+1mFTrXlQrBoilLgslpq68W5phTlM81O8WcU181qhYQI
	 m4oTccfdnPw40G9k3oE85euXM7LF87OdiMeL1drWriqKrPWaZBJtXUkGSLbUsFmXdFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=co1Z7W46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351FA606A685
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=co1Z7W46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE631F000D9;
	Tue, 29 Dec 2026 02:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512516;
	bh=1FZBKliiJL3765A6rgHdb9FvC9HO9LsdPORbU0NZvlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=co1Z7W46KZ7Ln9T2nRCFCvd3+05EqOlvmHd2tWEAUVsvdwFpho/0F04CpyKdHyLuy
	 rnfrE0AhQV+5sYDG/0thi8ANoHqGfEwMpLcEYSKRafepPVdFACh/KvXJq99fXJ1r1S
	 ayCLyTU6ZDKgHOhVkTdCcIrPafPW3acTzlINWbIB4m98S0NnC4Q8vqQ7AsubsXGXXd
	 OjlcYAhlxFVfDKYWiVyFC+Qhy8iqFdrAeHegYyy5KSn7ckRZ6wR4GgAtCIf2+hgvSM
	 e++wRaDLPRF+6gwsQ4V64ZYV9qXp+unozK/EwgdezTSj9CJuz8J2sGns3WEbcKJZF6
	 PGACqeKad39SA==
Message-ID: <sashiko-outbox-291110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum
 alone under CHECKSUM_PARTIAL
Reply-To: sashiko-reviews@lists.linux.dev
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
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
Date: Tue, 29 Dec 2026 02:48:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] netfilter: nf_nat_mangle_udp_packet() missed in
  skb_csum_is_seed() fix
- [Low] net: commit message misstates pre-patch behavior for pseudohdr
  true sites
- [Low] net: skb_csum_is_seed() eagerly loads skb_shinfo()->gso_type on
  hot paths
--

commit 7a722d10891853e3bddb70fe0e8e898cf4dbb2ca
Author: lvjunyu <lvjunyu@cmss.chinamobile.com>

net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL

This commit replaces skb->ip_summed =3D=3D CHECKSUM_PARTIAL with
skb_csum_is_seed() when guarding UDP checksum updates in ILA, the netfilter
flowtable, Open vSwitch, and tc act_nat so disabled zero UDP checksums are
not overwritten.

> Before the previous patch the update
> itself was skipped for a zero field and only the 0xffff remained; now
> the delta is written into the field.

[Severity: Low]
Is this description accurate for the pseudohdr =3D=3D true call sites?

Before commit "net: update complete checksums in inet_proto_csum_replace*()=
",
inet_proto_csum_replace4(), inet_proto_csum_replace16(), and
inet_proto_csum_replace_by_diff() all wrote ~csum_fold(...) unconditionally
under CHECKSUM_PARTIAL when pseudohdr was true, without skipping a zero
field.  Six of the seven updated call sites pass pseudohdr =3D true, so only
nf_flow_nat_port_udp() previously skipped the update and left 0xffff.

[ ... ]

> The other in-tree callers that rewrite a UDP checksum already leave a
> zero field alone: nf_nat, the UDP GSO segmentation, nft_payload and
> set_tp_port() in openvswitch.

[Severity: Medium]
Does nf_nat_mangle_udp_packet() still overwrite a disabled zero UDP checksum
under CHECKSUM_PARTIAL?

net/netfilter/nf_nat_helper.c:nf_nat_mangle_udp_packet() {
    ...
	if (!udph->check && skb->ip_summed !=3D CHECKSUM_PARTIAL)
		return true;

	nf_nat_csum_recalc(skb, nf_ct_l3num(ct), IPPROTO_UDP,
			   udph, &udph->check, datalen, oldlen);
    ...
}

When a CHECKSUM_PARTIAL packet has a disabled outer UDP checksum and a
different offload target, a length-changing mangle (such as from nf_nat_sip)
calls nf_nat_csum_recalc() -> nf_nat_ipv4_csum_recalc() /
nf_nat_ipv6_csum_recalc() -> inet_proto_csum_replace2(), writing a non-zero
delta into udph->check so the peer drops the packet.  Should
nf_nat_mangle_udp_packet() check !skb_csum_is_seed(&udph->check, skb)
instead of skb->ip_summed !=3D CHECKSUM_PARTIAL, and the commit message be
updated to match?

[ ... ]

> diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_tab=
le_ip.c
> index f120de02e6f5b..d734bb40234ca 100644
> --- a/net/netfilter/nf_flow_table_ip.c
> +++ b/net/netfilter/nf_flow_table_ip.c
> @@ -58,7 +58,7 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, uns=
igned int thoff,
>  	struct udphdr *udph;
> =20
>  	udph =3D (void *)(skb_network_header(skb) + thoff);
> -	if (udph->check || skb->ip_summed =3D=3D CHECKSUM_PARTIAL) {
> +	if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
>  		inet_proto_csum_replace4(&udph->check, skb, addr,
>  					 new_addr, true);
>  		if (!udph->check)

[Severity: Low]
Can skb_csum_is_seed() cause an avoidable skb_shinfo(skb) cacheline load on
these per-packet UDP paths?

include/linux/skbuff.h:skb_csum_is_seed() {
	unsigned char *target =3D skb_checksum_start(skb) + skb->csum_offset;
	unsigned int gso_type =3D skb_shinfo(skb)->gso_type;

	if (skb->ip_summed !=3D CHECKSUM_PARTIAL)
		return false;

	if (sum =3D=3D (const __sum16 *)target)
		return true;

	return (gso_type & (SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) =3D=3D
		SKB_GSO_UDP_TUNNEL_CSUM &&
	       sum < (const __sum16 *)skb_checksum_start(skb);
}

skb_csum_is_seed() reads skb->csum_start/csum_offset (which alias skb->csum
when ip_summed !=3D CHECKSUM_PARTIAL) and skb_shinfo(skb)->gso_type before
checking skb->ip_summed, and tests gso_type before the cheaper
sum < skb_checksum_start(skb) comparison.  This touches the cold
skb_shared_info cacheline for CHECKSUM_PARTIAL packets when
sum >=3D skb_checksum_start(skb) (and under CONFIG_KASAN/CONFIG_KCSAN on ev=
ery
zero-checksum UDP packet).  Checking ip_summed and sum < start before
loading skb_shinfo(skb)->gso_type would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228024749.1312=
869-1-lvjunyu@cmss.chinamobile.com?part=3D3
