Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663478;
	b=Fm0nwOB/ACGr+JmRv6lWdqexnuDnpDl00SamN3W3aKnQ8RxCBXORTd5mDJMgxZSAbf8Q
	 k3I++47Lt9tacu7amMhC8q8yM6zsX8vSmiA2pwQatVt9OURc+xqe8X7OJTpVPVPjhg3ay
	 xkyQC8ipewS8EoYijzm2rSex2JfSuMALxvDth6/NYtObbyRApki2kpUjYdHNHp4jlwBft
	 MwRb1KZEr5FIxK/tmM6dY0Kmm0M6V3Q4n2+EW+vM2G/7rS5KPWFSG+jgOHDC7wncLSPkM
	 3MmlGRT4cpmc9rWIXjzo5+cwyntXgOODMFzUaCJI+wlu9foHSuIPEW+ytK63kyMdJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
	b=hGJU3RcSWs/agIb7jMmiyQ1G3WUI/hGW9VDnmm0ykIWRyWAumAdWO7/FzKl6HdWyQBdc
	 pjNUq4XX7JUTldpD8SI2ElesmNeDegoij2QqL6mzbyQGH8I4FrAzlx1pEwerKMsSgxYgM
	 Vb9clgLwTDOnihoW+GCf5ab8UVmyaUPpgHf53Iy4CYwPql9iZD3Ix9STW+gEp5VOXcv0N
	 wWcntQ7WBPy9UNbyv5cTzsf2J3AZGD9rSOl0kNM9PEswMBLdHIfdvWjAND6M5/xiBH6EW
	 FNdxf2oWvnBDLBr4R1GVB8ITbxb86Z+DfN0sjN5ZGKTDc3C3OvWZHuQdryT/+folcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3iqNjCZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2950606A692
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2950606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3iqNjCZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so4971684eec.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663477; x=1797268277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
        b=Y3iqNjCZ4inqTamfn1i3gNQKqFZkIt5F/kpUOL0nZjjrnA+KdqYpVOFTXoP62ionxs
         HtkTTUBXfMYghIBqIWryVcGqs8JupnQoG03n0mhRL8VaxbO9Dunp1x5rlEiMOuxP5PoW
         haIOQ0P49UAfTyaE9eG0aAjcOFLyEE5PVUNb1Ph3rsyV7WEkobwztE3LiExNJkKQxYAc
         zUppdn8AzGjjrPIr9ZeGSbRk6WSMmkCUzp2lB+kIKwQAcRUyPR+M/emDgaeunIK+1s7O
         Rt50A9I0iUd5P13tubfpIQ4FDn5W/h0A4/TARU2lSLp4igT8Vml03zjuzcA4+DJ2+tX4
         WtJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663477; x=1797268277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
        b=h23zhkek9fJ1Oj8YVz6CVtDFsEfgb8X9SsGi0BKUft8g/kuXdGNZ6aMB4NoqPhX0h4
         BOoS7krYQPRNVqkcVGTyhjV2l1YU+M9TgtBpZ/rxnjFN+7qKMnZdl84bfWsktpBVcysh
         lA1m0YLpMa00PAP0BzLyIoUrC/wtUvXueYOdGyF8xIxiTL2M+3PAoIo3O/ZmnH30VQoQ
         Hp5kMcK0YLtrN1CMsv7VWqNCB4MsQ02ZwSJe33yoEtnoiEqSJTf3883U7+G2ZB/Wpvuc
         PCKol8Xsr4DwHCkuYNNz42Pjax4SZEHpTFPigsP8KjgELo7fwJuEkMZTBG+zTvK/TFeC
         GKQg==
X-Forwarded-Encrypted: i=1; AL+hErF6zCes+t3KAJ17mHMyZHW++V/eqpv1U2Wd7VzSmPyA+B1cgU8yDB4Byf6wATp6CgZXTdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh3dQWDS8xWvDIizmk/Y2uZKeu9BTLGy0bQx71VSoqfIWlgmHV
	low9pOK+qFl/0pjFkURNiTAw9lrI6nh3oKFQcBmez6tuww7lpjN+e+Ry
X-Gm-Gg: AZFdTZdQz26H4VuvN9RDhvUj2SbOvh1QIhYARmj8RBMzm6LUcDTzS9QvfzxgQRUU5JC
	uSc3Zg+GXqWt09f1TCsR3b+3kuRi+sLPU9e+kZP3U0d2YwqWvNziibZBWMh9hNs8oplIRmIRrQl
	oA3KnJmlq6awY6neDaltcJLeDQMvCPjOo9C592kFmOFmCHbkWYoQeM4Tu8nLhiq0zy+jMtG5OAn
	E5MllQ+XU5fxybB4v0h0Hm11qTRgVBgOoCixPWu2XVIDllHJWCTFjYyFbwIyxZDNLdOLBr6WCBx
	PB7e1vryd+rBPqWp94jF57dpURCyW2f8ssBtRV3i7PFynHuIGfivjSOMpNyHeY92fUurH8bKyHU
	Frys6mwyzQgduqGa+r3f+epSlHq+lo1u+kzWoxWfdJTFPFZuXV2XLglBngi/3JNYd/sAYPzKCow
	nhk01nyqx5rC1NN0Albm5GxXZ8WS3V9sqkmBhWpCjT4WOCRGJqi4NO55XMwgeFR67jJpGs/3Nse
	2FpVCfna17tXpK+txxqGggf1Tbic21r7j0isq2N/P3ZxxYNZvNPQcfP41u6QJjcxIQlDsn169cy
	7EsKkt3HAm6qcU5P3Bxz9KuAKv0jXEhsKI7Mfx4rttAOPKEss5UBVLPOdwdO/jpTjJoQjr5sShh
	Qhg==
