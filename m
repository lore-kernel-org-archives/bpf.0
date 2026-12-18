Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599972;
	b=o6+Ci0jHYhLj0bGH0IZHCJR78lPaTqOnDGpA43MFYm/1UGUBzbs04n9waaQIsrh6pMFJ
	 ikFlNr3mmTDe/4Jt5CBmlzkdsLZRP4etZl9FJDr8wLfr4Uecm31WGKEOkIsyaQ5r2dnRq
	 +YZs1uF2BDS3u7WPbItqwGLX4pYeZkj9pZGGKYn/4KXILISG7SzSGXYxUOxIS/SloPol9
	 3Dj/mcP+FJQZYgbv97uVdTKRtMaQ8MlNPTJmAhYw5IH7WRCt5o96k4VcgQcMeiWJsxnOZ
	 ulobhmSOnrzI0CBew5dyrRi8hdQyl86F0bSV3xgwQGU7oYsmfK0g312Q2m7EdJRK4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HcT8HJcKCTD0OdfQ8AneSBfg9eZVEY3rccPaBfxKulo=;
	b=5EGzrUNfR7miW37eHMxSDWQ9kBFEIzntaoUm5kNOS2d9Ekm3KeNtBzdSQbE1i525Rkql
	 vVH5czg08CwORgJHgjHQYZOqqpWeZgm+snxFdUifs71GIvMzADg35DHmg6jQps+NFgt7D
	 bjQQiXf5CVjUugLK/rcRzkjjd654W/uVY84tK3teCp4HF7dOsMNutsYrXhNyKsako/OAV
	 CbUOmzl8f/BJN20Ffc2OgdqxtCZmNzI1uxk9LsackgqOcoyp9ZIH4MIXM4pzGPWOMf7EN
	 OPBl+MXZ1u8cSKNCPP74hRCXoAs/rvEgRT+XoLMbxlLf5aYyCldjz9Du89f1UEWVq0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd2fmZ2M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62966606A32F;
	Fri, 18 Dec 2026 13:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hd2fmZ2M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BA61F000DB;
	Fri, 18 Dec 2026 13:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599972;
	bh=HcT8HJcKCTD0OdfQ8AneSBfg9eZVEY3rccPaBfxKulo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hd2fmZ2M9DcAfDxTroy0Z5MCk591SGc4XISD8VON6q/QL/3tTZxfoLvfGRV3XRhbg
	 PqDYwVnbbuHHGnLyFV43SNIiYRjnW5D3Cb61s+UekEWkf0y+a/MWzEPjyYZDmM/ZJC
	 xfly1DqBe3ybEYzrvXBjl82JZvMdpFJ9HU3yLRrCRPf3v3l2MpDNpuYxOzlZCOy4ix
	 8i3SgFfjJhVw36CmKtb1AubNkplLRSUDciW4D7RamwjgpN9qq/GsEmt8oWAm0dpCJv
	 w1hDXuxviP+uxNhvEGmn/Iq/dJkqpwVCmTr77nDc5jCVI3xYORmb0QlREYk3sJyaNV
	 tYfwsn/enxKXA==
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
Subject: [PATCH net-next v2 1/5] sfc: fix core_txq mapping with efx_separate_tx_channels
Date: Fri, 18 Dec 2026 14:19:14 +0100
Message-ID: <20261218131918.595978-2-hawk@kernel.org>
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
efx->tx_channel_offset. efx_hard_start_xmit() maps netstack queue i to
channel tx_channel_offset + i, through efx_get_tx_channel().
efx_init_tx_queue_core_txq() must invert that mapping, but it does not
subtract the offset. So core_txq points at netdev queue
tx_channel_offset + i, not at queue i.

The driver then applies its backpressure (queue stop and BQL) to the
wrong queue. That queue is at or above real_num_tx_queues, and the
netstack never sends on it. The queue the netstack sends on is never
stopped, so packets build up in the NIC ring, not in the qdisc. A
qdisc like fq_codel then has nothing to manage. When XDP borrows the
netstack TX queues, HARD_TX_LOCK() in efx_xdp_tx_buffers() also takes
the lock of the wrong netdev queue.

The offset was lost when commit a81dcd85a7c1 ("sfc: assign TXQs without
gaps") changed core_txq from tx_queue->queue / EFX_TXQ_TYPES to the
channel number. Before that, efx_set_channels() had subtracted
tx_channel_offset from tx_queue->queue.

Subtract tx_channel_offset, as ef100_tx_init() already does. Only
channels at or above tx_channel_offset have TX queues, so the result
does not underflow. With the default efx_separate_tx_channels=0, the
offset is 0 and nothing changes.

A local Sashiko review found this while reviewing a dev_watchdog()
change. Code reading confirmed it. Compile-tested only.

Fixes: a81dcd85a7c1 ("sfc: assign TXQs without gaps")
Reported-by: Sashiko <sashiko-bot@kernel.org> # Running on a local machine
Link: https://lore.kernel.org/all/CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com/
Suggested-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/ethernet/sfc/tx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sfc/tx.c b/drivers/net/ethernet/sfc/tx.c
index ea0fc1000476..5e308616dc15 100644
--- a/drivers/net/ethernet/sfc/tx.c
+++ b/drivers/net/ethernet/sfc/tx.c
@@ -596,5 +596,6 @@ void efx_init_tx_queue_core_txq(struct efx_tx_queue *tx_queue)
 	/* Must be inverse of queue lookup in efx_hard_start_xmit() */
 	tx_queue->core_txq =
 		netdev_get_tx_queue(efx->net_dev,
-				    tx_queue->channel->channel);
+				    tx_queue->channel->channel -
+				    efx->tx_channel_offset);
 }
-- 
2.43.0

