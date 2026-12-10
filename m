Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884106;
	b=zlWfcXn1egYHN6bi1UCANNASgj+T3pX+mpT5AzaffY9IQBRk20O/zD9MnSflD4XzH5kb
	 fcmJU5NdjHrIEdgK4dg4g/TQScqV7NpMQEfQsPCCZfLA/+d2R+ICfY1V3xhecz7tSg38G
	 lmTP+ZHr/8e0+DcF99YI5i4bXHWszVpQR+wm7RFr3iCfFi6FK6L9hOQCBuQvKDFQ2Oc4X
	 ldbd29AkfjRLpRitep5JCXiWswAazivEDKFjLvRv8tRYh4C3Z4Vs9HbYmFpVXyFV3Z1NU
	 OE7gKuJjQi74NbweX/B7frQ7yYJItWP5igG8ndmvcDWzF1i1G4eEXw+5LLR81Oq69AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884106;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xAGwFGxW++AgNCfSM01ckpTWOzomSm2A5862SRPSVv4=;
	b=0Avz5JnLtnEDblgSxMNAhHIGCCTfdUcf5cDe3eWoLUVKd0wRDX/XrZNXCwSePlBAdZqO
	 kL8Z/PaPBKuqggNvCyoq4nVt2OMjttQTcbKQdWEyUgvI5EiEXL1tTbwqEdj8RUZmkba2W
	 BFnOIsPLjPUoSBOLh+o+hQGvX5e1k+Wg2oJzCPL51P6guh1Lhe9sEsmr6fQljqVvI4nUN
	 lZQHO9V6pPGPO61wwIcVJEN5UGTK3HvBproQUFCspcKSbFzUVpurQIOHJuoFeiKXvNPRi
	 bxogdMwfgcYvhcdY6QF5n6uc2khIy5ZEhD6uu5fu3x522ulD2NURy1qL8PZnrEbEHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=Y+EMJqKJ;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CE606A31A;
	Thu, 10 Dec 2026 06:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=Y+EMJqKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796884103; x=1797143303;
	bh=xAGwFGxW++AgNCfSM01ckpTWOzomSm2A5862SRPSVv4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Y+EMJqKJ6/QFFCA02aJ8v9Ue8sXUD3d9GGk52WRUUXnEPfkzHw7xVHyx//hvpMFyr
	 OYrlRFqYNG5Aso7e/cmC6/a1c2ybhE9zXNjLDwV934WRZApmL0vNckrs4T2YQJ8K8k
	 vGIv7c9nl9Iay5Zf6lm1+LwckbPKXL3TfiZfUtiD1PKt8UoEdWf7MjTeHEilcAkmYN
	 EbfIYNPo+fEgiPZJOCrTMe6TrqrUkH5w2NqeXMb71fKx6xgadHKPPBB51d3UtOj6kq
	 qKXD1FHH63NRjw6Lua41b+6J0KN9+vcSTXiEdCZZwFqEy96zdGuCIa/wyDHGJc7J4L
	 Z0COnK0hnzyVQ==
Date: Thu, 10 Dec 2026 06:28:17 +0000
To: netdev@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, fw@strlen.de, daniel@iogearbox.net, bpf@vger.kernel.org
Subject: [PATCH net 2/2] tcp: clear inherited congestion-control state for a cloned child
Message-ID: <049c3f562da4c96fc919ce3d738927a260222402.1796812457.git.p@1g4.org>
In-Reply-To: <cover.1796812457.git.p@1g4.org>
References: <cover.1796812457.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 62d956dcf70dba21b833a76cc7d53fd277142bb0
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

tcp_create_openreq_child() copies icsk_ca_priv and icsk_ca_initialized
from the listener. tcp_ca_openreq_child() can select a different CA
for the child without clearing either field. If the child uses CDG,
tcp_cdg_init() allocates a new gradients array but leaves the copied
tail index in place. That index can be outside the new array.

Reset icsk_ca_initialized on the child. When the route or listener
supplies the CA, clear icsk_ca_priv before tcp_set_ca_state().
tcp_assign_congestion_control() already clears it on the default path.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/ipv4/tcp_minisocks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 934012cdac27..04abd57f345d 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -500,6 +500,8 @@ void tcp_ca_openreq_child(struct sock *sk, const struct=
 dst_entry *dst)
 =09u32 ca_key =3D dst_metric(dst, RTAX_CC_ALGO);
 =09bool ca_got_dst =3D false;
=20
+=09icsk->icsk_ca_initialized =3D 0;
+
 =09if (ca_key !=3D TCP_CA_UNSPEC) {
 =09=09const struct tcp_congestion_ops *ca;
=20
@@ -518,6 +520,8 @@ void tcp_ca_openreq_child(struct sock *sk, const struct=
 dst_entry *dst)
 =09    (!icsk->icsk_ca_setsockopt ||
 =09     !bpf_try_module_get(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner)))
 =09=09tcp_assign_congestion_control(sk);
+=09else
+=09=09memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
=20
 =09tcp_set_ca_state(sk, TCP_CA_Open);
 }
--=20
2.56.0.lol.gf7de81456940


