Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332168;
	b=xWNs5qOwgqdFIHioAy34BerEHmGnpPqWPda5e+xUx3KDN//x/2dqNkkOXJ67/TpKDNl7
	 YV4pLgB4swXRpOSXHUNXSM21LV0GD2WfSUpyB5Ate8W9mggdXCYLMSKyXONJ34pCLMc8s
	 +9RaB8MlskIdVcmcc56u87lGSNCWMwjBgOOkII+76vVItu5njx5eN4MnGz2fKPEtjA0we
	 AtKrQEhaM3623kjxwI4SBZNw54FuSAVmHO0LBWOagFfbxkXnMqJb1GEkpp4xMK2XMB4e5
	 8KPH89jyPJnCaqFXX00ATPEl4XHm8Ys11Nq0B+LaFFbhgmdQ9lGmBjO34GobtXO5Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WoXEcB8xFCya/zHgQZ5cR009nXFLSB3/PGYYl5qdkco=;
	b=SdPislGkbgPPWsZNda++ynfj/hOTMgx7n7ERKszjqzrQf+EBut5O1mmbccTmnx8YHf/D
	 syvI09Ein6/33Fq37yORZbPDXOgxE2wDyk1QfHwGisySwsP380bSm2jn2NTSB20YkjK9m
	 gfLoX6W0w/PlBDKh94/cAad6L/XLuy4AkxnX5oXj97ktb0BIzYFICMGuVwYx9KSmXMUyl
	 vPInuQvImMD+JpD5RHvvCxPmNrpKf+n41XxGdLqCnK75yRMfDmPRSCAu4cajDY+oUD/Fr
	 mXZCxKM75TGMFtMrnrWtm5vXsyd/3byvlfS0KRaODUFig+kxKJrYNyTFQVyMlOzvm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMY44FY4;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2762606A6A2
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2762606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hMY44FY4
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso188035ad.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332166; x=1796936966; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WoXEcB8xFCya/zHgQZ5cR009nXFLSB3/PGYYl5qdkco=;
        b=hMY44FY41Oxgs3mKIeHpLq8wTZL1c8DZkTOelKNNosAeiNCpq4QNdBYtku8gxrHxo1
         piW+rhTJToTuUOqV6rydrh/VAD7swNVq3k68G81tQFZzNhDzlLYReEmTrwwAbPnLYKzY
         75TcUd8emKNya7clPLpgLEddtatEP9b9uL9T7Iv9VPSXd80/RN5ZAvyhlWnsp6WCDI2f
         k/d2FmE/cunQ9ClPM3JYW7y5j7z/CSWDw1wyiIWfod3U//zwciN0qWdOQaV+aNxwD8A9
         5VQQqyM2Dq90eMgqUJKj7EQC8PeNEE5KtCL5NkfC1lcFj1wUbraR+WKtCl/YQ1K8juGL
         hcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332166; x=1796936966;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WoXEcB8xFCya/zHgQZ5cR009nXFLSB3/PGYYl5qdkco=;
        b=jEHjIFEHWTpqe7xL63PwJVULl9QBXqOHcQXIA8JArBTJmcaRmlwMX4yAoGOdRtiqFI
         J5rhnqK8e9s4MVNsMIoFbIUxnnw/LMZZmi1oRigmcR4NqcBWR9M72ltQj2s9QI/mugyR
         eCHcWLKblPk31xqOMRSy8MS/5oDhq465Acj9P6ROD5Ox/76M9iTPW8WY9JPun68cZtP7
         eKSXLOzg7zrq9REIdduaChiNz5lek580Cc4w2zCp86/KcBukbaYxdyaXp21YNLPgnXBt
         WmFvRtcptta9L433wd6xXnYqIqi6etYqikS3bGnGVbOEs0RYe/qNxAb8jojJYaFaWs8t
         l+Yw==
X-Forwarded-Encrypted: i=1; AL+hErESt4CLx0CQjOhmK/S+Cp7d0JIFomcXxU9LpSP5z0mBXfdonSXLuCjQgWD1Hep68gULLI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pie9KO4nRcD2otjvViGRachC3lB2gU+ywlDn1NBZNRpWC+dxp
	reFAtrBLCtE+DdPMAIrynXhHD0azQ2HRCWm60tQp2Bn1gRXN8tQvWLRjNTKtKMiPTfJI7f9Ouiy
	50g==
