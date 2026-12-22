Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973537;
	b=5eK7lk46fGwJHwU/xUbp9g2HGDx95xchG41Nws8TLRiIIyRk9zQXI7dELHoOWzH1bZ0Q
	 FYM2JLLrnjlWA3XaVtPL7Y9oQ68nbeHJ0yMEChMH7dvcjxemsqPnqa2Sh244Ak4y1Fzs9
	 9aKJe+miL8dDN7DR84B+IPzfeUrtpavc6Wq48mWHqYbF5+kYQWws9l12Zn4zd6pMPJ123
	 DDOGXyfMhcIHCOybc3CmvjKzVRcoGov+QfeEbVb14+nfowAupvqd8IF7kBFP40bGp69tp
	 0MjdEZw6MagvDnGiYRnH5THWb6Q32tzfn624q+QRyS0sgs10pntPmSKZkpK1pIiXe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
	b=F2aIf0CkudH2x78TZ/VCNQJ+dUfyuk4xPKCV0m04QLgQn3y9CcBRjxlNFv0lk7TBq68J
	 3d13/q/8YO8KEddkzFe22B8GXCtr4amhOss24swptqvQfh+jXyG4gn+SJD3wMQJ10hJkU
	 O6lYNmnXDBLxPonfg27EhjkEFopyjBpkPm1hWKpGMPUNqGGk+pqc6i31ddZzZSl0ajT1C
	 D4Thi1oPvQ9EF80BKUocsslRzIoc3aj9NgNGxBXWFKXda6JQOjuidk+DPTvBrYvFv0JEU
	 u2/y92uOk5ODA/2s4SCFbbFEwk5lMOgRE448wZx9rbQ+/GDjK3pX5Y+033x5hs/xtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BlN1171n;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B0B606A336
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B0B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BlN1171n
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso558935a91.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 13:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797973536; x=1798578336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
        b=BlN1171n746MVZomZJOfa9j+rl1FNL2ZMcwfaxfL+pFb9dV3bzIhfibRn4RlbltgK7
         CTdAXsqVKDZLR3yXBZy7zBZ8OrrG7Mqpk0Fz9H6YlbzUausMRZJWhqhf7OyxmfQqkKv7
         2tHuff56LUrqX/rGnxIm7ZQrOtQ5oYz25CpQGoo8hVb5eXV2QztjyZ0n0GdmnNezhfyO
         dDEQgbFBNwirwJvWGEbNV/1WpuCBtXuJBG9N8rYHgXKckxI15AGyHiADMe08d3Rv5dph
         KfF/wlhmwxMIunwKteLzEbLYERj0u2tg1Kp8zXFKrcpH/v3opTpOB1rktlxh5GqUYoOu
         carg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973536; x=1798578336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
        b=Icf9N+v8eSUJ+t8+8ghrB8/qiIN38U6Ax1eajqGXKpeUVTLZ3aEz/4J81klsYT6m5T
         FKzSWgeh5CafXbDKfSAcO/bxF9snCTJJprFAqhKSuMBl+E56Si55rigouwoz6lX/bjW0
         V0lbNJ6X0ttY11f5WCOgc91HtkOPxq1OZRCefcg/fAz7k5LEHqUZHnvQfkr0zRom355E
         gG/KlYke9+mGJ7//ZCaPN4R7QuI9IMKLrk4UCp2ImuYExfyOtNCN7WypiBpd7gmiKYl5
         ZyD4eqgWEoV/akkfjt8+WFAyxYijj3GO7oS+lm34rensWnv2ncNhedBp56ObRmnZDNXa
         w1wQ==
X-Forwarded-Encrypted: i=1; AL+hErG8irrWFkGMQOotB4aUFRyqVlC5JyGZ9ZZC39w3E3ljGEtMwTxkwZ81hBHhFL/rZqnf+mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUhOKcJj9fsv7iSJ3TNNbOoBiZh+fheuLw7vxKhhgLZ/JLyYTi
	54FWyo+FO0v3bs+fhxdUL2tEhtm795t365l/iXYaJEvHyp5kgrUIQkdYvYaLUuyaeDM=
X-Gm-Gg: AZFdTZdUykMzuX3vdWgXXrzocXu4xmSPgEblcthAfF/CwdroVPeAR6u7bi4MPDNGdb0
	cRINVzF2NZdr6W9mf8DpQrq55nT0b7ALfXEB2oP3Q8P0gOagz3tvkEnry3+OD36FMPcIV6MYwY+
	Y4RbZcQw+EZNqtaaWjyABrDP6WfSMxhl751oRSj6vG2rcFcHGczKfIHa2ZMmKvQepJ1MVS7ySoY
	4tY3z3rIiMM6lIf6SOy9CcRODAH8olLS6owTSEQtTRaFC3DkvW4aUo2TZAnwQTXLLaHdfj4ZOSd
	iUeEjdzoZtrqQqMYM7OtZTMDnAVwddqaU/TkdMgi3g/OCJOG6heQDf5Ud7gIfLzfJp7kQsUd+II
	F/bGDNRxfv5e6Hn6I9iG4q4QtmnwCbU0xEguNSu9/xr5+hOgWH6skS6UlYxKJNj43moliBy+pSm
	+w0tfOgEGvL+ABQ2oV/KrZUGIwRpF2XGJR7IKawGo3poFWbuXjUieS9HEklDAyNnWwMK3sfWFWN
	+qgySqxkCPpTdknMijH9wuhT55GD7e7NeW3DWKhMxGHVVnCZtvz4MLTZaSzvcWhYJ+qwFJfXKWI
	49UpMLuKkBkRPxTAZhnm0QerVuDlrfD9sP+RiSgPHHWjjH+lvvPKUfGt5O93/BAz4sHP9SBRYHw
	AGJlPKsK/flDRZw==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id 98e67ed59e1d1-3bbbb451699mr3003520a91.12.1797973536315;
        Tue, 22 Dec 2026 13:05:36 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm14131033a91.1.2026.12.22.13.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:05:35 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org,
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
Subject: [PATCH net v3] ice: set the Rx buffer length of AF_XDP rings
Date: Tue, 22 Dec 2026 14:05:22 -0700
Message-ID: <20261222210521.55541-2-gsmecher@t0.technology>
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
and the NIC uses the value left by the page pool: 3712 bytes. That can
be more than the room the XSK pool leaves in a chunk (with 2K chunks, or
with UMEM headroom), and the NIC then writes past it, into the next
chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Closes: https://lore.kernel.org/all/DNMKBXYV7Q0N.IK5P4QDLQ5DZ@gmail.com/
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v3:
- Target net (Tony).
- Reword the message so it doesn't depend on where the shared info lives (Maciej).
- Link Alexei's report.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

v2: https://lore.kernel.org/r/20261218190250.53230-2-gsmecher@t0.technology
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

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.47.3

