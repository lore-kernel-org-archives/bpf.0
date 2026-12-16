Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463070;
	b=OiwzKc7qNQyWHEs5a4gItPOWi7faiI8bTOvarHsDUPURZX5GYtsn25Gjvu7ZhiKETvhe
	 L66k1lNcNGLvf0e+PG6ufh7JCVSbeH3yxaibMwRK8cz5yUxX1iJV/Tns3xp+kre0p8CLI
	 2kbpcEpaZ8ECUo5o3TdD7dbma1nm+jbzQttpYFrBmVq81XF/naSu/EUzmvOvhGoO4iTra
	 0XOfPVGR+/Cxfh/lx7yGmpEcJlkk8+ohaeX8BVGAi9pckpTnnLrSwYb5YndWX0MFGr7lF
	 Ri/eCVkuVDP35xw4metpZFZjKFToPCHMnM4bSCsr6VjAu+purrEkur81aO9RK05KuTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
	b=sG7kp94OQRsmDmkPfaN6czf7i+Oqez/1uINYwTP1eJJRvf2Ks63HR3wSE3wPA3n/jo+y
	 RbVAiUJeM+bwJ73dRN/BcPzgQYLqzIwZoU6nG0NyN5hzYb6oxnwOjVMQOxBm8Fot0kSxZ
	 vZfqE1iKAXdEpn3EnVmHNAGwhPcSiBhHCZlNmiQgsnwxbZFAGqrakL0VIXjn6IPvmPD3r
	 xXAY3vawX+6MN3XG6piiL2BaVVgjvpdoHwSzMVKs4ENY+YEcEGMwkcfO4nmdCxdJ7E/OD
	 iw+1yhrfslyU3vwU/4fH1ZTJaXfHL46sH7ggy+tzGgyJBh3bKFpbKbOL5RC3TsT6RHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NCs5N95Y;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C1F606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NCs5N95Y
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso411821a91.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797463068; x=1798067868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
        b=NCs5N95YDE75IcQuIyh2umDZShcbKSM31gX5P0cqtn1mRoH6jRrL777pN36VavwWZg
         wSNYtCatdw21PG9wmsuS5S0MWt7HX0nvtp3lM/joBcuVrIv7iDsCNtpMdVObUCBarHOb
         FJVHIUMtK7yJgMhChyeqmF3shGMxEMrUpZS5oSdlR41W77ngY6goEMaDh6Fb0YpA7b0m
         if3NkEpsxgFM4ANdhwZ0TgJ+6AcfBl2t++Dwte786YiPrwwHEq+jgn8obmqR6o6ucPMh
         XwGM1hh+MuUEJZzsL0o9o/9PmTNgeUEVLNpLqdB1UXhRsMupSBhulnTEHhskVeV6N+oA
         2zBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463068; x=1798067868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
        b=tNwZvRFuqPVY5ijzrmoJHFOsmk4yBkGj1feeiYJv6R3j4o67MY7HG2/ZDBeRNeJvS/
         ucSlFl848bhBh+L1Q846qbM9wpsz3QpCNiMbp17AmsebJVl+c6hjpWgixgAvCyzCoCMu
         iSRmcy0APJIxNN7wR/ZViKZqimXVhYLKIstGoEfa8I75evhHeKuNLZHA8D0Z3ZOqfZDs
         PDgzcGx7iInZFa/eFf5x4BToFoavSwAWkl6o554ZGZ7QMo8b27txvsaOZyKLWqPfn9Ha
         SfJJxsoh0pdulmPSAyLg8+Q+ooBRxX0A2u2ole50hQvjxU8dh3cJVfewbmVcUcMnDZG0
         7mMQ==