X-Received: from plbkv4.prod.google.com ([2002:a17:903:28c4:b0:2ef:a836:c1be])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ef4c:b0:2d9:4358:73ab
 with SMTP id d9443c01a7336-2f03f1cfb63mr458026215ad.19.1796332166085; Thu, 03
 Dec 2026 13:09:26 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:16 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
Subject: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Software TCP-MD5 and TCP-AO compute packet digests on the CPU by mapping
skb fragments via skb_frag_foreach_page() and kmap_local_page(), which
dereferences NULL page pointers on unreadable net_iov fragments on both
receive and transmit. In addition, tcp_ao_verify_hash() ignored
tcp_ao_hash_skb() errors and compared the incoming option against a
zeroed buffer.

Fail signature payload hashing with -EFAULT on unreadable skbs and
check hash helper errors across TCP-MD5 and TCP-AO receive and reset
paths. On transmit, disallow devmem sends in tcp_sendmsg_locked() when
TCP-MD5 or TCP-AO is active on the socket, reject enabling TCP-MD5 or
TCP-AO keys while unreadable skbs are queued on the write or retransmit
queues, and keep a defensive guard in __tcp_transmit_skb().

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying devmem.py
selftests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Fixes: bd61848900bf ("net: devmem: Implement TX path")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/net/tcp.h     | 33 ++++++++++++++++++++++++---------
 net/ipv4/tcp.c        | 32 +++++++++++++++++++++++++-------
 net/ipv4/tcp_ao.c     | 29 ++++++++++++++++++++---------
 net/ipv4/tcp_ipv4.c   | 13 +++++++++----
 net/ipv4/tcp_output.c |  9 ++++++++-
 net/ipv6/tcp_ipv6.c   | 10 ++++++----
 6 files changed, 92 insertions(+), 34 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 869e780fcb482..b189236e89dc9 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2104,8 +2104,8 @@ struct tcp6_pseudohdr {
 	__be32		protocol;	/* including padding */
 };
 
-void tcp_v4_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
-			 const struct sock *sk, const struct sk_buff *skb);
+int tcp_v4_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
+			const struct sock *sk, const struct sk_buff *skb);
 int tcp_md5_do_add(struct sock *sk, const union tcp_md5_addr *addr,
 		   int family, u8 prefixlen, int l3index, u8 flags,
 		   const u8 *newkey, u8 newkeylen);
@@ -2165,8 +2165,8 @@ static inline void tcp_md5_destruct_sock(struct sock *sk)
 #endif
 
 struct md5_ctx;
-void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
-			   unsigned int header_len);
+int tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
+			  unsigned int header_len);
 void tcp_md5_hash_key(struct md5_ctx *ctx, const struct tcp_md5sig_key *key);
 
 /* From tcp_fastopen.c */
@@ -2358,6 +2358,21 @@ static inline bool tcp_rtx_and_write_queues_empty(const struct sock *sk)
 	return tcp_rtx_queue_empty(sk) && tcp_write_queue_empty(sk);
 }
 
