Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065505;
	b=BzNIybcy44ZhlShYhzXUg/wmtf2+b6hb15UeoA9aBbBTxNeB38dlJf/01i+vQWEyV+me
	 yyQ48Gah5ORJ0FTmDNCO2FvfYxXyPlDNeS/1NzgLgtXAuJlxCZ5knwZE//gZ3IIDyDPR7
	 VfowZEyPSazh80UsP+/5tvJwBOKsNhPWBn/Fvk4AG/wlBPHc0tZxpFg92hB49KLkPgCyX
	 RgWEE9tH2FNfUKjpr7GFB6h7vLkSOCX6M4nLvZckz7NQmL2p6Ll/iCuGPreFwBiRRHUwi
	 Onf0LzicNjcheYyTyitZWIe+FuGoZxeQbkjbeuBmSE7bWsWMSrJrDPKXRAnviGvzEbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065505;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CTLcl6GqrWOfqcy4PKUC22BUfWQauklcZYFtil5CjW4=;
	b=rjDczMAIXOA5NaFG0OSl3dvxhZMRfIJIjHEfIg0wICxQeWOrDBC2Nnc4B3JV3ZxXfnE8
	 6lU8Vxr3T0t6nozYxOSSdeH02N3nmaK4WNbt/Q1gXXpd+gQkuIwmhUmdi5KxlU3fp3lgq
	 6cI6OSrnHaGNi5bdPBZPaFJkgXibgUb6AVuwqPAFo6FscQM/MwRQ4gBFW2l8Qx+X4TV5J
	 2tG/G/eoxsneZywHWg69SeJVnrL2EBzz2dFY4+L3BOiSvYDVJ8vV5SynsP1aYaCnxHQr/
	 kztJGEyeuGJx9zYh3MgloouCrWIkzGioElqwvIFixmACBWk3uC6mE9/55xe7XJxWeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="mm/QxpUK";
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B46606A329
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 08:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mm/QxpUK
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WGpn3iNQIVdIWG9499nN1p1lmrQHEnuTff5y3WDGINM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797065501; v=1; x=1797670301;
 b=mm/QxpUKWQI8sUrYi8QBjnFgTLtroOaxMgWyUQQmBxkoUU3VwieeIMeZwXxcUShUW67clzaa
 fXGI5zxNl4uUg4WxjSFvnq1A7j/HgqO4PtG0BzHOy1M51yC1TZ92p/qd/XLSnM8MBJlqM2fg6qD
 aGBm+VjQgND6vSOKRIQojxPY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12402102cbf486ae;
	Sat, 12 Dec 2026 08:51:41 +0000
X-Mizu-Trace-ID: 12402102cbf486ae
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org,
	willemb@google.com
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	bpf@vger.kernel.org
Subject: [PATCH net-next] netkit: Add software tx timestamping
Date: Sat, 12 Dec 2026 16:51:32 +0800
Message-ID: <20261212085133.146378-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
no other driver xmit is on that path. Same for the SND callback of BPF
tx timestamping. Traffic redirected to a NIC still gets one from the
NIC driver, since skb->sk survives the redirect.

Do the same as veth: call skb_tx_timestamp() in netkit_xmit() before
the BPF program runs, and report the capability via ethtool. Traffic
redirected to a NIC now gets two reports, one per device, same as veth
with a tc redirect.

Doing it only for NETKIT_PASS was considered too, to get one report per
packet, but a redirect with BPF_F_INGRESS would still get none then.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 drivers/net/netkit.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 82e608e733d9..f076ab63c82c 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -106,6 +106,7 @@ static netdev_tx_t netkit_xmit(struct sk_buff *skb, struct net_device *dev)
 		     !pskb_may_pull(skb, ETH_HLEN) ||
 		     skb_orphan_frags(skb, GFP_ATOMIC)))
 		goto drop;
+	skb_tx_timestamp(skb);
 	netkit_prep_forward(skb, !net_eq(dev_net(dev), dev_net(peer)),
 			    nk->scrub);
 	eth_skb_pkt_type(skb, peer);
@@ -353,6 +354,7 @@ static void netkit_get_drvinfo(struct net_device *dev,
 
 static const struct ethtool_ops netkit_ethtool_ops = {
 	.get_drvinfo		= netkit_get_drvinfo,
+	.get_ts_info		= ethtool_op_get_ts_info,
 };
 
 static int netkit_queue_create(struct net_device *dev,
-- 
2.43.0

