Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321375;
	b=yCAm33qZiVcTb0B2AUEvgZaqn8PPJFuhRncZOfPdVHPOCtatEPnJp20+9YIVVipx2fpl
	 Pty+Z8VQNv5uchP4mJ+zfDiYM9QpIscJSochv0pbkssWBssMIDVIQbHVpCq1XSwUhgnmx
	 EHC7kk4PxXCmeW7hR0VRCcRGIDwq4WogkHudqmfz2GliBOTWjNsX6/zAEslxf2he8IsOL
	 AA82eWBi/OgboPRtMAhh380K+02o3UF7Qj2h7kBwZV812EnpmFbCe3XMFtrq1OPi+PdJy
	 /wa9C2NsgZf8cKCOiXx0O8XBN/GkNjBnh6+7RoMuufUNwJNv3uu+RjrDb2RbzHJv+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NayRRyNQpwcCHWDLgPmNacyM8gNnu2EiRal9HrndDUc=;
	b=AeyqSS+esFSjq08QPbCqROCeciXyawYPRtZZIS51VQwrrH78zDQLwMTg73zdlz7TyuaK
	 VJ+ZZ5OJUGsKGeIhrD/qqRJ4dH9dUZfUf4K5fBfEvuv93+3r2Frk2T3V6szJjmvPtPvio
	 flsqi+iLMB3vImNd5FfzyoUnLmUHLD5n+Rf3ynkU6j1EEmi/By+1glOE+4vNCZKQONgJ4
	 pUrYFfHVFJ76AHLdjTekO2RMRXr2VcRfat1OMReDenhH6xBJw+ayz9kRBrhRK8Zlwbw+z
	 iZLB5liCeOJUdoaW31wDW5k3jhpCq7QsT62AuPCX69d9nh8oQNpk7mf13H4LLTYIbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYFZdidU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC23606A322;
	Thu,  3 Dec 2026 18:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYFZdidU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491221F000C1;
	Thu,  3 Dec 2026 18:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321374;
	bh=NayRRyNQpwcCHWDLgPmNacyM8gNnu2EiRal9HrndDUc=;
	h=From:To:Cc:Subject:Date;
	b=ZYFZdidUzR6WtdDZ4qyTz8ox1rRDm1SK6jkKZNIrdXrxZrP/thOz99NfWtnNoyTlj
	 UK9jIvNMkuY6cNEVrvkZ4atNfEJZGJ0ZW57TibkgXT2sxF6hxwqSGT58+38rAiItAK
	 GrOclbO42UzDxuZ0HV2r94It7b/h2BFvcE28DtiNv0QqLaWHM3IYfeSFsx17loeuk4
	 b6+Q1i/Qx/hdgLFd4id15Gzy7z2j6qSfjLAkZ3TWVmLtJWKhXOpqWBUMm23996l5Z1
	 VThYvfypY+ElwYrcGvuE/EVJORLvrwerHsr8gviaQxQO9obNt50Q+oAjVTU5lfUpMt
	 4qip4V5MqsTFw==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	kernel-team@meta.com,
	Stanislav Fomichev <sdf@fomichev.me>,
	Simon Horman <horms@kernel.org>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	Mohsin Bashir <hmohsin@meta.com>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH net-next v2] eth: fbnic: Support XDP redirect
Date: Thu,  3 Dec 2026 19:09:21 +0100
Message-ID: <20261203180924.3862144-1-bjorn@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fbnic treats XDP_REDIRECT as an invalid action: it warns and drops the
packet, so programs on fbnic cannot redirect to devmap, cpumap or
AF_XDP sockets.

Support the verdict and advertise NETDEV_XDP_ACT_REDIRECT. The buffers
of a redirected packet go to the target, and a failed redirect drops
the packet as XDP_ABORTED does. Each RX queue flushes its redirects
once per poll.

The NAPI vector, not a variable of the RX loop, notes that a flush is
due, as one more live variable in that loop costs XDP_DROP six
instructions per packet.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v2:
- Make xdp_flush a u8, not a bool (Alexander)
- Drop the comment on xdp_flush
- Rebase on net-next

v1: https://lore.kernel.org/netdev/20261127055334.3156389-1-bjorn@kernel.org/

 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c |  3 ++-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c   | 13 +++++++++++++
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.h   |  1 +
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
index 52244219d166..9f0d8c070d1c 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
@@ -822,7 +822,8 @@ struct net_device *fbnic_netdev_alloc(struct fbnic_dev *fbd)
 	netdev->hw_enc_features |= netdev->features;
 	netdev->features |= NETIF_F_NTUPLE;
 
-	netdev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_RX_SG;
+	netdev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
+			       NETDEV_XDP_ACT_RX_SG;
 
 	netdev->min_mtu = IPV6_MIN_MTU;
 	netdev->max_mtu = FBNIC_MAX_JUMBO_FRAME_SIZE - ETH_HLEN;
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 381831b7e108..9525ad2f7e14 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -22,6 +22,7 @@ enum {
 	FBNIC_XDP_PASS = 0,
 	FBNIC_XDP_CONSUME,
 	FBNIC_XDP_TX,
+	FBNIC_XDP_REDIRECT,
 	FBNIC_XDP_LEN_ERR,
 };
 
@@ -1211,10 +1212,15 @@ static struct sk_buff *fbnic_run_xdp(struct fbnic_napi_vector *nv,
 		return fbnic_build_skb(nv, pkt);
 	case XDP_TX:
 		return ERR_PTR(fbnic_pkt_tx(nv, pkt));
+	case XDP_REDIRECT:
+		if (xdp_do_redirect(nv->napi.dev, &pkt->buff, xdp_prog))
+			goto xdp_exception;
+		return ERR_PTR(-FBNIC_XDP_REDIRECT);
 	default:
 		bpf_warn_invalid_xdp_action(nv->napi.dev, xdp_prog, act);
 		fallthrough;
 	case XDP_ABORTED:
+xdp_exception:
 		trace_xdp_exception(nv->napi.dev, xdp_prog, act);
 		fallthrough;
 	case XDP_DROP:
@@ -1334,6 +1340,8 @@ static int fbnic_clean_rcq(struct fbnic_napi_vector *nv,
 				napi_gro_receive(&nv->napi, skb);
 			} else if (skb == ERR_PTR(-FBNIC_XDP_TX)) {
 				pkt_tail = nv->qt[0].sub1.tail;
+			} else if (skb == ERR_PTR(-FBNIC_XDP_REDIRECT)) {
+				nv->xdp_flush = true;
 			} else if (PTR_ERR(skb) == -FBNIC_XDP_CONSUME) {
 				fbnic_put_pkt_buff(qt, pkt, 1);
 			} else {
@@ -1387,6 +1395,11 @@ static int fbnic_clean_rcq(struct fbnic_napi_vector *nv,
 		fbnic_clean_bdq(&qt->sub1, head1, budget);
 	fbnic_fill_bdq(&qt->sub1);
 
+	if (nv->xdp_flush) {
+		nv->xdp_flush = false;
+		xdp_do_flush();
+	}
+
 	/* Record the current head/tail of the queue */
 	if (rcq->head != head) {
 		rcq->head = head;
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
index 6ee3cce3d942..a61ac2df7c03 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
@@ -173,6 +173,7 @@ struct fbnic_napi_vector {
 	u16 v_idx;
 	u8 txt_count;
 	u8 rxt_count;
+	u8 xdp_flush;
 
 	struct fbnic_q_triad qt[];
 };

base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
-- 
2.56.1

