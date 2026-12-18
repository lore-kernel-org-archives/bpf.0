Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599978;
	b=NBA+6+IS3r0PilpOsnRmFkEakjwxT8fSYyxPeiM7IXMvnBe7Devp4l0C7yQ1Wdgerszg
	 JpmP+IX13XO8xTIsKysBgzUrcY2dR6KGfPZ2yi8/RLYP3UQYmHNSheBp8kFPJB7mEguco
	 KYzXkDoJBoo4xOElUnXAmvNCcVZPRED/L6bCi0i4cZqlsqYboaqsl1J25QhqUpBXzVfjZ
	 pPxarbdEwScpJjGl4yrw6u7iNHgjResYqja2GYAFtNwtyQClBx77IZmGtuavixatSgezI
	 0S+lmmcayzPeb5x3ZLr9iThILRkpCvt634MUjCMEixEWB0EPAbN8Y252ZQQvMPv+MOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Xjnm4QwicG4zZ/7x1EVTwAL8ws7/hQEprNGwirQc/Co=;
	b=V+6MvSivRJsv7h/3/MsXkx8ffKgvotvRT1CGUaoDPwp9nUbO700zaqBOK2tLbA3Fqv70
	 07VgA6OW4z8RPurdjc5QetGoxZyRtTc03SR8bkI/3buLx3+j1/U//ZKLhPyUy/yOgUqkL
	 x2qDyRoA1ZA3quBYQ215eVHR7boI4/xcfH++M8MvPuri1fn78zvL2RZVXdqTCYn/cz4Sg
	 6QdMgq6U4KwuGxa/ZSiUZb1p4cM5+BkwctmUTIT6Twuo59zfeEPU0btyyzJsY2p/5vWem
	 KsgkeXQ625t9WY86+CfuNuAaWviO3Twprq8zWXxMhiKBamJ9TThkWzoes0dNhusccsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSLDvbAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00AF606A32E;
	Fri, 18 Dec 2026 13:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSLDvbAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04BC1F000DB;
	Fri, 18 Dec 2026 13:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599978;
	bh=Xjnm4QwicG4zZ/7x1EVTwAL8ws7/hQEprNGwirQc/Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TSLDvbAw/h9/v6/Ar5mWzC5Lhpg1upARNDN8ZLg42a/loHzncclRn1Q59wBQUytUx
	 dXO/NBGfO1xK3lO8c4JA6rfBZdzTTQqE3cWbcLutu/JBT2DU28cImXoxLr/t8LvnHH
	 nOS2Zz7AruUJEqo8ImoCIIWBg9jEDX0AXYx6haiEFn3CJzHXBP2v0bPAsw6b8LwfCg
	 oHCJERisBPWWKtULkNiOk3XzBZSasxg8B0dD43xvRAVoLUS6WcJm2PSQQDm1hYjTXD
	 dWfrZoIoIwcVUSV7fxoTzAZi/yG0qL9ops8//1MNxUGxVLREmVblAfyncK2t88ORAE
	 Ti2x49Wu4OHmw==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tianyi.gao@linux.dev,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	hawk@kernel.org,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	j.koeppeler@tu-berlin.de,
	toshiaki.makita1@gmail.com,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	alex.austin@amd.com,
	andy.moreton@amd.com,
	linux-net-drivers@amd.com,
	ecree.xilinx@gmail.com,
	habetsm.xilinx@gmail.com,
	ihuguet@redhat.com
Subject: [PATCH net-next v2 2/5] sfc/siena: fix core_txq mapping with efx_separate_tx_channels
Date: Fri, 18 Dec 2026 14:19:15 +0100
Message-ID: <20261218131918.595978-3-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218131918.595978-1-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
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

This is an offset bug, and it only shows with the non-default module
parameter efx_separate_tx_channels=1. Then the TX channels start at
efx->tx_channel_offset. efx_siena_hard_start_xmit() removes the HIGHPRI
range from the netstack queue index, and then maps queue i to channel
tx_channel_offset + i, through efx_get_tx_channel().
efx_siena_init_tx_queue_core_txq() must invert that mapping, but it
does not subtract the offset. So core_txq points at netdev queue
tx_channel_offset + i (plus n_tx_channels for HIGHPRI), not at the
queue the netstack sends on.

The driver then applies its backpressure (queue stop and BQL) to the
wrong queue. That queue is at or above real_num_tx_queues, and the
netstack never sends on it. The queue the netstack sends on is never
stopped, so packets build up in the NIC ring, not in the qdisc. A
qdisc like fq_codel then has nothing to manage. When XDP borrows the
netstack TX queues, HARD_TX_LOCK() in efx_siena_xdp_tx_buffers() also
takes the lock of the wrong netdev queue.

Siena got this code when it was split out of sfc. sfc lost the offset
in commit a81dcd85a7c1 ("sfc: assign TXQs without gaps").

Subtract tx_channel_offset. Only channels at or above tx_channel_offset
have TX queues, so the result does not underflow. With the default
efx_separate_tx_channels=0, the offset is 0 and nothing changes.

A local Sashiko review found this while reviewing a dev_watchdog()
change. Code reading confirmed it. Compile-tested only.

Fixes: d48523cb88e0 ("sfc: Copy shared files needed for Siena (part 2)")
Reported-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machine
Link: https://lore.kernel.org/all/CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com/
Suggested-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/ethernet/sfc/siena/tx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sfc/siena/tx.c b/drivers/net/ethernet/sfc/siena/tx.c
index 67c77d67d984..45deb5c048de 100644
--- a/drivers/net/ethernet/sfc/siena/tx.c
+++ b/drivers/net/ethernet/sfc/siena/tx.c
@@ -350,7 +350,8 @@ void efx_siena_init_tx_queue_core_txq(struct efx_tx_queue *tx_queue)
 	/* Must be inverse of queue lookup in efx_siena_hard_start_xmit() */
 	tx_queue->core_txq =
 		netdev_get_tx_queue(efx->net_dev,
-				    tx_queue->channel->channel +
+				    tx_queue->channel->channel -
+				    efx->tx_channel_offset +
 				    ((tx_queue->type & EFX_TXQ_TYPE_HIGHPRI) ?
 				     efx->n_tx_channels : 0));
 }
-- 
2.43.0

