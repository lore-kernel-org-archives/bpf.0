Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528432;
	b=ZuJQqwyK3BGO5bONgG4IIpvW+vQRL0h07ew6SPhTd9FmfPLgo2MtPqoOeG0XKe5qtdrZ
	 8O2Kk+lYdN7ysuBGK3nVXC1iSoytPwcMLtrI2y0yiLJKL09r7y4Q58en9sCXmf/S790xk
	 YSkMlFV0WsbY/IQr2RcDSlXdn4MJPEDvXk1A6eCBucWfPY2NS8mtRhPElAFAEhUuMNiI1
	 AVStxhO5yuh4HixIkMv/03XFE++wyEdmNls1ZxzNHpc0Y22S7ZJHOxqJjG8t3BbRtEeWD
	 zCvG1cBTaE8yVNbAVATeyQ6YXOeCi1GbMVhAA7RbwNYjMdO3bA5hGFazdFt6EWnRbYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NyLDUboXr0rknnqYKStQNwI4UJWU6GKtaAF4RLfrJDY=;
	b=IM3Sv8su57NnCJ/qEo7v5KWwGympakmUxsr3R18/7pN2pQ/RxGdM8u8zw9CdKy1nMHAy
	 5XnfBbxmhGzjjQq9ql+NVoiOiO560YkLAaXdlK5gP0n2My5M4wU3oT9juzSTg1HnPPdry
	 hLjms/ly1JlwJAy/hzdpk8Ounsg2Hp7XqGCpxnGyCyzx6HWWgwBs8L0+ySERXuEzx2poI
	 bg9ahM70XAOyn9ZiMZg/SXC6vjcQTRdKzfgqx034YNivPZ7MSSHR6kXsToWGqX03SFGBq
	 g6AFcd0Y9t4OmUpUTo1yYucKQt2t3bmffMz40b1U/4eKa9LIx19kSb8+e4pdtKDuMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsBNkrQd;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10583606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10583606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsBNkrQd
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9245325b810so9205766d6.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528431; x=1798133231; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyLDUboXr0rknnqYKStQNwI4UJWU6GKtaAF4RLfrJDY=;
        b=vsBNkrQdJVtKmYXBUecEpX7QqIEQP0P9XY1RBFHxO6LZgjkO8MD6A24Vw0rwTzCUP4
         lDdy74h8MawyS3oEt5bd8JW4AfQjxzGTWRCEuE8nFLi4Fl3P7KZQn9r+9iQq19G+wrl3
         iWtqtHXA4dfBEXOk56urTJIED8nikm4FtDPeFKBQQTk/30Op33HPJhGcHAKkIm1hOl1L
         bioYzthNl4XjNEgO9wpeuAeBZ2mYGRK5zXayt+2oMmTY4qlWlCVNlg1mD/RzzKUnkCXm
         Jz26buneBGlxo/QfcUejbPi3OUbe+sRqyjh37Oga0Ih9ZLYUFCSV+I8Ft4U5ZL7oqmKb
         Efjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528431; x=1798133231;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyLDUboXr0rknnqYKStQNwI4UJWU6GKtaAF4RLfrJDY=;
        b=FonAA0c8e2OjZ+/Dlmmw4uwleNDHRb7WJgGQzolGjhqTE6ssatZ5j+6njkBVtAk2pt
         LmhX0dmdkTR06jr6D5MAdK6v2jQZZbBWV9LBX2vxJ3QWMBO0UHaJ5amzKxJGpGWL6z5I
         T/ycq2gN/cx6kict2e91XPPyePrhqEktECCIo8iOyNYL/MVUbArj2zUsDjcYhqTgQ6GC
         bYw5dAhudHa4/y1IIYc/v/fJbT0wqh6l7hExfEtro787y03mV0LKfH7szQF5H704lsrB
         o7mIQwYbkQJp3uPvu9ZeQpKDxMBQkWKe7THAPFz/BDNCAMDRFZWz9Zw2/g6UUAg6QkwW
         vw5Q==
X-Forwarded-Encrypted: i=1; AL+hErFy6L8gyaX2gnvbi1S0YlEZf286oUFEqx2pHprzrWTdGZyHw4hFrB7cpM4TvTHmlQMNzEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFABYDitB0IvrZxxPWGD0j4BDKLUwZa8KnCJgs3GogRAykQhaRg
	JmkPcL6e5WuJTyH5aE0RaxvwoO7DMv/A1HnsrkeIBenqBMixPDctH9FQ2lWI3FkT6zs=
