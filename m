Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127813;
	b=iqmKlr6LlsHh2zcQKKC6mREu5iGoB3ZQTVi2QS9CI9NbpgqRa4z4HqWuVq8jSpI8AVqo
	 H9LiXlrIqdOD/D41mv94aKplSSv5Ux8LXQomIfM1rXLKU+WYIREGMZEEgjQtlR7/R/hOf
	 P+qVYnJn5r9Hv3V/y4Y8FyDpHmY42BJbC2YsFLUUpGqb+zzB8zY8gIYCXUxC6paiklvDS
	 3/8GuxOvloid68vP2x2sxG5VnPzZCwVYW/w60y5CbHRFDw3OTmqHYTKu7dsXFoyOIEmmi
	 XPguUKNOTth9sWvMJcjJxPCUBG8+NdrG8v/lmVCWAWiPfVhC1gZLIvkwbllrd3Mh5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127813;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FxSOrWKRnSEv1HJINb67Oek4LmeFriLhvnZl0943Edc=;
	b=ImUzA0FA0JrdIFNeUqFtpXOrQIWG7NzFBmaXPO46wDn1AfZJpFlrOzyW0+cj6bFi4HtL
	 pqchjXyeO/oeqaY6ZvUyWa/25qOfRbDYi9VqX/YU7pbHaBeTEOPteW9N38RSXhC63kBck
	 ln/VXujsjpyDvYeFFMHsSggxh5YsF6dxEhBbQWkTzkuC/ZbLIxM7O3HRDyjNCc+VpDUjI
	 uUD6cLfqEz9c4qZypOln3pmY8Xx9AgO0hL7vJ6Yr0MhncuLYciTgPJ9VkNPOqYbuw2xoe
	 ZLCIqrB9bxdtHnb7zMx2GNBLyvx44ZHfB3v5S2FvBsa0Lbq1pJJ74RUR6Gp9E+TVDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="B5/XrmFG";
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E32606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 12:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B5/XrmFG
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QOy+adxB3SW/tdfutYzC2SM+BY62IFFOH9W42lND2U8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796127810; v=1; x=1796732610;
 b=B5/XrmFGS5TF2VZe/KaUJP4aAZ1TEJYZ/Bclc3Slfd0lSUzD3zJ7JQ7txaDnype060nVXpgI
 23KwygqagEAxqMdqoXt2leBi3n1Ezpbijd3o0Pw4yCYTHvAULgXN04apClxPUFSuf3jwgPYQUnE
 0Is1OBGAFmMNTIbluh0q1XZo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2b9dd9ab733baa16;
	Tue, 01 Dec 2026 12:23:30 +0000
X-Mizu-Trace-ID: 2b9dd9ab733baa16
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
Subject: [PATCH bpf v2 05/10] bpf, sockmap: Fix reconnect with a psock by rejecting connect
Date: Tue,  1 Dec 2026 20:18:53 +0800
Message-ID: <20261201122055.269577-6-jiayuan.chen@linux.dev>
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

Commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash
and lhash2.") rejects connect() -> disconnect -> listen(), but
connect() -> disconnect -> connect() is still allowed.

A socket in a sockmap keeps its psock across tcp_disconnect(), and the
new connection runs into what the old one left there:

 - recvmsg() returns the old data still queued on psock->ingress_msg.
 - psock->copied_seq and psock->ingress_bytes still account for it, so
   copied_seq runs ahead of rcv_nxt for the rest of the connection.
 - sk_psock_backlog() does not take the socket lock for ingress, so it
   can queue old skbs from psock->ingress_skb after the reconnect.

Cleaning all of this up on disconnect is hard.

TLS rejects the disconnect instead, see commit 5071a1e606b3 ("net: tls:
explicitly disallow disconnect"). That does not work here.
sk_prot->disconnect is not only called for connect(AF_UNSPEC). close()
with a zero linger time and inet_child_forget() call it too and do not
look at the return value. tcp_bpf_disconnect() has no good way to tell
them apart. A bit set on the psock by sock_map_close() is not enough,
a BPF prog can add the socket back to a map in the middle of close()
and it gets a new psock. Rejecting the disconnect of close() by mistake
leaves a socket that is never reset and never freed.

So let the disconnect through and reject the connect() after it. TCP
does the same for listen() in the commit above, the disconnect succeeds
and it is the listen() after it that fails. A TCP socket in TCP_CLOSE
can't be added to a sockmap, and __inet_stream_connect() only calls
sk_prot->connect in TCP_CLOSE. A socket with a psock gets there only
after a disconnect, so no other connect() is affected.

Fixes: b8b8315e39ff ("bpf, sockmap: Remove unhash handler for BPF sockmap usage")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/ipv4/tcp_bpf.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 49b34941bf13c..37d90ed5d8298 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -711,12 +711,23 @@ static struct proto *tcpv6_prot_saved __read_mostly;
 static DEFINE_SPINLOCK(tcpv6_prot_lock);
 static struct proto tcp_bpf_prots[TCP_BPF_NUM_PROTS][TCP_BPF_NUM_CFGS];
 
+static int tcp_bpf_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
+			   int addr_len)
+{
+	/*
+	 * Only a socket that was disconnected gets here with a psock. A new
+	 * connection must not reuse it.
+	 */
+	return -EOPNOTSUPP;
+}
+
 static void tcp_bpf_rebuild_protos(struct proto prot[TCP_BPF_NUM_CFGS],
 				   struct proto *base)
 {
 	prot[TCP_BPF_BASE]			= *base;
 	prot[TCP_BPF_BASE].destroy		= sock_map_destroy;
 	prot[TCP_BPF_BASE].close		= sock_map_close;
+	prot[TCP_BPF_BASE].connect		= tcp_bpf_connect;
 	prot[TCP_BPF_BASE].recvmsg		= tcp_bpf_recvmsg;
 	prot[TCP_BPF_BASE].sock_is_readable	= sk_msg_is_readable;
 	prot[TCP_BPF_BASE].ioctl		= tcp_bpf_ioctl;
-- 
2.43.0

