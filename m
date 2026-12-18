Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592833;
	b=FEP1S9arKXD34lbzMhz41gz3gG8PHngKF3KLEhDtXN+7fY8dcjExITso05ongUomepv1
	 aoFAnM/HZgrVaX0Lv0uxKJH0U5wV9q3KhNfNN2AQ8n0i/6PmAI3mBglwcbU96zozkpLzd
	 3yOsnUFiA6lTnJD4MtrmwV/4Eo5ZTiNDlSvBTLK9z6jcwK3OIn75BbZZt6LjPlBVO269b
	 xSO6KRaPMOuaKfkVQDPUvoz2Vd64rv0JA51YpbL0VEaEYD9j5uSfCwuHmNvSf5F0aq7dn
	 p3dMmmtGACjuTX7Un1smcT1aofaktAINbpK1pvSv/QBCaakko0KKM//PtncgvC3P7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
	b=W0TWvg7B4en4UUTLYbW+wWGwEEEtA8RW4fK9fGmrDTKlhQkIr1Og/kNxMztOq01nghl6
	 FO2qNDQG+vG74s2HE0iuEoZNynvkrl4Vpl0IoG46UWYdK/3u3P9k+FdzpK4Zitiz65W2h
	 As3xh/rk80gvufuSZYJtc8Ipza2ZHBlMQ3p7yiJyoD9P9cZsp3S2T4E0/zHZxpH9nIuSn
	 E4jzaYxgZEC0gVUIUKrcJEk2jEYlpKxSFDHJ8uZf2JjtWSSJdsrOI19Q+OrfZp4aesCPe
	 pF1shnx3crFFw6FUiO7Nirm+VICWlSdH+ubWosRGJd/NxwyHo1LJIPYRDOCsRJQTKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10F0606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so520186eec.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592832; x=1798197632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=vfHe8hjISdVpfxfkKfpWNrIbFmjww3OK7l0+37cYI77zxwt3yTcMh+tIi4hR5rPp7V
         T+2vV7XfZ+VGwrL7z3btf196ER11SBwQslcTy7VCItIX1HZKuMZz/Za6jSeVdynQ3sFR
         VgmN/l9rKvbUlIl58jV0M0qI5RxmTvVy8XI9cHzbCsnmdNF8VyDjAUkmAQOciJVhnOYc
         O/BHFyyDGSwqnJh6DUrePmsiaUKQyHH8yBbr8ix0wRrxYDU5kK6a+ot2KClj/4ct9UCX
         8xZEFqMZ+D3xB0KhovmtwO8WfRllHc9VO+LL8VX+Qix9Y2YEud0qjqrj1LOjPXeCmauy
         Bu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592832; x=1798197632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=dg3gVkyuOhccv3tEx9e+loYj0ae6Jd7ovZXp6YjIdv1qtMweDEeaSqbBgQGL6S8Qhx
         6DmjDop4MF3J5SEGE9Zzt/tvDE2l2c8MVCJr1bpn0ZqRewHr8XNhXFZ9dpiZT6Kfg7QV
         wvRWzxo5xrMvmS7EOUbJAVxMfqMgZ2i6gLwk2wPn/IlFllekAIBk4Al+hkUL9svdgDMx
         Lj5YnvpJNoUhmbIkWD/TPhidpP/4kbbEew8cggEVMzN2CH3R9iJS1+uleEKSYMEnYsk5
         6zCDdVQrR1kzKXBOZPJchVoWlEw9FQQ/STnVQhdgWBTUf4beHyETjn5V8V8IaB9B8DOc
         fxuA==
X-Forwarded-Encrypted: i=1; AL+hErEOux9IphQEvwPhhPzlLCpXMWhTWdmXEMFc5FTVWeyZoZgqc3jE/jZSNSoRdY89nqeIBy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlCNJ8bqrgvIpCQGvj55ZwmstVgv9Qivf9VXJiVEr4K8IqF5P5
	3eD17vgRUsXw/KOTmn/DCkwUrHjVqkpQRTrmvbSrWXMJOiQhmxr8qLyNWqmjKMAri9O1KEf4orE
	=
X-Gm-Gg: AZFdTZc2f1z9NxwdwWfadjJ+R59xDuUZnX4n8vu+i0fEQrY3jI6LZr2IyZrC5b7sQ6b
	WcdwDIGZl9FdYCHiZLscvy0IbGdnhp6oh9h8bKuojRzF8GJHeOILZ8gauhVPpiiGmVHVqMnHJGQ
	HM6VII0ApTDlx9ZbC9MTfLawxFoXj+Atqs2j0wqf7DbpJQNlFE72tYTuwysXoZ+X9aHNHGf046Z
	dhAhLDLuO+WR1nQ42WT3k+xtWzhXEz/r+PxCKvUtDutQ7s7L00RXqHNB+e4K1gc/JuE88Qwg1BR
	S86YrHMke57p5DkHLxPVSD2x7ej3oV2CFu5W+PA2aAjStuVjpwggN2pUyu43/4PvpwoCAFK6DWA
	WADfvjh/0JPJWZcqCAsrSLolfM1FFPFRVA6Kgd216aHKLcp12dYbwZ6jAgWkk5BqvJJsPWweFXS
	KHv+USmbaeGVKbACzUSwWv+MgmBhTG4TA9ox+yJ/RTZNS8IPEhlq8ViAOEQHEKFn3eF8aFii1aA
	M+RIvLMBc3MQBevy3XXzjoUZIJpFT4G9yzkAfZlvtnViv/xGxcZuAXv+Nb+809UjSarbrEq2Pjk
	t/qQMxwd3kFK3hqHI9Xo/ZR3DtWXk3+QeGoz+xrVjGqSBFfunkWRA+yTQUJw65wjfCo3MC3is7V
	ZWxx/ZSU8XSoRrRAfYbXNzV/KZbadzzo=
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr6273688eec.14.1797592831634;
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 03:11:16 -0800
Subject: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND keeps the local sockaddr in req->async_data. Populate the shared
sockaddr filter context using the socket's address family rather than
the family field in the user sockaddr. This exposes the address and port
even when the user supplies AF_UNSPEC (accepted by __inet_bind with
INADDR_ANY) or when an IPv4 raw socket ignores the sockaddr family.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index bac11857d..e306cecb8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1920,6 +1920,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 				     iomsg->msg.msg_namelen, false);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 5e9527109..4da751388 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 0d0bcda56..99650b4d8 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -511,9 +511,11 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_BIND] = {
 #if defined(CONFIG_NET)
 		.needs_file		= 1,
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, bind),
 		.prep			= io_bind_prep,
 		.issue			= io_bind,
 		.async_size		= sizeof(struct sockaddr_storage),
+		.filter_populate	= io_bind_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif

-- 
2.56.1