+static inline bool tcp_tx_has_unreadable_skb(const struct sock *sk)
+{
+	struct sk_buff *skb;
+
+	skb_queue_walk(&sk->sk_write_queue, skb) {
+		if (!skb_frags_readable(skb))
+			return true;
+	}
+	skb_rbtree_walk(skb, &sk->tcp_rtx_queue) {
+		if (!skb_frags_readable(skb))
+			return true;
+	}
+	return false;
+}
+
 static inline void tcp_add_write_queue_tail(struct sock *sk, struct sk_buff *skb)
 {
 	__skb_queue_tail(&sk->sk_write_queue, skb);
@@ -2549,7 +2564,7 @@ struct tcp_sock_af_ops {
 #ifdef CONFIG_TCP_MD5SIG
 	struct tcp_md5sig_key	*(*md5_lookup) (const struct sock *sk,
 						const struct sock *addr_sk);
-	void		(*calc_md5_hash)(char *location,
+	int		(*calc_md5_hash)(char *location,
 					 const struct tcp_md5sig_key *md5,
 					 const struct sock *sk,
 					 const struct sk_buff *skb);
@@ -2577,10 +2592,10 @@ struct tcp_request_sock_ops {
 #ifdef CONFIG_TCP_MD5SIG
 	struct tcp_md5sig_key *(*req_md5_lookup)(const struct sock *sk,
 						 const struct sock *addr_sk);
-	void		(*calc_md5_hash) (char *location,
-					  const struct tcp_md5sig_key *md5,
-					  const struct sock *sk,
-					  const struct sk_buff *skb);
+	int		(*calc_md5_hash)(char *location,
+					 const struct tcp_md5sig_key *md5,
+					 const struct sock *sk,
+					 const struct sk_buff *skb);
 #endif
 #ifdef CONFIG_TCP_AO
 	struct tcp_ao_key *(*ao_lookup)(const struct sock *sk,
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef..f0ab18b589872 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1226,6 +1226,16 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 		/* 'common' sending to sendq */
 	}
 
+	if (unlikely(binding)) {
+		struct tcp_key key;
+
+		tcp_get_current_key(sk, &key);
+		if (tcp_key_is_md5(&key) || tcp_key_is_ao(&key)) {
+			err = -EOPNOTSUPP;
+			goto out_err;
+		}
+	}
+
 	if (sockc_err) {
 		err = sockc_err;
 		goto out_err;
@@ -4891,8 +4901,8 @@ int tcp_getsockopt(struct sock *sk, int level, int optname, char __user *optval,
 }
 
 #ifdef CONFIG_TCP_MD5SIG
-void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
-			   unsigned int header_len)
+int tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
+			  unsigned int header_len)
 {
 	const unsigned int head_data_len = skb_headlen(skb) > header_len ?
 					   skb_headlen(skb) - header_len : 0;
@@ -4900,6 +4910,9 @@ void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
 	struct sk_buff *frag_iter;
 	unsigned int i;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return -EFAULT;
+
 	md5_update(ctx, (const u8 *)tcp_hdr(skb) + header_len, head_data_len);
 
 	for (i = 0; i < shi->nr_frags; ++i) {
@@ -4916,8 +4929,12 @@ void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
 		}
 	}
 
-	skb_walk_frags(skb, frag_iter)
-		tcp_md5_hash_skb_data(ctx, frag_iter, 0);
+	skb_walk_frags(skb, frag_iter) {
+		if (tcp_md5_hash_skb_data(ctx, frag_iter, 0))
+			return -EFAULT;
+	}
+
+	return 0;
 }
 
 void tcp_md5_hash_key(struct md5_ctx *ctx,
@@ -4945,6 +4962,7 @@ tcp_inbound_md5_hash(const struct sock *sk, const struct sk_buff *skb,
 	const struct tcp_sock *tp = tcp_sk(sk);
 	struct tcp_md5sig_key *key;
 	u8 newhash[16];
+	int err;
 
 	key = tcp_md5_do_lookup(sk, l3index, saddr, family);
 	if (!key) {
@@ -4958,10 +4976,10 @@ tcp_inbound_md5_hash(const struct sock *sk, const struct sk_buff *skb,
 	 * IPv4-mapped case.
 	 */
 	if (family == AF_INET)
-		tcp_v4_md5_hash_skb(newhash, key, NULL, skb);
+		err = tcp_v4_md5_hash_skb(newhash, key, NULL, skb);
 	else
-		tp->af_specific->calc_md5_hash(newhash, key, NULL, skb);
-	if (crypto_memneq(hash_location, newhash, 16)) {
+		err = tp->af_specific->calc_md5_hash(newhash, key, NULL, skb);
+	if (err || crypto_memneq(hash_location, newhash, 16)) {
 		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPMD5FAILURE);
 		trace_tcp_hash_md5_mismatch(sk, skb);
 		return SKB_DROP_REASON_TCP_MD5FAILURE;
diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b8684e01d9..34c69dfcedd04 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -679,9 +679,9 @@ int tcp_ao_hash_hdr(unsigned short int family, char *ao_hash,
 	return 1;
 }
 
-static void tcp_ao_hash_skb_data(struct tcp_ao_mac_ctx *mac_ctx,
-				 const struct sk_buff *skb,
-				 unsigned int header_len)
+static int tcp_ao_hash_skb_data(struct tcp_ao_mac_ctx *mac_ctx,
+				const struct sk_buff *skb,
+				unsigned int header_len)
 {
 	const unsigned int head_data_len = skb_headlen(skb) > header_len ?
 					   skb_headlen(skb) - header_len : 0;
@@ -689,6 +689,9 @@ static void tcp_ao_hash_skb_data(struct tcp_ao_mac_ctx *mac_ctx,
 	struct sk_buff *frag_iter;
 	unsigned int i;
 
+	if (unlikely(!skb_frags_readable(skb)))
+		return -EFAULT;
+
 	tcp_ao_mac_update(mac_ctx, (const u8 *)tcp_hdr(skb) + header_len,
 			  head_data_len);
 
@@ -706,8 +709,12 @@ static void tcp_ao_hash_skb_data(struct tcp_ao_mac_ctx *mac_ctx,
 		}
 	}
 
-	skb_walk_frags(skb, frag_iter)
-		tcp_ao_hash_skb_data(mac_ctx, frag_iter, 0);
+	skb_walk_frags(skb, frag_iter) {
+		if (tcp_ao_hash_skb_data(mac_ctx, frag_iter, 0))
+			return -EFAULT;
+	}
+
+	return 0;
 }
 
 int tcp_ao_hash_skb(unsigned short int family,
@@ -726,7 +733,8 @@ int tcp_ao_hash_skb(unsigned short int family,
 	tcp_ao_hash_header(&mac_ctx, th,
 			   !!(key->keyflags & TCP_AO_KEYF_EXCLUDE_OPT),
 			   ao_hash, hash_offset, tcp_ao_maclen(key));
-	tcp_ao_hash_skb_data(&mac_ctx, skb, th->doff << 2);
+	if (tcp_ao_hash_skb_data(&mac_ctx, skb, th->doff << 2))
+		goto clear_hash;
 	tcp_ao_mac_final(&mac_ctx, hash_buf);
 
 	memcpy(ao_hash, hash_buf, tcp_ao_maclen(key));
@@ -970,9 +978,9 @@ tcp_ao_verify_hash(const struct sock *sk, const struct sk_buff *skb,
 	}
 
 	/* XXX: make it per-AF callback? */
-	tcp_ao_hash_skb(family, hash_buf, key, sk, skb, traffic_key,
-			(phash - (u8 *)th), sne);
-	if (crypto_memneq(phash, hash_buf, maclen)) {
+	if (tcp_ao_hash_skb(family, hash_buf, key, sk, skb, traffic_key,
+			    (phash - (u8 *)th), sne) ||
+	    crypto_memneq(phash, hash_buf, maclen)) {
 		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPAOBAD);
 		atomic64_inc(&info->counters.pkt_bad);
 		atomic64_inc(&key->pkt_bad);
@@ -1665,6 +1673,9 @@ static int tcp_ao_add_cmd(struct sock *sk, unsigned short int family,
 	if (IS_ERR(ao_info))
 		return PTR_ERR(ao_info);
 
+	if (tcp_tx_has_unreadable_skb(sk))
+		return -EOPNOTSUPP;
+
 	if (!ao_info) {
 		ao_info = tcp_ao_alloc_info(GFP_KERNEL);
 		if (!ao_info)
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 8aa52376cf0aa..2f2b187a1ed85 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -817,8 +817,8 @@ static void tcp_v4_send_reset(const struct sock *sk, struct sk_buff *skb,
 		if (!key)
 			goto out;
 
-		tcp_v4_md5_hash_skb(newhash, key, NULL, skb);
-		if (crypto_memneq(md5_hash_location, newhash, 16))
+		if (tcp_v4_md5_hash_skb(newhash, key, NULL, skb) ||
+		    crypto_memneq(md5_hash_location, newhash, 16))
 			goto out;
 	}
 
@@ -1399,6 +1399,9 @@ int tcp_md5_do_add(struct sock *sk, const union tcp_md5_addr *addr,
 {
 	struct tcp_sock *tp = tcp_sk(sk);
 
+	if (tcp_tx_has_unreadable_skb(sk))
+		return -EOPNOTSUPP;
+
 	if (!rcu_dereference_protected(tp->md5sig_info, lockdep_sock_is_held(sk))) {
 		if (fips_enabled) {
 			pr_warn_once("TCP-MD5 support is disabled due to FIPS\n");
@@ -1576,7 +1579,7 @@ tcp_v4_md5_hash_hdr(char *md5_hash, const struct tcp_md5sig_key *key,
 	md5_final(&ctx, md5_hash);
 }
 
-noinline_for_stack void
+noinline_for_stack int
 tcp_v4_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
 		    const struct sock *sk, const struct sk_buff *skb)
 {
@@ -1595,9 +1598,11 @@ tcp_v4_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
 
 	md5_init(&ctx);
 	tcp_v4_md5_hash_headers(&ctx, daddr, saddr, th, skb->len);
-	tcp_md5_hash_skb_data(&ctx, skb, th->doff << 2);
+	if (tcp_md5_hash_skb_data(&ctx, skb, th->doff << 2))
+		return -EFAULT;
 	tcp_md5_hash_key(&ctx, key);
 	md5_final(&ctx, md5_hash);
+	return 0;
 }
 
 #endif
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 043838d996404..6749ec5873dfd 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -1606,6 +1606,14 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 
 	BUG_ON(!skb || !tcp_skb_pcount(skb));
 	tp = tcp_sk(sk);
+	tcp_get_current_key(sk, &key);
+	if (unlikely(!skb_frags_readable(skb) &&
+		     (tcp_key_is_md5(&key) || tcp_key_is_ao(&key)))) {
+		if (!clone_it)
+			kfree_skb(skb);
+		return -EOPNOTSUPP;
+	}
+
 	prior_wstamp = tp->tcp_wstamp_ns;
 	tp->tcp_wstamp_ns = max(tp->tcp_wstamp_ns, tp->tcp_clock_cache);
 	skb_set_delivery_time(skb, tp->tcp_wstamp_ns, SKB_CLOCK_MONOTONIC);
@@ -1631,7 +1639,6 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 	tcb = TCP_SKB_CB(skb);
 	memset(&opts.cleared, 0, sizeof(opts.cleared));
 
-	tcp_get_current_key(sk, &key);
 	if (unlikely(tcb->tcp_flags & TCPHDR_SYN)) {
 		tcp_options_size = tcp_syn_options(sk, skb, &opts, &key);
 	} else {
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 5c7ed38f1f56a..61bfdd5108740 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -751,7 +751,7 @@ tcp_v6_md5_hash_hdr(char *md5_hash, const struct tcp_md5sig_key *key,
 	md5_final(&ctx, md5_hash);
 }
 
-static noinline_for_stack void
+static noinline_for_stack int
 tcp_v6_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
 		    const struct sock *sk, const struct sk_buff *skb)
 {
@@ -770,9 +770,11 @@ tcp_v6_md5_hash_skb(char *md5_hash, const struct tcp_md5sig_key *key,
 
 	md5_init(&ctx);
 	tcp_v6_md5_hash_headers(&ctx, daddr, saddr, th, skb->len);
-	tcp_md5_hash_skb_data(&ctx, skb, th->doff << 2);
+	if (tcp_md5_hash_skb_data(&ctx, skb, th->doff << 2))
+		return -EFAULT;
 	tcp_md5_hash_key(&ctx, key);
 	md5_final(&ctx, md5_hash);
+	return 0;
 }
 #endif
 
@@ -1083,8 +1085,8 @@ static void tcp_v6_send_reset(const struct sock *sk, struct sk_buff *skb,
 			goto out;
 		key.type = TCP_KEY_MD5;
 
-		tcp_v6_md5_hash_skb(newhash, key.md5_key, NULL, skb);
-		if (crypto_memneq(md5_hash_location, newhash, 16))
+		if (tcp_v6_md5_hash_skb(newhash, key.md5_key, NULL, skb) ||
+		    crypto_memneq(md5_hash_location, newhash, 16))
 			goto out;
 	}
 #endif
-- 
2.56.1.915.g69d5ec7298-goog

