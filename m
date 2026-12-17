Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528434;
	b=ym90RGSv1k7bM5Z+PEnLvQtfaBf7hstbGVj0AKltBrry7dr63Klv4JNXZnT6bEBVWnbb
	 SonrS68GGJH2KIicXEfhSkVUvIph1d9EEtyIaO0SIQd2QvdEE8BJj8GY5+gB4p7a53zAr
	 fKbFxhIxWNtgGseReY2zgimpQfXh1ul8qX/ignJMtqSiCheje9ZlMcUYf8rnhlTNiP2Fd
	 YafUiO4JKtz7zHY8yhzEd51q89Pu2qkvhVlxqpV2gspHEkqODeyYi4VgjgGyIC0iOAdkI
	 cn4wHUYlgiEk7j5slZkZok6SohJCXwjsL2zNwUB69NagiC47jXLwVyAz+GbAThMnjoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4Tr2NsFGVARSPBy8kr9n56ClC18yvenLXaC/qIm/XQ=;
	b=B+rNx5EaTczsTQr7bLiKs6kp9BZV7agGp9Ms810i1IdSbzhsi4og9MZVwHoUuqopyXbh
	 unTwMRMhvYH8suvoKo5xLtvKSPWsHAKfC7CkpyyKZZrhyNzkk7CKeF8lJ1m3q88pSlNeH
	 YIRcQWgnnexgYUnMQgRNg8gL6fH/LrKP4EtozRJIZ9m9L6Suc5bTNL4G4mq9IBzDpg925
	 srs3TBsbUIKgUf1e2UyshZRulr17/hnrNRUfj0vBsELz/bsBbuw7XtzZoOqzNNlD4bWC0
	 zvwlZc6eIVKrq2SNiB1NINZfGUle6lDs3hI8ksFlbGwxWDDYZlDODOM6vYibwomM44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqLfYVqY;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DC9606A333
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DC9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqLfYVqY
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91f0274f88cso9718046d6.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528433; x=1798133233; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4Tr2NsFGVARSPBy8kr9n56ClC18yvenLXaC/qIm/XQ=;
        b=wqLfYVqY6l3+6oqkrkaZYjoSSrT6VRty4pCjNiDRY9NxKhe19PsLOG9nGDj86wVzNA
         C+FswbGmY+gTZZWOFt5JMkU49KbmvA7XR9r+zg5VumnIpahcEGhvzahZsjyjnc0sPghQ
         3ffsDhaJn7MGVo5pHdnLUrXoSDFDNNuvIZrg55ZDpkFFb2D1MZwuaAR0OxlAzgtIG3Bd
         1GxNhrZUsFF0hkX6queeGLQHcQisYtEwj+ysD9FRNvVTFzfIAt7OTJm9Us9+EVG3anwl
         A3TelAT10DOs7pW4ZZRbUYRjduUx4SWA7rqEoKU9ZCPIuEtXkqlHJZLbDNxWgpBobU2W
         +YEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528433; x=1798133233;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4Tr2NsFGVARSPBy8kr9n56ClC18yvenLXaC/qIm/XQ=;
        b=bFTgIb/QiegMgWCtI2mOtbUf2BsmMRA2x5+SyylsikV1wXDNWKi93z6tHJ4/5GctBT
         qgf8Sd8fUnQ97BoHRX9sJO+yjsP2XIiF8cWRztgmlGZXTazXWVSQ3a0IZ0Ay2zOk/qIx
         rKF+GasNVOYWftlzjw+eL1MwlV0aNDTL/M22yWZzXqJd7nkEUDGpLNV//VuhQHsare2o
         bdjK5q15DXqgoj5r2PE5QWJn1u5NeIM2L7xeuyzxW9PfmIC0QIRqjBJZBpVDv/sQmSI3
         etYmKDw9yGP9gsvNEBBLY5wM6+IeC+fwIEYpLMpyZreuJTAijQBSFHk1LmeAi/qcZtCu
         ShYw==
X-Forwarded-Encrypted: i=1; AL+hErFdP2qXU9acOdo5+Bxi2q44Tj9e+HbsgzVxTG3j9S6F1NgJlL3C9le2vM1WbvnHk9IP5xE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF03yElqhZlBpp+Mv1at0WIKwFgqTV7hsHCBGA0qzWZqFI2pBii
	nL3NJV5uQEAg1Z4yHSzz/mnBa4Q4XJiyoZiHj+vsGu1z4TffdhoUkNOz+tzsnGqyqog=
