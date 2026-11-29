Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968767;
	b=ebdRx9SSJX7lE6uy1eHx6AOROx0pDt2RLFlA5nQuGUI0+SdkMXHWP5dJBocjM4itupkK
	 dNSFHAu/vLt/zv/2bC3pCo7tX4bbn0yIFiHqXQyaq81pv1w4QMAJBLTTQDclNMcpGiQtL
	 lWsnczZeoa5QyV3rEnj9LZu18ULEMDVl6ARHsw/viN1/6zz7O15f6cR5HkWOgMsmcc09a
	 XHEBX5ZLdeJ8IBmNLyGpsSKS/2ystJ5x/LCEe8qdpCf0bmb+Uxg0Rr/NJaW3Nix7H1FUb
	 /tPxtwOOfsIu/3kHKvfqPuounQXx5aWspmThbS5vMQwA/IXxomXCmefTtdCxHDZrCSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
	b=lfYV75aPDznBeYjnIIvK/EtKM2av0iFHhX6m8wRj1CO92bUaU58YCFHrg/raMHPCo2iq
	 eDXo+EYHlsvoOQ38e7EZfB2Ft+g8wrua70YdjfshXOSJ/dtdt7rGcxv3KkMLxXrHUOScq
	 XUgzkhx7/3J8CRLhE5sefYsoEnVomjvf2QpXXbGSw1Q0zYxtsxjgfHS4hbCk+NFinOWDw
	 9tYacQHvDjUy1PUsbFa1aG35hQ1XQ2a3v3QTeAOu79NEXRaMATSYdRPGqysv5hKRQajhU
	 NQRZb5YsTYRQ1xPCfgY0VghHDhGNzcVzjATZRw3ygviLiQnLAMltw4iwwdEeBjSVMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt2b5wb5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1165606A325
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 16:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1165606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt2b5wb5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so16277950eec.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 08:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968766; x=1796573566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
        b=Tt2b5wb5ikzhQPtekXqe+xem8N8JWVplr+MyP79HbN2HHlAPu0ehrKi/ER34INpspF
         ArRLRe8JpHbfXZZIYEb5OxDzr+2Rpnf/tTWtSuFobt0VtpW/CILVWODTcke+volIfeAj
         QPA0jBDnSdlPQMu3TlMXvornOR8vlIHlVpJrzWYnjQMCEl+o030CxvTSVQ9kZRH0ai3J
         JWOAZulOwdw2ZkyuLSzFjuMQjAmS31Epk0MEr0rF4aRMKqXx1Klc4E1ih4F/MMUd+/QS
         fbJTQxo0nx6a7kWii0AAzRb5AbGRm6rye5h+lSkU9oDhbs1zMO6bAWMdnxPoW2tXuMfI
         e/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968766; x=1796573566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
        b=K7FVFF9rG/fPVvaT4lvnXBwDUxtLcmlTwifo6ayqOp/Pmj944ORkd4AK6GIoeRLNI/
         oPiV58385K1iDkp0nXiWrhKoJPuUUvHznbaIVpB8v7MvW8biwLNArNT1umGnCmSdRxyw
         piISm4b7t+l3KyiWZ8Gpg3XPcS3rwC8OwgatdWTyeafj2gbw2TvJEa3JLmdkzkYnVcl3
         ExMKVXmMCLY8Jk2t6RQEiO5gMzMg7ZerB+dv611KbJibT9TQs3FxzcrvxNCnj63S6sNU
         aEY4QoZ7Sse/8e9hiRJJWum336d6eWQAbiRzqT9UnY8sE22vrExAx9NsMjdcWY9vLdFK
         pnHw==
X-Forwarded-Encrypted: i=1; AL+hErHFx4LHlcMOVhmmTrDhzGNFFCAVXgwxSpOxrAtiCU3piiBl4Jaa1EosmBQAlWeeYIIJLcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qjLRPeG4ESPIwV2G1bKopdB12+VVr3C8dvry4qCrmw4VAO5yS
	phBAoI67Cwc3IRELdxuN5Yc45iDLmmqbSqvW3KmCk1xo/T4Ow/AvZ4If
X-Gm-Gg: AZFdTZcAzTjviG/bQnRwGb+nmnGf5QOHYb1heWlcPSwDhzdtuSyYFJ9hsz2FZVmvDZo
	35Oh35AwgZKRPKN2RIUH5WCBLU7Ne75TMaGCKYzittWm5dwW8FB8R3ZxMpybEi2vKkYbyL+RWPQ
	y9lamZnVNR6gJLmgVxTtYQk5pqTGyVFEnwK0OApOsSJMwbH1PELwi77Zoe4Pu0sGK8AkwNUp8Tz
	ikA8ExRWapLBxsO4zljRPF7B09LploUH9G9rc0fISRxawb2CwtNNNPfsfVuu8ikb3NFZ5j6m4dG
	U4orVmX2rDULfc+9h+suAUjk7mnFPo/yZO9zeFJHTtQSSWqoKhMuQGaGmsmec9G8yiDVG9CvBGo
	nM42rmVS5sEDnR6KpjOMXE5ifZrEx8FjUpt49vuTPPWjmV8I2RMkkdqTFC2NuYg8wozAPaCaJZM
	k5Sxvt7xdliDla/SHf/2/8fwiIxF4XTIEsiyEHV1N/ow9XwEPbkt7W4PYn+gsfRKCnZUKIvVZuH
	lSYdncw5adc/tL0lbv4Ek0FdAu5KlCHaFLCSArXc6HRlpItOlJO2tP81rK+py+HTfsBRQUjt9cr
	I01ldJYoylcrglGiOfGsaV5mKHbrgoS2wxiR6bEIea8Kmk/CA1AP2BPAkdNAGwqNcyq9QCPDwzx
	5/Q==
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr28096451eec.11.1795968765942;
        Sun, 29 Nov 2026 08:12:45 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm96677539eec.6.2026.11.29.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:12:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+685321905e91e206@bugs.sh
