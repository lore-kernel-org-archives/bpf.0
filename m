Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233811;
	b=m/EzPLwFNli+lcJN/Q05GzEx6iEXz8SI8tYTKI4vS1dmPw5pwfkFAAu9tG/tNV54T+kx
	 19bGwmGhUoLjcDXFNbSMtbTyXDEcBmz9o+wCoJyfrNQEZiqAAD1kL7sI+odVz3/IcRKLo
	 32cRySw72WRTucvua2SQcJW9/mVPHXAWBgOU4fmqwXOGEqwItbwh4drRvCF9LzAl+scA7
	 /Z9zN7SOgFNiyWqVpWmYJ/eDQ4RJDaGn5lqCRO7w4K+GZuxLjWqaj3/CP5ztSfVS0G8Ok
	 7jKp9uKToBWH6dYb3UJmUBmMNM09Rfr9kX5sYTXYtKo7VOnd/jZUjP6KUoA0k3u2KLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233811;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
	b=rGVYm0/t0lnqkHuIEeRpwJUFo/yQrNOQe66YUcgy2AsAXvTSYnT2pRb5SGptK8M25ajl
	 jR7cYnGsc2uDOv8GvPwiL13SMqFdM8qerNlwh34l3cM68XLgtHBEqA+3UywWLSvryPj4P
	 XDM6qz6kBlfduQc6aPnuxADqHGLd5OScElanSUgbDjZm5SDTNim3+AWwOBJhQomFA9F24
	 T/nS9SizMJpVTkpdK7LsGVY3FiGzX5hNydAf/JeR/lGZluYBVPB30cCJYgKS6+Aynj0nI
	 E3dcVbd04kpCOhuHCMutGzkyeX6JZ40OVqz7wF09Ocibu8XUz/TWrqV5dw1Vt73r4Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU9F8t4r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DD7606A32C;
	Wed,  2 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU9F8t4r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233811;
	b=dYT7jr/S6u8tp33k+ASUBcQ7b85aaXibk7Eg8/R812qZEPx99f8oUF9vrt8tb4/V/+Vy
	 rYdbkdhmku/vy41KkvIJe2V444JbDJEF2kasl3BOOc2JHC/acSIdj3PP2cb5yioIrp6UJ
	 mh83v5QoxYP5xwubYbW8xPtuk9rnJgtMuvgwre92TUVTGDrYRvb4galNRYO7n0rtpdcLT
	 JHgJ+CUh194PN1qpQ6Iq8Qv0vke33Ef2fAQsQtnfqXIEJxKKq+B0tzWEmiaRlVGhI9Vjr
	 hyrVA9YlgqbYb6L99zJ91AF3ZjvDA8sguUkHSeellMOp7UN3AMA39zR5UhD4SPX94aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233811;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
	b=nduiimz6bawufkpoWOL4J6TTXSjmNG4XvDCMzyYiINL4FWki8JA1qIg8CmAPfvwCZFMm
	 Jsd3lUmYZzJpQGVbTurRA134LR9kh3zvlBzaWB70aSBVy1ZiwkPHZuJHPLl6ntnEGdtSH
	 5kfBYUrjXb6cWSWRrmJZlWDYVvseVr2fTvCKXAoGWctoCqnKNlEhpYUiJKnctxfG1pn+v
	 xDPDReoKCArdaR1I1UCxcw9Bx8n/JMViSPazzb3KkJRBrv2l70yhkHXBNM3BVY/pKoQzI
	 iGUnlymxaa5emQuYw2vzFFSVjD/LpLIqXg53X7ycAAqnbNEAJAWluNt8D2ZN+bhDfsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E40E1F000C1;
	Wed,  2 Dec 2026 17:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233811;
	bh=Wg0rd2VhPSVMHRjIxrxqsNMm5dSuJFOqYJ5FKo005Y4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gU9F8t4r5MhilpLV1enA8RlzLk0GeMbGU2MxxxM/eMLAp09ROimmqwOPWj3RCLTLH
	 dOl2Ji8NWevubRWp0zWlTv6Y6KLhJXl/V/+WI4c7EzUFmabK1YTG2fyWzuY+937iWR
	 9o4xSG+zgVIM+aX4Db4MSRWdbMVIoGY9gcPYuJmut/urG3IZ/v4czfG3xObl+SZLIG
	 6GNWj+dflY2WqV93wojlBPwQk1RCq7sq6NpwEenpVJ60+4qPMvIb3P2z5njG+fO0Vp
	 5/u09RH+16Y7q8Sui6DAhgzVGI+10ImyE+09cBS+NuLKsf84tWHE9fLO6eufq+0RdV
	 PoNxcFpq55t5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D1404F599;
	Wed,  2 Dec 2026 17:50:08 +0000 (UTC)
From: Matt Thompson via B4 Relay <devnull+matt.boondocker.io@kernel.org>
Date: Wed, 02 Dec 2026 10:49:52 -0700
Subject: [PATCH net] i40e: stop XSK queue pairs in VSI shutdown order
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-b4-i40e-xsk-queue-order-v1-1-737cfb5a0146@boondocker.io>
X-B4-Tracking: v=1; b=H4sIAD9aEGsC/yWMSwrCQBAFrxJ6bUNPJyh4FXGRz0tshYn2ZCQQc
 ndH3TyoB1UbJbgh0bnayPG2ZHMsEA4V9bc2TmAbCpOKHkMZ7hq2RsBrevArI4NnH+AsQWrRWuX
 UKhX76Rht/ZUvFLHQ9X+m3N3RL98m7fsHpgVxOYAAAAA=