X-Gm-Gg: AZFdTZcZJMGYIiu0rCCLwowj3NcR2tGvgVmJNDnnj8GhZ6XPk69K9yJpRs83ik6lrMa
	bK7qugSh+L64yPudrLaPEV89hV31N9/sPzCsghpr7kk6r3c5LH4zaEsNNHLAu8e0Paekh+FYM25
	9l5aVyV8HCkH6SY7g/ELXQRqeyeMIz0srgtki2jVXkHrW1YTlmXPd789xE83FmzoFUOJ32zIEdL
	KEQ/tSk4DEI/lshvuFebcgWxMhaYly9F6CmwgRCENnHne1nwnZkpxtNrucZJJ8nMVRS77UjHBOQ
	qHHHNh1dKEpFyDTPj9W18fjDqpR2rHwbNJsEvp998584vtShwsl1puvOqo7cVHRQn7B+Jg5Nvke
	6VkRgGlkWa0TdlIGNQzzbqX7VO78p+i8RR1dKZyxrsyKAUjulvu6xuArqsstKL4x76bl0BB0lFm
	vvDVtFO/cx+u7pbMb+bc3dqOYCc4xIW/0N57ELjGdvdZjeCQvv3OL2POinny/LZT/2s/3n7ocp2
	S/rBWzdidBKF7/bpxDKSCclDCPtLcEYMoVZl2cixLPA1f1s0SfqRYgrzwhZFRqHk2hjmPR7MvGv
	MYQDmcZVmrBNxTzQ+OFhLPCW7UJdeaUZcq10kw7PnQ==
X-Received: by 2002:a05:6214:53c5:b0:923:e204:c27f with SMTP id 6a1803df08f44-924535e1f9dmr48495346d6.29.1797528430781;
        Thu, 17 Dec 2026 09:27:10 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm48615466d6.2.2026.12.17.09.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:10 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:47 -0800
Subject: [PATCH bpf-next v2 4/6] bpf: tcp: Prefetch sk storage cache[]
 before TCP transmit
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
Message-Id: <20261217-sk_storage_prefetch-v2-4-20d342ea2f4f@meta.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=6488;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=CbkmGW7jyN/o7QOGijeFISbTvWUui/G6qCdpizJ3F5c=;
 b=YbYiG9vuZl3qialfkedwNBNfAr8wlo6P2PNGf+RAezjwfS8H0ZHCAxnium73n4Xa35PTbXMey
 9kH7BTfMvaLBxiC92zJL4ILJBKyrudbbq0IO0Rg/CrFuk+L8zZ4vjUt
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

An egress program that looks up the sk storage of a cold socket waits for
two cache misses in a row. The first miss is on cache[] of the storage,
and the second miss is on the element. TCP knows the socket early, so
prefetch cache[] when sendmsg starts and when a transmit starts.

The hooks are on while an sk storage map exists. Until the next patch,
they prefetch on each transmit of each socket that has sk storage.

Map create can run with migration disabled, for example from a light
skeleton loader, and map free always runs with migration disabled. A
change of a static key takes cpus_read_lock(), which can then deadlock
with a CPU offline. Thus a work item sets the key from a count of the
maps.

On x86-64, clang emits no instruction for prefetch(), because the kernel
builds with -mno-sse. Thus the hooks use prefetchw(), which is inline asm
there.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN8A36W906WG.1BTUYRC2FIIR@gmail.com/
Link: https://github.com/llvm/llvm-project/pull/248194
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 include/net/bpf_sk_storage.h | 26 ++++++++++++++++++++++++++
 net/core/bpf_sk_storage.c    | 31 ++++++++++++++++++++++++++++++-
 net/ipv4/tcp.c               |  2 ++
 net/ipv4/tcp_output.c        |  2 ++
 4 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
index 2926f1f00d656..c97cbc299bbb2 100644
--- a/include/net/bpf_sk_storage.h
+++ b/include/net/bpf_sk_storage.h
@@ -13,6 +13,8 @@
 #include <uapi/linux/sock_diag.h>
 #include <uapi/linux/btf.h>
 #include <linux/bpf_local_storage.h>
+#include <linux/jump_label.h>
+#include <linux/prefetch.h>
 
 struct sock;
 
@@ -29,6 +31,29 @@ struct sk_buff;
 struct nlattr;
 
 #ifdef CONFIG_BPF_SYSCALL
