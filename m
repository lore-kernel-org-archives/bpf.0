Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832819;
	b=Jjrk/iVjCvOYm4OOhTtZyTDL8pDQlj9enUhITPgyhxGVoiDRdM8RP/majs56byAzdmT1
	 h5dEnE3ulqaSsgq5tslfsf+lLizHji2kY9tr5GEOehBJmI4pPm8epE6s78W5vwVdVOiRI
	 Tg9pRpz4sfMcwK+5Sc13nvMFUaRIhuBigf/h4QmHA8rE4TYMwOD8A0x5rxQbElPW+964y
	 61LR6BaiKGMTSDc/0SnzUsZ1evhc25BLnCDLojh6FgHG+b3Y690gIemDKq7WkmtoEKscs
	 CIHcEU70fRSl6WtYA5ppM0OLzjWXaTdKTBzGRPP32d83BB4tMShiigUZmYif6qayOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
	b=VHqBPKtGLn6PycsWniIzvufeAl+rfcezvEsiiBzkM+Bf75Eh+g0jgPqid7ZlA2WnNV92
	 wnJLqbMN8B6fAeLqvLYLIqAowcm7lNQBxOyTsV7n6Na2vYW7uV51K/RDVK3PtnOzCSa7Q
	 0wWI+X64qYOcEqxkfIgQRz7blq185bqW/elkex2+AX7BrR5/ybxPlV6bOfEZZ8CRUfZ4h
	 huutnnPtdJezZLSWwKuu7TsueXB0a+AtUnnhKs4gLLgmcEZiAW1EOGI1orgQHLhhsLNzq
	 tjMUows2jnrXeXMbWKj1G2Qk7jYeX0D62lt1/obEiZEakR9+GsjUOd7UMj++X90YqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaJNSge;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5F4606A68C
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5F4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaJNSge
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso75039171fa.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832817; x=1799437617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=KEaJNSgeEJCJlx2BU+WQDPc4M6GKJgZHUryokuN+VYbzwUDwbZlN/yX42v6myJdHnR
         egYryGm6UZtPNKuGFMKTjWCsNhgceccOmG3+XfoYXcWalZJ+h/JKMoBChFMrT+z871DF
         OPCf4fAdycngYpY4w5uwxtHirq8DvspJGTDTvXX/LLKJvzcEwzJVzHBONY43Lse22Hso
         R8PFMSHHDlyn17LCY9um1bzoOvAJHzl36RPu7iAvN68Nv4DvvLBa1ce+z/RNPXHfq/lo
         t1Q9OQpIxpBU37HKp8FBp+nCDqflzAvpr21XlZBaa/j4z4LWwOqr9PWwGuRaQ6JHZBQM
         VI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832817; x=1799437617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=sGC1L2KvZvy2FEBjKGaJfHkT84JwJIzkDHUcW2LTUWZ0JuN7PRGz5houz1fw30AIP8
         vr13ZtQDED0zU+W+p3lH1RpAcP5CxqT0ocF4QLm1QqW8MQQhodcUIcHeOpaEHcrkKjBR
         iK+dPtBtnmwMyJN29Eqk1cbNKs6Nn6IJdku3mI/eSvL3kopRJ4Pa1Cs32sT6sQVlPvUR
         iy59EzgPCvxEqg8AZgt8Rm2Azn9N3baDvSekbgDEU5d6Vamctx0J6JoSRZGlUW2/xg1N
         690bJSoVwBE9sc+DNuwwM0YocC11RElIuj5yzFlr+ZBB+1tqsg3av95F/MiHwuT1w0Ri
         VuZQ==
X-Forwarded-Encrypted: i=1; AL+hErHHcw5eFw0P4e5Iau0Jfefvw+1jYkbsc81E8q9uD0NbQwUNVIApWrqTA3nM9VnPg8VsLWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc+gAmg1OPv/fGOwifz5oWpf1b23QRxa2iaZvveDtI3LrWXZ6q
	lOGBWvb0LD5+SsR8HbJKGBlPLWYyhxNFn6Li3OwRxU9suGExm5liyMGM
X-Gm-Gg: AZFdTZeNVdBqmCndMBDpdTIG2CEEiehgY7UdGi83DePZirK8eL6hfTFZKFAqLMrSShq
	amGl3v+Gj5AHpjHyBA3LQQVG3UxDhpj/8IzQdzkA7jOqJjfWTzp3wZmmeYaFLoB+WKLV+m00cGU
	/+FmA7DpKJu54NdzBpjQm40EjdAU4Ih4vUUrh27BljAmMh97ZdPh1NJwkj13RQw4CN36b9v10IN
	zlkqQ7khVzu9OVxFA0ulm2BoOglRToiNDlF09EUdGH/VP1THv7lN968hKJC1EGzIdsU/cJJ+0O8
	xIaT9HuIux3ifwXLu3Vk5a0FKWaNrGPCNk0rkmutSrTINDSAoGNTLNhlLcS0WoKsb72rvy1+I7f
	v2XR72H1YX1PEadD+yM/A6Ya4be/F2qC6KBgcRavcjP4nIZzPXe4YgxF+gJ3b7wFwKes4ZOoODi
	TxcACFiCeA1FOzMo1hvhRYMUHFwlvaravsGvjnvSzd5OMKizBdvbcfJPuN6On4ChO4aZq4eo3hU
	F1dA0wAs7sl4lF0ZfQRO7gv5NSBJpC0zRqR5rddi+4Eht+oo2C8tMMmQcuU9xzlajquU1eWj0B9
	YQYMlERhtWr+ruvyRP9soauUAf1qVTOjwBaA1DEMteH22IXLwjWKsgRlfehwRsFC8PfJm+W5BqH
	vIqS07FUo4t/3YS7GeOnRSE/a9oagCEcG70G07TiqxRsyCt1i1ajkv5X9AWwz2tZp72c=
