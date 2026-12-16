Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406093;
	b=LqWhQudBRXbAgUrFyv323Ctkr9NI+9Cw2ZJbKXji/1e1zFXjQp5d5Cf8++Jmi6IwuCLq
	 QXRChR56RbT6BEDwVFqySZugKGzyTf/yhB26s2UowEalPzV7U2p43fnNMrOMWT0aV3flL
	 cy4M1v28Qv6xvwthKwJdwWTdxzC1yc9wjvbaoB5uoFQ9nFsbTyFXCVk4WZxGfqG2Rb01P
	 ST2ojhb8EuJC5wfKEFA+3kUjUBiUnXrHOgKMSE47YdurstZLWH5LaQZLFlXmR3Kv9Qua0
	 5X3xAJqP7Y4LPEJ8SKjzt027ayn5wrZw4rekkCSblqW8ciVq1Pnr9HMlZm3k9m8tTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
	b=nt2L1qu0T3I5wuz3krKAA2FeDeqYCBTH7ZH85puSCugGZnrfTnZSG+r6hN/W780UDPJJ
	 O0uAtVfAc7awPawUzolhJNEq3SnbO/7+uEGt7+UwLaEf/Av6r25Dy9dDRofYqmSQsJf6U
	 cVPmCmld+iH1rtlxt4V//0qkzXBwxIK6uu3i4pZvtxp4B7jVoX9wUXvZbik2OYGEcdlPP
	 wMbLQsQn7v+mPwRrm7l3nAYqvpsuVEE7lGnf8JgbEmVdY4IyODPcshvEppN2JlMxDwvyJ
	 MP6pPoww9dfIaQMHc0TrCUefZ3wSiJ6UJbEAx5eZFzcrl3iKuZc2vjLYbWmaG9AjpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkmMZfpY;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2722606A32E
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2722606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkmMZfpY
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso1095032a12.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406092; x=1798010892; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
        b=CkmMZfpYQyd08LrcryWHlbYS/8lO1MBvfXh7/qrttbpfaGxLiS3aaBeorbT+QYwp3w
         7utHxDJu3u2+kIcqq8f+fN6ShQaYmvCB2ssNCVRTd5i6ZHvmlFHAcDtRVSOfmS/YCEpz
         W/ozJyBrb4pAadS2JN3G0LHNl/oBJpXylKVnkiyN6Grrn7EAzbtY+HXTjTNyqt0HUO5y
         IyQm238iB7RA6z9sxUEuvUIx/QJaZTzzFW9ziDg7eNP3jx++yIxNRe2anpRgL/BirP4r
         f+9A1oimRNf6Fg6NZhQjepyfIfguSi856kDpQufm1iKVE42TDqxYVNqjCSgQ98Nv6MXI
         T0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406092; x=1798010892;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hELqR5qhgl0JKXITcxP7RtlocwLwEASZkqhQj88GcBM=;
        b=D3KC8v1dXYMydkgozPr76oTe5X5AuBQ+MkC3TE5f9EgtiklhBwoVIkpS0AQbgohB6s
         bMoAtmg1otLrMRxfzOqBQgpjYRot/OzKgHjtWKcmgGy01DG4NTRS9sBK8mh+aWoIci0i
         rLKqbwlAmj62+/XUDpYI3EZLIveSV1vqBRSbt7rk/xcd86qmOMR1YeZXdFj9muCOZC9B
         iXL8P2QRCvPaSrvb0VDpeDe7zLY4zsmcDRMNjocE+GlNE6FPwsE617vPRxwAvVFyCPdb
         q+6judl+3rgcQ1OHdoJnGm2Fksap1P5SrNhmCCJVu4z1Q/KF16vkcK3EVYDIVkd44XvB
         HMOQ==
X-Forwarded-Encrypted: i=1; AL+hErF1+BoqJuMAWWfahizHRD0ph437UBTzmynrgboK2nE9hgt6agnFsOlgJTq9Cm1ITM/ZNqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHa2irv8JkoZ5BQlLRLUhJSFBcCGw/t8vEsp+bfu3EW5Gus0a/
	YOGhJN6crtxtb9WQvIPEj4gyxywQeCiLsK0uQgalQ115tq4elUIEHG7eliEw+oDv2HNxL6e8XQw
	PfQNUAQ==
X-Received: from pgfy10.prod.google.com ([2002:a05:6a02:850a:b0:cdd:9fea:8409])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c914:b0:424:21f6:9730
 with SMTP id adf61e73a8af0-4282db25aa8mr1974425637.2.1797406091872; Tue, 15
 Dec 2026 23:28:11 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:09 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-2-kuniyu@google.com>
Subject: [PATCH v1 net-next 1/6] selftest: bpf: Don't flip SO_REUSEPORT from SOCKOPS.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

setget_sockopt.c flips SO_REUSEPORT from SOCK_OPS hooks,
where a socket is already bound.

We will forbid changing it once the socket belongs to a
reuseport group because it is known to confuse bind/listen
conflict logic for a long time.

Let's skip SO_REUSEPORT flipping from SOCK_OPS in
setget_sockopt.c.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>
Cc: bpf@vger.kernel.org
---
 tools/testing/selftests/bpf/progs/setget_sockopt.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/setget_sockopt.c b/tools/testing/selftests/bpf/progs/setget_sockopt.c
index 95e6a337ab71..7c6df2d8bb6d 100644
--- a/tools/testing/selftests/bpf/progs/setget_sockopt.c
+++ b/tools/testing/selftests/bpf/progs/setget_sockopt.c
@@ -104,6 +104,10 @@ static int bpf_test_sockopt_flip(void *ctx, struct sock *sk,
 	if (opt == SO_TXREHASH && !sk_is_tcp(sk))
 		return 0;
 
+	/* test only before bind(), so socket_post_create(). */
+	if (opt == SO_REUSEPORT && ctx != sk)
+		return 0;
+
 	if (bpf_getsockopt(ctx, level, opt, &old, sizeof(old)))
 		return 1;
 	/* kernel initialized txrehash to 255 */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

