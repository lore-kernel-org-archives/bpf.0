Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014737;
	b=2BOTJ1kIi3xclnk+/mOSAZ8t4Um9cgMxUgnkP4QtqlZHSrpRrqeOh7jK2+3FFfRJAmSz
	 Y4YjDxhzIwTj1pbeY3mzbKBpFXNPAQB3rRv65tuV//bK5R24vTwDYg6K3F11BkUakmEB+
	 VcuyrM7E7BWUM2gQ7cfYbywgJq+34LPkO2eG1BKh3AvNmB5bnr1TWoD57Kx9OUnjLsYxx
	 FDhtutUitop3kqWbJZ2gKXfItdTdlDiy6qkL3mbvSmLSW3fA2pIm0Kr/sxYd5QK4mf4vA
	 l+LgCsGt9tHNaZL/+oWiimNoZADaDF1NJpQMni28yrXcW4sJhsTzcTZtpVK18aaBykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
	b=o8aH+BZZnMDjNZV72EAg9IipzBnUGer318yHBrBGY+W67xOJ9oCgvnIm1KcESmqcRikW
	 fRZ+560wjQEWRkvJklaGwDcLplZGbMQjYFrJWLaS2WMGEqsnLXBgtSPBq+CA6a5V3JkJR
	 70uTeGS8v9HW+jTuY5sRB+joEXHjkk0j+jZpA+h1OjCpHPEJbSXvfTrJt8+pLNBQP2LqZ
	 KAzrWajsa54uTsrBP/ePfn0AwFmX6uKsA8JYho/UjKX/5mENcwiMDXtmM9Mxmgob3xqKL
	 SG7zNzyRxRg4Lv1f0dG8F22D6I7w+FoPv4OCAHuFgw1JNgPsIWy0dIHtJDHV0O5PiOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TF5d4h/e";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37F1606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 04:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37F1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF5d4h/e
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0213202fdso50760535ad.3
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 20:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014736; x=1796619536; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
        b=TF5d4h/e4NZUWCjDOvhsCQUDhvmAN6lMdJmYCoHqeWtRLRboJ2weqW/ik1ZySd7VMK
         Mp95reVO19zR0BNBlkYiamA9lzQfliL8tlCSnW7t2ruWmaSBRVlD+0Wu49NAAiDNZkhm
         2dCABwVPEqmtDOUH7uPfef60lZqlY7xCXJ2xar1D9Kuu0hD/tD/pgHWO8J+M+6HSZd2+
         iuJs3Mrmo1vxYKGzNgrNdHhG1KKhsNrLKi/3AumI9CTmwceHm/dzhd6VCxa1z+F8T4wv
         R8bZaMGI8NgtUXfr6Dshs14nKpVO82Y8MnLvQlmJ3EIXKt+TzTw50bsknStN00QQt9op
         clkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014736; x=1796619536;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
        b=IYC1TNXC/kgJb1FunqbsiBNXJnc/ynnFadHqdOqJJYD/BdGBN77DXqrAkxZ7JSUd30
         D0aLkT3OTmR7lZYpMJ5Y3xzAkHJcdt3aCFm9Dr8Dw6atwh33QlZ7UZhbWdmOkXiaoHT6
         d/xmXCg3PxcGac6B6Xdl5d7k7I3+Fpku2GHEct1yh3t3TiaV57CnBQkqQfCMyAKtz0rg
         5stV9cetSXzGSTtwzSYgyilUpndeQyZ/yyO6Pv0bqMisbyX3c3h7kUrmoR7WqLHCBAf7
         yTzTBjlZIhwi9UrhUMWxjW6H2sBuEg6P08q73f3CpKS2+pBd51MT8+juhUHW/JakkK3K
         L2Fw==
X-Forwarded-Encrypted: i=1; AL+hErHLwFBh4TaoCBFh7+jrZJqBuUS3sjxKtetqMJvRMllB2kpfw7AscRS2PT86yabTaXrCqfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iYDcNF7KN4D6T096S6I3weJWdfRvsMs0puFVfCa7fLjrlHQWg
	tz+V1qCV0HiqI0VaQNsj5GcJaX+RMkrbLPLe2JIhMDO0KWAO+e24QJUl
