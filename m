Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808661;
	b=YtJU34ME1pe4BVUUTNDsZgmvuAP3bLHNvfzV4BBTV13vGTJJWWToTDbLj13NgFpeeugg
	 VccZgvzYAzL5rtm9O2Gtb62yBMwC0725FqJ6iJ70BkYY2MoCtWD55fam9KnrI6D3zzI4Z
	 4WIk/rX9rrG4FOvJDT9z2zx55Tro2P3duE6v30iFeV77Clp5f4CD9wKvdo68+L/OGnawa
	 lT/jXVG2qIYSNABae0WXJWfa76gBZThNk0xUqdDAXvlqvmfpy9v1bYtKA1M12JrGMTxKb
	 Ft1CPeosl6sMEj6wxS+RiYpOCNq2/vqjhb67BhoB8BMgoeYkNvr9OGCbiLvHou6dFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808661;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Nil4ebsJ8rOCVQRxOGx+ErPPVRf47eICiQH8QDr6cQY=;
	b=1WlCSttvcVLhbj8HsTs5UeK3HZczK1+AEOPx+0qidiIEwGTVM+vBAMRUv+Fnq5Yq45qD
	 FSJBLW4Bkmdy3ZiAo/twU26m+2rZzQNkLocG63E+93HGCegIvzawJkpJ+jdTqA2AXL97N
	 /wI1Ru+v+8R0FSjkcp1RTOGbB2vwt0Z2xcNvnZmgp/z+8rHqo+wk8eI72xaTT3xbcaLht
	 KZkDryVpTtuqypVT5/yHk/isrbFOoIKk9CPejXxGCAXTMWM7VIkVUBQbpzl+fH/tD9uOW
	 C1QBjs5SebFz0IIPAFyCvb3HrT0fO1HvIyEVRN9Mh30ixZuYgIBWZybgSdYZXwinzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ea7Yas0J;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C1B606A334;
	Wed,  9 Dec 2026 09:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ea7Yas0J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ni
	l4ebsJ8rOCVQRxOGx+ErPPVRf47eICiQH8QDr6cQY=; b=ea7Yas0JqPrPMkuHSU
	hLbJZarK4tTnRVO4r2TIFJd5d75tBxp2O2W7zatdFZSz+z9Y3jomBsE2cqGmeI9F
	tfMsHtwDxJjygnXKZPlxCwxpK1Wd3Q8cw5Ur8/xmI9LtALCnuur3RyegQf27gIgc
	1j1zOouU3Jf646Af94vA0O0zU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H66mHxlrCy3ENg--.65268S4;
	Wed, 09 Dec 2026 17:30:15 +0800 (CST)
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
Subject: [PATCH 2/3] bpf, sockmap: Do not stop forwarding on a skb without data
Date: Wed,  9 Dec 2026 17:30:12 +0800
Message-Id: <20261209093013.813650-3-yangfeng59949@163.com>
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
X-CM-TRANSID:_____wD3H66mHxlrCy3ENg--.65268S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4fuw4xuFyfuw4rXF43KFg_yoW5JF4DpF
	Z0yaykCF4DJrWjqws3tFWfJryY9w18JayUCryYy34Syan8Kry3Gr98K3WjvF15try8Ka4j
	qr4DGayjyFnxG3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jquWdUUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbCzwcSimsZH6d8ZAAA3C

From: Feng Yang <yangfeng@kylinos.cn>

sk_psock_backlog() treats every non positive return from
sk_psock_handle_skb() other than -EAGAIN as a hard error: it reports it
on the socket and clears SK_PSOCK_TX_ENABLED, after which the psock
drops everything until the socket is taken out of the map.

A skb that carries no data returns zero from both directions and lands
in that error path:

  - egress: skb_send_sock() -> __skb_send_sock() walks the head, the
    frags and the frag_list, but with len == 0 the first loop is skipped
    and "if (!len) goto out" returns orig_len - len == 0 without ever
    calling sendmsg();

  - ingress: sk_psock_skb_ingress_enqueue() queues the message and
    returns copied == len == 0.

For UDP a single empty datagram is enough to trigger this. The verdict
program passes or redirects a zero length skb, sk_psock_skb_redirect()
queues it on the target's ingress_skb, and the target's psock is then
stopped with sk_err set to EPIPE, which the application also sees on its
next recvmsg(). With SK_PSOCK_TX_ENABLED cleared, sk_psock_verdict_apply()
and sk_psock_skb_redirect() drop every later datagram, so one empty
datagram from any peer ends the redirection for good.

Treat a skb without data as fully processed and move on to the next one.
Nothing is sent for it, which is what __skb_send_sock() already does, it
has no way to emit a zero length sendmsg. Skip the egress send as well,
so that an empty datagram cannot sit at the head of ingress_skb spinning
on -EAGAIN while the target send buffer is full.

Fixes: 604326b41a6f ("bpf, sockmap: convert to generic sk_msg interface")
Signed-off-by: Feng Yang <yangfeng@kylinos.cn>
---
 net/core/skmsg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 4089901a9581..bb90e873d2bd 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -651,6 +651,8 @@ static int sk_psock_handle_skb(struct sk_psock *psock, struct sk_buff *skb,
 			       u32 off, u32 len, bool ingress)
 {
 	if (!ingress) {
+		if (!len)
+			return 0;
 		if (!sock_writeable(psock->sk))
 			return -EAGAIN;
 		return skb_send_sock(psock->sk, skb, off, len);
@@ -732,6 +734,8 @@ static void sk_psock_backlog(struct work_struct *work)
 						schedule_delayed_work(&psock->work, 1);
 					goto end;
 				}
+				if (!ret && !len)
+					break;
 				/* Hard errors break pipe and stop xmit. */
 				sk_psock_report_error(psock, ret ? -ret : EPIPE);
 				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);
-- 
2.25.1