Subject: [PATCH net] netfilter: nf_queue: do not queue BPF syncookie request sockets
Date: Sun, 29 Nov 2026 08:12:29 -0800
Message-ID: <20261129161228.4185092-2-bestswngs@gmail.com>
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

bpf_sk_assign_tcp_reqsk() allocates a request socket with
inet_reqsk_alloc(ops, sk, false), stores the listener in
req->rsk_listener without taking a reference, and attaches it to the
skb with skb->destructor = sock_pfree.  Because neither the request
socket (rsk_refcnt == 0) nor req->rsk_listener is refcounted, the
listener pointer is only valid within the ingress RCU read-side
critical section.

__nf_queue() lets the skb outlive that critical section while waiting
for a userspace verdict.  Its prefetched-socket check only handles
!sk_is_refcounted(sk), which is false for TCP_NEW_SYN_RECV because
sk_fullsock() is false for request sockets, and
nf_queue_entry_get_refs() only pins state->sk (NULL at prerouting).
If the listener is closed and its RCU grace period elapses while the
packet is queued, reinjection returns the freed req->rsk_listener from
skb_steal_sock() into inet_steal_sock() and tcp_v[46]_rcv():

  BUG: KASAN: slab-use-after-free in tcp_v4_rcv (include/net/sock.h:2295
   include/net/inet_hashtables.h:458 include/net/inet_hashtables.h:496
   net/ipv4/tcp_ipv4.c:2121)
  Read of size 1 at addr ffff888025542812 by task exploit/194
  Call Trace:
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2121)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
   ip_local_deliver_finish (net/ipv4/ip_input.c:241)
   ip_local_deliver (net/ipv4/ip_input.c:262)
   ip_rcv_finish (net/ipv4/ip_input.c:492)
   nfqnl_reinject (net/netfilter/nfnetlink_queue.c:544)
   nfqnl_recv_verdict (net/netfilter/nfnetlink_queue.c:1905)
   ...
   __x64_sys_sendto (net/socket.c:2286)

Reject prefetched unrefcounted TCP_NEW_SYN_RECV request sockets in
__nf_queue() with -ENOTCONN before the !sk_is_refcounted() check so
nf_queue() drops the skb.  Calling skb_orphan() instead would discard
the validated request socket and cause tcp_v[46]_rcv() to fail
cookie_tcp_check() and send a spurious RST on reinjection.  Matching
on !refcount_read(&sk->sk_refcnt) instead of inet_reqsk(sk)->syncookie
also avoids a data race against reqsk_timer_handler() updating
num_timeout in the same bitfield byte on hashed request sockets.

Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Reported-by: <co+685321905e91e206@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Assisted-by: LLM
---
Note: this conflicts with "[PATCH RFC bpf-next 1/4] net: track references
owned by prefetched socket assignments"
(20261124151244.1423343-2-razor@blackwall.org), which rewrites the
skb_sk_is_prefetched() block in __nf_queue() (patch 2/4 of that series,
20261124151244.1423343-3-razor@blackwall.org, addresses the sibling
skb_do_redirect() escape).  This check needs to stay outside the
!sk_is_refcounted(skb->sk) branch.  If pinning req->rsk_listener on
struct nf_queue_entry is preferred over dropping these packets, happy
to send a v2 with that approach instead.

 net/netfilter/nf_queue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netfilter/nf_queue.c b/net/netfilter/nf_queue.c
index 166d05e994ac..ee9d2ee49855 100644
--- a/net/netfilter/nf_queue.c
+++ b/net/netfilter/nf_queue.c
@@ -198,6 +198,10 @@ static int __nf_queue(struct sk_buff *skb, const struct nf_hook_state *state,
 	if (skb_sk_is_prefetched(skb)) {
 		struct sock *sk = skb->sk;
 
+		if (READ_ONCE(sk->sk_state) == TCP_NEW_SYN_RECV &&
+		    !refcount_read(&sk->sk_refcnt))
+			return -ENOTCONN;
+
 		if (!sk_is_refcounted(sk)) {
 			if (!refcount_inc_not_zero(&sk->sk_refcnt))
 				return -ENOTCONN;
-- 
2.56.1

