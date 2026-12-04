Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374885;
	b=MYrNCGfW7+eikMwNlMQ5/K2e3699j2dP1vi4kq1xkebYCu+SXkhvj6Rz6ZHS0iDAWvMo
	 oTl4Z8AQmwyoHZrTmw77FZ2yImYN42jOtQy95XodyUGXaehiQHS+PUzjCJWAvUNUDlDMy
	 uwdOESV86Q+2t1fIt4geNlpoxDCNMKT0FkJVblCMbsdQvrT22vV8YPO8UqBqD+ZmrKj9S
	 9WipWgakZzkLPecfyW0igwIR1e32fAckNs2rj9zQaKVmXC4Y0heYoH8gMtggR0+m4trPQ
	 Ww9FuOnHal4V27FDGUdu2wWZ84uBaCaoYmqkVZTkhlqwFxdwoGN/vjYmoHMBk9GFjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374885;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QZzmK/JC/7h11V3r0hWUy/zb1BoJ2xhvdapz6J8sMak=;
	b=437zzabPhB040wjzqrcGQkTiIQS7nHJMwBE48Kwoj08T+CzVQwfaqYDxsVkC++5RckdA
	 9WOuLDQSQ9W6NcNYFhB4eMWOBa3//WRspbbEksHepIvsIhK6GQZ9KxVN7/JUhS+kFK7xd
	 VcQ1XcU3Nhnaxt9LNOK+WHXgp3OMxn5gIeQS4n+KxzcWU8QeTbWVLEy322TBWfL5T7GOO
	 vObfczftgKtAyeQyCyZdsLBsmVe+HJw/Wpu1u6jEl9XYTMwnro7anaWBnEztz8U8WXRkV
	 JIA4CE5vVUBd0yKWXxU6RyAGwn75VoSOOKevLNk980RlBqAjRT/uYAPjXBFB8Q9rGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=nS71+sKZ;
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F8606A334
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=nS71+sKZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796374881; x=1796634081;
	bh=QZzmK/JC/7h11V3r0hWUy/zb1BoJ2xhvdapz6J8sMak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nS71+sKZv725wgD0d3YoDANf0AJSVOFPTzn3ykAq6Oepb0DY8uiwJha4pzZCDr56b
	 46Bd9xJVbk3x4ex8FokG41PE482e++icuLQmBXdnvWuJ5AFXpXb1Nq7BUOcIzWSGQM
	 KhAgKzJKsUyO6XEPLwj+Ca6+HXIEsLcJ7LOVKus3UulsUWsUD3cCDhBG9TgshzDyvC
	 JtQP63DjyYqh5ad9DsYqLl7EBaOmvH6vEy0Y0q2mEDAwLg4uN7g96lNtJjWVxkAayA
	 BRghM4YgZUN6HgsgAttuYOh6Xz/gK4Dz67oxkju2DMIatYyh9SFBlQ8iKpfErXXxjO
	 gc+c4bGJDF4Ag==
Date: Fri, 04 Dec 2026 09:01:15 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev, Paul Moses <p@1g4.org>, stable@vger.kernel.org
Subject: [PATCH bpf v2 1/3] tcp: reset congestion-control state when the route selects a new CA
Message-ID: <d17e6628b81f42ae3fe81be387d8de98004f9cd6.1796374535.git.p@1g4.org>
In-Reply-To: <cover.1796374535.git.p@1g4.org>
References: <cover.1796374535.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: b35149d09012f254e19a02bcb4def1737670ed4a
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

tcp_ca_dst_init() drops the reference to the old CA and installs the
route's CA without calling the old release callback or clearing
icsk_ca_priv. If icsk_ca_initialized is set, tcp_init_transfer()
skips initialization of the new CA. When the route selects CDG,
tcp_cdg_release() can then free a pointer CDG never allocated.

Run tcp_cleanup_congestion_control() and clear icsk_ca_priv before
installing different ops. If the route selects the current ops, drop
only the extra reference and keep the socket's state.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/ipv4/tcp_output.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 043838d99640..fd78a35edb85 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -4159,9 +4159,15 @@ static void tcp_ca_dst_init(struct sock *sk, const s=
truct dst_entry *dst)
 =09rcu_read_lock();
 =09ca =3D tcp_ca_find_key(ca_key);
 =09if (likely(ca && bpf_try_module_get(ca, ca->owner))) {
-=09=09bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
+=09=09if (ca =3D=3D icsk->icsk_ca_ops) {
+=09=09=09bpf_module_put(ca, ca->owner);
+=09=09} else {
+=09=09=09tcp_cleanup_congestion_control(sk);
+=09=09=09memset(icsk->icsk_ca_priv, 0,
+=09=09=09       sizeof(icsk->icsk_ca_priv));
+=09=09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
+=09=09}
 =09=09icsk->icsk_ca_dst_locked =3D tcp_ca_dst_locked(dst);
-=09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
 =09}
 =09rcu_read_unlock();
 }
--=20
2.56.0.lol.gf7de81456940


