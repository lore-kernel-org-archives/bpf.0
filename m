Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332714;
	b=C6DaAVQIVmAFsfFc8hjllxi3hc8E3gSEkfrcPlpaY7eRrBvHq6Bxveyjw2zPSaMeSIqq
	 sk9dIQwt5SsmbMGpUxOAclFYCw05cvR4OQ1IXlxvpehld0bmg45olMngRHXN/suf4xwFR
	 eldX14IahAJaONerwEiRRdicOpraQW2C1SrF9sQamn4WNy3y2hOkVr4VQlI0kVsZzz8Wp
	 JOf06LyxqTBgb6E+K5nnNBQBeOY1VmnhcCvhg6mrOqKsIiQ7kjVBX712QGssVCJ5mmaI+
	 U+WONVk4IVreo6rdB06JqSjkeP+kf2F4XrImkPo/eY4yfN7WULWbgzmG9MNoOslhOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
	b=aIbBdBaO5SxDL00WLLLEtWyl3rrdtnpk6MMk1eEzlQzY7qbJeqilSzalPuS6KP90Qzmn
	 q716aNV6QgIxwXVZGkM0thGgKjQp0wda3XZC8Nr45Rq/+bXWNzZpQU/a/aat6io6ijy+5
	 jkZIyonihaCVwtm6NnPvYHk4DPsooFyYQGOIWR1EqKeyfnhoeecrzVvVabJkkbexXNQcx
	 rO017Ru1Z5+TyA7OZNbRA1WWSXNdUG8C9Jl3YEg7Du40Rb1i8glU8Eq1j0zqMH8SAffx0
	 Bs9SaGNj89FFhA5RDr77/Jlk7GaEsXvCyFQL+NI5DYnnodZJmxoa+jkYpV30nL7Wryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A108E606A690
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A108E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso652195eec.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332713; x=1797937513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=BAJNBZGctytOk0DYlxnJLg0jO3o77KrVjzwEWz7SkTe3K/tXPJSyzywM35uDbRnwrM
         qfinAK7s1iqfMVKeI1Q7hTTL0E6Gu3ifHHahVXJCYJ2wklnNyVlkOhc6gLD87EbUq+SZ
         tn3NhcMowvoC6wp7PCLTDv5WqVqlvjh/FKS5yu1Kc4m+f23pL2jKhi89L5zanGj0PKZM
         S8SQOMox5FQzz/FUvA/40MYFGuZB+oBCMYFCMTf1NmSSGsszN58c01F2HkLj2vMrYM6h
         qb7+aufqo6kK3ioQZjT/U+otTfqOKQpJnQ1uib6TEQFTLLLXOA9k1DoW13FD36parOsp
         B/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332713; x=1797937513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=cpH7xIxKYf+RPsv/BYlAR2i/h06BNB+8Ketc41j+WrVIPrqVjlnZuBlWuCNE19+L+z
         evbZNvbPLa8h2TLzVXpSwW1GiqQVnwzO7lN5YUrBx1cwEssxMPhYOtxucaqQ9jlW4ln+
         nvAo8T2uHkwNcFfVFliHP+4/f5MlZD+4NZakfiRICKTbh4ZUGw5rFKCSINZk5kfWpVfF
         G8NOh8DrO89EY86Ojd4xvB2+RZT5HAP7+hjoBHMSPDahtz/JBx+0Ii0xqizcIbe5LYX/
         9+4hKkjV6bw5IhgkzhrEhqktxNda7WlsHuclp1F77HRHuFzREIOrUz4ZOn7y7MEUTrZK
         qsTA==
X-Forwarded-Encrypted: i=1; AL+hErGRDBaBMO3nPq0dT8P3Lw/vISU4DOLjtEPeBgZ5cz/JcEY+uKmSA2XjkZ6TWG/MKY/iyX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3rBMBYC6PqEESs069xbBeBb6oCbunIm4BdECKrt5bZGCdauth
	saO2w8wJnUJ1NHkRhryMYuxwiSXGu2XClzkzyGVV0NZcocHp57ym/0jD
X-Gm-Gg: AZFdTZeuzYpnTZHzWzOuqb/xzbKfANAe3QVyGj0hwSuY/gaOMgCISsdUmzVD0UJckSm
	JpOB75YK+D6UmkSdOF7kBMYZMbx7FSXprM3uph0dYgIQy+qMs5mf7TMxmNX5UCW9a7q4BNP8sAI
	jeBpZ3HDP/5AHjuWWxamAtVlRCT4XZSN35bYWKZB2u3SYn3OtCLY84Vfv8xBhmAmFjEVFFFJHuh
	Yu6t+yAA0J0etx/wYRgjJYqcUit5B2YP1RWDsGIYOsqJZyLXuGSTg36paXTAUtjQ1MUkLLBH8zI
	otrR3be0iI+aBcFBrzsM93g1pMBucCDmtAwvGkkot47gmosZuMOecvBEdfZP7BwlHePHTVdXRKr
	N89bj3HCAPKWUmZJXlrMVCcpOr7mcTiFBzBEU8oxKOCG7RUK8IbdZPeal9w4OQKMSq4M/Gk6HL+
	LjHy6jepsyX7I2DDJA6TxbACWGl+x8VcOPIxH0Awth80J2+H0xqkHEzzn6StrEXuB9FQJuHNJfk
	8G6h5YNCxuPq58FYTbUlI8Q5rH8X106yn2lILlrYBawXCvgAg7pTie+umlYn9NSvOMo3VAM+CUH
	zIjaHGjAGYPom/IsZp6eLtXhTI+kPWmOn8MEtPXm4v36lgMc8BrnyAejA36tArJ3
X-Received: by 2002:a05:701a:cc95:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1b75dfec007mr5572593c88.9.1797332712746;
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:58 -0800
Subject: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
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
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND can bind a socket to an arbitrary local address, which is invisible
to the BPF filter context today. Expose the bound address using the
shared sockaddr layout, matching CONNECT.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 2 ++
 io_uring/net.c                           | 8 ++++++++
 io_uring/net.h                           | 6 ++++++
 io_uring/opdef.c                         | 2 ++
 4 files changed, 18 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index 875ae1c36..a9920071c 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -54,6 +54,8 @@ struct io_uring_bpf_ctx {
 		 * socket's already connected peer.
 		 */
 		struct io_uring_bpf_sockaddr sendmsg;
+		/* BIND local address */
+		struct io_uring_bpf_sockaddr bind;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index 2c027708c..1c59c7435 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1818,6 +1818,14 @@ void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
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
index 7a002cda2..c754d19fd 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index ec91ce716..e9d84fc82 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -507,9 +507,11 @@ const struct io_issue_def io_issue_defs[] = {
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

