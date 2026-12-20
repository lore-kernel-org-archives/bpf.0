Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726353;
	b=R+cg6kakvyzBlqUJ++GRywZt5U6wlaajk5H+rBs8gfJlNSPFYsJBHkdFagcyAW59xMmx
	 sDTqxjAm3dnbjrlrrY2oyViznPD/BJe4ZOHlrwqGBlnWkl0WZ07rJVKVYIULs0R0fO8ZL
	 a4DyqsRZriWQZoXruBt/k1LPOR2vfvlU+q4U3coCbeBuLeasP3ncgPil9V+RPa2oxAuYh
	 vm+3hYtYAMIWxSImX15fyuriZU1UaZteBhUs1lGs30Zqrj0bCCcYAStrCaEVbwEJSSNuj
	 sTqsziYKIKc50nG5CjrEVCr6tqgadK7U43Vqu3sRwu1yKjZOEP5bDgE3Ylaivv/UGbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726353;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b1krRZIj74Y8TXzAa+pWJnQy3raGxs3BgvWE9OxgpoM=;
	b=utaM3F4kS2fB9YNVS8WSPBUgT9aQRt2hGhiCYVAqMrz9KHfqpcDGtr/G67DUwBiwuNK1
	 NU+afmEGwt5NKde0e0Xd43nMkwaKTjHnkj1tTIH1kHHiVLx3L1efznMvbJHx/IzsDlnAI
	 S2nd2j6AXBjMR1rgVWYRxwobi+ojZaUf/yuRBbMbiNeHEha7D87AwIfCF9qXDrf5CLU7H
	 u18VxleK+QKy23xSxDtKGn7hsnOzoz1pghpTN82BIESCbhCXdhMNlVitHvXlRHyNUqLXE
	 QzJd/SHQxZmpDYxNIuNO/NDd0+Ac0W6j6zpADVOZRGNLyZFcYT9D2O1Fgy+0L2v3IVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="sdanwRj/";
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A08606A32F
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 00:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sdanwRj/
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YEB5xOaX2LuWEleawgOqbbyWs03avA5YwfnHnPMgiFY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797726349; v=1; x=1798331149;
 b=sdanwRj/bx+ZzM0iQWeVMAnLO+XwRZPjvA5yOU3A4h3ZRsGrDEQiAC5o5t7fpOiA/XCbzfg4
 LGQhW2dRhmEIBZw7RoQHJrz+HsSLRXYyzS8Zfk9iogw9BwgDcPkuTFKj9O5tJIXFdhPQXCqh8o3
 dUY99fPKLjulpZz+CkzaxPHQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0a794575060f1f9;
	Sun, 20 Dec 2026 00:25:49 +0000
X-Mizu-Trace-ID: d0a794575060f1f9
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Lorenzo Colitti <lorenzo@google.com>,
	Aditi Ghag <aditi.ghag@isovalent.com>,
	Martin KaFai Lau <martin.lau@kernel.org>,
	bpf@vger.kernel.org
Subject: [PATCH net] tcp: fix race with a child's owner in inet_csk_listen_stop()
Date: Sun, 20 Dec 2026 08:25:36 +0800
Message-ID: <20261220002537.114902-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

A child is in ehash before accept(), so its socket lock can be owned
while the listener is closed. Three owners are known:

- the bpf tcp iterator, lock_sock() on every full socket
- tcp_abort() from SOCK_DESTROY
- sockmap, sk_msg redirect to a child added by a sockops prog

The first two have been reported a few times already, and sockmap hit
it recently as well.

In all of them inet_csk_listen_stop() does not take the child's socket
lock. It only takes bh_lock_sock() and then disconnects and destroys
the child under the owner:

WARNING: net/ipv4/inet_connection_sock.c:1539 at inet_csk_listen_stop+0x7ad/0xc80, CPU#3: lsw/1027
CPU: 3 UID: 0 PID: 1027 Comm: lsw Tainted: G        W           7.4.0-rc5+ #2 PREEMPT
Tainted: [W]=WARN
RIP: 0010:inet_csk_listen_stop+0x7ad/0xc80
RSP: 0018:ffff88811130f8e0 EFLAGS: 00010202
RAX: 0000000000000000 RBX: ffff8881083e4e00 RCX: 0000000000000001
RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffff8881083e4fc0
RBP: ffff88811130f970 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000000 R12: ffff888113a0bc28
R13: dffffc0000000000 R14: ffff88800d0fce00 R15: ffff888113a0b2b8
FS:  00007ff673761740(0000) GS:ffff888164074000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ff673762060 CR3: 000000010daf2004 CR4: 0000000000770ef0
PKRU: 55555554
Call Trace:
 <TASK>
 __tcp_close+0xb64/0xee0
 tcp_close+0x24/0xf0
 inet_release+0x10a/0x240
 __sock_release+0xaf/0x270
 sock_close+0x18/0x30
 __fput+0x360/0xa90
 fput_close_sync+0xe6/0x1d0
 __x64_sys_close+0x80/0xe0
 x64_sys_call+0x2680/0x27e0
 do_syscall_64+0xe7/0x630
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
RIP: 0033:0x7ff67387a724
RSP: 002b:00007fffa5bb9198 EFLAGS: 00000202 ORIG_RAX: 0000000000000003
RAX: ffffffffffffffda RBX: 0000000000000005 RCX: 00007ff67387a724
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000005
RBP: 0000000000000040 R08: 0000000000000040 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000006
R13: 000055ccaf7303a0 R14: 0000000000000000 R15: 0000000000000040
 </TASK>

