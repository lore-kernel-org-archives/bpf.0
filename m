Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808658;
	b=NPhjkyBIUZw4LNqLIbS38I4cAgS9dW7g6Wi1NTeTZaEe4ClMgRyovHm7EY7C8GfzmbS5
	 huG9WldYHzYQDB3BZI85xLPdF33iPxjZmdl2ldyiNPSjBECbge2y8f4c8fYtgk6XqalOp
	 U2S8Ion2yJmD8XmaCYv0yaWamdGSNo9HtJE3Gq3A8OwLqS1JI9vAalIa72CA/vFaoKvs9
	 pF60p29VygACTWaNMTAPkszWQVzN8btd/4N++iRQ9hsPCsvGVIDuvyWwlrNNcORw91fF6
	 VC4+18pLuZi//Owd/kGQhKpWjmcKxNkg/o7qJWAimmzVFYLqvtk35A75gC8KpZEPJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=w0HGLiWtEnRWFSnrIbD5dANlMe/DDGqQyWbeWYhdIQk=;
	b=SCRoZG02d7gAASyKoD5aXVrQk924uoFLVYyKuA6HO80lh/UXER2ZxG6ZAnL/DiR7iNlZ
	 JMGKSSI8eU95Tjm1NSD4alrGoacxoniYfmGWumVL2RUFSeIDseBnYmrFqS6UrgqdqT41H
	 CRgHnnUPqRixvLEIR3NlGdJBh8zgPZsrzn9gxeQca+Mi327+1GX+ALnK1x4VFhodkck7e
	 VetfTZ/+BiKAnmv6thOlwZvp+etTsY/u6scCcp2tEU7UBamyBq11vzZTm1zIr+knvyW1B
	 SpdEREf9oPZ1FDG0NDoAyXZC3hMv80ggDSoNMR0jUh8uy6OadCzuN7MhAbtdH6DyV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QyiQM35k;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942D5606A31D;
	Wed,  9 Dec 2026 09:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QyiQM35k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w0
	HGLiWtEnRWFSnrIbD5dANlMe/DDGqQyWbeWYhdIQk=; b=QyiQM35kVJnXer80bs
	Da2KD9vnY4JHdpkBxJfP3DDsBCk3E/qwPwEQ7doLnB0OTjzTmNLbCnyq7q8ke5Ot
	1gEYn+wOzu9Ha4xDEpsMwaWPVKx4co6UaE9imn/aZ/LUgcW+XJ0nA72z+P0dVTAI
	sO3WRWoyxbA+UOpnIqxmpjdoE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H66mHxlrCy3ENg--.65268S3;
	Wed, 09 Dec 2026 17:30:14 +0800 (CST)
From: Feng Yang <yangfeng59949@163.com>
To: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	cong.wang@bytedance.com,
	ast@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 1/3] bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
Date: Wed,  9 Dec 2026 17:30:11 +0800
Message-Id: <20261209093013.813650-2-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209093013.813650-1-yangfeng59949@163.com>
References: <20261209093013.813650-1-yangfeng59949@163.com>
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
X-CM-TRANSID:_____wD3H66mHxlrCy3ENg--.65268S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW7GF1UZFWDCr1Utw17Awb_yoW8Kw45pF
	1Yvw1YyF1DKw48W3s3tFWxJr13Ww1fCF48Gr1Syw1xAws09Fn5W3WrKFyYvFZ5trn2kFWY
	qrs8KF98Crnxu37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-vtAUUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbCzwcSimsZH6d8UgAA30

From: Feng Yang <yangfeng@kylinos.cn>

A zero length UDP datagram is queued to psock->ingress_msg as a zero
length sk_msg: sk_psock_verdict_apply() hands len = skb->len = 0 down to
sk_psock_skb_ingress_enqueue(), where skb_to_sgvec() maps nothing and
num_sge is 0.

sk_msg_recvmsg() then finds a zero length scatterlist element, takes the
copy failure path and returns -EFAULT without dequeuing the message:

	if (!copy) {
		copied = copied ? copied : -EFAULT;
		goto out;
	}

That -EFAULT is a deliberate signal on the TCP side, where
tcp_bpf_recvmsg_parser() turns it into a zero return for a FIN only
segment via is_next_msg_fin(). UDP has no such convention, so
udp_bpf_recvmsg() hands the error to the application and, because the
message stays at the head of the queue, every later recvmsg() fails the
same way. sk_msg_is_readable() keeps reporting data so poll() spins,
psock_has_data() keeps the native receive path from being used, and the
datagrams queued behind it are unreachable: the socket only recovers on
close(). Any peer can trigger this with a single empty datagram sent to
a UDP socket whose verdict program returns SK_PASS.

Consume the empty message in udp_bpf_recvmsg() and report it as a zero
length read, the way udp_recvmsg() does. MSG_PEEK leaves it queued.
sk_msg_recvmsg() is left untouched so the TCP is_fin handling keeps
working.

Fixes: 1f5be6b3b063 ("udp: Implement udp_bpf_recvmsg() for sockmap")
Signed-off-by: Feng Yang <yangfeng@kylinos.cn>
---
 net/ipv4/udp_bpf.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/ipv4/udp_bpf.c b/net/ipv4/udp_bpf.c
index ad57c4c9eaab..83f46cb39ec8 100644
--- a/net/ipv4/udp_bpf.c
+++ b/net/ipv4/udp_bpf.c
@@ -64,6 +64,7 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 			   int flags)
 {
 	struct sk_psock *psock;
+	struct sk_msg *msg_rx;
 	int copied, ret;
 
 	if (unlikely(flags & MSG_ERRQUEUE))
@@ -83,6 +84,17 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 
 	lock_sock(sk);
 msg_bytes_ready:
+	msg_rx = sk_psock_peek_msg(psock);
+	if (msg_rx && !msg_rx->sg.size) {
+		if (!(flags & MSG_PEEK)) {
+			msg_rx = sk_psock_dequeue_msg(psock);
+			kfree_sk_msg(msg_rx);
+		}
+		release_sock(sk);
+		ret = 0;
+		goto out;
+	}
+
 	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
 	if (!copied) {
 		long timeo;
-- 
2.25.1

