Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528429;
	b=0oCGCnnzDkyRAeu7Q5MMPROk1LSzAAb62KgX/VNVsxuAm0NVw5UKzD2FgtWzaX7fu+5/
	 BmMpGt8X7WVM93xZpuK35nfZRkAMok9Qfx5SngeJQcLwn/OLj1oRU6SmSJ9dGIe3I5iH0
	 HukmlRFuxdf3RqjHcXdHjnQH4We5rnZLMIZBfylBzuceDUbq05/SUEso6Nb0L7uRRgE1+
	 kWeohNXLqhuPTCEjNWB+VU7IAwoqKXnO9xei06Rr/zVDY8x9lztbneRTDGF0a6d03b+1K
	 fC7zWd959K2cIm7ZYL1ECRYbpAT3cU+sBASW+Xmj7bqKKB4/PYBKDFRG8JLKhLD+wsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
	b=EixlM0JBqkkKanIBhNNnol+812acLK7S19fshNP8WJsM9xROLorp6u5GY6fjwnSFkIo0
	 /qiHaNHjE8IpnC1IdgLzeyJhtJm6PfJf+1o9Yly35s2mLjL+D1veS/0biIXXRZY4FFZ7M
	 g52sfDv3fVJlGNcxMIW0R/ebu5GYa+WiNwk/2EEbFsY6NjD+p8BqnHqMM3Mpda+LuMAbg
	 fsquUWpgko1FPWNKM74Z4OoK6XmxMuKFHksy0CvG0x4mQH85vnK9OS/7Qq4BJqEmS/zqV
	 JcZZOani7Ae1hcgfEb5tk5Jum9B982Y12kmBaeq/NF3pTbbIxurPjT3wn25J4OyJgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk5lGAxh;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8359B606A332
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8359B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk5lGAxh
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ece5e9717so13563701cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528428; x=1798133228; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
        b=dk5lGAxhyJ+C+0Y9qBgM8S7FrpHzBUO4eO5ZIJwIZKuYOPFZVmpBa6+acT9zGBamrS
         qjBM+3FLnQXpxBOd9rbwYOYmOuuhz4VLGnONuoREJjsHFJcVm4El/AxNdfX2+BK8Jdet
         KKdekd6pn72UYOsTatHIrL/s9J6cj545b+aC46ajd9cK90sfip5sxFN+ss/9N3OU6poe
         7dFPj8/GU5aJFWwR3E8DhpTgWcCBNnEDz5/6EFXK9xW5vqsTeXnCIYNeX2mQrE3ndy02
         QDqLjP9iguQJ4ssCxllPg9pY/lcGTbtAvFTS/XXtOZ736bDZ5oxFyPfO1JuaI14s0paD
         u3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528428; x=1798133228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
        b=pelR7Tx5DueY3tUWaxgWnKG+czeTcT9ofKZpKRfocdoGY2u1vzrCFWTOOcg3u+ozRG
         JWitJsPPXjJdlaNB2YIdqp5sf1WyvSXfMDK/eOKUqW6GBQBoGitF6uoSj/krZCdlb7rN
         osbYIJuR3pLIfxq+7XEidJE5wY4wKBQSsijlq/CD/hxO3Lgh1eJ3h2n4J1Oc4VCLvWTG
         Z0XIy1K4qHURemqJWdCWFnRu+AYYI/9Jlve0ahDJ7b0+0pJSphs/xJ0kfx6l7JLBwk3c
         oQx6Sj8SQw2VtZ0IjUzLSWZ8/4klsXpdge4Le5NKB+Iq1SoICeitLCAOiuxcTQY6P5sk
         ESvw==
X-Forwarded-Encrypted: i=1; AL+hErGH7l70B0/3TVwaDIDORuSO6ayyujnvvghZLMyf3AzV7s1dpdvw3IZ061Pvl4gswmqmRyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlrg8QRM4LZcPc6HgiXQbBGbR9GKYfhMnKi1S2mYx/cAAQB+6O
	7I+hKZlBnkNKc5eygyuzRtDJwqJ6YK0uYfOHIEDy5xC82IcPCEMs1LGrtwDwDLGMz+A=