+DECLARE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
+
+/*
+ * Prefetch cache[] of the storage of sk before a TCP transmit, so that an
+ * egress program does not wait for it. There is no RCU read lock: the storage
+ * can be freed at any time, so only prefetch it and never load from it.
+ * On x86-64, clang emits no instruction for prefetch(), so use prefetchw().
+ */
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
+{
+	const void *storage;
+
+	if (!static_branch_unlikely(&bpf_sk_storage_xmit_key))
+		return;
+	storage = rcu_access_pointer(sk->sk_bpf_storage);
+	if (!storage)
+		return;
+	/* cache[] is at the start of the storage: one or two cache lines */
+	prefetchw(storage);
+	if (sizeof_field(struct bpf_local_storage, cache) > SMP_CACHE_BYTES)
+		prefetchw(storage + SMP_CACHE_BYTES);
+}
+
 int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
 struct bpf_sk_storage_diag *
 bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
@@ -38,6 +63,7 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag *diag,
 			    int stg_array_type,
 			    unsigned int *res_diag_size);
 #else
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk) {}
 static inline int bpf_sk_storage_clone(const struct sock *sk,
 				       struct sock *newsk)
 {
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 67288177492ac..875fff681869e 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -17,6 +17,28 @@
 
 DEFINE_BPF_STORAGE_CACHE(sk_cache);
 
+DEFINE_STATIC_KEY_FALSE(bpf_sk_storage_xmit_key);
+
+/*
+ * The TCP transmit hooks are on while an sk storage map exists. Map create can
+ * run with migration disabled (a light skeleton loader is a BPF syscall
+ * program), and map free always runs with migration disabled. A change of a
+ * static key takes cpus_read_lock(), which can then deadlock with a CPU
+ * offline. So only a work item changes the key. The key gates a prefetch only,
+ * so it can lag behind the maps.
+ */
+static atomic_t sk_storage_maps;
+
+static void bpf_sk_storage_key_fn(struct work_struct *work)
+{
+	if (atomic_read(&sk_storage_maps))
+		static_branch_enable(&bpf_sk_storage_xmit_key);
+	else
+		static_branch_disable(&bpf_sk_storage_xmit_key);
+}
+
+static DECLARE_DELAYED_WORK(sk_storage_key_work, bpf_sk_storage_key_fn);
+
 static struct bpf_local_storage_data *
 bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 {
@@ -64,11 +86,18 @@ void bpf_sk_storage_free(struct sock *sk)
 static void bpf_sk_storage_map_free(struct bpf_map *map)
 {
 	bpf_local_storage_map_free(map, &sk_cache);
+	/* Later, so that maps that come and go patch less text */
+	if (atomic_dec_and_test(&sk_storage_maps))
+		mod_delayed_work(system_dfl_wq, &sk_storage_key_work, HZ);
 }
 
 static struct bpf_map *bpf_sk_storage_map_alloc(union bpf_attr *attr)
 {
-	return bpf_local_storage_map_alloc(attr, &sk_cache);
+	struct bpf_map *map = bpf_local_storage_map_alloc(attr, &sk_cache);
+
+	if (!IS_ERR(map) && atomic_inc_return(&sk_storage_maps) == 1)
+		mod_delayed_work(system_dfl_wq, &sk_storage_key_work, 0);
+	return map;
 }
 
 static int notsupp_get_next_key(struct bpf_map *map, void *key,
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef..b4b0826496791 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -273,6 +273,7 @@
 #include <net/inet_common.h>
 #include <net/inet_ecn.h>
 #include <net/tcp.h>
+#include <net/bpf_sk_storage.h>
 #include <net/tcp_ecn.h>
 #include <net/mptcp.h>
 #include <net/proto_memory.h>
@@ -1133,6 +1134,7 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 	int zc = 0;
 	long timeo;
 
+	bpf_sk_storage_prefetch_cache(sk);
 	flags = msg->msg_flags;
 
 	sockc = (struct sockcm_cookie){ .tsflags = READ_ONCE(sk->sk_tsflags) };
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 7343157b70923..af91576a980b2 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -38,6 +38,7 @@
 #define pr_fmt(fmt) "TCP: " fmt
 
 #include <net/tcp.h>
+#include <net/bpf_sk_storage.h>
 #include <net/tcp_ecn.h>
 #include <net/mptcp.h>
 #include <net/smc.h>
@@ -1605,6 +1606,7 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 	int err;
 
 	BUG_ON(!skb || !tcp_skb_pcount(skb));
+	bpf_sk_storage_prefetch_cache(sk);
 	tp = tcp_sk(sk);
 	prior_wstamp = tp->tcp_wstamp_ns;
 	tp->tcp_wstamp_ns = max(tp->tcp_wstamp_ns, tp->tcp_clock_cache);

-- 
2.53.1-Meta

