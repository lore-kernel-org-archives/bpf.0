Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443061;
	b=1JGbzIvyWYYceDl+e4O+X2F0my7wifAIrBw8Iqz/QsKUuTHWBwq2lPq4/ArtNvnXVEVQ
	 pvQRr926CuXZdTutGPbJEYaXVdumTgIkZywCxtJnihQcDYq5mlNEAUL99hnN0c8TAWhkm
	 Q4Bv9fKT7qEbOpEIrv/L56ArbcK+nNSHnmxx9Rxu3ngRJPYbyAXO1QDFadeJo3eIQgz4o
	 y4qQRqgj7x68YuFXzbPICp0SHen2/RkNQCUnvyyGN9+fGHrLyHWjvlb0yMVT2nac/a+5P
	 gKJm4lDbhhvwhfUgR62yDgWBQB1vFO6ZNDpEledSK7UDayaMXS3J+/fsx2E8rPZBjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443061;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=urbDiAEmXGNaChTrBapU0RYIfFnMSizhsnxlMiMqmts=;
	b=Iq9RmE8fxsIDHNMM27n8M1KybvDrcQcYwZiORhi9SyUzmCz54XrGhQrXam8FWtbcXem2
	 Y2G5VTM+XRVmgOcdIQZzaDFMK9IMFHInu6vDRTit8lUQ1FNWrKRvjCrkqahsPF2KL3OiW
	 MnP7RwYjVbXb78uH2g67ppPGv6WXDg5P/q5tlyFiAGPN2EG0Vhv2Uk08aRt4pBvuT+8Qm
	 7NKBKpitOrkpNTlI5zMj7vESMwU1zy5/jh8r8eOK4oK/gsqBHzkuEzLbmbh4OAzALCsrM
	 B9yIggVS1Jw/j1YK6MIPwLSvHCvnx4zn0C88KEoyg70dMOVRlh8uInQM8FoBmUErkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=qkjmfm7yzzbzfpgtj3uotfo43u.protonmail2 header.b=oTX5h0ec;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE5C606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=qkjmfm7yzzbzfpgtj3uotfo43u.protonmail2 header.b=oTX5h0ec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=qkjmfm7yzzbzfpgtj3uotfo43u.protonmail2; t=1798443057;
	x=1798702257; bh=urbDiAEmXGNaChTrBapU0RYIfFnMSizhsnxlMiMqmts=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oTX5h0ec6Sxn9Jyy3B0/EzFGgGwTQ9qBfcvsEvTrRAOWNcA2vipyhxLTFaXsDmlrF
	 FkNcmtJ/Ey33Ik7cnVVYBOkGBd8Vbm5m4Qv3OKvRYk0Vilb0Nuc46R3HEB5fSu9/h3
	 BK1omwsPk6XWsUhWTTz8FcvcsX7V5329LnH/T8QaJp4RtHoZmvebTf3tmTcpE1YZ36
	 1+KZMhneld34tQAaxKI9qKiynNUjHFCAN04gRQz1jN78WvlfcRHWZrfnsl/ZUPbZIn
	 Hna9JDT5Gbi1KTiT5MzwdaYle6OUlLybP4Xa+OnqYw2TjSusJJ5gqwDHzDNDJ8e4Aw
	 mIofrO/EmFrGg==
Date: Mon, 28 Dec 2026 07:30:50 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v3 1/3] seg6: reset IP6CB after End.BPF decapsulation
Message-ID: <20261228163024.2263747-1-leegun25@proton.me>
In-Reply-To: <20261228163024.2263747-0-leegun25@proton.me>
References: <20261228163024.2263747-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 8a76368b132628db34ba68697d4fd53e5bc4b0e8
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

The End.DT6 action in bpf_lwt_seg6_action() removes the outer IPv6
headers but leaves IP6CB(skb) containing offsets and flags from the
outer packet.

During local delivery, ip6_protocol_deliver_rcu() can use the stale
nhoff relative to the inner IPv6 header and read beyond the skb head.
Both multicast and unicast local delivery can trigger this issue.

In the multicast case shown below, an outer packet with Hop-by-Hop,
Destination Options and an SRH reaches End.BPF through
ipv6_rthdr_rcv(), lwtunnel_input() and seg6_local_input(). After
the BPF program returns, input_action_end_bpf() calls dst_input()
and the inner packet reaches ip6_protocol_deliver_rcu() through
ip6_mc_input().

KASAN reports on 7.4.0-rc7-g9e74372f2d5d:

  BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu+0x123d/0x1270
  Read of size 1 at addr ffff8880099210a0 by task poc/2069
  Call Trace:
   <IRQ>
   ip6_protocol_deliver_rcu+0x123d/0x1270
   ip6_input_finish+0x1db/0x3b0
   ip6_input+0xd1/0x210
   ip6_mc_input+0x355/0x990
   input_action_end_bpf+0xc63/0xda0
   seg6_local_input_core.isra.0+0xe3/0x1f0
   seg6_local_input+0xc4/0x3c0
   lwtunnel_input+0x258/0x360
   ipv6_rthdr_rcv+0x4a6f/0x5aa0

Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
fixed the same issue in decap_and_validate(), but does not cover
End.BPF.

