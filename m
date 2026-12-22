Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953448;
	b=lFhpb70WASCQldch1gHK8tylfgZELVh6qivOHL2PfYR7UUVk0BwXrOQQVzAuW5ta00Xf
	 4uE9HWHlx1Kd7wTiU6Eo9Gvl/XqgneSatswYWfYbMiet5bsUG/g6I6vrbc4bd3FGDIgL0
	 UqvLsyoO0RJfnZNtTJzQ+TReYRex/avC9yBt7t+kGUxcGqyFzy55WD10S7EvZF+OH/XYc
	 G2qOXx5fsKIX7QLVGGbjqajAAgOUJeg8JwwAOAtSIx14abA2tfTy8WKIfe6kO4ZyG3h4Q
	 NHSUXPrljP7INqdhoAjEnpH63IxJ1tfl7NNmCkNVygLWqHNNYqZWsHcq+uTE9L/SPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953448;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DuVNZABH5oCJp1Q9ez/kaqsZ+Jgh0+lLjbqyiA/JRTY=;
	b=OcO1NvF0wDh50qpUAtr8iqfhxLNLfOSoWzrc3vIlWopVUuSd0Ty6QpVEJsr/VRQbXAEj
	 hw+MTlrxHQc6fEYLBrEMG/gGOH38ZB6VnSl2HAn7PQ/1VlV9jEPbEZuFY+9FGp1nS0NJW
	 NoDpHCAuR5zNoCT7MeoUwFF5k6dcG6xHdkvd1FrLJ/x27ZhmFOY9a65/KvwNM30qLJ/ze
	 LJYJ8PTtnEG5nraKbLnNLVd9pHRrXatR/m2k7naz4y+hQFD0ocf6YrenAa5ktfLdq9PmF
	 zRVxydr4J8DSeqMbX0AKhQWQJMNQ5GDUy3e+/c5Qy1pzpt3wvNPubOHQ6JdXrfcDCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="bMpUn/Mj";
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED01606A31A;
	Tue, 22 Dec 2026 15:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=bMpUn/Mj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797953443; x=1798212643;
	bh=DuVNZABH5oCJp1Q9ez/kaqsZ+Jgh0+lLjbqyiA/JRTY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bMpUn/MjuSNf5iwnmgx48Jq8B3Y4wGH8gjb/eECx5PXGiEFWBFri6W01oziP0EP+X
	 GoTQn6WzBPOQhc0Edy+SwugQJ7iPn/bm/iKYPikmZd1TvMnJPhaCZbC+ya4uOc0l4G
	 t0/B0cqGFR3OuJsxQTWJ/WnsHWl8AoyceBozKicaMI028seUfsewxqiMaLxrwLCjGh
	 7Ag6JrkRfovgy3mByLVni+nIqx9moh0IZCZGtmtvsfk/tXTRCbIztgXkbwQGvarOfW
	 PhkhIoWpp73Yv4RI4UcmO072aWi8uIoaoft+0DofF5gU+BHk3vCZIaxRNgCnaR8Qv3
	 Oj8X4W3DOj/fA==
Date: Tue, 22 Dec 2026 15:30:36 +0000
To: netdev-bot+sashiko@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me
Subject: Re: [PATCH net] seg6: reset IP6CB after BPF End.DT6 decapsulation
Message-ID: <wo3w3XZW1DHtwgAVo0YOPP8cycBKjfUstl4TNWtRBl69WizPOKM6FDygxOE_iqHJsQaU2WVynl6XwIX6Z9jWYH_zJBNb1t91QdtU-8C3P0I=@proton.me>
In-Reply-To: <179789762672.3133.8399021972368326013@kernel.org>
References: <179755031766.264047.2738421551197204319@proton.me> <179789762672.3133.8399021972368326013@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 645cf6525329b128534509265f25679128e6a766
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 22nd, 2026 at 9:00 AM, netdev-bot+sashiko@kernel.org <=
netdev-bot+sashiko@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The BPF End.DT6 fix brings back only half of the header state
>   that native End.DT6 sets up.
> - [Low] No in-tree selftest exercises the path this patch fixes.
>=20
> --
>=20
> seg6: reset IP6CB after BPF End.DT6 decapsulation
>=20
> This patch makes bpf_lwt_seg6_action() record an End.DT6 decapsulation
> in the per-CPU seg6_bpf_srh_state. input_action_end_bpf() then resets
> IP6CB(skb) after the BPF program returns. The IP6CB setup code from
> decap_and_validate() moves into a new seg6_reset_ip6cb() helper that both
> paths use.
>=20
> > diff --git a/net/core/filter.c b/net/core/filter.c
> > index 4e1e1b71049cd..79952830f7294 100644
> > --- a/net/core/filter.c
> > +++ b/net/core/filter.c
> > @@ -7178,6 +7178,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *,=
 skb,