Wait for the owner: take the child's lock with lock_sock_nested()
before bh_lock_sock(). The callers hold the listener's lock, and the
order, listener then child, is the one the comment in tcp_fastopen.c
describes. Destroying a socket with its lock owned and releasing it
afterwards is what tcp_close() does.

BPF is the exception, it can't wait. bpf_sock_destroy() on a listener
gets here from tcp_abort(), inside the iterator prog. So skip
inet_csk_listen_stop() in tcp_abort() in BPF context and call it from
bpf_iter_tcp_seq_show() once the prog has returned, the listener's lock
is still held there. The accept queue can't change in between: accept()
needs the listener's lock, and inet_csk_reqsk_queue_add() drops a new
child when the listener is not in TCP_LISTEN.

Other options:
1. Fix the owners one by one. This was done for one race in
   tcp_abort() by commit dbd62ad55a4c ("tcp: avoid double destroy in
   tcp_abort() of an unaccepted child"), which notes that the WARN can
   still trigger.
2. Let the owner do it from tcp_release_cb(). It needs a new deferred
   flag, and the listener and the req must stay around until then.

Fixes: c1e64e298b8c ("net: diag: Support destroying TCP sockets.")
Fixes: 4ddbcb886268 ("bpf: Add bpf_sock_destroy kfunc")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/ipv4/inet_connection_sock.c | 12 ++++++++++--
 net/ipv4/tcp.c                  |  4 +++-
 net/ipv4/tcp_ipv4.c             | 11 ++++++++++-
 3 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 1404f2132e84..395fdad0a621 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1515,6 +1515,12 @@ struct sock *inet_csk_complete_hashdance(struct sock *sk, struct sock *child,
 	return NULL;
 }
 
+/* MPTCP locks the listener subflow with SINGLE_DEPTH_NESTING */
+#define INET_CSK_CHILD_DEPTH_NESTING	2
+#if INET_CSK_CHILD_DEPTH_NESTING == SINGLE_DEPTH_NESTING
+#error "The child requires its own lockdep subclass"
+#endif
+
 /*
  *	This routine closes sockets which have been at least partially
  *	opened, but not yet accepted.
@@ -1537,10 +1543,11 @@ void inet_csk_listen_stop(struct sock *sk)
 		struct sock *child = req->sk, *nsk;
 		struct request_sock *nreq;
 
+		sock_hold(child);
+		/* The child is in ehash and can have an owner, wait for it */
+		lock_sock_nested(child, INET_CSK_CHILD_DEPTH_NESTING);
 		local_bh_disable();
 		bh_lock_sock(child);
-		WARN_ON(sock_owned_by_user(child));
-		sock_hold(child);
 
 		nsk = reuseport_migrate_sock(sk, child, NULL);
 		if (nsk) {
@@ -1574,6 +1581,7 @@ void inet_csk_listen_stop(struct sock *sk)
 		reqsk_put(req);
 		bh_unlock_sock(child);
 		local_bh_enable();
+		release_sock(child);
 		sock_put(child);
 
 		if (!has_current_bpf_ctx())
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f4a0afa862ba..4375d2d680c9 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -5174,7 +5174,9 @@ int tcp_abort(struct sock *sk, int err)
 
 	if (sk->sk_state == TCP_LISTEN) {
 		tcp_set_state(sk, TCP_CLOSE);
-		inet_csk_listen_stop(sk);
+		/* bpf_iter_tcp_seq_show() does it after the prog */
+		if (!has_current_bpf_ctx())
+			inet_csk_listen_stop(sk);
 		listener = true;
 	}
 
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 216339cea9bc..dff823577590 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -3282,6 +3282,7 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
 {
 	struct bpf_iter_meta meta;
 	struct bpf_prog *prog;
+	bool listener = false;
 	struct sock *sk = v;
 	uid_t uid;
 	int ret;
@@ -3289,8 +3290,10 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
 	if (v == SEQ_START_TOKEN)
 		return 0;
 
-	if (sk_fullsock(sk))
+	if (sk_fullsock(sk)) {
 		lock_sock(sk);
+		listener = sk->sk_state == TCP_LISTEN;
+	}
 
 	if (unlikely(sk_unhashed(sk))) {
 		ret = SEQ_SKIP;
@@ -3312,6 +3315,12 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
 	prog = bpf_iter_get_info(&meta, false);
 	ret = tcp_prog_seq_show(prog, &meta, v, uid);
 
+	/* The prog may have aborted the listener, see tcp_abort().
+	 * Close the children left in its accept queue here.
+	 */
+	if (listener && sk->sk_state == TCP_CLOSE)
+		inet_csk_listen_stop(sk);
+
 unlock:
 	if (sk_fullsock(sk))
 		release_sock(sk);
-- 
2.43.0