X-Gm-Gg: AZFdTZfIKam3CDsoJPnuzL7jLZKHn+yENzCyYuH3xKB/Ysd9JNnqD3hvzI8XQwgmIDh
	enqnPs9rQFOTOkvIKjGxaCXV9pXiWAxx1xGk82ucdqPTJPDPXesuA1wOyG1kFzMftpunekYOQOm
	SGv1uNvp1X3Dvj4SGwI6W+iGPsxNpUjeauxELEYZCnEhlCsP7tr7ePfwSzj2lGEgjFaSqH6FEzj
	f+88sSCeVXcIyfZ0a0k0U/G8Y7CHm2xd5korfaJnO2cGcA0nd1LcRclAuy2KWfvB1Bt7mE8oy6K
	nzx5S0R3Rn5fEv/doBkB3DNac+mjo5z+mo8t1X/nJGYAo3QzPXcSecCTeesgQdMvCdV6j5WUJ8M
	+BWbWLea2/F7XKIaLS8dbz/HW2uZUiabkziExGzhvSpmyTw2JrVQYA3mTdbQt0wgalIcGmIrZys
	tvD5aU7AzFGKBdsSrWYsCRdlk1kRG+acITiQrUt5L4tY8ny1SRC+10xtUF/Hrs6EFU8cfkxgehR
	5hCahK3Y+iFHAYVSjjuf5IhR0uIXtBqCrGOMBbeORI+I8bNQ48hBYfhdaXkfescmnmVJHqOIzVv
	ALNUe9cY/zkDcFT9x2TmYZGWlQHYByS31DYW9OcDSuKYP3a/u7UEVdI11pAlAK3LzgD2Cts3xpF
	fRkgsyRCVumyTGHGdj2qGTmZM20ZrAVT90Q==
X-Received: by 2002:a17:902:ecc1:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f0f6a223afmr136515125ad.8.1796014735751;
        Sun, 29 Nov 2026 20:58:55 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm162196255ad.1.2026.11.29.20.58.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 20:58:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 04:58:54 +0000
Message-Id: <DN8A36W906WG.1BTUYRC2FIIR@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
In-Reply-To: <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 04:57 PM Alexei Starovoitov <alexei.starovoitov@gmail.com> wrote:
> 1. Move sk_bpf_storage to a tx-hot line. It's a one-line change that may remove the first miss.
> 2. Prefetch early. Under a static key, prefetch sk->sk_bpf_storage in the TCP transmit path, well before tc egress runs. That hides the second miss.
> 3. Prefetch the sibling. Once cache[] is loaded, the other map's pointer is already there, so the first lookup can do prefetch(cache[B]).

Numbers are back...
1 gives nothing.
2 and 3 together are on par with this series.
It's better to do 3 early too. The diff below hides both misses:

  tcp_sendmsg(), __tcp_transmit_skb()   prefetch storage->cache[]
  right before ->queue_xmit()           prefetch cache[i] of hot maps
  tc, cgroup, fentry, ...               lookup hits

A map is hot when it was looked up for the socket that has just sent a
packet. It's learned per cpu and ages out after 256 packets, so it
doesn't depend on the prog type or the hook.
No uapi, no new limits, no change to the layout.

A copy of your workload: 131k loopback connections, 9 maps per socket,
2 progs, Zen 5 KVM guest. ns per request against bpf-next, +- 60:

                        this series   selem in the tail   diff below
  --------------------  -----------   -----------------   ----------
  tcx egress                   -540                -550         -840
  tcx egress, quickack         -570                -380         -860
  cgroup egress                -300                   -         -700
  fentry/ip_output             -340                   -         -530
  cold, no progs               +100                   -          +60
  hot, 8 connections            -20                   -          +15

The two lookups in tcx go from 190 and 85 ns to 10 and 1 ns.
Prefetch of all entries of cache[] is simpler, but it's ~200 ns worse
with 9 maps.

The static key is on while an sk storage map exists. Then the hooks cost
~10 ns per packet.
Only TCP transmit and sk storage are covered. IPv6 is not measured.

Could you pls run it on your setup?

diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
index 2926f1f00d65..b7e78c4739cc 100644
--- a/include/net/bpf_sk_storage.h
+++ b/include/net/bpf_sk_storage.h
@@ -13,6 +13,8 @@
 #include <uapi/linux/sock_diag.h>
 #include <uapi/linux/btf.h>
 #include <linux/bpf_local_storage.h>
+#include <linux/jump_label_ratelimit.h>
+#include <linux/prefetch.h>
 
 struct sock;
 
@@ -29,6 +31,27 @@ struct sk_buff;
 struct nlattr;
 
 #ifdef CONFIG_BPF_SYSCALL
