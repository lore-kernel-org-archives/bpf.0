Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127788;
	b=zG93bw8qsAmcnq0PtllSkehUbvObRWUkylMkBpzxY7+HxoG/vtfr1c69Cw6GtAmpCabA
	 yzus8GIMFvPuguyjYA3KQgWuYJAcSM5mEmPAblcJZ9CvA2adjubh3Tb7cCdzFx4YrERgD
	 R5IUQxdJwvn0obvcp5rImtbX6nTAcm/X0HdoRUqVG6B2MyFlIWpC3AMkqTi8iB1fHSwrB
	 KJEh28nEly3rnbFdxa/Mx+kSzo/NHKt7c/VorD5vOQI3gp5wMo8eK4VKflevT3rqe4zF2
	 hQqsMcuGXn4wyY7AwL1eP8lBwJLMrUnXtcjfyyeC9ZjAzt5NhP3MRpQvjxTzC9m7W1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127788;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xdl5WmIdbMW7+KGkfjURAsNx83WH1y9YHMn7yN0nztc=;
	b=FO4SUtTOGU/RyDYUyn1J0q5COhw3PWm/1JNBW2e/NZoKoE/dmgpDlVbVFpr72xNPYPVf
	 s/hcf49APW8NAWWGhsm+afqtng6YpWOAVNWHrm772FrTWWfXCpIMvti4SUEIoIn5Z+c2m
	 e0ef/GtRkFa+TJ5deMrPbDqFGr9nHJGsjGWys9JEmtqZfCzTQNDKb6Jo38iFMv0RGItkV
	 vrDjiS3bQMVpob46fptNo6dWI3SVtu6NS4qVEKWkU8omVwiy9Zc5GxiUArIhCkiK/Ti+m
	 eZpTODdwnOPCOGJg3g0NHZbL5pm30vcl7c9yxe0wevZIgkbKCuKxt3ZLg406TypnByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HgAyJMgk;
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7627606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 12:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7627606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HgAyJMgk
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AsgQBXUDB0Jj+z7dRPBkFD8vX57Y9zxV85IR6AF0xp8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796127785; v=1; x=1796732585;
 b=HgAyJMgkCd8XD0yphcqpe7Pff2y00V5f1bPUIzb9DAuodcAMUAQzOuuQvgr+pnWcUXDk6a+P
 eW7P2NoS0BE7qWYMFLCfPe6O/7cYrHg88BPoiQLEUnHrCN5ETMgPSUbw3yb6FM0B3oN68S7aEl0
 C7cR9DWV8KKvAEQvaGGwzcrg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a036d0a3566caa34;
	Tue, 01 Dec 2026 12:23:05 +0000
X-Mizu-Trace-ID: a036d0a3566caa34
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Michal Luczaj <mhal@rbox.co>,
	Mattia Meleleo <mattia.meleleo@coralogix.com>,
	Zijian Zhang <zijianzhang@bytedance.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 04/10] bpf, sockmap: Fix concurrent senders on one psock
Date: Tue,  1 Dec 2026 20:18:52 +0800
Message-ID: <20261201122055.269577-5-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201122055.269577-1-jiayuan.chen@linux.dev>
References: <20261201122055.269577-1-jiayuan.chen@linux.dev>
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

tcp_bpf_sendmsg() keeps the state of the current send in the psock:
the verdict in eval, the byte budget in apply_bytes, the redirect
target in sk_redir and the message being built in cork. The socket lock
does not protect that state all the way through. tcp_bpf_push() drops
it in sk_stream_wait_memory(), and the SK_REDIRECT branch of
tcp_bpf_send_verdict() drops it around tcp_bpf_sendmsg_redir(). A
second sendmsg() on the same socket then runs with the state of the
first one.

