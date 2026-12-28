Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497728;
	b=cAxbJOxTkvcTdMlAF3FFmMaYsekhOPnQqWfpMH2QlofZjldv+2D5mnyDdTAZVKDqtbbp
	 nbmHfQhsItqfUtltsXmDYoXFzQxBFDgNnAwbQSYjbVb/ICnxZGOpbX97e/iftuYQyhEjT
	 c2gKq/AHGYOjdpqxyd7NwR3m//CFrXebuC1tsoJkAo2c3B/+f8AahvYg4WGK53gTv6XfF
	 sI1WF6iR24RSOGye9Ivzs/+rZJgNLULs4ng+ygLyuGR0k5SBBeYhJbF+uAwgdBKu0MQOJ
	 GpQ05RX1k054bcS5URDtDFp52q2D3QbQoNSsrWTg9w/pz399xWtTedRbwsjLZIy0NDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497728;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=tpYkR32EtlIbQkghTEqwCV5od5O6hROZywhzyIZX6Zo=;
	b=lOTEFEncOHNCqNbOScibBRBReUFK3j7aYIKnaLG5F0zk3f1DGLE08wkzMb8XFkCgRr19
	 y/q1D/qhsFD/CRz1pCsxJ3dX8XdLgFzL0RQ91jE7tyP2cvDq4HKHKQwqqpreTkPd/ESwk
	 9SyzuWwThVKfla0epYCxX8YBnsKng+M65LGnCM3lMr6XdFG072S5hMCZ6ML2Aaad9pUtf
	 3EJMGQg+lfQQD5dT88khYs7lHJ9Wc0SrNGIbqEjbxkwCPPNCPw64zGGJWJVFn5H7J0g/t
	 yaW2j+sxc8rtfdQAWLFGtqfjVwO5lz/mT7Ck/I0yZ/4PMA1XafaKOsh3TMHYVcZiPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=D8XfibZ6;
	arc=none smtp.remote-ip=136.175.108.61
Received: from mail-108-mta61.mxroute.com (mail-108-mta61.mxroute.com [136.175.108.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661DB606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=D8XfibZ6
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta61.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed14983000b42b.01c
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:41:56 +0000
X-Zone-Loop: 6c9c23229a852810a135c4c83baca6e05e0c2f995be8
Received: by filter007.mxroute.com (Postfix) id 4jyrtW5MVWzWZpc;
	Mon, 28 Dec 2026 22:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=tpYkR32EtlIbQkghTEqwCV5od5O6hROZywhzyIZX6Zo=; b=D8Xfib
	Z6MnCnuWKnfAvRKWsgq4RC30+md1Qo7ilRHRqIfGCybULqu/42VyHrXj47XsREJxXvbTaJsRK5pNb
	zAE9abAiWA+afWaFiuKJ5X42McfkAGgj/9b3qbKwdACZhFwAABJkuBEcFjEsGiKUZZuI0C2ztzse0
	IKJ2de4w9giSPC0Ct9eFZXSmdgaiACIPmZoTRgeJeRVjDVCWWtrXNm8lELawFo7g5IoIUFXtEE8Ia
	j6qaHq63uNB+TQ4b2msKmg+VbOy0X7AyomTHakx9FczcZq1wyFmiIHxoAR+wsoLZuUNtJh48DeleS
	fhHZ8ItnA6DXIVILqFfJcfoOiLGg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPd-00000005vJJ-2NRp;
	Mon, 28 Dec 2026 23:41:53 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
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
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Mon, 28 Dec 2026 23:41:04 +0100
Message-ID: <20261228224107.3297441-2-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

GRO or a NIC can mark a packet as CHECKSUM_UNNECESSARY. If an XDP program
on veth then removes the outer header, the mark stays, and the stack
accepts a wrong inner checksum.

Reset it when the header length changes, as bpf_skb_adjust_room() does. A
header replaced by one of the same length goes unnoticed. Other drivers
still have this bug [1], and so does generic XDP.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Link: https://lore.kernel.org/20260721183256.6f49d6e1@kernel.org [1]
Fixes: 948d4f214fde ("veth: Add driver XDP")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/veth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce2..9dcc723b07 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -904,6 +904,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 		__skb_push(skb, off);
 	else if (off < 0)
 		__skb_pull(skb, -off);
+	if (off)
+		__skb_reset_checksum_unnecessary(skb);
 
 	skb_reset_mac_header(skb);
 
-- 
2.53.0