X-Received: by 2002:a05:7301:f24:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38751fc5337mr12247309eec.5.1796663476379;
        Mon, 07 Dec 2026 09:11:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm45771014eec.4.2026.12.07.09.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:11:15 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-sctp@vger.kernel.org,
	bpf@vger.kernel.org,
	co+c4bff1ab7d214997@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
Date: Mon,  7 Dec 2026 09:11:02 -0800
Message-ID: <20261207171102.3101477-1-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sock_copy() calls security_sk_clone() while newsk is only partially
copied: newsk->sk_bpf_storage still points to the parent's storage,
newsk->sk_omem_alloc and locks are not initialized, and sk_clone()
only sets newsk->sk_refcnt to 2 later.

An lsm/sk_clone_security BPF program calling bpf_sk_storage_get() on
newsk reads or modifies the parent's storage even without BPF_F_CLONE.
With BPF_SK_STORAGE_GET_F_CREATE and init_on_alloc off,
refcount_inc_not_zero(&newsk->sk_refcnt) can succeed on uninitialized
slab bytes and publish storage to newsk->sk_bpf_storage, which
sk_clone() immediately overwrites with NULL. Freeing newsk then skips
bpf_sk_storage_free() and leaves a dangling owner pointer in the map:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_uncharge (net/core/bpf_sk_storage.c:308)
  Write of size 4 at addr ffff88800dda8170 by task kworker/u4:2/33
  Call Trace:
   bpf_sk_storage_uncharge (net/core/bpf_sk_storage.c:308)
   bpf_selem_unlink_nofail (kernel/bpf/bpf_local_storage.c:424)
   bpf_local_storage_map_free (kernel/bpf/bpf_local_storage.c:878)
   bpf_map_free_deferred (kernel/bpf/syscall.c:933)
   process_one_work (kernel/workqueue.c:3495)
   worker_thread (kernel/workqueue.c:3659)
   ...
  Allocated by task 131:
   sk_prot_alloc (net/core/sock.c:2275)
   sk_clone (net/core/sock.c:2517)
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
   ...
  Last potentially related work creation:
   __sk_destruct (net/core/sock.c:2420)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2265)
   ...

Move security_sk_clone() out of sock_copy() to after newsk is
initialized and before it is exposed: before security_inet_csk_clone()
in inet_csk_clone_lock() and mptcp_sk_clone_init(), and before
sctp_sock_migrate() in sctp_clone_sock().

Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM programs")
Reported-by: <co+c4bff1ab7d214997@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v3:
  - Drop Assisted-by tag, sk_clone() kerneldoc, bpf_sk_storage.{h,c}
    changes, and sk_prot_alloc() initialization (Kuniyuki Iwashima).
v2: https://lore.kernel.org/netdev/20261205172057.53933-2-bestswngs@gmail.com/
v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@gmail.com/

 net/core/sock.c                 | 1 -
 net/ipv4/inet_connection_sock.c | 1 +
 net/mptcp/protocol.c            | 1 +
 net/sctp/socket.c               | 2 ++
 4 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 5675053625e6..fda72d07bb24 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struct sock *osk)
 
 #ifdef CONFIG_SECURITY_NETWORK
 	nsk->sk_security = sptr;
-	security_sk_clone(osk, nsk);
 #endif
 }
 
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index aa0678a1823d..68ad8e198110 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1277,6 +1277,7 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 
 	inet_clone_ulp(req, newsk, priority);
 
+	security_sk_clone(sk, newsk);
 	security_inet_csk_clone(newsk, req);
 
 	return newsk;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bba84018cb67..990133baa18b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3767,6 +3767,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	msk->subflow_id = 2;
 
 	sock_reset_flag(nsk, SOCK_RCU_FREE);
+	security_sk_clone(sk, nsk);
 	security_inet_csk_clone(nsk, req);
 
 	/* this can't race with mptcp_close(), as the msk is
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index 85ac4952e9cb..9e8c3bdc2083 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -4963,6 +4963,8 @@ static struct sock *sctp_clone_sock(struct sock *sk,
 	sk_sockets_allocated_inc(newsk);
 	sock_prot_inuse_add(sock_net(sk), newsk->sk_prot, 1);
 
+	security_sk_clone(sk, newsk);
+
 	err = sctp_sock_migrate(sk, newsk, asoc, type);
 	if (err)
 		goto out_release;
-- 
2.56.1