X-Gm-Gg: AZFdTZdBHa5Q5BkHVM7yD3UmGWVxjRy4dYnQGa1DbDyMm+91shuSz/uKcP9HfsElKS+
	KKOOjYqciZO6j507h3S2wD2xetD9kYs5RyKN0/65BSIJ25x12ayBSJXGLIfmPCrVwalexKeUeZI
	U+oWkp6yxFsWsSUWeHSCiIlRP4cbM6e1OQxs8QOlba7L+ejvZAmA4UyV3VHQTG696ePeTL/zSaC
	MG5wlqyZ3AiDhzTgOtUFW+3sUbSWLkfV2PcW6DK608Pfa04W2THCrSAbj2KrU5vnzO161TIyzkQ
	v8Tqn8TZg5mP1+18ZoOKZnpGuB0Ev0qtI7z/8gICn3GwbDrNm0Fxu8IutPl4gyZrteQFle7Geom
	KgwW82HZ5mVMMtYYMSqnfJC7wUkVqn/MPZ4pJ35jEH6DJPqZO5Wkh5O8ZY1byKgnFLQHAPfSicJ
	BJcz9QxLAb5LGCYRfza8onj4BsE3w7fbiqSv3JT6H1G80j43KOYPZXm0XtHwiF3pd6h5rtaJDdM
	9tOoC/M8O2MXlHKOlo0aMHLwUSLR9D3A1Xtjio3S4Ik8TefRhtaDCJyq2sbgzrykaF/VWJgCBfo
	EceNMxJPBxlo166tRkTkLgeMQthwFcAx+2vUB5Glfw==
X-Received: by 2002:a05:622a:5e09:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-56048d8fea6mr66635661cf.32.1797528428512;
        Thu, 17 Dec 2026 09:27:08 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:71::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm49536881cf.10.2026.12.17.09.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:08 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:46 -0800
Subject: [PATCH bpf-next v2 3/6] net: Move sk_bpf_storage to the
 sock_read_tx group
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
Message-Id: <20261217-sk_storage_prefetch-v2-3-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=2196;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=FfCUz2lUIIXvUaK3PKC5tygunNc/Gd6/iZzJFcuZlGM=;
 b=lBWPAKQklCOylIThDGIaW8CXBbTHAVrcwSUDe/R8MFhODeBQhiHDwTUuECiasnqoUVYsT8kZg
 9RzToT5yl19DUU5My/cq3grzjHzmkYSHX2fD4HQVMS94CEPpEYYaz1+
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

Egress BPF programs that use sk storage read sk_bpf_storage for each
packet, and the next patches read it before each TCP transmit. The
field is in a cache line that the transmit path does not use otherwise,
so these reads often miss. Move it to sock_read_tx, which
tcp_sendmsg_locked() reads already.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 include/net/sock.h | 6 +++---
 net/core/sock.c    | 3 +++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index de23cdc894778..bec5a4424bb0b 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -514,6 +514,9 @@ struct sock {
 	u16			sk_type;
 	struct dst_entry __rcu	*sk_dst_cache;
 	netdev_features_t	sk_route_caps;
+#ifdef CONFIG_BPF_SYSCALL
+	struct bpf_local_storage __rcu	*sk_bpf_storage;
+#endif
 #ifdef CONFIG_SOCK_VALIDATE_XMIT
 	struct sk_buff*		(*sk_validate_xmit_skb)(struct sock *sk,
 							struct net_device *dev,
@@ -586,9 +589,6 @@ struct sock {
 						  struct sk_buff *skb);
 	void                    (*sk_destruct)(struct sock *sk);
 	struct sock_reuseport __rcu	*sk_reuseport_cb;
-#ifdef CONFIG_BPF_SYSCALL
-	struct bpf_local_storage __rcu	*sk_bpf_storage;
-#endif
 	struct numa_drop_counters *sk_drop_counters;
 	/* sockets using SLAB_TYPESAFE_BY_RCU can use sk_freeptr.
 	 * By the time kfree() is called, sk_rcu can not be in
diff --git a/net/core/sock.c b/net/core/sock.c
index 5ed63d2d8976f..3d0a75fa40c56 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -4692,6 +4692,9 @@ static int __init sock_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_protocol);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_dst_cache);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_route_caps);
+#ifdef CONFIG_BPF_SYSCALL
+	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_bpf_storage);
+#endif
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_gso_type);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_gso_max_size);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_allocation);

-- 
2.53.1-Meta

