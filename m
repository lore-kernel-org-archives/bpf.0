Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890081;
	b=1CJXFQzcaE41956WTbCVhGFx/IPrsSgpm4bnGibO3Ymhyj6BUAsKdIuU++ChSwkRYrxY
	 zbY5ARHbsAJhPFX5oBiXy/Ly+gP4MBJcPWNVd8v/mXsDbxvZWlUN0f05sOqQXSj3qJtA1
	 l+NRAyutyihT9olLaCavCUkc1G7mi91F/nIjryaCBfCYixxGQgIOZXqbiYAt8KjxFTd8O
	 lihJZ3ubGIQvlXix48+O3U5Rg0KVCIM05r5SLYvaWVN4BELUXNh/XSWtFUBcd6EXDWNun
	 Nkd2aNmVt8yjEeWX5iXV2CZWlT18mi8NxyvAIdzH/+E84zT4KKooWLyXfIwEv4oZsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890081;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Nil4ebsJ8rOCVQRxOGx+ErPPVRf47eICiQH8QDr6cQY=;
	b=BkxFytRFL5v0mrBa5TjiSiSUGw4+v+ymI18gpdd+802YJKd/d4U5JFONhNQAsVEEzH2v
	 IwnCKLIIHRv2xRcLRc+CLEQLRTz7jcssm5xGh+98JYvN2Izu/w3qT+hAAAkh2BrEigfnb
	 8LlKcdA2rSMvdpcIZFGXm0hPBkbdQGRjeM2D/NGZpQlGCIxAvhGdmlmeMWwIzwaDu52Rh
	 NUVHz5JSzW/2vz+fFomTb5kf91ftjCDrh1tZbtuFrPgimGwDHVmb3tCdzEvBrn7RF/g/v
	 4NJCw5Lv7L+3azUSW0M8n0cDrlZORIEm/BK/BRzS5x616Lj8wwQ3s8NhRiwMtckNTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mixqU/c4";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9F0606A31A;
	Thu, 10 Dec 2026 08:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mixqU/c4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ni
	l4ebsJ8rOCVQRxOGx+ErPPVRf47eICiQH8QDr6cQY=; b=mixqU/c4s55j2kL0XE
	zQxE+amYX3hwd8SEqxP5HHurqhHgIqfEFGfZJ9//OvBVPzQWd/iaojeicnp9Z9m7
	bP+6jbvGHH3JmWSmM+esmquwv9XL9AwkLNNIdB41zG1Jhyot1viyVWIYCsAYJhBD
	GDEbNC7wM+v/dZMhkgjjyk9kw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UC1XRprNEd5LA--.29974S3;
	Thu, 10 Dec 2026 16:07:20 +0800 (CST)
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
Subject: [PATCH v2 1/3] bpf, sockmap: Do not stop forwarding on a skb without data
Date: Thu, 10 Dec 2026 16:07:15 +0800
Message-Id: <20261210080717.714793-2-yangfeng59949@163.com>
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
X-CM-TRANSID:PigvCgB39UC1XRprNEd5LA--.29974S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4fuw4xuFyfuw4rXF43KFg_yoW5JF4DpF
	Z0yaykCF4DJrWjqws3tFWfJryY9w18JayUCryYy34Syan8Kry3Gr98K3WjvF15try8Ka4j
	qr4DGayjyFnxG3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5GYdUUUUU=
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbC8hjmX2saXbjFFgAA3U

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