> >  =09=09skb_reset_network_header(skb);
> >  =09=09skb_reset_transport_header(skb);
> >  =09=09skb->encapsulation =3D 0;
> > +=09=09srh_state->reset_ip6cb =3D true;
>=20
> [Severity: High]
> Is this fix complete if the transport header is not moved as well?
>=20
> seg6_reset_ip6cb() sets IP6CB(skb)->nhoff to
> offsetof(struct ipv6hdr, nexthdr). That value assumes the ip6_rcv_core()
> layout, where the transport header is sizeof(struct ipv6hdr) past the
> network header.
>=20
> Here, though, skb_reset_transport_header() puts the transport header at
> the same offset as the network header. Nothing in input_action_end_bpf(),
> seg6_lookup_nexthop() or dst_input() moves it later.
>=20
> The native decap paths in net/ipv6/seg6_local.c set the transport header
> alongside the IP6CB reset:
>=20
> =09skb_set_transport_header(skb, sizeof(struct ipv6hdr));
>=20
> They include input_action_end_dt6() in legacy mode, end_dt_vrf_core()
> and End.DX6.
>=20
> The inner packet can be delivered locally, for example through a VRF
> table, or for a multicast inner destination via ip6_mc_input(). In that
> case ip6_input_finish()->ip6_protocol_deliver_rcu() does:
>=20
> =09nhoff =3D IP6CB(skb)->nhoff;
> =09if (!have_final) {
> =09=09if (!pskb_pull(skb, skb_transport_offset(skb)))
> =09=09=09goto discard;
> =09=09nexthdr =3D skb_network_header(skb)[nhoff];
> =09}
>=20
> With a transport offset of 0 the pskb_pull() removes nothing. Handlers
> such as udpv6_rcv(), tcp_v6_rcv(), icmpv6_rcv() or ipv6_destopt_rcv()
> would then get skb->data and the transport header pointing at the inner
> IPv6 header.
>=20
> Wouldn't udp_hdr(skb) then read the version and flow label bytes as
> ports, and payload_len as the UDP length?
>=20
> The skb_reset_transport_header() call itself comes from 486cdf21583e.
> However, this patch follows the native End.DT6 path, and the commit
> message says the inner packet was delivered.
>=20
> Should the transport header also be set to sizeof(struct ipv6hdr), the
> way input_action_end_dt6() does it?
>=20
> [ ... ]
>=20
> > diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> > index 27157a4456b54..306a5a1d93ba9 100644
> > --- a/net/ipv6/seg6_local.c
> > +++ b/net/ipv6/seg6_local.c
>=20
> [ ... ]
>=20
> > @@ -1650,6 +1656,8 @@ static int input_action_end_bpf(struct sk_buff *s=
kb,
> >
> >  =09if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
> >  =09=09goto drop;
> > +=09if (srh_state->reset_ip6cb)
> > +=09=09seg6_reset_ip6cb(skb);
> >  =09local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);
>=20
> [Severity: Low]
> This isn't a bug, but does any selftest reach this branch? The commit
> message says:
>=20
>     The existing lwt_seg6local BPF selftest also passed.
>=20
> The programs under tools/testing/selftests/bpf call bpf_lwt_seg6_action()
> only with SEG6_LOCAL_ACTION_END_X and SEG6_LOCAL_ACTION_END_T. None of
> them use SEG6_LOCAL_ACTION_END_DT6.
>=20
> As a result, that test never sets reset_ip6cb =3D true in
> bpf_lwt_seg6_action() and never calls seg6_reset_ip6cb() here.
>=20
> Could a test be added where an End.BPF program calls End.DT6 and the
> inner packet is delivered locally? That test would also cover the
> transport header problem above.
>=20
> [ ... ]
>=20
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/179755031766.264047.2738421551197204319%40proton.me
>=20

Thanks for the review.

The transport header also needs to be set to sizeof(struct ipv6hdr) after d=
ecapsulation, as in the native End.DT6 path.

I'll address this in v2 and add a regression test covering local delivery a=
fter BPF End.DT6.

pw-bot: cr
