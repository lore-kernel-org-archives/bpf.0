Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533385;
	b=PMx8ICia3oBiR+7uaDqxiMl8DiD1/HkyPMkjVr4eLwJhkLFYGujVo3BT/guTiB/Vdn9S
	 zgor5qY/w0yJzaBTTpoMfXQ/5B3zVVjC3rFcW6Stbalnvd5M+7Z7Kd2//k10j/ZNaCjFx
	 H/wOYdu0h+WXsAUm12/KoqNTXSMG/FAsB6wVJTIblJGTXlZRm4SnSUqw9o8QEciN4vhfH
	 fFWFXtxOIqUnlJdnDMhjyL2aNGdILDVB2hP+dk0cBPSaavKSfHUr5q+bY7ZYmGW8NakZ0
	 mHn/FsmDEHylxLbbfrtAA6UJEwOTks2VLuEFgQKhsiPTn9ItStNsgXHRxBCH3rKqGkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
	b=MAI5dhg39PseGCkdno+S2O2oBiZP0QfZHgF0woOSLI1BXeGE6L1ZVwnQMP3kFZ7Cz+F/
	 hYWIvP8JANmEqdxndcGPNiY4epduFVDpH2yoOhiG8ib1UnOVONrdumOE8/jeTua/3+Dnm
	 OYEvHE5KzHPPcfU1Kyj0t3cCpRiQxXE5vF8+ZYwbh7h3bNuYrGOy9mejdGJmuwUyiu/y1
	 Bph5i7gf7tYYgHHKpeRFf82qfD493XJLNoAx02KWMbThxbLvHGB5hmmF/15jPbjNSlgUe
	 XcLh76rwX6E2o3lzuliMqGdDhPnS4oP051ShiCJ3C9i6+wb2N45LSkmVXI2dHzPVlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HXMEcjwZ;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302E36072611
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302E36072611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HXMEcjwZ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e07f81c279so856024b3a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533383; x=1798138183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
        b=HXMEcjwZWtReLGh6u34/WL7oe15XMq0+z9AJ+9qpLRciq8t9+4Hg/0EwxK+89n1+h4
         PWcs520yMR5kta2PI2EmDDr/9vOO016NvEuoBL37JzuRq0udima7spRLIEHlEQjkGQlB
         WmTwV8xZQMqcAd6cLyI3d2dHsr+aVe3Iu20OnXNCbN8FmrGRCpCdijpDLmuJ0eMB7wXu
         e9IPhmPp4QX4BnEtXKXOUmHlwKqlIAqe3OCdufuuCkQ2aJ5mzS7rgloWd0crzASN2Bzr
         mNwG2paSYT3Fa4EpIsm2KyneZ1wFbKjmeSpR4374xvCqUqRKvKGdJOGA/yRQXev3Ybj+
         OjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533383; x=1798138183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
        b=k+vUK6LPkPm+rcnA1pdW3LlCC8dCctJtXdBaomTkkAi0Qpc50lkJMPqGoGY2DtUqWz
         gyE4txh9Pu24Ez5AgDL6Us0GjzI7UsAt1lWgP6+Bap+/IhLM4POUYvnUrfaDiAY0XIpp
         RG5JSVoH+XlN39zeQvoVv9uLgl86DC7DNmFAy6mSGJDuV5pO09H++KNUkdOUlzAFtjoU
         Mcq8tmbDkyRmhx10RxzirweDqUdKWfknLZI2OX1eKUQgiYQ+Uf9cx9Iae/mRGm3H4/cu
         NnKtNoeu+VX72bdl0kxPlkeUYzozA4f2HIjFmEXPl8uy1Hg4OXAfrGnvHhMZZwadOHYc
         mSGQ==
X-Forwarded-Encrypted: i=1; AL+hErFq1DyV/ne+Vlti+IVt4SWBhnIrYBDNUI5aMyqET3/VswjMD4HyiNg8JgWTLEL3ELJD61E=@vger.kernel.org
X-Gm-Message-State: AB4q+uED0lwKETryIX3Oid52qSuI2ylK18Q0CvFsYEpEf4QzUqhZ5O0f
	r84eAJIDSnOrnF7N4r6Jr+92SanWhJAv8sA8ExRVIKx7e29yMSLpN+FCmWs84sFsxZ8=
X-Gm-Gg: AZFdTZcVP8z3V1/uPrrSM58BmgYQ+ObLlOATbYm5DFKtiDoiRiRXmCXGQsFxvlXKO0H
	I5kVVbGKTA1nsbzw1PtOIVY9cQYT7bDB3IZWZiFKC9Q/E2zDwMGl7gTkPED7OMq61DTVO1jm+Dr
	nQltgROqgCDTJr/2mUpJ2xLPzSxu481x7LvZf7rpxo8ZCDaS5Fonb5jAE571uh5PpFTLqv9g5F0
	eCmXNd3fkI2x0sN9QI3DX4zEYpMLO+FXZc4s5RCiOPKzHrizkC4yfyTZJwReiAIBWUuyGUvP/73
	TjwgpWwlEk2cUWx92t+7Nb+PaHxzwYOQbj5EOOprGV7CgdCNIENPyl/xLCOemWJKDBudWnXCRBn
	G6ywx/KL6FL8OBPJABxc5PrsF09G3ktibGJUGiqBZQ/4IGvr9VB9x7AuXsAEuOyuqrH+nqnwUea
	EaQ70rXT6dGIDDU9nzt0AMwDxGTBq0PimG2Dy9FI7Mg5smQZRODfzOw8K1jdwvp2CN7FMqOPy+j
	DXphSvWw6YnUl0/mzuJJge6HpjlwZC8ghBEQPWSK47vwskSvgBNVOJw5xwsufGts/4CYlAIpEN1
	JNggKsz+207T7wTwJVUu8GhJCsTrv9GW8EfPvQcxdhKnySKK3JExLgkDgxObhRbPud9akHrpWus
	8Z+F9CIcoo0g=
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8f20f861ad3mr2366323b3a.6.1797533383515;
        Thu, 17 Dec 2026 10:49:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm8805644b3a.42.2026.12.17.10.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:42 -0800 (PST)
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
Subject: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Date: Thu, 17 Dec 2026 11:49:38 -0700
Message-ID: <20261217184937.29985-2-gsmecher@t0.technology>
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
for the shared info. Before commit 4c75f44bd87d ("xsk: Keep the shared
info of zero-copy buffers in kernel memory"), xsk_buff_add_frag()
overwrites packet data there.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_base.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..d4cf021e0fa2 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				xsk_pool_get_rx_frame_size(ring->xsk_pool);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

