Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399827;
	b=n8p20hQg1g4TRImEpNyuvHH9MRwtZr4BCzfrl9hHD616oSQgKLRSILRhWcGJCHog8DMK
	 y3nM2Xv/KFIJz8KDasnPRyHdRwdagKz1F8w1RlMwRvrOZnTRtD8MszC0a6gn+o4xoBkTI
	 vUWhcLIdeE77PGW45whgmC1H8NZMR7MTx7D4GlMU94B8Llg/61D7rCrvNnQk8Ehtwb3WJ
	 Ym9TxlDyWJKsSl1hMt6F1NByhK1i+BzwqQIXZETRYnzCfE9TEZAV5n7s344QfqGqcB1sR
	 YCmmqy9GFu/cesGuqA6AM4FLtDCOSAP1+ffHdWwL1P4/uqnokJe0hbx+ci3PjHMYPsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
	b=vkhnMrjz4wfc5/hr6SA8m9RK9i7Mw/dfkbwEpoLuTktURjKdxQxWCJGe3ClJ0EGqG4HZ
	 7BvErN19ihS3/ZZSUEO2tULzDY/grQGRydAz80mcl4y3LdobqWvqQiUqxxI9vc91ElbLX
	 899XP3sPo3TEc3KLOVaDAwnoEX93G86C/WHMFQXWwtY74fywe574cMS7HkEzV+nfX9kXq
	 AZX1IKwevqL0vNiXwt1DN91y7d4YST4Qpp6F4lwenn25L4nBwjgXyaGhMF/XHrFO2IZXH
	 FKQSxTE1S88wcN+aSZDnIoln6HXpOwNLaPurQxMIOZF63oy0jxWxehPmoL3dXFDh8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XM/Gx4XC";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11E8606A334
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XM/Gx4XC
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso1376644a12.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399826; x=1798004626; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
        b=XM/Gx4XCGnj977w8RBYULankf4hBp+JQKnLsHljy7r2ItSmQTb4s//LRUSRZDHaHMA
         8w8Mz31wTlzbzyxwYUgsdVeCknWoHhGXt36ixA2+Mjm5TPoDze/jd+5dM8JXXe76P79L
         ySickNLFBp3cEFKutgw/eZVqrDKu+59Gvt6ob4szpks7N3nrkWr9A99rG8QVIGLCG3/+
         ti1KcdCWSVsQGMf63H18ToiaeSNtv2lzwT03XhaxKsbJe/VYsiBmh3Zy5wxRWHpcoR8g
         VFZQM4lCuIrfOFkruKba6M970Knmyfk5ghJPUZ3LfYH1qa2q448XwEI/JL2A07eqE1Kn
         rj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399826; x=1798004626;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+0qD5+SIpinBRlz53c2jvcBif0uGwGQxq8mGkR1/8A=;
        b=QaI9Q1qMZv4zjyLWzGmX2c6WAlZviBWOGBfCn0Gk9tsS3++IvVpCHOCJxa6IJJCDvv
         TWv7l4u6lnOIKIvD6FbUliPpfsenmoVngNh6fDgXjiDdXEmtnBfbRSbfBjUKQdNDDybT
         ivdKB8i7dqHt/huJVM1uzdZ4M526/iVA4favjyBzYZUzxNZpnH1LqA10o1uDCVF+gh3l
         Dtd00DVeN9uGxara7MqtOAeLmBftbZkwevnnw24iz06rx5nkD8DJvD+Iz+10ytKILQNx
         ov7WbK4HJW4FkR3GE4l7u5ZibAiG0v4S/ZvJsHy2M5Nzsj7FQMWzd0vTVhAv8IOjb0bR
         2EQQ==
X-Forwarded-Encrypted: i=1; AL+hErE0iHMESnbQ3B12WmqWq24gs3lluW1rfNVj3EAuUHdinG6MpyOxvEmvVYMImfZXCDgVJ8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsUVVei5iA3KirJ14A5kxbjcjjisugcGy/lvjZvuYpxvBctRHq
	XJTD89KE1R5Q8V8tUk4cB6O3UTrQH+ZArUx/oh9Gok1JJPfAmJOY5OaVO6Pv5n+Z1rmLiVT0w05
	khs0Bpg==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:4308:b0:425:fb91:cbf7
 with SMTP id adf61e73a8af0-428304f02a5mr1897549637.20.1797399826132; Tue, 15
 Dec 2026 21:43:46 -0800 (PST)
Date: Wed, 16 Dec 2026 14:43:28 +0900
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
Message-ID: <20261216054342.1697307-3-kuniyu@google.com>
Subject: [PATCH v1 bpf 2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for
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

bpf_tcp_ops_parse_hdr() followed bpf_skops_parse_hdr() and skips
some sk->sk_state.

Thus similarly, bpf_tcp_ops_parse_hdr() is not invoked for 3WHS
ACK of Passive TFO.

Let's not skip it if tp->fastopen_rsk is not NULL.

Fixes: 3bb54768fe3e ("bpf: tcp: Support parse/len/write header option hooks in bpf_tcp_ops")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/tcp_input.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 1c6dfd73d9ec..1041f6bbee2d 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -224,15 +224,18 @@ static void bpf_tcp_ops_parse_hdr(struct sock *sk, struct sk_buff *skb)
 	if (!cgroup_bpf_enabled(CGROUP_TCP_SOCK_OPS))
 		return;
 
+	tp = tcp_sk(sk);
+
 	switch (sk->sk_state) {
 	case TCP_SYN_RECV:
+		if (rcu_access_pointer(tp->fastopen_rsk))
+			break;
+		fallthrough;
 	case TCP_SYN_SENT:
 	case TCP_LISTEN:
 		return;
 	}
 
-	tp = tcp_sk(sk);
-
 	if ((tp->rx_opt.saw_unknown &&
 	     BPF_TCP_OPS_TEST_FLAG(tp, PARSE_HDR_OPT_UNKNOWN)) ||
 	    BPF_TCP_OPS_TEST_FLAG(tp, PARSE_HDR_OPT_ALL))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

