Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620588;
	b=c7Q63RrJVwrayIO+tr57WsDYQmqix7B1GEJrMgT4sjfoAHaQsj4X51GdH6C0EejTkHNe
	 8zisIhjlG/3BmZ7xlSHBEN2bihBSd3NYZ5YSwnYmSsXv11N6AqLZgPPeb/a4nm95ZQit+
	 0uNKs4RQ/DTGuW7If3lmB2huuurjsIv/rLrZmzxU4T372AJh9yKV0eBRkNGwEsfuJM74I
	 oSAVF2T5e7mgutE+6kKazj+TfHuw46jPCl4fsWkikSBpM1UsoJbIWhqFH3YmjAXz3f1X/
	 R9EEw74c9vpSqCRmozPuZdTLx1ofIC9WE/6OXL0TFYTRnzaqy+W1JTYL1gMs6BFRpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
	b=LhupwWHor45jc6bcGJOGVXnSD5XRarA+Q+vH/dykkLQpdGksqlUR9nNHBk3Dc9Z3HzQB
	 ep73uIFnMUnKrc/uzhEf3ZBhydS3dRZX9ASvCwE1gjM3H8zS4MhoSGmFgGzfzco3aP7qE
	 T9ThpAWu7niRB3YAlm4qwvCT2FR7hCcZbkCJd42Lc9qDMEcZ89UgbXvFa3ADudZEV2u0w
	 KxXtkmLHEej/Fn5JO/SUhFXVUP1vO+M7fly3jNRXwwn9bkQJCfaqQTXcRB+eI7bWnfRD6
	 ssaaRjyA98zCa1Im14il+Lif3ybkyg8f54j7NEmX4BYofml5lSsy/xikbL1tfgwMybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YnktQ1El;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31660606A336
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 19:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31660606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YnktQ1El
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso13282375ad.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797620586; x=1798225386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
        b=YnktQ1ElBtoxmWJplybwURJJ2jYxC09c+C0lYvGhMI57bEFu1twWrpDWk7+ANQ6YyS
         aJMx294/uFgGI7+6A/6gxYVaLAxTsmbftRD0ogJBnR55zXMd89CHQM813mF+wY+AAxwJ
         od8HOEDmyLQjJ6Z1WwuORRSeku8iWf6fB4eEFp7PpjN0xR/U/H+X6XDpDtSNwz0Sihzv
         B2MNMV1S+XXArl3rlSxxGF3lods15hn4TpuzlidsKHqAUdRUXPLIxADbZvuVCZU5+cp2
         yH0rf83ZUIs4nlZCYOlyTLXmTVe/JT8pPbOSXtWRokw+tWxUwlJ8jQrjhrj/8gzVt0QM
         SFCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620586; x=1798225386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
        b=YX7+XLvzNxvFeRFfdIIbFdJBPdfH2ChcfGovOzDKPqs3qE8ShDkXcX3OoDx9wLkvwy
         aT6FKRGVaM/Fv6A0J6hobGLtOXu9BFUtdthybTZry5BC/DwRcZXHQwvKouEpaRbquU4N
         wPlWDEW4AtX0VJ1HWhsaKPmJ1pNJ11WAuSNBO9XLW2ZXgpAzDIFQeitsK+RXKPj1/ZyE
         8W0mWn1To5k7QKqcUAZjSvcN6VVEQKxhR+xp8hrEPjz8Rpsa/UWi52cJLJWX8KiD4slg
         f5FaPwczI4RwSO1yuTnEVlZAzJ0jrz8I/E7pMzJ28CFqACXMf7M7rMUEnqxvEAsUItNp
         Yyug==
X-Forwarded-Encrypted: i=1; AL+hErGDPe0Od5S3TX4N8T8wolSLKyCXcm7VbpJwC90H9h6ZA/aibW0ZKQwHk5f16+U1sJEpPTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbYMsBa7AXN3AQx5Cu70T+TwsD7CtnMNsMbDlSZdyIwTLYt3PY
	VnIzNTtKIgjX01qb6dVgs3jblRe/k1mNDsES1M/5O4KJ26yCMMieq9pgA/f68P8jtNc=
X-Gm-Gg: AZFdTZclYgXolUc/gwvlMwmj0JSfjOBrf7nif/jd/1BV47wS05Zdpo+DiOFzxVDb8QG
	NB1/LY0XUZJTzOAbMrZCizT5G41XkgXB61m9xZu29KsaSeyWjI7i5TWE3vIS8CrkfOZmVLom+Qp
	vdP4+GXeucxNDA+cAAwlWtAB5hIphymufIjn4GYoTgc4Bu+yc9lq7bDWf3TUUqHRfkLzIEOgbnv
	VIHlb6PetLiETzLfzN3xM/K3Ap00VOElfHKtqXgo5RAUeGXjH1Gw6/i+8TD2kub3Y4ImBw/Stq3
	AXvNJaPmwcVxdm2DiDF4nD8zD9MIBQhdiUfWdTMAkI5+b6ZXhP665ORurN5M6h7o+pA0rHMhJgz
	jDikuR5DSB9XSR6SOKEfvxCsPrK3dHu3Amzv1gEAnWXeLSNdp+y1qKne9E2h00/mlGtEgZqDiwk
	2vn+S1lWO9uLuRDeNMcToeZs/btcKHIORNNhpaYRyxgYnGpUuwjsGSZILi1HGFuSnBQSgLw/G0j
	Xp0yGLE5PvU2cHrmMeg+AIbB6lgRLhJ1o0yuHmEyqiasMPyXx4NpIvyLRoTyFyQbPUDWRbt4XGK
	UANUbRGccOPf1eazf7T/W5reyM582ItUiWTIZhRFFGjGWbz8KsuFBBP9KCRWN7XZesRXGjwjiG4
	Z/uz2Hnq8UATvAA==
X-Received: by 2002:a17:902:e5d0:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f548ed47a7mr68599055ad.45.1797620586416;
        Fri, 18 Dec 2026 11:03:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm100723675ad.36.2026.12.18.11.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:03:06 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
Date: Fri, 18 Dec 2026 12:02:51 -0700
Message-ID: <20261218190250.53230-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes instead of
3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
for the shared info, where xsk_buff_add_frag() can overwrite packet data.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology

 drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf96..9a359dcadf7be 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
+				    LIBIE_MAX_RX_BUF_LEN);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

