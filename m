Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443072;
	b=jJa3CFqbzSlXP1ZuH+C+uALiolG7AAa4g2HfMjEgdHVzdn+XEe5ntJr7PftX6KlnT6Mm
	 EPjTEemUDEV6xW2DO36xcYbxdNo8xbUn3+j1F6wxrgbVycXcGxe6UxUUZLt9rg8M+6Bgu
	 bolGSKAx/pxL05o83gS6GzLamgchWLrAKR0ymRKoKR/b57s1Ubwq1DB8v9JsNKKCglIa3
	 UDxNO7P76f6Y4qMxFMiE7Kj1PhLk4ljlWvbrj5MNqKK0k4Rg7d7CxUCn7LWXZozRPxH8j
	 EB1X2qZNkEGlQxgyvUcdO/xrQ/TQS/O1tHEG2jAYisP3OY4zHWeVg6EoLEuVSKEm4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443072;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8gqQwFT5pRUmk37yJ2X0WChdr87QDhPZs/pWOILKiCc=;
	b=av2WuXYf+j+Sipu1umPbwq4e3tXv1NVVaPfIr6Woi9KChkfq6RivI/LITSHWaqttXyGp
	 DhSgNLtiqJ30HvzYvjdd0FYqf5lD+kDBnW+IW2wgtf9EhqK27ZdZUOKWx08UCNdsTBBR3
	 FA/EfE/D2TuLdFfsRLvudTLGHZrnbZNw7WHBgvjxp1kNU34SH0C7182dRPCb8bhs/7YAM
	 J94LK/9h8vtfJODkl1TyozACO/WXOldv02yJikIlmiIoMGgrw5pXcJ51YdhqIkiUcI3DP
	 pSVOoPWOuatncLCVtP2BgCEQEqNA7PFDlZM2ukONL3rSoZEKPfQglaAFW9EeQQ3I5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tA6r7r6g;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7285606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7285606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tA6r7r6g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798443070; x=1798702270;
	bh=8gqQwFT5pRUmk37yJ2X0WChdr87QDhPZs/pWOILKiCc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tA6r7r6g/ltP4JdMZb6QrDtjxoL8g63DHdEGa0LlaDnRnveTdIkDp2Qg5efmwJ+cT
	 JR7a1a99PeQYJDnCcvzZFlbK443xk2RAlTLF/GVbMvA73V9ld+QFO3OnkmJfYfbIql
	 ADcPQWRQBURTppaDWtpJ0ju8KlW/0XYULmG2OsPD6rf+0n9IXp4e199kd0MhPHtTnx
	 aPCRGbGEqrcKNr1AVeP5ULQZCNObkxUlnLgr9kBjgFkBIMT9PrhPTSOhvM3RSElCk+
	 NNyUkCl10yt2dalpd75GFNWK/4TEW+3ALbi5ylh619Ypocbnue22gc2wM+F8WWa9FR
	 MClLFhiNO9RIQ==
Date: Mon, 28 Dec 2026 07:31:04 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, Andrea Mayer <andrea.mayer@uniroma2.it>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Stefano Salsano <stefano.salsano@uniroma2.it>, Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net v3 2/3] seg6: fix transport header after End.BPF decapsulation
Message-ID: <20261228163024.2263747-2-leegun25@proton.me>
In-Reply-To: <20261228163024.2263747-0-leegun25@proton.me>
References: <20261228163024.2263747-0-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 40724307fb64f84a6aa263de9db8159bbea95593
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

The End.DT6 action in bpf_lwt_seg6_action() resets the transport
header to the start of the inner IPv6 header. On local delivery,
the UDP receive path can then interpret the IPv6 header as a UDP
header and drop the packet.

Forwarded TCP GSO packets can also be dropped with SKB_BAD_GSO,
as noted by Andrea Mayer.

Set the transport header immediately after the inner IPv6 base
header, as in the native End.DT6 path.

Found by Sashiko during review of the IP6CB reset.

On net/main (38541e187605), the end_dt6_local subtest fails without
this fix, even with the IP6CB reset applied, and passes with it.
No kernel modifications or fault injection were needed to
reproduce the UDP delivery failure.

Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper=
")
Link: https://lore.kernel.org/r/179789762672.3133.8399021972368326013@kerne=
l.org
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v3:
- Split from the IP6CB fix.
- Describe the UDP and TCP GSO packet drops.

 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 77019262a21..d226b753a92 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7131,7 +7131,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb=
,
 =09=09__skb_pull(skb, hdroff);
 =09=09skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 =09=09skb_reset_network_header(skb);
-=09=09skb_reset_transport_header(skb);
+=09=09skb_set_transport_header(skb, sizeof(struct ipv6hdr));
 =09=09skb->encapsulation =3D 0;
 =09=09srh_state->reset_ip6cb =3D true;
=20
--=20
2.56.1