Extract the IP6CB initialization from decap_and_validate() into
seg6_reset_ip6cb(), preserving iif and IP6SKB_L3SLAVE.

Record End.DT6 decapsulation in the per-CPU SEG6 BPF state and
reset IP6CB after the BPF program returns, since
bpf_prog_run_save_cb() can restore stale control block fields.
Clear the flag at each End.BPF entry.

Found during an LLM-assisted code review. Reproduced on v7.4-rc7
and net/main (8092f60a2062) with KASAN and VRF enabled, without
kernel modifications or fault injection.

With only the IP6CB reset applied, the out-of-bounds read
was no longer observed on net/main (8092f60a2062).

The end_dt6_ip6cb subtest passes with the IP6CB reset alone
on net/main (38541e187605).

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v3:
- Split out the transport header fix.
- Clarify the local delivery path.
- Explain why the IP6CB reset is deferred.

 include/net/seg6_local.h |  1 +
 net/core/filter.c        |  1 +
 net/ipv6/seg6_local.c    | 25 +++++++++++++++++--------
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/include/net/seg6_local.h b/include/net/seg6_local.h
index 888c1ce6f52..0431b2797b6 100644
--- a/include/net/seg6_local.h
+++ b/include/net/seg6_local.h
@@ -23,6 +23,7 @@ struct seg6_bpf_srh_state {
 =09struct ipv6_sr_hdr *srh;
 =09u16 hdrlen;
 =09bool valid;
+=09bool reset_ip6cb;
 };
=20
 DECLARE_PER_CPU(struct seg6_bpf_srh_state, seg6_bpf_srh_states);
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da..77019262a21 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7133,6 +7133,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09skb_reset_network_header(skb);
 =09=09skb_reset_transport_header(skb);
 =09=09skb->encapsulation =3D 0;
+=09=09srh_state->reset_ip6cb =3D true;
=20
 =09=09bpf_compute_data_pointers(skb);
 =09=09bpf_update_srh_state(skb);
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 3c73ac9a48e..324c22d34c3 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -251,6 +251,18 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct=
 sk_buff *skb)
 =09return srh;
 }
=20
+static void seg6_reset_ip6cb(struct sk_buff *skb)
+{
+=09bool l3slave =3D ipv6_l3mdev_skb(IP6CB(skb)->flags);
+=09int iif =3D IP6CB(skb)->iif;
+
+=09memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
+=09IP6CB(skb)->iif =3D iif;
+=09IP6CB(skb)->nhoff =3D offsetof(struct ipv6hdr, nexthdr);
+=09if (l3slave)
+=09=09IP6CB(skb)->flags |=3D IP6SKB_L3SLAVE;
+}
+
 static bool decap_and_validate(struct sk_buff *skb, int proto)
 {
 =09struct ipv6_sr_hdr *srh;
@@ -287,14 +299,7 @@ static bool decap_and_validate(struct sk_buff *skb, in=
t proto)
 =09=09if (l3slave)
 =09=09=09IPCB(skb)->flags |=3D IPSKB_L3SLAVE;
 =09} else if (proto =3D=3D IPPROTO_IPV6) {
-=09=09bool l3slave =3D ipv6_l3mdev_skb(IP6CB(skb)->flags);
-=09=09int iif =3D IP6CB(skb)->iif;
-
-=09=09memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
-=09=09IP6CB(skb)->iif =3D iif;
-=09=09IP6CB(skb)->nhoff =3D offsetof(struct ipv6hdr, nexthdr);
-=09=09if (l3slave)
-=09=09=09IP6CB(skb)->flags |=3D IP6SKB_L3SLAVE;
+=09=09seg6_reset_ip6cb(skb);
 =09}
=20
 =09return true;
@@ -1752,6 +1757,7 @@ static int input_action_end_bpf(struct sk_buff *skb,
 =09srh_state->srh =3D srh;
 =09srh_state->hdrlen =3D srh->hdrlen << 3;
 =09srh_state->valid =3D true;
+=09srh_state->reset_ip6cb =3D false;
=20
 =09rcu_read_lock();
 =09bpf_compute_data_pointers(skb);
@@ -1771,6 +1777,9 @@ static int input_action_end_bpf(struct sk_buff *skb,
=20
 =09if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
 =09=09goto drop;
+=09/* bpf_prog_run_save_cb() can restore stale IP6CB fields. */
+=09if (srh_state->reset_ip6cb)
+=09=09seg6_reset_ip6cb(skb);
 =09local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);
=20
 =09/* The program may have changed the packet and seg6_bpf_has_valid_srh()
--=20
2.56.1


