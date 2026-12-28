Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497737;
	b=s9J1E5OVkFpi9p5YTCF9eNS+Np/pxAyZ6mtKf6+Ut96YOckAO8x6WEoTjCuwNLaslFUm
	 7PoeWGtcNhsaMksiyrF6NvC4Yg2P2AHz/WYbFBE6tnZx2Db6CaEgH53E7qZqw2kKotwfo
	 AIQkOaagU+5jU0D4sBR+J0L5Rkb8xlurDjytylvGkiT/veUO/X/THWHXh7VLfWSADQQun
	 fEkUJI8R6LcT/e76mYRl96gK01OMYLUOVtWK5Yt5SGln53x5VWOBYJ4Lxn9sCi4rIGgTP
	 ix/NLoO22z2PtKTxN+aYSDNau97Rdxu+CKXFWsp9ovXs8R8KGMIWDjo9Ds2xBQt7ZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497737;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=9a7bsNL6AEEZYBzvPGjDHyT0w9LAfWT3OA+iNErLwqI=;
	b=o7Dgl3FBywlTdpM/Ju+1isXEB3vO1YH4rwwVmFbTHFKiTWO5vK5mxLyKEJpPLRaa2Pd6
	 SN3eNEGws7VShKCxsx2VjYVV6Ui0PpoK9VesFUJGO9yJQIPbg6A6/ONx6jXUt37jq6Clo
	 43/DXlqQjR2oEpIwRJ0StPi1zavYfaBtKlyKKmDa4nWtbyxJ5RSnDaj7gvRP4/TehQram
	 SAephvVDvQVIPtN0XyKAJmDBFb4rOwvnnvVMOl9ZINaFNczbeC+O3LNwl6E7l1PTwpTJd
	 2BhojlNa7suY/wu221t8YSojp07Xa7X0T6JOkkb2BKn8Tk0/2sB+cYjFT0z++e+6wTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=UzYPim+y;
	arc=none smtp.remote-ip=136.175.108.212
Received: from mail-108-mta212.mxroute.com (mail-108-mta212.mxroute.com [136.175.108.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE11B606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE11B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=UzYPim+y
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta212.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed17838000b42b.01c
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:42:08 +0000
X-Zone-Loop: e8d01676cced2b6b32fcd278045c2e03666aa7355ee6
Received: by filter007.mxroute.com (Postfix) id 4jyrtl6WBbzWZhk;
	Mon, 28 Dec 2026 22:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=9a7bsNL6AEEZYBzvPGjDHyT0w9LAfWT3OA+iNErLwqI=; b=UzYPim
	+ytbKkbWNZEu6eKMntzW1Xdkaa1VdLMTvionIppismuCKMa7vVoB1s7nFHywvoPZdE1C1tAM+6P6I
	yjPsskgZeU41xw68qP1vZRZT1XDzuWsv/HLUKcnuekmFI4+kw6rUVS3D624Rdl1w2MfgfupAqEBKF
	8HMQUv9AhXBQsWZhMb3RqwnKiyK6G9S4QTp49tPcWKhbE4lZmuBrR2osP48K7i+k6x5EC32MvQivs
	9/6kyp46bPMFScfFNEOZ2nKjVFZkwar/mktW1BCCdr4jhUAwG3TS8tTIQn2oAq1Q9d4g510kGi1rq
	d6enr3LIa2Sa3gqbTFgMOawQ0VRQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPo-00000005vJJ-09dU;
	Mon, 28 Dec 2026 23:42:04 +0100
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
Subject: [PATCH net 3/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Mon, 28 Dec 2026 23:41:06 +0100
Message-ID: <20261228224107.3297441-4-valentin@devling.xyz>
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

XDP_TX and XDP_REDIRECT turn a CHECKSUM_PARTIAL skb into an xdp_frame,
which has no checksum state. The receiver drops it for its incomplete
checksum. With XDP_PASS, after the program removed the outer header, the
stack could accept a wrong inner checksum.

Turn the peer's checksum offload off while a program is attached, like
GSO. TCP with XDP_PASS gets slower: sendfile() by about 40% in a KVM
guest. Completing the checksum in veth, which must come before the program
moves the headers, would cost sendfile() less but send() more.

A program that changes a packet now has to update the checksum, as on a
NIC. Two cases get worse. On a second veth, after GRO, a program that
replaces the outer header by one of the same length hides a wrong inner
checksum. A tc program at the peer's egress that removes only the IP and
UDP headers can damage the packet, as on any device without checksum
offload.

Before v6.12 this also needs commit 10154dbded6d ("udp: Allow GSO
transmit from devices with no checksum offload") and commit d96016a764f6
("udp: Compute L4 checksum as usual when not segmenting the skb").

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Fixes: d1396004dd86 ("veth: Add XDP TX and REDIRECT")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/veth.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 9dcc723b07..ae2f79c550 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -37,6 +37,10 @@
 #define VETH_RING_SIZE		256
 #define VETH_XDP_HEADROOM	(XDP_PACKET_HEADROOM + NET_IP_ALIGN)
 
+/* Off while the peer runs XDP: xdp_frames have no GSO or checksum state */
+#define VETH_FEATURES_NO_XDP	(NETIF_F_GSO_SOFTWARE | NETIF_F_HW_CSUM | \
+				 NETIF_F_SCTP_CRC)
+
 #define VETH_XDP_TX_BULK_SIZE	16
 #define VETH_XDP_BATCH		16
 
@@ -1545,7 +1549,7 @@ static netdev_features_t veth_fix_features(struct net_device *dev,
 		struct veth_priv *peer_priv = netdev_priv(peer);
 
 		if (peer_priv->_xdp_prog)
-			features &= ~NETIF_F_GSO_SOFTWARE;
+			features &= ~VETH_FEATURES_NO_XDP;
 	}
 
 	return features;
@@ -1650,7 +1654,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 		}
 
 		if (!old_prog)
-			peer->hw_features &= ~NETIF_F_GSO_SOFTWARE;
+			peer->hw_features &= ~VETH_FEATURES_NO_XDP;
 		peer->max_mtu = max_mtu;
 
 		xdp_features_set_redirect_target(peer, true);
@@ -1665,7 +1669,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 				veth_disable_xdp(dev);
 
 			if (peer) {
-				peer->hw_features |= NETIF_F_GSO_SOFTWARE;
+				peer->hw_features |= VETH_FEATURES_NO_XDP;
 				peer->max_mtu = ETH_MAX_MTU;
 			}
 		}
-- 
2.53.0

