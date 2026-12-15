Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332707;
	b=VUdtGskarA7i/2n9RbgES/PgyPeozaN3fvWJj1+77tcSlDzIMWnbJeNBHVpfvrDXsgtR
	 bs2+vU8h+1rer3JgKhaidzb5gzVPA7QhOMCXg79b7LPPdZmjhxaG+JjJT5VxaG4Ohfzc1
	 Vjv7avdS0C5CUQYNmohpv8e1nBTI2b8xNG5PHBONwysKMBSnwCTwLyMSAJutDTYF6JJCU
	 PjAt3VtN9c96hJ++UDTryiQW3MUrVHr9WBBoHCWjSyI/rsX63z/Z/L6g+CFi/cITcshNJ
	 zrKatFyIjZukgC+JzJZ02inv6jT6V++oXal+BDQKG669QHT+xJLx6TZ84N29x4T0W8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
	b=fhU+BzW3pJNtz3RDVCykDAWbWUnB5/xZMK5dkvG8uzLsH3mhHkEq8FVUJzfLbhJntl9N
	 Z0G5H5msy/WYBZgcGhZRaVHchFXMimyvWp0QGCVj2Npk1To2uawnIBsOG+gGjiI3K1WJu
	 KIIUHWr9gmXAzbuu0ZCWmfWtz6j8dZ4EpofkWoh1z9YhDYGU/Dxbr3o1gjoZpe+wZTWeo
	 jorkuuATOunPi71lAhqEVpVU5DCzadSJhhD6sdLXnyjz7Pq+ADgY6UYEJ0/7Lb64KOz/+
	 HrtFFP39sjfPxXixFi2i+108Ac+efiuwMr87QaY3P3SQuJaMG8ptwlmMDZm3/q60SuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RoF8M/yg";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2757606A324
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2757606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoF8M/yg
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso67757eec.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332705; x=1797937505; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
        b=RoF8M/ygnzV711X2CuScMh2cGQ5fbLJ3KCarlXVgtzLYi5sqMAxmvF2RMY/6iscJIt
         xI+y3FpwotPbhOP3LXOlYhKM9AXHrq+V0Blzv/7xjOQbwMH1UzzVx/41m2B09OFGwQ+w
         5OIgI+JiY5aFqlDR899zOhuHlaP9u7lxx7UPm0Daj/nh6uf4TmkIhIqxSQM4UYaSsUoU
         yjwro67FVEE8sLOsadsvlr4hbBd0x9k6VgnOJ0nJ6p3Yz8ywGa6bMw0wNRvJ4r87GWYr
         +PzpcgMLK3zY8SmilMiepzGDS01QfSQwzXh8jWbyIdMYE+ySa2nkK80CRZ5+SM6APSfP
         MrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332705; x=1797937505;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieHEY/+toUBbcYyQg5Ry7lePKruFj8JWdLqQztWvx44=;
        b=VXZ7fCVmspz/GTU3yvMyftF1B9q06AVyDve5HH8X8Eu0DtAC+aVOBm+5uO3zQKc1Wt
         mytEWtsWya8aHfdYvNdKGjDlLlaRRgkb58Sp03/Ta54WYpngFeEnYAvCG93JGEirQtow
         O0DYUZI2WCNh5T3Z8vYEKIVoKt/fjYDnAKjHi0xPUMIWu+0CHJ4s8cDzZnAC1NQ5NRa7
         L7IUfUX13+8+fur0xQsQjUvkEGxayB04BhdUr3PcKmCnfHF5GrKuRwmJxkVH5YZf7tF2
         LDJsD/+Ws6taErRruZxdTnBGjfM9l9fyEwkqdTU98UY5aE4aSfhgw/XcpQxBrpZW1Cmn
         5C8w==
X-Forwarded-Encrypted: i=1; AL+hErGxbVzCgzHvaIMr2uVc/Zw1/9VqpdbKxaWlGAEDIR2DiuHpWcYrqqaAR+ajDyf1CZPV8dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVrG6OZsYuvhDpFjsOiDektSShww436c5buC5H2FdDcZyr6dR5
	HJ1VLdwbDTn/JATD4pfvihbCEV/4Xem7B/CXoDx73X26e5/FI2IF0TF2
X-Gm-Gg: AZFdTZcwnscUbJs2Zwva99wIQzFw7+z6dQCy1mP+Sq6f56aDQVlJ/Md64YKo9/YYmFg
	lVlQOs4Xa7foTvjghEgxwA1dEyjh5UINewjJOlLCfCLX1x/6rXg6q2A4i2c8a1GS4bj6kIUTizY
	prUW9aMOSq6trF79RtrYwkKTZtMFfiuXwCSFBRN4Y9As1h+GD9DFcFboKvS3lcpOzgbZHi+k4MF
	6Zep0Q2dizocub95Dqg4QWKzKeY4LaF7bbtG3Jzmzc/ce6wbpWrj/gPgGid+r5K9hVQivWjCzDe
	I+Gx8LZo5HO6ioHnMSy/iRuMpSM2VXJLkL9uKSumIr/lvgLUd+56AJaC+rBoHz4R1F53b+xU75p
	TMFDosJiN9wqdP3/yFW6HSmWAl17VzQ2T7iVCASTb65qIPh6O0AF1KXjv4OemWSY4ZPBH7DfM5E
	gjXVCfTG/bVaMJD2lhPRkhNtrJceObTUqF6L4CQAyUWfF15I189nAqUOnrp/1/VkDorNI7Y0wOO
	SWWx9PElQdWcfnm+LXydWvVjlL0Jx4NMn4Urtoefe+Ms5ontOmPKABqVdckqJdZP5k7oOLhRkni
	slzTFLlswddyoXLIv/sfJbifa/auEzcNDo+6mFRGV6Cyti/CLawZz5cnWeyUORmHm3d11zE6ZH8
	wMFABMUcaEg==
