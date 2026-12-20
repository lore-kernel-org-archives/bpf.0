Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768852;
	b=Hm3aRy3lBNlQVm3JTwUQinoYWmsIHc0N2ffgw//hJSk6JgUE32rf+TkH/58gcJarK7kw
	 LVBsLKSoHOqAC4U2vEDKQDKKw5vGFQ0acATgV+BXF99FKUu00Eu7wY1GofHUZf+B5yD72
	 /UkXGW/NTs+WWfxqwCI8iD2WbsR/EeWKvfzqNZAMoCKiElSgBthjTSkP76RSC6R2ZXxRb
	 xsoys9K2FYHpbn3yc2vMjMc4mATABKxNVDuRIhNPPaBKGOhK95FaAQLdzqbVPDkA+tkXV
	 VBHE6THeYsjH6+BrJ7aryqrdmxUwSTN7OpdIuRCEWm79RCRmndwSmGV4K7hEah2c26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-Id:In-Reply-To:References;
	bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
	b=nLU6wgLj4BTXUS+dHM2PrsAX2IsJrx/sgYjDDJ/NxNs4HHG3H3xbfRSpJLBgzf3wMQht
	 Xi4AxO0LVTe1VHzgNNft9V6bvUpscxKH6mCTiYQXExowtHhUDJOupauSgBF/t9qFPaOj0
	 U6UfmtdpCrf0LwaJv+fxvpjpAXlCcISeb8Zr//yBrEvYv6TuyK7i8QJxkWWBVj67kjk0u
	 7Ii0mzobwVSnlzvmaJpHIlKcCQr/JiqbhqDC/bbcmOVwJs0OYuXphmXNV5VOGFdfgflkx
	 Zc0fD/NTWRlzV3Qzn1GGUjFXeXezhg8YAOUFUeejWyKkT2UNUAqzxF4jb7SwSizxdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640D7606A325
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640D7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso12659345ad.1
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 04:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768852; x=1798373652; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=M7nLCvebbaOTENZZ8qxvQbU78GP0Ht8x1W6D6nSOX9xd40ppek6IrEbHUINqa0d0KL
         l4Tt0Ey4SwANah19K3t+PtluKtVG+ojgfi8kCECwdTt6nn5wNT8qcXFJ8Iey9O8+2Dep
         xVt70RsxtBai4Cm13q3U77vN3ib7UbtVWJZMHBqFe+eMwv8e44RCy/SxUe2rCu7FY6ce
         PX+NNyEvZtOI6tc0aZElfadPZJxXRjo4V0o0f80GEGddCJ+1+y61aQoIedzuLVSlaMV9
         Why8TCfjHZ+tuA+UZPC6x9lYMs40MkIYSRd83uCLy1qJ0Y7vkZiIZAUiyHXu+416dw/T
         pH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768852; x=1798373652;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=QsHmFSCWufxGpRgPELJXnAD6JTD2sAyKHHXJ4z8Oq/FYvVyFl2LpOxFrI7b2EscZ+N
         s28seNQZoznSlljlWLUoh0grq3oY+WpZWMAUwD12J6qe+24eMmazAQho/Iz2QT1Zp9kv
         5YQrUbdoMC6FXXgRphJCHbUbtazHvT5Lnof8r/MIX3XnxlzSgQPYKx5vF/6D12bcJRJ8
         plN+FNlRPttHcnanC+5FwIzSSYzsWDb1coDsPw/k/IyTaYxLaLTVw1L7s4yFcRmacmB8
         DWBMo67xjtvkzTxgfnIY/Rzi0JKEmU/51PRpNe/79OHXF1JolptDOIc9bqsiHsm0mMAx
         jdbQ==
X-Forwarded-Encrypted: i=1; AL+hErGWUBa92szvcWFEj6wx1Z2gWJ9ng8p9PgD3d+02MdEihzrq+dDVZNAi240OkWmlZu+S7WY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC7r4BKdGtHHarC7O//zOb5op2gLAAYPSA4wF8kEfMy/jKMyVP
	aohoFsLsMLeZ2JgNYDwEY7kpEWXaaVm525EuW+LkkDwx0QM5rVidTXil
X-Gm-Gg: AZFdTZdR5j/h1ZU2B8EyFmLMnp+O6KtsOk8xsu/0xLtaGvyIv7T6kRjvW1RE3FZVkdh
	YCW3JfagbhL73jOEJ0RH4kUBXjGiDvYjysB7HklEiDh7c7xiAPuUT5madg9PqncxIkb3g1kfgiO
	pDPiif3CDgQYBmCbOynMEyNbMO9NWXpR5zrp1enEUhRdIUTeAzUBzJqOqxiGJePXZFVMmf001iF
	MFXYRVQ7w7+T3VU52c/0UVKigTN16ON7Z4bef5Aluh7PYvdyzp46KXMIXNwYrBMQO0k40OpSZP3
	/kWOVJl1wZA7D6KQ+Ydc3E1kWylesUyGfSJCWxlQs8vCvcM6o+IsvKENOavsCuXzoC4D27GLZGI
	RsccEtIX08QLOWY/37ZTYVUjGj4j0yHZMWZsOyKFDTyIH16+MoL6I762H+eDLGETnYZ3FT9SBQw
	ojNjgNTZ8GKyRVr+WDBGAi2+BGXem7sDvIrNn7zM5va5CmGuauoMuOWsjGnvLY5svEm+mt3wOr0
	PRBqLi1DTV8QiCYs7yk0DzAlNOSdZp3ob3J3fhXKDjdpX9Yj9jx8dzBA+pmtGd92ejJ8//2rhc3
	J3CuawS2L4JP7DXZDGK2U0YQwHdFmTs6YxDSpaujkJg776JPpxWHyPDSH1z7p+GopR80+bEjZzR
	/u2SS/VFddTrueenwilaFwYhO3gVzwDb+cCc49HyFodOD7zsfvL7qN7YBmZaBlIw83g+p
X-Received: by 2002:a17:903:38cc:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f58cfe12f0mr29151865ad.69.1797768851761;
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Sun, 20 Dec 2026 04:13:26 -0800
Subject: [RFC PATCH v3 2/2] io_uring/net: allow filtering on BIND address
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>,
    Pavel Begunkov <asml.silence@gmail.com>,
    linux-api@vger.kernel.org,
    Christian Brauner <brauner@kernel.org>,
    bpf@vger.kernel.org,
    Shouvik Kar <auxcorelabs@gmail.com>
Message-Id: <179776880694.62062.3630424857958159179@gmail.com>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
References: <179776880693.62062.447167484027149051@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

BIND keeps the local sockaddr in req->async_data. Populate the shared
request-only sockaddr filter context for it.

The context describes the supplied sockaddr family, ADDR_PRESENT and
addr_len; port/address are parsed only for AF_INET/AF_INET6 when the
length covers the layout. BIND has no valid address-less form:
requests with ADDR_PRESENT clear should be rejected, and AF_UNSPEC
with ADDR_PRESENT set must still be rejected as an unknown family
rather than reading zero port/address as a wildcard.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 9eda136b6..0c515c56c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1855,6 +1855,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 				     iomsg->msg.msg_namelen);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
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

