Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364730;
	b=zHthfhuZyG3tfcW813k6YF470B9RlQ8rik6Al2IbmI20tpEC4Ll624uJC53kJ02YsEA3
	 nGHC3r4BxuBDMI8/6qpQsqZN0GR0bov3V9nt6b28syYfGdmC5/VTqlm2I4Gpq7cWnrycn
	 XoklDuL0smDtn9DR+hKbGutiqVrySDAS+MPqcljdvinNaxXQzTjuVQlG1fyPFE4zd8kyg
	 b4zxi2DHAmGMqn/B/5r9VABV//RViZf7ZAH9mnVSbq5Bo5LBIkRSSCng6T8cYSKH/sPit
	 9f1xjIljvkxYOxyyhcg5iiJLTw4kz0/m1bKyqfwStG/lwuKCeOQ/b47xW1+tRpUc2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R+Gir3Y5n936U5HTtzR05tAI3LUTfgmVlhHDA/+5iN4=;
	b=l5Vd26tkENMYykdmhRCcCsn2+BJjAWeUf0N4AGP2LeHABgk1aFpFA1tEXg5Lau3wNi3z
	 s9YNnOROWmiRQwYf7a1C8e0oWb4zbMp9deTYN0QznpFcd3lULgZLuzqAQn8fmM8lDLw35
	 mMjvnOBAOipRv+j6cP8F8w7CNgFip6vYIntFsModk0d/mJS2ND3RT06vwYVdFJy5OyWyu
	 0qQjNbtRXYdVjUZxts4Je4GJNNmfDYhM9jLwfi412bNya3Ev7uqb1kC0FUegCC9yPNYOZ
	 OrCplqX9xLCE8ACrqL0R4SU8+rKr//g3LzzLuqgiBm29EI7bgs+h/OQVrITuPLvgioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvrRiTv3;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B37606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B37606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvrRiTv3
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so625848c88.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364729; x=1796969529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+Gir3Y5n936U5HTtzR05tAI3LUTfgmVlhHDA/+5iN4=;
        b=YvrRiTv34mIjg4UUDY9fT8Ojwk/fS5ffoYi+iCjYtFjAUq+xe1vyzvwpAtyiGOUDbc
         1XIS7mrGseR0DkqCPBf8Q/jvh4xtrSgS/IouTjPpIAVlndQP+4xoFG+Bhg791R+XXYFz
         2oz/6ZhjJP0oYU1pjz1kYB7oLVZUWzF7Ab0sgpCfv5YQSSRK/y6uAE/FqnfaUybhCiYX
         YxMwtm5RD6sDUQjKYF/Xc/il4e4w6v8H9YnNce0u8AWkz+M/tTM984+9yu2x9wQjARig
         gVulyC0EKm4Z72m7u09gO4o9lJG5vgB/YZTo2GLh4B70Gyzt22CVdeCzn4ElfozQ2UxQ
         r0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364729; x=1796969529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R+Gir3Y5n936U5HTtzR05tAI3LUTfgmVlhHDA/+5iN4=;
        b=wLZY3nLQw7eITDvHsGsCKnkIeEs7zpOAVal1IX/HVpudWMZJB7b9Qv7BHdWNT+h+um
         FaWJvnCRjJXAw1B7/VdsKm6AJwwiv0VMak8ZeVQOHmoVggf7dZMPLmkrIjkcgPsZVvCV
         2D/U03XwhCmLuB0hYOnvaCt5H7++jdvK1t0x0sf7NhEzfwtvuXXZOWjXp4KsmcXBZbBR
         HnoWYpS97w6y+GiO+7em00DIAenA9FsQUYwJcqu1es4SJnKTPkafW4EWjbQPBaWX6DA1
         lK5AgyUr5mMsDElUdCcxnF5ATWpKW3NSpKxtqq/n2GmV80ftKsoLysxxFTnO808w2sf4
         mXXw==
X-Gm-Message-State: APuU4Z+z4il1ninJpVF5Lzsl37ijQqL/XS48qT19LUARGndxcGAfvRN/
	RdafzPw0yvhEZqwHHqN+yn0NVBPqMNISJYxpojyYNxuHj3vNop/hxLUDggeffg==