X-Gm-Gg: AZFdTZe4TezbnRIvFYWUuydLeyb4J9QrrZ+54qrcfBmMypqh22CKmP+6dE67z+6fCh7
	77qYLIHl+DilOEDflObIHPm0D26SMzXKsO1Ot+ApGEHMO1IKMa1O+etFKwgBBHMeLcSNP9r5IfJ
	fJ8vbpc/GCZj1HEAeXh4hglK30wIB5Z28boVhSJWrghqS/OebRVpNxQWOD7LKmtcp80ZqTNkiK6
	qePrt4VOkCsF9NEFrhQcYBYCztF6wPQ88bIAPM8gj7bqUBYD9Dt+KtquzjN59KHf1yJ3bCTy+FD
	sdZRicsflFlnapHUP8Axw/82k7N5oKom9bjD2Y/t4SdB0Vqa8oLMxXTZ1o5jfKOWdzm/GnCyXX5
	GXWtuZlXIW7uGarFQVxBBl0BHWv+bObHwDsLJJCGBAA3fINLXuWntookz1jDLozkZ1eBo25gc5H
	vAbefR8AOnmAXH2sRIF4AApMAtZ8P/Mmpf+Xs0AAUmj320lOd6b2sCc3XxMO9hcfaURqMxdI/vB
	1OlUm4Y/OK+SAJ1Vw4A8KOOzk5qckzMKAGd3af4wXR89mxI9UrJ4jwzBkb/yAwWCE1Rr4r3wI6o
	gBMpadtNJmRgYN9eHNKyjkgqctJREkhIA83VLw==
X-Received: by 2002:a05:6214:5a03:b0:924:494d:6c1d with SMTP id 6a1803df08f44-92453389a58mr48227086d6.39.1797528432910;
        Thu, 17 Dec 2026 09:27:12 -0800 (PST)
Received: from localhost ([2a03:2880:30ff::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm48230646d6.4.2026.12.17.09.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:12 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:48 -0800
Subject: [PATCH bpf-next v2 5/6] bpf: tcp: Prefetch values of hot sk
 storage maps before transmit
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
Message-Id: <20261217-sk_storage_prefetch-v2-5-20d342ea2f4f@meta.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=7185;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=SrGw+yJUH4abzxT/nbBZjzYleJjSm5Vz17QOLXmjuLc=;
 b=ts6k5F+QhMzBWBpnGtCW4Q/2UDHLeCLVNliM2SJEDljuUvKfsCanbaMMC0VnzyF38Y9hJ+rcx
 AZMBJqJu5+1BnqJNXkbWaYuZAv2X2yZypBWAL0CyMc+F3OPTwpGfO3q
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

After cache[], the lookup still waits for the element. Programs look up
the same few maps on most packets, so learn these maps on each CPU and
prefetch their elements just before ->queue_xmit().

Each bpf_sk_storage_get() marks the cache[] slot of its map on the CPU,
and the hook prefetches the elements of the marked slots. The marks are
cleared after 256 transmits of the CPU that find a mark, so that a slot
stops being prefetched when programs stop using it. As in the
prototype, a u8 counter that wraps counts the transmits. While no slot
is marked on a CPU, the cache[] prefetch is off too. The second cache
line of cache[] is prefetched only when a marked slot is in it.

The lookups of all programs mark slots, for all sockets. The hint is
only a prefetch: a map that egress programs do not use costs one
prefetch on each transmit. Maps that share a cache[] slot share one
mark.

The hook is inline and the per-CPU state is in the header, so that a
transmit with no marked slot makes no call and no write. A lookup
writes its mark only when the mark is not set.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 include/net/bpf_sk_storage.h | 39 +++++++++++++++++++++++++++++++++++++--
 net/core/bpf_sk_storage.c    | 40 ++++++++++++++++++++++++++++++++++++++++
 net/ipv4/tcp_output.c        |  1 +
 3 files changed, 78 insertions(+), 2 deletions(-)

diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
index c97cbc299bbb2..9a9db7c4b909d 100644
--- a/include/net/bpf_sk_storage.h
+++ b/include/net/bpf_sk_storage.h
@@ -14,6 +14,7 @@
 #include <uapi/linux/btf.h>
 #include <linux/bpf_local_storage.h>
 #include <linux/jump_label.h>
+#include <linux/percpu.h>
 #include <linux/prefetch.h>
 
 struct sock;
@@ -33,6 +34,16 @@ struct nlattr;
 #ifdef CONFIG_BPF_SYSCALL
 DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
 
+/* Per CPU hint of the TCP transmit hooks, see net/core/bpf_sk_storage.c */
+struct bpf_sk_storage_xmit {
+	u16 seen;		/* Slots of cache[] looked up in this round */
+	u8 round;		/* Transmits with a marked slot, wraps at 256 */
+};
+
+DECLARE_PER_CPU_ALIGNED(struct bpf_sk_storage_xmit, bpf_sk_storage_xmit);
+
+void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot);
+
 /*
  * Prefetch cache[] of the storage of sk before a TCP transmit, so that an
  * egress program does not wait for it. There is no RCU read lock: the storage
@@ -42,18 +53,41 @@ DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
 static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
 {
 	const void *storage;
+	u16 seen;
 
 	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
 		return;
+	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
+	if (!seen)
+		return;
 	storage = rcu_access_pointer(sk->sk_bpf_storage);
 	if (!storage)
 		return;
-	/* cache[] is at the start of the storage: one or two cache lines */
+	/*
+	 * cache[] is at the start of the storage. Prefetch the second cache line
+	 * only when a marked slot is in it.
+	 */
 	prefetchw(storage);
-	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
+	if (fls(seen) * sizeof(void *) > SMP_CACHE_BYTES)
 		prefetchw(storage + SMP_CACHE_BYTES);
 }
 
