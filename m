Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878394;
	b=KImJTSfkYQyzWkNi4J+7mJviMlTqNpAiZD37S5w0X3gPxBVAxGCDFXPIe2Ks4+fbwbPa
	 73G/x9Vsj7mOo1sumGmAxy7VMu4kXnQHls8o60yHiEEctq3MK5BXaKzUfB6z9/a+q8W7b
	 Cin/yXm4sSFidt8v0jjZriOqgXklLfMRPPFGizKgCTgLCAUEoFU2q8U2lG/Eolj++iODx
	 uYibb4uGEF6doWB2sW5uu9BqmdR9ADmxMATWXNhPqSYE0RpAfgsXCnTQTtoZJGla4KVh5
	 7KuEYzqw5+HcG9XLbxgBjoEmiAvQNZN6FQZX9o1IJ/rrj1W92rda7FwtD+nMQD/AlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
	b=xE5yJBgaSX4Tv3iELnEX46WRj2jQ5L3xQtauo28vtnoHJgnOUxouvWAyL2JiqLxSXJhE
	 Tvc+OdoS1Rij/VEkyEyXies9/vvcf+LXYyBlAidQaKMh/OTIxOOe+Ot2bLFs+wMNv/rNu
	 x0K/86yMYbZ1yT3XBuXdZxeL/vAH4ySn2jRcy5YPfa4Xt2Sdk2PVtQcEtRFMd5bzktBzu
	 uHfXktwgl/zyBhw/SO4JnzyVcUcTO07EhcSAvoEijLxovlrJDjdfjUaXF0r+CNtadwndM
	 h9hh5U5VY4trt11eik0keoMncrpP7dzymi+4vl8PTupRDPTEzBnVp6zt3C8cyJ52+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AodkOIKL;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D262060839D8
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D262060839D8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AodkOIKL
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f22cb83019so21090b3a.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878393; x=1798483193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
        b=AodkOIKLBT7W7RCct19W+8nh+JmcNz02pPht81mO9VmAvonXOyM9qb6yYgzeZx/uM2
         4BcaVoM4Vvtag6s3YzzFETIz5+WGoGKbjZ/i8HiPtpcGI7PqqtZn4PWecYIK6gR4G0Xe
         5hS0hETiY1lWS5QBWNl/dmedT8TJmuvOHMvdDcIGITU4QI2DZf4ph/hqDGUHUM6F8DuD
         2Yes5nI+MMTQ8UdSPCixnIbOKKgBhRNs48F2MikHeK0Dg6yYejWCwqlPKeYlF+g3mnzJ
         mqofPnr376LsgtHGB5MZyUV6wrA5cbOyVJ34wXpfwVfWziUsP3UMUfz+tGPJZF9Rj8qw
         YCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878393; x=1798483193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
        b=AcdlDj8i3TD24N60DhMUES/V6EJ+Cq4AcYCs+SRJDP2PiENGNzS+PvswmSEmVRUW3U
         l0gQUtj0S1z7/S9/JnHxFOqEVleaBxBF9lgRdMljRvyzpOrNDtUzZagenRoYsRpQrfoM
         1pYPN3KqOKwT8L26iqeFVxowd0xqpQaZHgvrtWgfEgnlr7PHNUH02vkyq9bSSUsgsTUu
         MqtF7xMKKb4zFepM9iH081Ri2COMBKzsrzlldqybUbUzsNuijlM16fCVy0u7apI3Gr+m
         ORTHvWa5/X/spmgkVWJrJVbiBfUg86sadnfnQCKHJuOVXPtZ49FS57XhKmlF3mEX4+/t
         tY0w==
X-Gm-Message-State: AB4q+uFlP7JaczY7ioI302ybvf5MThBpabG2boOOzM90IzwrxjFpbRW5
	CmSfHg0WhHtkRgUWB3JjzelwkD0hvyeBILbM6leAbLm1xvTG3eqIjorYtTlHJJyb3XE=
X-Gm-Gg: AZFdTZf09UjqWMMkX4yARQ2XBJN+R133SmIKaHVJBDVGQewhaWPlkhoKEN4reMErQ9a
	n492AEdLPG6g3TbPSAWNNeEuPWFfRgqvzdjYwwmWYPC2OF4YACjtx0d2IEmmK57oNi5u6qWDOHw
	y+cRcuGf2XNKxnOeUD4/nfY0T5X2F6wxHfDWScUL14a+J+v/CAmtyf0etHawGYo6LWxDC5G0gk7
	Sl7sjGUSdCQZmz+2uLwRLLH7ti+wcVDMLgfICm+C0FmT71jH9DpMaRhj2l/ysl9pXdXlQJPgfOt
	o+N7QeagrTamphCRX4rFvUK685DrF/EzR/tpvu45Shcq36bJMqHHr+LFrqNMJZk1KRmroq3XrXb
	KoUH4ymL/nYNzLmpMlKlydZD5PUDfzuZgj6ZJEJSFIfGc6q0WSXZYnGNBIUmSELo9xfEtCHYjbA
	8tOuRY8QO+hwMJQKi64vD7JjdgWAe6QqqI0iaiAarOEm8NnzWNOZOgyLoYoUHTyMp7FJrfkQ9jN
	266J5zZmnwo8rUU3iNymIjJW9MXniF6RhMZrtry+1NV4Y4aHvgin75ncANiKdXrInenbTDG+Gy2
	Y8PK2NQ5MVYvIfu8ImcxV/1/TisUL6p8b8GFH3F1VQmMVldNHXQR3BUfFX5o+gUAswhlVihqAct
	jenAShOmBVQ322Zxn+i/KVG4WHb2SGjo5XiI=
X-Received: by 2002:a05:6a00:984:b0:8e9:301c:89cb with SMTP id d2e1a72fcca58-8f2460ecf9fmr5841002b3a.38.1797878393155;
        Mon, 21 Dec 2026 10:39:53 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:52 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:34 -0700
Message-ID: <20261221183927.15351-17-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
let the callers say which. Use that for the buff freed after a failed
conversion too, instead of rx->xsk_pool, which is set before NAPI is
stopped when a pool is enabled.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..67d1a8a2d5776 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *napi,
 }
 
 static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
-			  struct xdp_buff *xdp)
+			  struct xdp_buff *xdp, bool is_zc)
 {
 	struct gve_tx_ring *tx;
 	struct xdp_frame *xdpf;
@@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 
 	xdpf = xdp_convert_buff_to_frame(xdp);
 	if (unlikely(!xdpf)) {
-		if (rx->xsk_pool)
+		if (is_zc)
 			xsk_buff_free(xdp);
 		return -ENOSPC;
 	}
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && is_zc)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
@@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		xsk_buff_free(xdp);
 		break;
 	case XDP_TX:
-		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
+		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
 			goto err;
 		break;
 	case XDP_REDIRECT:
@@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		gve_free_buffer(rx, buf_state);
 		break;
 	case XDP_TX:
-		err = gve_xdp_tx_dqo(priv, rx, xdp);
+		err = gve_xdp_tx_dqo(priv, rx, xdp, false);
 		if (unlikely(err))
 			goto err;
 		gve_reuse_buffer(rx, buf_state);
-- 
2.47.3

