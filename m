Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890081;
	b=10QT/tvb9wf/norOWmhu8uczbADLOu0ahKlN0V1qA+67NkNC9JKG/w891+FoybyOk15J
	 FlD5jxFVfN2QKcQQbk062tAgWFzG5AeS747xLOe5IZrCoHLqqx2JBdnHcoDphTCzalCuR
	 xm9HGj99icMubdhBPcnDWkE+ASGdP/Ugd6hLzcxyJT+0MBRF6auodpJcMhWF8OuMGKBpC
	 XmzaH0U31ccrUlPpjw5h0ohhQki73nBXRIJcWHt7uvj6dOpoaAOoyn3Wudo/+a65dT9fq
	 rkas6ghQd6jYkBaq1O4WpkinrtSSegfnWAHphUPYOFxXwQ2kLbzb0ZROqYhNXlZZx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890081;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Z7UHCDAj2hIxN0PAur46ZDR6j6dz7AXWLm3L746aGp8=;
	b=GVyt7T867A5bRvU614xelX4xBy4wnCq4pYpeUXAoL26t+zkwKcetpz2B7AjrqaizR7RY
	 37dBXHg2GF//BU+kprN07qUjKsVwxLo8ciFjoYiNE7CNmuNJX+9WCoqoTe+eJ3p6Gb/p1
	 ltcHAtn7Ma1sFqrlB/oGAAnpI/4DUV5D6LM+LiL0QZvuBtoT53kKaNmicj5SZVA5bK3J7
	 c0GpG0pCfN38MYTo7OLa6rpC0rKtuCjhnC5tMNEUOb307xsFPlJ0Yy1lz0f+q46foVEp0
	 GLDflEy6aPfLj58yDWSbpeGIXk41yXUWLTx/1NGOYqCz/55HQGF8n7xCvOepN80PhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=orSX7dgn;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E9606A31D;
	Thu, 10 Dec 2026 08:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=orSX7dgn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Z7
	UHCDAj2hIxN0PAur46ZDR6j6dz7AXWLm3L746aGp8=; b=orSX7dgn17l3hIK+Ta
	bPsq5a6wVSxWbuMy0U+U25k8Dz+8WCEE+JDF/VRVBjHpXWBUD6wO24BNf1czK24C
	0AKCfgy/1cwsGISdk230MUiPMnaZrcsEesS0Yrq5Ne2jn9kHWWjr5kxp6SoHl3Ec
	JSfxrvddn0ntFw72+jjBaU1yU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UC1XRprNEd5LA--.29974S4;
	Thu, 10 Dec 2026 16:07:21 +0800 (CST)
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
Subject: [PATCH v2 2/3] bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
Date: Thu, 10 Dec 2026 16:07:16 +0800
Message-Id: <20261210080717.714793-3-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210080717.714793-1-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com>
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
X-CM-TRANSID:PigvCgB39UC1XRprNEd5LA--.29974S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr47ur1rXr1xZr13tr1fJFb_yoW5GFWUpF
	yYvw1FkF1DKw40qrn3tFWxJr1a9w1fCF48Kr1ftw1fAFs8uFsYg3WrKw1Yqayrtrn3CFWY
	qrZ8KF98CFnxu37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j718kUUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbC8hnmX2saXbnFKgAA3o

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

This has to follow the sk_psock_backlog() fix. Without it an empty skb
is left at the head of psock->ingress_skb with SK_PSOCK_TX_ENABLED
cleared, and once the empty sk_msg is consumed here psock_has_data()
stays true forever, so udp_msg_wait_data() reports data without ever
sleeping and a blocking recvmsg() spins on msg_bytes_ready while holding
lock_sock().

Fixes: 1f5be6b3b063 ("udp: Implement udp_bpf_recvmsg() for sockmap")
Signed-off-by: Feng Yang <yangfeng@kylinos.cn>
---
 net/ipv4/udp_bpf.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/ipv4/udp_bpf.c b/net/ipv4/udp_bpf.c
index ad57c4c9eaab..454f2d1b56ff 100644
--- a/net/ipv4/udp_bpf.c
+++ b/net/ipv4/udp_bpf.c
@@ -84,6 +84,19 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	lock_sock(sk);
 msg_bytes_ready:
 	copied = sk_msg_recvmsg(sk, psock, msg, len, flags);
+	if (copied == -EFAULT) {
+		struct sk_msg *msg_rx = sk_psock_peek_msg(psock);
+
+		if (msg_rx && !msg_rx->sg.size) {
+			if (!(flags & MSG_PEEK)) {
+				msg_rx = sk_psock_dequeue_msg(psock);
+				kfree_sk_msg(msg_rx);
+			}
+			release_sock(sk);
+			ret = 0;
+			goto out;
+		}
+	}
 	if (!copied) {
 		long timeo;
 		int data;
-- 
2.25.1