X-Received: by 2002:a05:6512:12c5:b0:5c5:c6f5:b603 with SMTP id 2adb3069b0e04-5c5c704fd24mr6180501e87.21.1798832816717;
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 3/8] tun: prepare for xdp descriptors in the ring
Date: Fri,  1 Jan 2027 21:45:33 +0200
Message-ID: <20270101194538.934666-4-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Right now tun supports 2 types of pointers in it's ptr_ring - xdp frames
and regular SKB pointers. This commit introduces the 3rd type -
xdp descriptor.

Introduce TUN_XDP_DESC_FLAG and the xdp_frame equivalent helpers for
xdp_desc.

Add struct that holds xdp_desc together with tfile that owns the queue
where this descriptor is located. This is needed for tun_ptr_free()
function to be able to return the descriptor. xdp_desc branch in
tun_ptr_free() is introduced in a later patch.

Update tun_put_user_xdp() to take data pointer and the size of data
instead of the xdp_frame for reuse on xdp_desc's. Update peek helpers
in tun and vhost to support the new pointer type.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 11 +++++++----
 drivers/vhost/net.c    |  5 ++++-
 include/linux/if_tun.h | 40 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 50 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index a177a35eeb49..304adb21c6ca 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -2168,11 +2168,10 @@ static ssize_t tun_chr_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 				struct tun_file *tfile,
-				struct xdp_frame *xdp_frame,
+				void *data, size_t size,
 				struct iov_iter *iter)
 {
 	int vnet_hdr_sz = 0;
-	size_t size = xdp_frame->len;
 	ssize_t ret;
 
 	if (tun->flags & IFF_VNET_HDR) {
@@ -2184,7 +2183,7 @@ static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 			return ret;
 	}
 
-	ret = copy_to_iter(xdp_frame->data, size, iter) + vnet_hdr_sz;
+	ret = copy_to_iter(data, size, iter) + vnet_hdr_sz;
 
 	preempt_disable();
 	dev_sw_netstats_tx_add(tun->dev, 1, ret);
@@ -2389,7 +2388,7 @@ static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 	if (tun_is_xdp_frame(ptr)) {
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
-		ret = tun_put_user_xdp(tun, tfile, xdpf, to);
+		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to);
 		xdp_return_frame(xdpf);
 	} else {
 		struct sk_buff *skb = ptr;
@@ -2850,6 +2849,10 @@ static int tun_ptr_peek_len(void *ptr)
 			struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 			return xdpf->len;
+		} else if (tun_is_xdp_desc(ptr)) {
+			struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
+
+			return entry->desc.len;
 		}
 		return __skb_array_len_with_tag(ptr);
 	} else {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..b8e2ef4661f4 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -212,8 +212,11 @@ static int vhost_net_buf_peek_len(void *ptr)
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 		return xdpf->len;
-	}
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
 
+		return entry->desc.len;
+	}
 	return __skb_array_len_with_tag(ptr);
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index eeb9ed3c5a23..d11345e0b431 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -7,9 +7,16 @@
 #define __IF_TUN_H
 
 #include <uapi/linux/if_tun.h>
+#include <uapi/linux/if_xdp.h>
 #include <uapi/linux/virtio_net.h>
 
-#define TUN_XDP_FLAG 0x1UL
+#define TUN_XDP_FLAG      0x1UL
+#define TUN_XDP_DESC_FLAG 0x2UL
+
+struct tun_xdp_desc {
+	struct tun_file *tfile;
+	struct xdp_desc desc;
+};
 
 #define TUN_MSG_UBUF 1
 #define TUN_MSG_PTR  2
@@ -30,16 +37,31 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return (unsigned long)ptr & TUN_XDP_FLAG;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return (unsigned long)ptr & TUN_XDP_DESC_FLAG;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return (void *)((unsigned long)xdp | TUN_XDP_FLAG);
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return (void *)((unsigned long)desc | TUN_XDP_DESC_FLAG);
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return (void *)((unsigned long)ptr & ~TUN_XDP_FLAG);
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return (void *)((unsigned long)ptr & ~TUN_XDP_DESC_FLAG);
+}
+
 void tun_ptr_free(void *ptr);
 #else
 #include <linux/err.h>
@@ -64,18 +86,34 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return false;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return false;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return NULL;
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return NULL;
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return NULL;
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return NULL;
+}
+
 static inline void tun_ptr_free(void *ptr)
 {
 }
 #endif /* CONFIG_TUN */
 #endif /* __IF_TUN_H */
+
-- 
2.43.0

