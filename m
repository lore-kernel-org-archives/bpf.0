Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018220;
	b=u66ScfvhDSX1PhwMCdBamdApQMg5jLX5pYijBsUNNjkiS4UgoOGep9aVFOViIvYYDJ+P
	 aSvK7kZ6hwhkHokHj9ErlcKKPDbzbXrC9+mXedMY6HXQ0gJZ3leqvRQASM51eA5wZ+EIG
	 CwDdIv/Lh/cRvIDF9rhWQdyg34wN/CIzx0ay2UiHoGtQYkcb+Nhx8K7XgwONcCfNu6hNE
	 L40K11+Rn6qfN8XXzW6eMYZPQhs/svZQBlnV0dUrIi1ZNQCxdLzuggB+jk93t+wUR+EZP
	 Ya3wkoERmFkAoOYt0SmedwIrVwDVUjEJeeJMVs8lwmwpBfAvwUl39sORbAzXW3K11mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
	b=KDzCR3NMx7ddBYck+k6B0ik4sjV06W6nMZLn/v7r5W6gfI1JfxnWzBC0T0+NJKq1g+Vz
	 4cNcUjSvQK+Jycgbpnq8AU6Q2R6tzej5VSreX1A1/sXnd+jveYxOw0Yezc7SSQscR3EUc
	 YVgtSd6m/ACppPY72V3OhgL0sVE28uAnayEQjB+SlBfvN+W36D2wrz+at7PyfkH4cScDu
	 PDaOiLAy3e33fbDM5IMdxr4EFE/MZ0SROIWfWC7oajYXdrG6iBPj+ySmZMyrxnfBGVheT
	 xBS98+KRFolijQJq42Gh7kPLRvDi5msYWlb4hRnf0i1oWdtofqdv0f70aZGig8b3/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5+oSs1y;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1371E606A32E
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 05:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1371E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5+oSs1y
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so60427665ad.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 21:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018219; x=1796623019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
        b=t5+oSs1ynQwok4ZGxMDftpJx7ib1JRkJX/Zrb93bvYk5+1PNklaorgTGknngVcOwx7
         5n+aFbtvBTghAn0YULZCDkcHVrhh2WUf4h0ACaZwWiXV97A1LQNEhRVuagjTZY4eeJjN
         AbRgUnSn6fWn2wNYX9b9x+9iBSFqMcJdeJjmrPQW4+8MjTIqrybUuqj0a1FIJZhnbSeS
         J1o0uIC1IT99worM5akHuhvUlJFb6kYgLvVjlb2G4GJm1eysrwWbXr9cvF3QPV+ijA2i
         lJuOY3GsI0X+GulICpYCGj02m7Fs9WiTIXPvPurerZRXcpGRuDdcmYUiummMUTiHWcTM
         zxrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018219; x=1796623019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3jBaGB/LnoWv0SbOFYL1021eSjb0LqxkKMeHGLWTdE=;
        b=tNePvG9t51ZUxULwyNzhveiD6WNel7grKtK+hZyWXgU94gOWxG9PMj6beZNGJxJAhr
         DZvx4kZ1qqPWKQuzdwYgxqdoZPaEyUaXJZxfC44MDd4Lcbb4QZpz5KxqWQgGZXbClRvp
         jgfLT3wJct8qpRR5tIzHC0mPVBRbLdd0yUnRjupKzg8prDrKYpQquLF3EVZV6QT5chnF
         zyNn+lINzsFUNloi0uuyvbrK1gFxKixpQrsFpM6bGgvv/2JERcW0O2fKCBDHB7MgEsX2
         wiDLQH3hwYv1k28Og9kg5BvRlZkWub8DdZ5nU4803uDwJO6Q1pRHwrAwh4phC+y7mSj3
         I1mw==
X-Gm-Message-State: APuU4Z9NdDjQUk7R53bICwM1rUZkvbjRfb+w5Cbt/eb4HNm4ERk3VJGL
	g42g8ca0ZpURtPs9EA3I/8+F8Gb6GFUV4/za+fevxoJvyjOVjquJt0w/dXWyrg==
X-Gm-Gg: AZFdTZeWfDEUzyj7r7WzlY6E8cyoIrI5pEJEbdzHqoSRAPAcONlNVdK/hq8/8BNgudL
	Q9ttzif5M3GEDSnOnDYexynvWPdtqKB8xpm5l+bQwmqBkhWM2bcKsWLkOuaHIoUBAQin5tUy2oR
	DX5LO3twpGqrMVRCqskkmpLg6wUO7p0XkBTuIzJk9F/MFWjLgQvuj2gL2dU1EONlLVsmwrGpDnT
	xtR+HAXadW/Eo6+lvGfyORPwZVpBUm8fmTEc85WLDlTLOmhMC4Y3knJPO5GxBSTNVkxuhhvDpwR
	NUVBBwutd3XfDHzzErgw5Na4DGqWu+EsS9l7ZWSpwIwPusDeYRgFM9SE/eezPvyNVPFsyYqMpeg
	sdazNN7IYwFl/znsi+0u6mMKYDOii4ubRP7XajJad4yLtjqqEwWQ+12sdXubi0A+jU+CQHcM1wH
	rPXlryQAjFYWU45eCTORqBGNES0cBhdcy7FBi8Igh1nqM9HopRZUsyvudkjQJzcPjvPkLoJgqgI
	NDj/lTDG3cQNiS/MqTFO2ZQ+BHLNGgEiMBunPKBYPCrmWNF7EFBvYo9VZhMTg+cAjHvZEsWqt7q
	s6z1oyebpkpDkIgRob19pdm5HSz8WaqkytIItUdo8ejEUrEcUsI1hvIMKkgcU3Pb
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f03f15617dmr327841435ad.20.1796018219493;
        Sun, 29 Nov 2026 21:56:59 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm160323635ad.22.2026.11.29.21.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:59 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH bpf] bpf, sockmap: Don't replace a ULP's sk_prot when leaving a sockmap
Date: Mon, 30 Nov 2026 05:56:46 +0000
Message-ID: <20261130055650.686483-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A socket can get the TLS ULP after it was added to a sockmap. If the
map has an sk_skb program, removing the socket from it calls
tcp_bpf_update_proto() with restore=false, which puts a tcp_bpf proto
in sk->sk_prot over the TLS one.

When the psock is dropped, the restore path sees the ULP and only calls
tcp_update_ulp(), which updates the TLS context but leaves sk->sk_prot
alone. close() then enters sock_map_close() with no psock, reads
sock_map_close() again from sk->sk_prot->close and retries forever. The
task can't be killed and the socket is never freed.

Don't replace sk->sk_prot when a ULP is installed.

Fixes: e34a07c0ae39 ("sock: redo the psock vs ULP protection check")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef4d..035894e5d923 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -810,6 +810,9 @@ int tcp_bpf_update_proto(struct sock *sk, struct sk_psock *psock, bool restore)
 		return 0;
 	}
 
+	if (inet_csk_has_ulp(sk))
+		return -EINVAL;
+
 	if (sk->sk_family == AF_INET6) {
 		if (tcp_bpf_assert_proto_ops(psock->sk_proto))
 			return -EINVAL;
-- 
2.56.1

