Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550339;
	b=QRIoGou2pVqzg8fVSbHjEsYA8tPtKtf7yUogvS5dq4S1GUliqCyvb2jHqOlj1Lz8Jb9M
	 37iKvxUk6YtZ49NZ3Ux2UAqO6lzvRS9RiCfQIxawetFPGlMN2mvjdg0VwNYujTsJma96y
	 dqkkqA2WkF8QdnqsAdVkO3EhwpH9GJ+UQYpoPOw1EeaHKjB1wCPZO0IEd/WsD8W0bZvV6
	 MYbLFydbCurSaRqD9np59wIE6UVCh3S3Cjn8Isnot2cUk2OnnHQK6Gm3zlIEbaFElwdoa
	 vxbwnC8/9YK1OIO4r2yXhTrB7kDfiYZCN4vYmfQaMnK+yOGvdw5bLfc83L8opKpXaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550339;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eq2K8t6i9V0u+UoyAuC5c/4oEXadd3EjChSev3yCHp0=;
	b=t265MRhrLt98R+QOYpHvb8TkxmUWU6Zx7I7cP5yfXNmL0Q9nS7UgqzvPywoAIcom3wri
	 izNJLcLuR+/e4Lxa3wthStdSpDbyDBX5q60NIHQgXFXGsYtEsAoA0EGupPGqwoJAVN/rR
	 poe/HPnQjI9OdBA3V5VPoi79BKNxLygYjcBH83EX34F4ni8B/v4E6GnThSLGQ9U6YOCog
	 cSqmRUBnH5AqTnjO0opNlXkayt3BPXhU9eAPH33iymvMM9sytFbJjpxhFY25i072UMAD2
	 EYvid/p7hZnyzqfY5EwqQgRHC+SmV03/QgkMEfxXwpJLhF9CAMGuzYjKErA4+n37fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ubd8V3rt;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAE1606A32F;
	Thu, 17 Dec 2026 23:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ubd8V3rt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797550335; x=1797809535;
	bh=eq2K8t6i9V0u+UoyAuC5c/4oEXadd3EjChSev3yCHp0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ubd8V3rtwhGJA/g/rX2CFw8AIXQluW3gHC4iUzDE/Wq0Ej9rVwu525lGHfHxOYP7D
	 qqwXanZnDGoguuQcNNpGkOGPSxOk57DCs7JvRhQ3THMWqlgAo1FFwVzW+q6/QdhKYX
	 OA9R5AREZxSW1THeylJgV2y8YzNdFuQvMh/EVua8+mNfRiVKLNsfWqlPdDSqwyiIYS
	 WE/EOaCGU1FOeooAYfJi7Ty7+KUtk50yD2vx8sPIlUVSYkO+BM4ejUMKZwcPXJ2UsQ
	 xxN+9545mEPYfI9dIMo8e7SyGa4WW1adh5Fi009VGEed0N2w2ZwgNqU0f5/AfcYOOa
	 Fw+eza6ZS1zdA==
Date: Thu, 17 Dec 2026 23:32:09 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me
Subject: [PATCH net] seg6: reset IP6CB after BPF End.DT6 decapsulation
Message-ID: <179755031766.264047.2738421551197204319@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 5f91bf893cc0ac12a7e32aa97a84976e2f790125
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

When the inner packet is delivered locally, ip6_protocol_deliver_rcu()
can use the stale nhoff to access data beyond the skb head, resulting
in a KASAN slab-out-of-bounds report.

Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
fixed this issue in decap_and_validate(), but does not cover the
End.BPF path.

Record the decapsulation in the per-CPU SEG6 BPF state and reset
IP6CB after the BPF program returns, since bpf_prog_run_save_cb()
can restore stale control block fields. Reuse the initialization
logic from decap_and_validate() to preserve iif and IP6SKB_L3SLAVE.

Found during an LLM-assisted code review. Reproduced with a
standalone userspace program on v7.4-rc7 and net/main
(f6d1bb828be5), both built with KASAN and BPF enabled.

On patched net/main, the inner packet was delivered without a KASAN
report. The existing lwt_seg6local BPF selftest also passed.

No kernel source modifications or fault injection were required
to reproduce the issue.

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 include/net/seg6_local.h |  1 +
 net/core/filter.c        |  1 +
 net/ipv6/seg6_local.c    | 24 ++++++++++++++++--------
 3 files changed, 18 insertions(+), 8 deletions(-)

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
index 4e1e1b710..79952830f 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7178,6 +7178,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09skb_reset_network_header(skb);
 =09=09skb_reset_transport_header(skb);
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

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
--=20
2.55.0