X-Gm-Gg: AZFdTZdK9SWDME2p+MsJmuvbqRyGLStMPLTMvxBsdEj62MRXJUKNl189bdh2w6Fn+UV
	zMHxMbwgTU21+Q6i8LS3V1GEtbJt8/wMyWfZ2A7gBipbJLKNH1ZZBbXuWSU1Q+5+Y2OcXLN/aQb
	DjXNBFXc0uOTIk8ZqaqHmpfBEuAlxml+ajupX9vfjGmcoX36s93MPjbufsPXUSCaSEUcP/JGP+v
	8yx0nuzncSqEDTE1/bVbcjyNfVzDywBXFojz60baAiIqU9U//nr8FmWfdjdjgC/b+a7/q3R2mar
	UbaSxFmDbnhlwyoj0LR1UyN64J/OG5f3e0VbeFl6nybZcCtwSHif3vF3kIx0kxAhs509WQ690cj
	/6Jacaw01gRbeqhnMEij6RdreOu6NVQhHou40eBwFU2VjqQHlaqeodr6l1XNbukzi08+4/J9JAl
	6dFU/BYS7Bdatd8/PbH7kIGm+kV1fXBGcBy3m5yLDnok104gQL+MXcze9YwvDjjv3Gs5OKkxUkR
	xVVjcplhbEk218hAMA977+L3EgTBDgW3OHsY5cA57w7XaWc8TW38ACbH7yBGC2Z+MnSNNh4S+8e
	OvPoh3DvSYurPdO3IopI2rWbqNcstrWUJdUnba0uXZUvzS1ow0FgHzWSkQLde6pL
X-Received: by 2002:a05:7022:1507:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b5d725cf73mr1322546c88.30.1796364729394;
        Thu, 03 Dec 2026 22:12:09 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm4721668c88.0.2026.12.03.22.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:09 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	sd@queasysnail.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	willemb@google.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf v2 1/2] bpf, sockmap: Reject a ULP on a socket with a psock
Date: Fri,  4 Dec 2026 06:11:01 +0000
Message-ID: <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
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

A socket in a sockmap can't get TLS keys since commit 460e6486617c
("tls: reject the combination of TLS and sockmap"), but it can still
get the TLS ULP. When the socket then leaves the map, sk_write_space
is not restored. If the map has an sk_skb program, sk_prot isn't
either, and close() spins in sock_map_close() forever.

Reject the ULP with -EBUSY on a socket with a psock. A BPF program can
add the socket to a sockmap without lock_sock(), so set icsk_ulp_ops
before ->init(), under sk_callback_lock and only if there is no psock.
sk_psock_init() checks for a ULP under the same lock.

Remove tls_update(), tcp_update_ulp() and the psock check in TLS,
which are now dead.

Fixes: e34a07c0ae39 ("sock: redo the psock vs ULP protection check")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 include/net/tcp.h  |  5 -----
 net/ipv4/tcp_bpf.c | 16 +++-------------
 net/ipv4/tcp_ulp.c | 29 ++++++++++++++++++-----------
 net/tls/tls_main.c | 30 ------------------------------
 4 files changed, 21 insertions(+), 59 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index c5348b358290..d2a791810e65 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2881,9 +2881,6 @@ struct tcp_ulp_ops {
 
 	/* initialize ulp */
 	int (*init)(struct sock *sk);
-	/* update ulp */
-	void (*update)(struct sock *sk, struct proto *p,
-		       void (*write_space)(struct sock *sk));
 	/* cleanup ulp */
 	void (*release)(struct sock *sk);
 	/* diagnostic */
@@ -2901,8 +2898,6 @@ void tcp_unregister_ulp(struct tcp_ulp_ops *type);
 int tcp_set_ulp(struct sock *sk, const char *name);
 void tcp_get_available_ulp(char *buf, size_t len);
 void tcp_cleanup_ulp(struct sock *sk);
-void tcp_update_ulp(struct sock *sk, struct proto *p,
-		    void (*write_space)(struct sock *sk));
 
 static inline bool tcp_kcm_attached(const struct sock *sk)
 {
diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef4d..2fd10b003ec3 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -794,19 +794,9 @@ int tcp_bpf_update_proto(struct sock *sk, struct sk_psock *psock, bool restore)
 	}
 
 	if (restore) {
-		if (inet_csk_has_ulp(sk)) {
-			/* TLS does not have an unhash proto in SW cases,
-			 * but we need to ensure we stop using the sock_map
-			 * unhash routine because the associated psock is being
-			 * removed. So use the original unhash handler.
-			 */
-			WRITE_ONCE(sk->sk_prot->unhash, psock->saved_unhash);
-			tcp_update_ulp(sk, psock->sk_proto, psock->saved_write_space);
-		} else {
-			WRITE_ONCE(sk->sk_write_space, psock->saved_write_space);
-			/* Pairs with lockless read in sk_clone_lock() */
-			sock_replace_proto(sk, psock->sk_proto);
-		}
+		WRITE_ONCE(sk->sk_write_space, psock->saved_write_space);
+		/* Pairs with lockless read in sk_clone_lock() */
+		sock_replace_proto(sk, psock->sk_proto);
 		return 0;
 	}
 
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045df101e..b50ca0576352 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -12,6 +12,7 @@
 #include <linux/types.h>
 #include <linux/list.h>
 #include <linux/gfp.h>
+#include <linux/skmsg.h>
 #include <net/tcp.h>
 
 static DEFINE_SPINLOCK(tcp_ulp_list_lock);
@@ -100,15 +101,6 @@ void tcp_get_available_ulp(char *buf, size_t maxlen)
 	rcu_read_unlock();
 }
 