+/* Prefetch the values of sk in the slots seen in this round of 256 transmits */
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk)
+{
+	u16 seen;
+
+	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
+		return;
+	seen = this_cpu_read(bpf_sk_storage_xmit.seen);
+	if (!seen)
+		return;
+	if (unlikely(!this_cpu_inc_return(bpf_sk_storage_xmit.round)))
+		this_cpu_write(bpf_sk_storage_xmit.seen, 0);
+	if (rcu_access_pointer(sk->sk_bpf_storage))
+		bpf_sk_storage_prefetch_hot(sk, seen);
+}
+
 int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
 struct bpf_sk_storage_diag *
 bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
@@ -64,6 +98,7 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag *diag,
 			    unsigned int *res_diag_size);
 #else
 static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk) {}
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk) {}
 static inline int bpf_sk_storage_clone(const struct sock *sk,
 				       struct sock *newsk)
 {
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 875fff681869e..a98445e191e7f 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -39,6 +39,45 @@ static void bpf_sk_storage_key_fn(struct work_struct *work)
 
 static DECLARE_DELAYED_WORK(sk_storage_key_work, bpf_sk_storage_key_fn);
 
+/*
+ * Each bpf_sk_storage_get() marks the slot of its map in cache[] on this CPU,
+ * and the transmit hooks prefetch the storage and the values of the marked
+ * slots. The marks are cleared after 256 transmits on this CPU that find a
+ * mark, so that a slot stops being prefetched when programs stop using it.
+ *
+ * Programs, softirqs and the transmit path on a CPU can race, and a task can
+ * move to another CPU in a hook. Thus a prefetch can be lost or wasted for one
+ * round.
+ */
+DEFINE_PER_CPU_ALIGNED(struct bpf_sk_storage_xmit, bpf_sk_storage_xmit);
+
+/* As in a lookup, the RCU read lock keeps the storage and the elements */
+void bpf_sk_storage_prefetch_hot(const struct sock *sk, unsigned long hot)
+{
+	struct bpf_local_storage_data *sdata;
+	struct bpf_local_storage *storage;
+	int i;
+
+	guard(rcu)();
+	storage = rcu_dereference(sk->sk_bpf_storage);
+	if (!storage)
+		return;
+	for_each_set_bit(i, &hot, BPF_LOCAL_STORAGE_CACHE_SIZE) {
+		sdata = rcu_dereference(storage->cache[i]);
+		if (sdata)
+			prefetchw(sdata);
+	}
+}
+
+static void bpf_sk_storage_xmit_mark(struct bpf_map *map)
+{
+	u16 idx = ((struct bpf_local_storage_map *)map)->cache_idx;
+
+	/* Most lookups find the mark already set: then skip the write */
+	if (unlikely(!(this_cpu_read(bpf_sk_storage_xmit.seen) & BIT(idx))))
+		this_cpu_or(bpf_sk_storage_xmit.seen, BIT(idx));
+}
+
 static struct bpf_local_storage_data *
 bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 {
@@ -270,6 +309,7 @@ BPF_CALL_4(bpf_sk_storage_get, struct bpf_map *, map, struct sock *, sk,
 	if (!sk || !sk_fullsock(sk) || flags > BPF_SK_STORAGE_GET_F_CREATE)
 		return (unsigned long)NULL;
 
+	bpf_sk_storage_xmit_mark(map);
 	sdata = bpf_sk_storage_lookup(sk, map, true);
 	if (sdata)
 		return (unsigned long)sdata->data;
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index af91576a980b2..26949dba5b505 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -1771,6 +1771,7 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 
 	tcp_add_tx_delay(skb, tp);
 
+	bpf_sk_storage_prefetch_values(sk);
 	err = INDIRECT_CALL_INET(icsk->icsk_af_ops->queue_xmit,
 				 inet6_csk_xmit, ip_queue_xmit,
 				 sk, skb, &inet->cork.fl);

-- 
2.53.1-Meta

