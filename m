Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369515;
	b=B96w/+shvsGhjUsO0b0e4VvxjQLiu4M/dOs0ovJ3F6Tt5jlThKznN+fu7/dLu4dON+IA
	 HvaSm6NTd6OWM0aWp4gOScoAKsFH5WRaRzyOizfuc2QM8KTN3DULyDLOY7hSZzs6bGxkk
	 ZplfmcQQDtVA0yYHDYdZqLlXy6DftWthOpGMdY/HGhXIJIAiie9ZouBYywg/DdXNwlo0x
	 ksxCG5BqR2QgOxIrh1GNdl4z4M5dpK/b3CdYJcmKNbmsHrNCnUQb87c0jefF2f+/OUy3s
	 dWubDSy9kMB0VQSsKuln6pl1DHF79cM7lM2NSBdZNdxWKvW/K7jAei1Df8jng26/QxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369515;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=O7G3NYrdMrg5kfXxKCuBrew3TlAkiyMLkhZKUJvoat4=;
	b=HlxrDZ4LHZ+JbxPrUf+hhsr/t8KRCH5pnB1pDwDJK6WWTEViRCkI/RCnaDtJWeOEDLLS
	 8GRSwqWw9WoqBKi61bjlCWU/QpG0+VjgzYI+7CSVCFAWXfnDGpWebUjwxV31cqtX7Zd+4
	 dxKFYFXLRxYLfsAGKAYEacQAvQ6el0ePmzi6M9KepKEkZQn2acYDeSeIgx8gyifGmYlW7
	 mF+LVKerm+2hFmLgNOgXSZiTaPUWNhV4QpJwPQ1DutkgOdJkBUfRpbebnKD1XyffxcanR
	 mtVVXgjChkXtNZAkN/eEkoufRYBrlHuIZz0Mi36U+y5oDEapgteRq74MVZMZzZOSbow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1+O39Dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A70606A31A;
	Sun, 27 Dec 2026 11:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1+O39Dv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798369514;
	b=kije2tYZZG+A/N0OjfEiJrjNCI7VCtLeacEsL8OVR7IECvP+Y9MH0SAOewXn6toxbVo/
	 0bIdeFgIkM0iZ6gZjFutWD4gxgANNSQqG3NnizcouK6F96F0cqhnqKXlf5R01p7Q629Hy
	 W0x7Hg2hj9SkTZ7hdlPXCdn++wUuDMvF2LIpeRY5uwDq4jjCgpJ2PzfBJJLYdwrhwCOTz
	 ptHeeUvN2X7HOYdS4rt1jjakKiJmzGXjS8Y3i2/gsmp6raBgy95+hSmL55h/02MTV2SWR
	 9RMl1G/Egu3N9m3KmQ+E3d+0e58RRBGXjuttzH8QO1Mu44pZX39Hl9ab3eKVe/GLwxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798369514;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=O7G3NYrdMrg5kfXxKCuBrew3TlAkiyMLkhZKUJvoat4=;
	b=zbz+1Ppp8LMyJVFcqYPGwm2heAMb1eEuNRdx0nAKww3xuCt9fD3Sxklysk8yoHBv1KMd
	 Ejka+1fLgf675mAdZSG1Mib1y3okOXaZWKlZEHKP8mqL8EmApDP5IZQXI82tjUJ65aMDt
	 hZ2VOI0NHb5oTsh5wdrdjYw1HP3q+B3Is/KypJR7J2RNfMRtnPNDQTkaFH6YeLT6UWydE
	 nH8wOhr+8VAaCUaU2FVwVueZq4nyjR/jjcyoafARndSas9jkMHC6ibjzFFH7BYRctIIqp
	 HJVsKyko4CiVxMobwMOSgOK/bO6ZKVo4qzmSZnZH9d3PGVqmTeXJcDdoOFKvD8t8v5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 57BCB1F000D9;
	Sun, 27 Dec 2026 11:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798369514;
	bh=O7G3NYrdMrg5kfXxKCuBrew3TlAkiyMLkhZKUJvoat4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R1+O39DvCVwI0vQmKM80433UZF81CRjNg2wHrdEwG+sCHanRJfeXJUqTzxWEgVIIE
	 mbGyXX7Y+JKIBL/0VuzW8biWoSVXMRGsMx3yckHrHtK/Xz4jfkbN80fLX3fyevUiL7
	 wV4fGXtoDdcu/BOo2WpwDhFlUeKTcB/yMtBqKaZkbYzwAAENB/22mopFQJa7mgIzeK
	 nj7+22dfDt+zIWnUfZFJlSd8i3hOiJTPBKZr7KDdIwvRHuIgePJdFkJf8dXSoAG1qW
	 2KoKQdfkHCUk5s6x2eyz0cHtqnAj8ep+hAyGQmqveEZB0/d00+d8QtVSf4+7zsSdxx
	 loTflWSKyeUgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBB4E58057;
	Sun, 27 Dec 2026 11:05:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:01:12 +0800
Subject: [PATCH bpf] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
To: John Fastabend <john.fastabend@gmail.com>, 
 Jakub Sitnicki <jakub@cloudflare.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <179836951293.383.12356678661470254797.unix-bpf-wait-data-v1@b4>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798369512; l=4693;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=zvmi+w813hsr4S1S8S3b8SUStEJ/aiD3NISsuCjHF1Y=;
 b=bgrcuSTOj2qyV7K9HjhnG2lj82YveB30nzJyDZGs4ms7HXCryN6W7FYVXTn55fgkQnWzdut3X
 FZRh1JOaFetD4DAlLuD+1H20NMzm9skm41zUbCBaPT/6/0mmqhmQCMH
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

unix_msg_wait_data() has several issues when waiting for data on an
AF_UNIX socket in a sockmap:

1. unix_sk_has_data() counts psock->ingress_skb, which sk_msg_recvmsg()
   cannot consume. Worse, because unix_msg_wait_data() leaves ret = 0
   when unix_sk_has_data() is already true on entry, a stalled egress
   redirect in ingress_skb (or data racing in after sk_msg_recvmsg())
   causes unix_msg_wait_data() to skip sleeping and return 0, making a
   blocking recv() fail immediately with -EAGAIN.

2. unix_msg_wait_data() sleeps once with an if instead of looping until
   data arrives, the socket is done receiving, a signal is pending, or
   the timeout expires, and it only checks RCV_SHUTDOWN before waiting.
   As a result, a blocking recv() returns -EAGAIN instead of 0 on peer
   close, -EAGAIN instead of -EINTR/-ERESTARTSYS on a signal, and aborts
   early with -EAGAIN on unrelated wakeups such as unix_write_space().

Stop counting psock->ingress_skb in unix_sk_has_data() (matching
tcp_bpf and vsock_bpf), loop in unix_msg_wait_data() until data is
readable, the socket is done receiving, a signal arrives, or the
remaining timeout runs out, and return the proper error code to
unix_bpf_recvmsg().

Fixes: 9825d866ce0d ("af_unix: Implement unix_dgram_bpf_recvmsg()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/unix/unix_bpf.c | 67 ++++++++++++++++++++++++++++-----------------
 1 file changed, 42 insertions(+), 25 deletions(-)

diff --git a/net/unix/unix_bpf.c b/net/unix/unix_bpf.c
index f86ff19..9fcd44e 100644
--- a/net/unix/unix_bpf.c
+++ b/net/unix/unix_bpf.c
@@ -8,31 +8,47 @@
 #include "af_unix.h"
 
 #define unix_sk_has_data(__sk, __psock)					\
-		({	!skb_queue_empty(&__sk->sk_receive_queue) ||	\
-			!skb_queue_empty(&__psock->ingress_skb) ||	\
+		({	!skb_queue_empty_lockless(&__sk->sk_receive_queue) || \
 			!list_empty(&__psock->ingress_msg);		\
 		})
 
+/* __unix_recvmsg() doesn't wait in these states. */
+static bool unix_rx_done(struct sock *sk)
+{
+	return READ_ONCE(sk->sk_err) ||
+	       (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
+	       sock_flag(sk, SOCK_DEAD) ||
+	       (sk->sk_type == SOCK_STREAM &&
+		READ_ONCE(sk->sk_state) != TCP_ESTABLISHED);
+}
+
 static int unix_msg_wait_data(struct sock *sk, struct sk_psock *psock,
-			      long timeo)
+			      long *timeo)
 {
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	struct unix_sock *u = unix_sk(sk);
 	int ret = 0;
 
-	if (sk->sk_shutdown & RCV_SHUTDOWN)
-		return 1;
+	if (unix_sk_has_data(sk, psock) || unix_rx_done(sk))
+		return 0;
 
-	if (!timeo)
-		return ret;
+	if (!*timeo)
+		return -EAGAIN;
 
 	add_wait_queue(sk_sleep(sk), &wait);
 	sk_set_bit(SOCKWQ_ASYNC_WAITDATA, sk);
-	if (!unix_sk_has_data(sk, psock)) {
+	while (!unix_sk_has_data(sk, psock) && !unix_rx_done(sk)) {
+		if (!*timeo) {
+			ret = -EAGAIN;
+			break;
+		}
+		if (signal_pending(current)) {
+			ret = sock_intr_errno(*timeo);
+			break;
+		}
 		mutex_unlock(&u->iolock);
-		wait_woken(&wait, TASK_INTERRUPTIBLE, timeo);
+		*timeo = wait_woken(&wait, TASK_INTERRUPTIBLE, *timeo);
 		mutex_lock(&u->iolock);
-		ret = unix_sk_has_data(sk, psock);
 	}
 	sk_clear_bit(SOCKWQ_ASYNC_WAITDATA, sk);
 	remove_wait_queue(sk_sleep(sk), &wait);
@@ -66,29 +82,30 @@ static int unix_bpf_recvmsg(struct sock *sk, struct msghdr *msg,
 		return __unix_recvmsg(sk, msg, len, flags);
 
 	mutex_lock(&u->iolock);
-	if (!skb_queue_empty(&sk->sk_receive_queue) &&
+	if (!skb_queue_empty_lockless(&sk->sk_receive_queue) &&
 	    sk_psock_queue_empty(psock)) {
 		mutex_unlock(&u->iolock);
 		sk_psock_put(sk, psock);
 		return __unix_recvmsg(sk, msg, len, flags);
 	}
 
-msg_bytes_ready:
 	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
 	if (!copied) {
-		long timeo;
-		int data;
-
-		timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
-		data = unix_msg_wait_data(sk, psock, timeo);
-		if (data) {
-			if (!sk_psock_queue_empty(psock))
-				goto msg_bytes_ready;
-			mutex_unlock(&u->iolock);
-			sk_psock_put(sk, psock);
-			return __unix_recvmsg(sk, msg, len, flags);
-		}
-		copied = -EAGAIN;
+		long timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
+
+		do {
+			copied = unix_msg_wait_data(sk, psock, &timeo);
+			if (copied)
+				break;
+
+			if (sk_psock_queue_empty(psock)) {
+				mutex_unlock(&u->iolock);
+				sk_psock_put(sk, psock);
+				return __unix_recvmsg(sk, msg, len, flags);
+			}
+
+			copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
+		} while (copied == 0);
 	}
 	mutex_unlock(&u->iolock);
 	sk_psock_put(sk, psock);