X-Forwarded-Encrypted: i=1; AL+hErEsc18cUXgygg97ek18tvxg8v+eBOATwT4lpsrYgz8f/N0PHB+ajWma0PSHMgNbn8LoCNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4RoMdpucSSGGio0kGE4TgctJaO1qii4gwgR32FVf4IH8I5E0p
	H8H5ytyuZYCa3d/1UL5G3gXFUklpctG6ng2ihy9lw2cSDj6+U7aCMqFsQjladYqhOfw=
X-Gm-Gg: AZFdTZe+iNUu9xBpCw9sYdv/Sj9HDfi6rRtsVPXuhlkF60OGDsbarG1lUp3KaKeNCMk
	UYpsClvQMHafdYMlgWVtH8tzKiujZ4R+MZAN35vzJoZNtTeNpH9ar7bTfPwlnDLXaBPKzvRbhiQ
	gaZD0C/dT6aGfC1CZLlvws11tOJWwa5wl67kS+vgS+B8ISKYiOsXZGHKkgatnPtv0LIge7L4Uxy
	smjWSr85XVTmCGbmFmfvkOmmG10GWZtGLXCT9LVwck8RpSm5JdPyd6j9JQo4vZ0y+1vMNLFwFKc
	4z12qtIAxBj9EeAV/MwfhjNmIcRGadodlSwxdIh2wxnO9JhJ2V26du8c6KcR4wTIQd4OSkTk+de
	k+r6I2Pn3e7GKODat+p891W5Q1hzKjHbDGGlc8B4kEM6JCdW7jpW6SdK6rSNRKRN1BGBj3xZnuV
	XeRaYhY3gou0BlzhpOJfTaBVRN1NDNdSx8u3I1MB03W5JUN/0GkgJuaKwLblxYsbYEXxx4iNu4G
	vi0SQRAc7fj59yNhxzj1chAuI5UQmmcdvXqrwaeTKzEWYJNnw+ttnQumP/jVeNlq02PXXnwXsNw
	0y1N9vJOr/y/eH5kTFzuqF2sDKMEAlZeYZEMMzZdHfXa16QSbwA4ARf9HBDfOiIY/IeaRlgqtyX
	iPbOLmmVaTrMzkQ==
X-Received: by 2002:a17:90b:3844:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b95e426ffamr789429a91.42.1797463068188;
        Wed, 16 Dec 2026 15:17:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm13057760a91.6.2026.12.16.15.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:17:47 -0800 (PST)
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
Subject: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
Date: Wed, 16 Dec 2026 16:17:12 -0700
Message-ID: <20261216231711.8020-2-gsmecher@t0.technology>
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

ice_vsi_cfg_rxq() allocates xdp_buf without freeing the old array. It is
leaked when an AF_XDP socket is bound, as ice_xsk_pool_setup() has just
allocated one, and each time the interface is reconfigured while the socket
is open. kmemleak reports:

  unreferenced object 0xffff88812113c000 (size 16384):
    __kmalloc_noprof+0x625/0x890
    ice_realloc_rx_xdp_bufs+0x4c/0xe0 [ice]
    ice_xsk_pool_setup+0x184/0x710 [ice]
    ice_xdp+0x13f/0xd50 [ice]
    xp_assign_dev+0x8fa/0xde0
    xsk_bind+0x5ca/0x19e0

Free the old array once the new one is allocated. If that fails, the ring
keeps the old one, as it did before the commit below.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of the AF_XDP zero-copy series, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_xsk.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 0c1ce3e86a45..22d466edf61f 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -173,16 +173,17 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 int
 ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
 {
+	struct xdp_buff **xdp_buf = NULL;
+
 	if (pool_present) {
-		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
-						rx_ring->count);
-		if (!rx_ring->xdp_buf)
+		xdp_buf = kzalloc_objs(*xdp_buf, rx_ring->count);
+		if (!xdp_buf)
 			return -ENOMEM;
-	} else {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
 	}
 
+	kfree(rx_ring->xdp_buf);
+	rx_ring->xdp_buf = xdp_buf;
+
 	return 0;
 }
 

base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.47.3