+extern struct static_key_false_deferred bpf_sk_storage_needed;
+void __bpf_sk_storage_prefetch_values(const struct sock *sk);
+
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
+{
+	if (static_branch_unlikely(&bpf_sk_storage_needed.key)) {
+		void *storage = rcu_access_pointer(sk->sk_bpf_storage);
+
+		if (storage) {
+			prefetch(storage);
+			prefetch(storage + SMP_CACHE_BYTES);
+		}
+	}
+}
+
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk)
+{
+	if (static_branch_unlikely(&bpf_sk_storage_needed.key))
+		__bpf_sk_storage_prefetch_values(sk);
+}
+
 int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
 struct bpf_sk_storage_diag *
 bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
@@ -38,6 +61,8 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag *diag,
 			    int stg_array_type,
 			    unsigned int *res_diag_size);
 #else
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk) {}
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk) {}
 static inline int bpf_sk_storage_clone(const struct sock *sk,
 				       struct sock *newsk)
 {
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 67288177492a..b1fedc161bde 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -17,6 +17,46 @@
 
 DEFINE_BPF_STORAGE_CACHE(sk_cache);
 
+DEFINE_STATIC_KEY_DEFERRED_FALSE(bpf_sk_storage_needed, HZ);
+
+/* A hint. A race costs a cache miss. */
+struct sk_storage_xmit {
+	const struct sock *sk;	/* The last socket that has sent a packet */
+	u16 seen;		/* Entries of cache[] looked up for such sockets */
+	u16 mask;		/* "seen" of the previous round */
+	u8 round;
+};
+
+static DEFINE_PER_CPU(struct sk_storage_xmit, sk_storage_xmit);
+
+void __bpf_sk_storage_prefetch_values(const struct sock *sk)
+{
+	struct sk_storage_xmit *xmit = raw_cpu_ptr(&sk_storage_xmit);
+	struct bpf_local_storage *storage;
+	unsigned long mask;
+	void *sdata;
+	int i;
+
+	xmit->sk = sk;
+	if (!++xmit->round) {
+		xmit->mask = xmit->seen;
+		xmit->seen = 0;
+	}
+	mask = xmit->mask;
+	if (!mask)
+		return;
+
+	guard(rcu)();
+	storage = rcu_dereference(sk->sk_bpf_storage);
+	if (!storage)
+		return;
+	for_each_set_bit(i, &mask, BPF_LOCAL_STORAGE_CACHE_SIZE) {
+		sdata = rcu_access_pointer(storage->cache[i]);
+		if (sdata)
+			prefetch(sdata);
+	}
+}
+
 static struct bpf_local_storage_data *
 bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 {
@@ -29,6 +69,8 @@ bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 		return NULL;
 
 	smap = (struct bpf_local_storage_map *)map;
+	if (raw_cpu_read(sk_storage_xmit.sk) == sk)
+		raw_cpu_or(sk_storage_xmit.seen, BIT(smap->cache_idx));
 	return bpf_local_storage_lookup(sk_storage, smap, cacheit_lockit);
 }
 
@@ -64,11 +106,16 @@ void bpf_sk_storage_free(struct sock *sk)
 static void bpf_sk_storage_map_free(struct bpf_map *map)
 {
 	bpf_local_storage_map_free(map, &sk_cache);
+	static_branch_slow_dec_deferred(&bpf_sk_storage_needed);
 }
 
 static struct bpf_map *bpf_sk_storage_map_alloc(union bpf_attr *attr)
 {
-	return bpf_local_storage_map_alloc(attr, &sk_cache);
+	struct bpf_map *map = bpf_local_storage_map_alloc(attr, &sk_cache);
+
+	if (!IS_ERR(map))
+		static_branch_deferred_inc(&bpf_sk_storage_needed);
+	return map;
 }
 
 static int notsupp_get_next_key(struct bpf_map *map, void *key,
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..f8c03b6d4fb0 100644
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
@@ -1463,6 +1464,7 @@ int tcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 {
 	int ret;
 
+	bpf_sk_storage_prefetch_cache(sk);
 	lock_sock(sk);
 	ret = tcp_sendmsg_locked(sk, msg, size);
 	release_sock(sk);
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index cf3ddc055d48..53dcbe563568 100644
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
@@ -1769,6 +1771,7 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 
 	tcp_add_tx_delay(skb, tp);
 
+	bpf_sk_storage_prefetch_values(sk);
 	err = INDIRECT_CALL_INET(icsk->icsk_af_ops->queue_xmit,
 				 inet6_csk_xmit, ip_queue_xmit,
 				 sk, skb, &inet->cork.fl);
