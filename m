Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431922;
	b=QemT23HG0rRj/+ZUZbOwi6owK6eD4skYCLZzz8WJWYT2YYOgtSPuUFbCObsKE4gE3Xzm
	 KTWqB3C0BDrECQyRPuwr/tvX+dZl7h1F56tEWAfA8wXRyE2OTLyXGwWsSc+k5TSj6Ekdi
	 mo05AvIl26659Fi3xqSxZ5PvZLEKWxd/5kNanUNLRjpDaU6ti8KfCm4H7mOWULguV1jmJ
	 K9LxQQ8YFOvKZ4rcKpemfe70ZwN7APSxqmtlRleK0q2DQ+66Wpw4AvDR7foAT2xDfht6h
	 3zdHTHrnbjErxdky+buAaqvCK76+TaGpa/2B5kVtoPs0ezBXt7EIOoNGOBVOZpME97g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=b0HEnext/vZxfERkssGNAX4Pqu86uvspVo2zjsUHOTM=;
	b=yjmcIhRXpncjvaYDYuJ3pSYl35EbAu5477ZCKOWFTeftRIyMA5AgkzqGZa3XgsRRZhpV
	 50cH28CWvKOCvWBTfAkRXjlvPPIyHBTeMZuKv2XfikspXsZynxDErPSfsUjYf5Gp8x0Hm
	 Gnvmtp/YKnlbWT+Vgz3JghhSTCDY0P/Mne4/fSwnCclCK9cBtjURvtaaPS+y/PfNA4zR7
	 qXCezcCmDAFXxKI3Mf7wpLvB0/RpKEpqvoHOJfKAOy0jn0WXKp3SABHR/0PraXhN+JHqG
	 pgA+w3y9xLPPgHwNncgdzqYuO0oBhD7JMR9Jfl7c2VoV5khkQQYcJYt+12JOs60XYLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN3cwJ6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723C6606A685;
	Mon, 28 Dec 2026 04:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN3cwJ6s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431922;
	b=sa071ZhDXKHaQAJZiyv8/3yLFaz/Pk88TqW55lYNA9EGdhyebMR82H6ZIkn2At0wwckP
	 DA05nVn5pkAaM8LOtuufoZSvwnCAKS12mH9TjQ1ZgnSmQW75+epypJdZpgsOlAoe5jtfG
	 lcWrpiTCpdpP73vM1tyj2MXDy9Eyb7v3hiIpXIG2AWFXeZpI7c3wWk9x2TJLCo/6wYqKE
	 JCvsNv47BplP2RAXW5uXTHrfVeXsm5UOpMBazwBjwqyRYDo16wHYFHCYha/ZXFCvqVvRF
	 5KnMvuUoP+oc8T/cQnZ46LYZEXHZihg+GiJmQ/1ibT7u01pTHFnorqXXQx28HmTKjrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431922;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=b0HEnext/vZxfERkssGNAX4Pqu86uvspVo2zjsUHOTM=;
	b=GO0iTvFYJh5JeJ3e+YDEW0OxogfykSfHuLH74iW48yMdACLqf9xHt4YWnH/MYsTql1C5
	 LqXzM0X9azVhL8g3Il0taMo7fWlaaFfpn46FTIwrQTzECa53GV8PyyDpubBrPIu+1x/0W
	 aqhUyN6/ja9I5HbnvqENGrkjux6nDoEHjrbGXUUQvWFF63yNecC/s/T9k9SlE2vHDun+O
	 sArGwOy+FFc8UBVcF9TKmFBFPMPT82a6LCHVGkWHDMHFdR8uscI4Jwhlfl29yet42909Y
	 uUEJ5hRmuu19mAvXbHd724/uk/A/uLTGKbM1ADpAKJaPKjsOHqvZ2WFgPDkCF9DCytA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68A2C1F000D9;
	Mon, 28 Dec 2026 04:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431922;
	bh=b0HEnext/vZxfERkssGNAX4Pqu86uvspVo2zjsUHOTM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mN3cwJ6sTP/PDo76waD28GYjpkMYXk0c9Q2fED7NHK42xJi1thxL8WaVLWsKUQiWd
	 DpZ68I3XgeT2qV3G4LTQZUx+8TQfmTiW2aFGha9m7ggFI3YV9nWsXPUPVCyPdsTKkd
	 6aMoobiszyXEaYnrPnyZmHojTesoFG/d3AsblpStMWHcm7j8UzYoc2doJkdUseWo3Y
	 9cTQcaKb7d8/x5VbmU+okYE52lFbH1E3n3F3tmQVZcOoIounhHruN3TpDjhiAMwnZT
	 +cpAUL3Nl+F6SrJJmWoVfxM5N7hiB5EZYsGWzx4ttXT69GANrCZg95mTq08McDETGx
	 B7B8VENbW1+xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1E1258275;
	Mon, 28 Dec 2026 04:25:20 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 12:21:04 +0800
Subject: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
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
Message-ID: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431919; l=5483;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=JxWZWjN9wiozlyWp3vLDNB8YzTSD9ML+U1QIufMy4tI=;
 b=hsO9o2d9bItE8q6FL/SesRw3p35crV94agehKGMpzuzt8JUKaB8I+5W+Jr/5+X9pdlHA3nuKO
 amITpq0nLcdD4CHmhXR4R2+drc5dtvYAAWE/mwkmxABJvDK4go1d5mV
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
readable, the socket is done receiving, a socket error or signal
arrives, or the remaining timeout runs out, and return the proper error
code to unix_bpf_recvmsg(). Consume sk->sk_err via sock_error() while
holding u->iolock rather than falling back to __unix_recvmsg() so
concurrent readers cannot race on a transient sk->sk_err and end up
sleeping in __unix_recvmsg() where sockmap ingress data is not visible.

Fixes: 9825d866ce0d ("af_unix: Implement unix_dgram_bpf_recvmsg()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Consume sk->sk_err via sock_error() under u->iolock in
  unix_msg_wait_data() instead of peeking sk->sk_err in unix_rx_done()
  and falling back to __unix_recvmsg(), avoiding a TOCTOU race where a
  second reader could enter __unix_recvmsg() after sk_err is cleared
  and miss subsequent sockmap ingress data (reported by Sashiko AI).
- Link to v1: https://lore.kernel.org/bpf/179836951293.383.12356678661470254797.unix-bpf-wait-data-v1@b4/

 net/unix/unix_bpf.c | 71 ++++++++++++++++++++++++++++++---------------
 1 file changed, 47 insertions(+), 24 deletions(-)

diff --git a/net/unix/unix_bpf.c b/net/unix/unix_bpf.c
index f86ff19..82d6b39 100644
--- a/net/unix/unix_bpf.c
+++ b/net/unix/unix_bpf.c
@@ -8,31 +8,53 @@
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
+	return (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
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
+	ret = sock_error(sk);
+	if (ret)
 		return ret;
 
+	if (!*timeo)
+		return -EAGAIN;
+
 	add_wait_queue(sk_sleep(sk), &wait);
 	sk_set_bit(SOCKWQ_ASYNC_WAITDATA, sk);
-	if (!unix_sk_has_data(sk, psock)) {
+	while (!unix_sk_has_data(sk, psock) && !unix_rx_done(sk)) {
+		ret = sock_error(sk);
+		if (ret)
+			break;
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
@@ -66,29 +88,30 @@ static int unix_bpf_recvmsg(struct sock *sk, struct msghdr *msg,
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


