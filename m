Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562163;
	b=OM6LFA1teu+kTg8y4uhuowYyOI0xCgdzyintNhnOLHWqQ58WndfeqhAi60wgzcaKn7Wo
	 fdOMuTocwGBVNpc4xlG6MxMoJStA3CoqEI33M/eqNVrorlBju48EwoU9GTdhvkVOpduAw
	 ktj9ODwZHOe3QmWLVl4+mA0YMeYf4QSdD5TPNKzR8O8BUiq+aXkDbL+YdABGtiMB7qGZh
	 UbuIAv6Qw495BAk9kvsoMarfX27tlMbNo8UOumeL6SfkYm1k/wgtakETDLGlG8WuP54p0
	 573j+SHy8S496axeuS193cRcHttpH7Ik2xcKSJl2FTNrEGxpUOq0QL5OxdtGBzstQMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
	b=NfqRv9iHSPVbnveAlQPtis8Xp2nefGarCS5Ck82q/Q/4/DlXz0xJheLqKHR8JZltE753
	 9D+DqkADuShLXy6+eWQk06KAGtQYMjrpHsQoOK/6bLXlZ8zELacZ9QtPBe0I65Qj5vab2
	 VOUykUpa4tWxkb7aLXqRNtcm27KkGqimFugq1S43I6DsebaW5TMAjuv8kor9YnH4sGzUX
	 OeyMMNiUMRS77OZGrq2LKUvp8l5Z47bsUOR2DQN1Ig72K1JMRp8oMIi7l1PFVAqlgVmIy
	 YwP58T5B2zsWUVOF0X8LDxxz5y8b4DiFoy/NTVm+QVnc+P009tpZ4jXWznSOItr8wtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D5gjrG0r;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38437606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38437606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D5gjrG0r
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so13056685ad.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562162; x=1798166962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
        b=D5gjrG0rid6kIJOuV8s/X0IHjl8taRetyRkKIXvy7PUMIC5VVG5X2h1zUatNuyJ8Fj
         q/XPwcyKtDfQ67QNVJwmmWb9fGIzfvJwJnKV2WO2bHBKBHrUrpJAh8dvJ7Q+K5HVooc0
         kmNrSBsSP4ZHR5pQY7YC+fudlUUddDt4rDEXH2vUC4IvxdLPpDOp7lV2kmM2PgMMZGg9
         slNkIs0VNty8GPdkrzTa+/0zUd19gwKufHDhQB5FfwbQx2MQj6VrSfFewBD6cmipk0+5
         oCouPmOc7MuzqrL5Y4E6qvoEycLLxof6ltfK9/dqwyzugrG29OZIRarb1JInCDC/cEPa
         TZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562162; x=1798166962;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLzmioOKH4L10SaSbGkAo4LIhxa9K6F92UlBnuLmeh0=;
        b=hZWMFns4ytjiYivUxIZ2pziJAhDuKzTwR432hTBlt90fI7R22oknj87XyJKWNL5uaH
         RJmn7TOlO77vnEf9LIp++QcBvQFoBDnNGm0lH1OCeinR6Vl2THzs54iI34zvdidQWdM1
         FNkiqXtdB6k8cLSK6f7l5isd/IqLXxMgp79SRPJMA+l0DG7bVEJFyIjOkQlVuAOR4FUe
         4lXlP8XETW0qN3xQblcFRpFd7X69ln+x47dhI8O7mt8siH387JIxaIc8l9DNF64EOrW3
         LjPdVHwBHYsMSHhB4YJDPFcmROM06Pxl1i46KHaflAfyo7wZ2igisPfFed1qUNWYHtrR
         E3VA==
X-Forwarded-Encrypted: i=1; AL+hErHP8xaAVywV/N+HvDOSAMCbpMF+27/4IwNH2XQ+O20WJXFXR55huH934JTagwjuKZBN3pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7wumu5lRPW941g6j5r8PL3sM+cFRnvsfnSECSieLXvK8yu6nL
	5TKrZXkKNskZ+d4kN2uRV3IhGat8LM+zpga9j2H8hf2T7Rx5LtNtDvTmvSDBScjDOM5Gvz36vBx
	PDqHjug==
X-Received: from pldc5.prod.google.com ([2002:a17:902:d985:b0:2f5:25b0:2512])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a87:b0:2ef:e680:4a02
 with SMTP id d9443c01a7336-2f5492c5861mr35330305ad.61.1797562162342; Thu, 17
 Dec 2026 18:49:22 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:30 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-2-kuniyu@google.com>
Subject: [PATCH v2 net-next 1/6] selftest: bpf: Don't flip SO_REUSEPORT for listener.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

setget_sockopt.c flips SO_REUSEPORT from SOCK_OPS hooks, where a
socket is already bound.

We will forbid changing it once the socket starts listen()ing or
belongs to a reuseport group because it is known to confuse listen()
conflict logic for a long time.

Let's skip SO_REUSEPORT flipping for listener in setget_sockopt.c.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Limit change to after listen() instead of bind()

Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: bpf@vger.kernel.org
---
 tools/testing/selftests/bpf/progs/setget_sockopt.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/setget_sockopt.c b/tools/testing/selftests/bpf/progs/setget_sockopt.c
index 95e6a337ab71..c72cf61e0497 100644
--- a/tools/testing/selftests/bpf/progs/setget_sockopt.c
+++ b/tools/testing/selftests/bpf/progs/setget_sockopt.c
@@ -104,6 +104,9 @@ static int bpf_test_sockopt_flip(void *ctx, struct sock *sk,
 	if (opt == SO_TXREHASH && !sk_is_tcp(sk))
 		return 0;
 
+	if (opt == SO_REUSEPORT && sk->sk_state == TCP_LISTEN)
+		return 0;
+
 	if (bpf_getsockopt(ctx, level, opt, &old, sizeof(old)))
 		return 1;
 	/* kernel initialized txrehash to 255 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

