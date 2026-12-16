Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399827;
	b=lqSX6ZvC4UgklshXc5S42V+hEuzlC3txbhmEMgyqMsyrELIMGyEoUDunqp39CbmoTkNN
	 TdMLL+eEbtOyWqP7+ycfn/7byyy/5bF2zEwrx4STIcWY2ImnG5AQ3CRi1KpZcop9y39fq
	 mVfjtqYLiEOmM6rkuokH0DUuS6II1CXrEDx4g0HSlZ8cBtQ+uQz4/l/cCk/ghhjQEtjLP
	 FNyMTmqcObzs+PyjtUNXnSHVreX5RsII5BaqvjvJwn+Fs9VrCvNHZ5TCrNu/5aX/z0oa8
	 VdVt5ZZdk0PCMJfZlt4vahKNGZWWc/tVE2qBfPXvwnQGPvIJGP5p3YdLgRqfK7+Jr2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Rb5RWUt/NxdOJRcPsakrcqfU3ta2UdwEVVXc8V03a4Q=;
	b=Ii7JkzdYHAchI2RueCiX3PnqR0HmILrpAtbRRqvetvb2Y3/S4upWZxpMicAZn8ut1Mv1
	 Pqc3ltz/r7PJL+G4+CVTrQ/YYMA6InwAlBj0X5ibQUyYb7CTm8zT0AIA5jTXnKawghQHE
	 qGAj5FWaLzXebjd0JeTEKAttBes80Qc9sJ7B40wXmmcGMRTK3Y0Fh246bFjC8zj18qBru
	 WhysRIhtLmRbFc6xNs8dRR308ZA8hBpgMUgEz1bGA4VmBp474MzTSKsQxAd6lumf3TwyL
	 GFXAUrNIE1f1XsQpUFXGuV1KqUA2MLdIqNSIe2cXPh51e/kOQQeE0YMc6BO+E7btk1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rq9hV9GQ;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F006606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F006606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rq9hV9GQ
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso1127756a12.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399826; x=1798004626; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rb5RWUt/NxdOJRcPsakrcqfU3ta2UdwEVVXc8V03a4Q=;
        b=Rq9hV9GQbDWyGHx+Jam78s+l9j7CIZ7+02euAYrhsJjr0I71wwxGF3Mas5CssVqc6v
         yRZbbQTwZ4an2IITjQhGhukezL2LO6ncqM2XGBPI/BL7GpvTvBe2VL05gDQg+VyX/czS
         JfRLPLk/9uv4OYO8MVwU9ezZfCRsvrL/UIJndGjtaIc1qPcUs1pFxYleOpqAK+NkChcH
         ksR1ua4DTD0KYFwsExKm/Fhh3bcTqOPvmMsiCcUNAN5JHiGzyn6IqhxJWmhAwLwms7p5
         x8x37h1i7q7AbdQC7+d8PcQfQSmhRz2JXF5lqWpD6/sWIRTcH0ncZOS4TXydc75gE/yG
         K7rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399826; x=1798004626;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rb5RWUt/NxdOJRcPsakrcqfU3ta2UdwEVVXc8V03a4Q=;
        b=IRSTSIbmvLB0pI0oe9zFPyE5Mhw/IxH5aQTWsHUguazccLNnks+tRP3fn6GGuTA1dt
         FlbcjWSNOYgB8oXleH1/xyNfCOh2IrswjQK2/Fzb0Vs2htgQ03MURdzsB6XhjGnfbi3k
         f9l9RYjOPQ3MJk56iaVetQ7lZM8XB4BWTYW/3nCWuYJ/PIbSaakkQqtxRza2yDgWsBlu
         8FGB0WOVoJNCUSY5xMKSpXEaHUKNySEmvapqDvtwPWUUhtqL2P0LRHMeQrhypzQR7Y0H
         2g/VmLwGcKIn5TUW9I3vN2XQswPohjrZDpMX/glpypHvd0eILZKfT9ojpLyibYcOae/1
         urOA==
X-Forwarded-Encrypted: i=1; AL+hErG6LeGhEvQ+rWmaMU+P1J3LBqHXUsadM2mf3gLdmkUXAlsBznQ6Q/mo+5B/K7ey9+MZahE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQckcK6O2HwispzLjQ/r27u0hD5xiCqxbNbzwZIhrj8UbaGQ6C
	4SLbNbEu583N1n/2GBBYrExptSgUNISbGKR3jn6Gwk1bea2mayxgzsrzvgh0xWCnqN/AoHRwDjO
	65DO6ug==
X-Received: from pgam8.prod.google.com ([2002:a05:6a02:2b48:b0:ce1:b85c:b0b1])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:8201:b0:426:3ede:c5bf
 with SMTP id adf61e73a8af0-428300ff107mr1540338637.42.1797399825456; Tue, 15
 Dec 2026 21:43:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:43:27 +0900
In-Reply-To: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216054342.1697307-2-kuniyu@google.com>
Subject: [PATCH v1 bpf 1/3] bpf: tcp: Don't skip bpf_skops_parse_hdr() for
 3WHS ACK of Passive TFO.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

bpf_skops_parse_hdr() returns if sk->sk_state is TCP_SYN_RECV.

It assumes 3WHS ACK can be parsed in bpf_skops_established() in
that case.

However, this is not true for TFO Passive Open.

bpf_skops_established() is called for SYN, and tcp_rcv_state_process()
calls tcp_rcv_synrecv_state_fastopen(), which does not call
bpf_skops_established() again.

Let's not skip bpf_skops_parse_hdr() if tp->fastopen_rsk is not NULL.

Fixes: 00d211a4ea6f ("bpf: tcp: Add bpf_skops_parse_hdr()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/tcp_input.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd29..1c6dfd73d9ec 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -165,6 +165,9 @@ static void bpf_skops_parse_hdr(struct sock *sk, struct sk_buff *skb)
 	 */
 	switch (sk->sk_state) {
 	case TCP_SYN_RECV:
+		if (rcu_access_pointer(tp->fastopen_rsk))
+			break;
+		fallthrough;
 	case TCP_SYN_SENT:
 	case TCP_LISTEN:
 		return;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