-void tcp_update_ulp(struct sock *sk, struct proto *proto,
-		    void (*write_space)(struct sock *sk))
-{
-	struct inet_connection_sock *icsk = inet_csk(sk);
-
-	if (icsk->icsk_ulp_ops->update)
-		icsk->icsk_ulp_ops->update(sk, proto, write_space);
-}
-
 void tcp_cleanup_ulp(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
@@ -147,11 +139,26 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
 		goto out_err;
 
-	err = ulp_ops->init(sk);
+	/* A ULP and a psock exclude each other. sk_psock_init() checks
+	 * icsk_ulp_ops and sets the psock under the same lock.
+	 */
+	err = -EBUSY;
+	write_lock_bh(&sk->sk_callback_lock);
+	rcu_read_lock();
+	if (!sk_psock(sk)) {
+		icsk->icsk_ulp_ops = ulp_ops;
+		err = 0;
+	}
+	rcu_read_unlock();
+	write_unlock_bh(&sk->sk_callback_lock);
 	if (err)
 		goto out_err;
 
-	icsk->icsk_ulp_ops = ulp_ops;
+	err = ulp_ops->init(sk);
+	if (err) {
+		icsk->icsk_ulp_ops = NULL;
+		goto out_err;
+	}
 	return 0;
 out_err:
 	module_put(ulp_ops->owner);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42d..ac729b569180 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -631,17 +631,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 	int rc = 0;
 	int conf;
 
-	/* TLS and sockmap are mutually exclusive. A socket already in a
-	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
-	 * sockmap rejects TLS sockets already (see sk_psock_init()).
-	 */
-	rcu_read_lock();
-	if (sk_psock(sk)) {
-		rcu_read_unlock();
-		return -EINVAL;
-	}
-	rcu_read_unlock();
-
 	if (sockptr_is_null(optval) || (optlen < sizeof(*crypto_info)))
 		return -EINVAL;
 
@@ -1087,24 +1076,6 @@ static int tls_init(struct sock *sk)
 	return rc;
 }
 
-static void tls_update(struct sock *sk, struct proto *p,
-		       void (*write_space)(struct sock *sk))
-{
-	struct tls_context *ctx;
-
-	WARN_ON_ONCE(sk->sk_prot == p);
-
-	ctx = tls_get_ctx(sk);
-	if (likely(ctx)) {
-		ctx->sk_write_space = write_space;
-		ctx->sk_proto = p;
-	} else {
-		/* Pairs with lockless read in sk_clone_lock(). */
-		WRITE_ONCE(sk->sk_prot, p);
-		sk->sk_write_space = write_space;
-	}
-}
-
 static u16 tls_user_config(struct tls_context *ctx, bool tx)
 {
 	u16 config = tx ? ctx->tx_conf : ctx->rx_conf;
@@ -1234,7 +1205,6 @@ static struct tcp_ulp_ops tcp_tls_ulp_ops __read_mostly = {
 	.name			= "tls",
 	.owner			= THIS_MODULE,
 	.init			= tls_init,
-	.update			= tls_update,
 	.get_info		= tls_get_info,
 	.get_info_size		= tls_get_info_size,
 };
-- 
2.56.1