X-Received: by 2002:a05:701b:451a:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b6251909a8mr7169711c88.6.1797332704903;
        Tue, 15 Dec 2026 03:05:04 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:04 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:56 -0800
Subject: [RFC PATCH 1/3] io_uring/net: add shared sockaddr filter context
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
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-1-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Factor the CONNECT filter context into struct io_uring_bpf_sockaddr and
move the population logic into a helper, so that other sockaddr based
opcodes can reuse the same layout. The layout and size of
struct io_uring_bpf_ctx are unchanged.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 37 +++++++++++++++++--------------
 io_uring/net.c                           | 38 ++++++++++++++++++--------------
 2 files changed, 43 insertions(+), 32 deletions(-)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index ce7d78ab1..913c3bd9b 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -7,6 +7,25 @@
 
 #include <linux/types.h>
 
+/*
+ * Shared sockaddr context for opcodes that pass a sockaddr to the kernel.
+ *
+ * Fields are populated only when the supplied address length covers them;
+ * unpopulated fields are zero from the caller-side memset in
+ * io_uring_populate_bpf_ctx(). port and v4_addr are network byte order.
+ * Filters may only issue BPF_LD|BPF_W|BPF_ABS at 4-byte aligned offsets;
+ * load + mask for sub-word fields.
+ */
+struct io_uring_bpf_sockaddr {
+	__u32	family;	/* sa_family_t zero-extended */
+	__be16	port;
+	__u8	pad[2];
+	union {
+		__be32	v4_addr;
+		__u8	v6_addr[16];
+	};
+};
+
 /*
  * Struct passed to filters.
  */
@@ -27,22 +46,8 @@ struct io_uring_bpf_ctx {
 			__u64	mode;
 			__u64	resolve;
 		} open;
-		/*
-		 * For CONNECT: fields are populated only when addr_len covers
-		 * them; unpopulated fields are zero from the caller-side memset
-		 * in io_uring_populate_bpf_ctx(). port and v4_addr are network
-		 * byte order. Filters may only issue BPF_LD|BPF_W|BPF_ABS at
-		 * 4-byte aligned offsets; load + mask for sub-word fields.
-		 */
-		struct {
-			__u32	family;	/* sa_family_t zero-extended */
-			__be16	port;
-			__u8	pad[2];
-			union {
-				__be32	v4_addr;
-				__u8	v6_addr[16];
-			};
-		} connect;
+		/* CONNECT destination address */
+		struct io_uring_bpf_sockaddr connect;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b77..a567ae42e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1756,39 +1756,37 @@ void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 	bctx->socket.protocol = sock->protocol;
 }
 
-void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *sctx,
+					 const struct sockaddr_storage *ss,
+					 int addr_len)
 {
-	struct io_connect *conn = io_kiocb_to_cmd(req, struct io_connect);
-	struct sockaddr_storage *ss = req->async_data;
-
 	/*
-	 * move_addr_to_kernel() skips the copy for addr_len == 0, so
-	 * iomsg->addr may hold stale data from a prior CONNECT. Bail
-	 * unless addr_len covers the family discriminator.
+	 * move_addr_to_kernel() skips the copy for addr_len == 0, so async
+	 * data may hold stale contents. Only expose fields covered by the
+	 * supplied length; the caller zeroes the rest of the context.
 	 */
-	if (conn->addr_len < (int)sizeof(sa_family_t))
+	if (addr_len < (int)sizeof(sa_family_t))
 		return;
 
-	bctx->connect.family = ss->ss_family;
+	sctx->family = ss->ss_family;
 	switch (ss->ss_family) {
 	case AF_INET: {
 		struct sockaddr_in *sin = (struct sockaddr_in *)ss;
 
-		if (conn->addr_len < (int)sizeof(*sin))
+		if (addr_len < (int)sizeof(*sin))
 			break;
-		bctx->connect.port = sin->sin_port;
-		bctx->connect.v4_addr = sin->sin_addr.s_addr;
+		sctx->port = sin->sin_port;
+		sctx->v4_addr = sin->sin_addr.s_addr;
 		break;
 	}
 	case AF_INET6: {
 		struct sockaddr_in6 *sin6 = (struct sockaddr_in6 *)ss;
 
 		/* The IPv6 stack accepts SIN6_LEN_RFC2133; port and addr are in it. */
-		if (conn->addr_len < SIN6_LEN_RFC2133)
+		if (addr_len < SIN6_LEN_RFC2133)
 			break;
-		bctx->connect.port = sin6->sin6_port;
-		memcpy(bctx->connect.v6_addr, &sin6->sin6_addr,
-		       sizeof(bctx->connect.v6_addr));
+		sctx->port = sin6->sin6_port;
+		memcpy(sctx->v6_addr, &sin6->sin6_addr, sizeof(sctx->v6_addr));
 		break;
 	}
 	default:
@@ -1797,6 +1795,14 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	}
 }
 
+void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_connect *conn = io_kiocb_to_cmd(req, struct io_connect);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->connect, ss, conn->addr_len);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);

-- 
2.56.1