X-Change-ID: 20261202-b4-i40e-xsk-queue-order-0103023207a2
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, stable@vger.kernel.org, 
 Matt Thompson <matt@boondocker.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233808; l=4269;
 i=matt@boondocker.io; s=i40e-20261202; h=from:subject:message-id;
 bh=x39om+vSQa5UTOxVbbjVixvynAsLEYuwxaKcp/OjX0E=;
 b=2B/zyRtbPyVFl2fZD9/2LnESCbO9x/g5kgFY646S831fPnLA6X0vlSC3dU0WM4cbadbH01yQ7
 cLROVxzn+7NCuFofpgQmXIedkZdGFlg8u7MFt+jxeLBfV7hLK73sNPo
X-Developer-Key: i=matt@boondocker.io; a=ed25519;
 pk=l4B2XzLnJy69e+DD6+nU7pT3mKYQM4G28KIhAt5IOyA=
X-Endpoint-Received: by B4 Relay for matt@boondocker.io/i40e-20261202 with
 auth_id=1723
X-Original-From: Matt Thompson <matt@boondocker.io>
Reply-To: matt@boondocker.io
Content-Transfer-Encoding: 7bit

From: Matt Thompson <matt@boondocker.io>

An AF_XDP zero-copy pool transition on an active X710 can time out
disabling the regular Tx ring. With 12 combined queues and simultaneous
2048-frame bursts on queues 0 and 11, the original driver reported
"VSI seid 390 Tx ring 11 disable timeout" on the first bind cycle and
networking stopped responding.

The queue-pair path disables Tx before Rx. The whole-VSI shutdown path
first announces the Tx disable to firmware, disables Rx, waits for the
Rx disable erratum, and then disables both regular and XDP Tx queues.
Use that sequence for a single queue pair as well. Bring Rx up before
Tx on enable, matching the whole-VSI start path.

On the same X710, the order-only change completed 100 high-volume
AF_XDP setup/teardown cycles at 12 queues without a queue timeout.

Fixes: 123cecd427b6 ("i40e: added queue pair disable/enable functions")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Thompson <matt@boondocker.io>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 79 ++++++++++++++++-------------
 1 file changed, 45 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..d93023dde 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -13408,46 +13408,57 @@ static int i40e_queue_pair_toggle_rings(struct i40e_vsi *vsi, int queue_pair,
 					bool enable)
 {
 	struct i40e_pf *pf = vsi->back;
-	int pf_q, ret = 0;
+	int pf_q = vsi->base_queue + queue_pair;
+	int xdp_q = pf_q + vsi->alloc_queue_pairs;
+	bool has_xdp = i40e_enabled_xdp_vsi(vsi);
+	int ret;
 
-	pf_q = vsi->base_queue + queue_pair;
-	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q,
-				     false /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-		return ret;
-	}
+	if (!enable) {
+		/* Use the same firmware transition as i40e_vsi_stop_rings().
+		 * Both TX queues must be announced before RX is stopped.
+		 */
+		i40e_pre_tx_queue_cfg(&pf->hw, pf_q, false);
+		if (has_xdp)
+			i40e_pre_tx_queue_cfg(&pf->hw, xdp_q, false);
+		i40e_control_rx_q(pf, pf_q, false);
+		msleep(I40E_DISABLE_TX_GAP_MSEC);
+		wr32(&pf->hw, I40E_QTX_ENA(pf_q), 0);
+		if (has_xdp)
+			wr32(&pf->hw, I40E_QTX_ENA(xdp_q), 0);
 
-	i40e_control_rx_q(pf, pf_q, enable);
-	ret = i40e_pf_rxq_wait(pf, pf_q, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Rx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
+		ret = i40e_pf_txq_wait(pf, pf_q, false);
+		if (ret) {
+			dev_info(&pf->pdev->dev,
+				 "VSI seid %d Tx ring %d disable timeout\n",
+				 vsi->seid, pf_q);
+			return ret;
+		}
+		if (has_xdp) {
+			ret = i40e_pf_txq_wait(pf, xdp_q, false);
+			if (ret) {
+				dev_info(&pf->pdev->dev,
+					 "VSI seid %d XDP Tx ring %d disable timeout\n",
+					 vsi->seid, xdp_q);
+				return ret;
+			}
+		}
+		ret = i40e_pf_rxq_wait(pf, pf_q, false);
+		if (ret)
+			dev_info(&pf->pdev->dev,
+				 "VSI seid %d Rx ring %d disable timeout\n",
+				 vsi->seid, pf_q);
 		return ret;
 	}
 
-	/* Due to HW errata, on Rx disable only, the register can
-	 * indicate done before it really is. Needs 50ms to be sure
-	 */
-	if (!enable)
-		mdelay(50);
-
-	if (!i40e_enabled_xdp_vsi(vsi))
+	/* The whole-VSI enable path brings RX up before TX. */
+	i40e_control_rx_q(pf, pf_q, true);
+	ret = i40e_pf_rxq_wait(pf, pf_q, true);
+	if (ret)
 		return ret;
-
-	ret = i40e_control_wait_tx_q(vsi->seid, pf,
-				     pf_q + vsi->alloc_queue_pairs,
-				     true /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d XDP Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-	}
-
-	return ret;
+	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q, false, true);
+	if (ret || !has_xdp)
+		return ret;
+	return i40e_control_wait_tx_q(vsi->seid, pf, xdp_q, true, true);
 }
 
 /**

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-b4-i40e-xsk-queue-order-0103023207a2

Best regards,
--  
Matt Thompson <matt@boondocker.io>