The cork is the worst case. The SK_PASS branch pushes psock->cork while
it is still attached. When the push sleeps, the second sender picks the
same cork up through psock->cork, appends to it, runs the prog on it,
and on SK_REDIRECT frees it. The first sender wakes up in
tcp_bpf_push() and writes to a freed sk_msg. The other fields are not
freed, but the second sender sends without a verdict, or with the
verdict and the budget of the first one.

Plain TCP has no state of this kind, and two senders on one stream
socket only get their bytes interleaved. Add a mutex to the psock and
hold it for the whole tcp_bpf_sendmsg(). A second sender waits for it.

tls_sw_sendmsg() does the same with tx_lock, and the wait is the same
as there. The mutex is taken with MSG_DONTWAIT as well, and SO_SNDTIMEO
does not apply to it. A trylock that returns -EAGAIN has nothing to wake
the sender up later, since the send buffer is not full.

sk_psock_backlog() is a sender too when an skb is redirected to the
egress of a socket with an sk_msg prog. So a bit in psock->state that
fails the second sender with -EBUSY is smaller, but it breaks the
backlog and a single user sender that runs into it.

Redirects to another socket go through tcp_bpf_push_locked() and
bpf_tcp_ingress() and do not touch the target's send state, so they are
not affected.

tcp_bpf_send_verdict() already has a few checks for a second sender,
added by earlier fixes. They do no harm with the mutex and are left
as they are, comments included, to keep this patch small.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 include/linux/skmsg.h |  1 +
 net/core/skmsg.c      |  2 ++
 net/ipv4/tcp_bpf.c    | 14 +++++++++++++-
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/include/linux/skmsg.h b/include/linux/skmsg.h
index f0e27b4b929f1..a86d58088f2ad 100644
--- a/include/linux/skmsg.h
+++ b/include/linux/skmsg.h
@@ -118,6 +118,7 @@ struct sk_psock {
 				     bool restore);
 	struct proto			*sk_proto;
 	struct mutex			work_mutex;
+	struct mutex			tx_mutex;
 	struct sk_psock_work_state	work_state;
 	struct delayed_work		work;
 	struct sock			*sk_pair;
diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index b81abb3da379a..dcae3cd968edc 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -801,6 +801,7 @@ struct sk_psock *sk_psock_init(struct sock *sk, int node)
 
 	INIT_DELAYED_WORK(&psock->work, sk_psock_backlog);
 	mutex_init(&psock->work_mutex);
+	mutex_init(&psock->tx_mutex);
 	INIT_LIST_HEAD(&psock->ingress_msg);
 	spin_lock_init(&psock->ingress_lock);
 	skb_queue_head_init(&psock->ingress_skb);
@@ -889,6 +890,7 @@ static void sk_psock_destroy(struct work_struct *work)
 	cancel_delayed_work_sync(&psock->work);
 	__sk_psock_zap_ingress(psock);
 	mutex_destroy(&psock->work_mutex);
+	mutex_destroy(&psock->tx_mutex);
 
 	psock_progs_drop(&psock->progs);
 
diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 7191b95c7b1c7..49b34941bf13c 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -602,8 +602,19 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 	if (unlikely(!psock))
 		return tcp_sendmsg(sk, msg, size);
 
-	lock_sock(sk);
 	timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
+	/*
+	 * The verdict, apply_bytes, sk_redir and the cork live in the psock
+	 * and span the places where the socket lock is dropped below. They
+	 * can only serve one sender at a time.
+	 */
+	err = mutex_lock_interruptible(&psock->tx_mutex);
+	if (err) {
+		sk_psock_put(sk, psock);
+		return sock_intr_errno(timeo);
+	}
+
+	lock_sock(sk);
 	while (msg_data_left(msg)) {
 		bool enospc = false;
 		u32 copy, osize;
@@ -677,6 +688,7 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 	if (err < 0)
 		err = sk_stream_error(sk, msg->msg_flags, err);
 	release_sock(sk);
+	mutex_unlock(&psock->tx_mutex);
 	sk_psock_put(sk, psock);
 	return copied > 0 ? copied : err;
 }
-- 
2.43.0

