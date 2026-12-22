Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966604;
	b=V7M5JgxcERb8T+/7ggYPMiP5g7MswkZr+XpDhpSQCAKsGyP9jAq+rbJs9QYUKsiCpxgF
	 YL5bF+t9FHlhBJbeWmlXGDCg8qXaJrUo7zH5LYZtHKsZnbf9rcywUG0T2uXe9gW9uEykB
	 yCb0tzV8vvRapBjKdv4Y9zEaZdtKtySABIyaB6Gtv7XCczCgdt1pj8C/8IEle64VsDs68
	 Fb3FkxMP61cKKQCQq8o3qVqLvQHh0EUXtQnULxkH9I+5pu1akJl07IBZu1dwFnk1prdRa
	 qFjRunhdc8sps2mmRAS730UnpVQrRI34AoqmEXKwxnQVfrirJgJQBDO9RmgUqr0l3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966604;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bj05vwD5joXV82lDHU1olvDpBh6EdfupDPu8RcIYZWk=;
	b=uF9I9giYCZ1CYO0lP965YspZJi++laJW7x6bclJbPzIo3Cc2Oo2XHTQTiLv8Gv6rjk/T
	 IIn5F8KZvJAhqakYT/PMGdLzxPJVzZ/9eilBFBG7JCmvCloRJqy3F9ateK7IMLIHr9AWx
	 wSDz9yJl/ShTfNmaQC8S1CuH/K8j61FTqCZRT2MhAecQh8ld4jvU4EtfCXSHNlW0p4Rnm
	 0USvWisWJmxWL+FGeZOKJZsaEcgG7rjisRk61psSSLUgEu0abqLc26CRERdlIplUYj8u1
	 E+Xd7/kNe/Iq8hVTUzLx03XtwuYt/lvS8121Iv2WxOcrB9yvzF/zPZDA1tmzD9ArU8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="b/clEWLc";
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F19606A33A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F19606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=b/clEWLc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797966600; x=1798225800;
	bh=Bj05vwD5joXV82lDHU1olvDpBh6EdfupDPu8RcIYZWk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=b/clEWLcmhRN49joEnxrzIXHt01rJrd4NXUPOez4AD7aojWbHxCDskg/J6tmMBZmi
	 CncjdRoja3sGpSbKIQoZM01rbdZzbrimwAh7vnO5lPycZ1bPR3Fjf8H/yyY6riwTCP
	 bDc+CzEc8ONYZYD4AqznuasIf6HkiS0brN0ZReppbu1Fx/iCNoI36APfZVTkOf2JCl
	 lgujDbAG7w23WNLG/KDbjOYxUZlMPxpcarIsKN0EaLSTxKi6dbKBNIJHJeyERnnWgx
	 PZtxmXLd+DWMW6F9XFm2rRwL5aHj1G3Bx2RCdNPC/qzmRpX5uReexx+9oyykNYmBnm
	 tBoid6uhmDxqw==
Date: Tue, 22 Dec 2026 19:09:52 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me, stefano.salsano@uniroma2.it, hangbin.liu@linux.dev
Subject: [PATCH net v2 1/2] seg6: fix IPv6 receive state after BPF End.DT6 decapsulation
Message-ID: <20261222190943.162435-1-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 6a5767a6ac6f2222ae6f888fa43fca288851d5a3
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
outer packet. It also leaves the transport header at the network header.
As a result, upper-layer protocol handlers can interpret the inner IPv6
header as a transport header.

An outer packet with Hop-by-Hop, Destination Options and an SRH reaches
a local End.BPF SID through ipv6_rthdr_rcv(), lwtunnel_input() and
seg6_local_input(). The BPF program calls bpf_lwt_seg6_action() with
SEG6_LOCAL_ACTION_END_DT6, which decapsulates the inner multicast
packet. After End.BPF returns, dst_input() follows the non-loopback
multicast route selected by seg6_lookup_nexthop() to ip6_mc_input();
local delivery then calls ip6_input(), ip6_input_finish() and
ip6_protocol_deliver_rcu(). The last function reads
skb_network_header(skb)[nhoff] using the stale nhoff relative to the
inner IPv6 header, beyond the skb head.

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
fixed this issue in decap_and_validate(), but does not cover End.BPF.

Record End.DT6 decapsulation in the per-CPU SEG6 BPF state and reset
IP6CB after the BPF program returns, since bpf_prog_run_save_cb() can
restore stale control block fields.

Extract the IP6CB initialization from decap_and_validate() into
seg6_reset_ip6cb() and reuse it in the End.BPF path, preserving iif and
IP6SKB_L3SLAVE. Clear reset_ip6cb at each End.BPF entry.

Set the transport header to sizeof(struct ipv6hdr) after decapsulation,
as in the native End.DT6 path.

Found during an LLM-assisted code review. Reproduced on v7.4-rc7
and net/main (8092f60a2062) with KASAN and VRF enabled, without
kernel modifications or fault injection.

On patched net/main, local delivery completed without a KASAN
report. Both lwt_seg6local subtests passed.

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v2:
- Fix the transport header offset.
- Add a UDP local-delivery regression test.
- Document the local delivery path and include the KASAN trace.
- Rebase onto net/main (8092f60a2062).
- Drop the v1 Reviewed-by tag due to code changes.

v1: https://lore.kernel.org/netdev/179755031766.264047.2738421551197204319@=
proton.me/

 include/net/seg6_local.h |  1 +
 net/core/filter.c        |  3 ++-
 net/ipv6/seg6_local.c    | 24 ++++++++++++++++--------
 3 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/include/net/seg6_local.h b/include/net/seg6_local.h
index 888c1ce6f..0431b2797 100644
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
index 4e1e1b710..f8b8542dd 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7176,8 +7176,9 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09__skb_pull(skb, hdroff);
 =09=09skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 =09=09skb_reset_network_header(skb);
-=09=09skb_reset_transport_header(skb);
+=09=09skb_set_transport_header(skb, sizeof(struct ipv6hdr));
 =09=09skb->encapsulation =3D 0;
+=09=09srh_state->reset_ip6cb =3D true;
=20
 =09=09bpf_compute_data_pointers(skb);
 =09=09bpf_update_srh_state(skb);
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 27157a445..306a5a1d9 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -250,6 +250,18 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct=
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
@@ -286,14 +298,7 @@ static bool decap_and_validate(struct sk_buff *skb, in=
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
@@ -1631,6 +1636,7 @@ static int input_action_end_bpf(struct sk_buff *skb,
 =09srh_state->srh =3D srh;
 =09srh_state->hdrlen =3D srh->hdrlen << 3;
 =09srh_state->valid =3D true;
+=09srh_state->reset_ip6cb =3D false;
=20
 =09rcu_read_lock();
 =09bpf_compute_data_pointers(skb);
@@ -1650,6 +1656,8 @@ static int input_action_end_bpf(struct sk_buff *skb,
=20
 =09if (srh_state->srh && !seg6_bpf_has_valid_srh(skb))
 =09=09goto drop;
+=09if (srh_state->reset_ip6cb)
+=09=09seg6_reset_ip6cb(skb);
 =09local_unlock_nested_bh(&seg6_bpf_srh_states.bh_lock);
=20
 =09if (ret !=3D BPF_REDIRECT)

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
--=20
2.56.1

