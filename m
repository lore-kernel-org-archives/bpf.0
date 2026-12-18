Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625806;
	b=Ip3ed/OTxAw1KwqhXwV3cuTWVj0N3JustCQCR9Ahll+xrlJurdGico1qplAml8JFK+s4
	 17Sko5b1U0pj62Do+APIf9912R9y7PznPF/XNGWB2FjvcLeZCTZoBlnJ01OzVE/Aw7rEc
	 5NYw5JhwAkTKg8Pr6P+D30pY5Uk5693oH4TYymES/qra0Ui3q+I/R3kimKtAeyLEGPX49
	 flKVLB9a0zG168LlTsb27ToFs8DZJnye+mq8uiWMgvMiG+krSIfLgoER3k0NxfinjR/0U
	 MYPBpXBO/IdPWRuYSoC7DNZVrcptRkF1SAunU89Yy1KrXjzi244fmwV+0LJ5AH2wFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	b=d8WvLJwrOqXYFt35o5yHwpoqS9Buo/GNftwQB7IEtB5eUBo2K+k3Ae9ORII5gf+PBgHU
	 H1EMcpYXNXc3w90pAzcdbeOqw6NStJkjLmgabEqnT1GmzV7rf4O3gcIM4s0/kOYQ2BtcT
	 Em2o0k9zBwt6mEgZyHvbmDT0ciWZY0QgmzS2qgOnwlpL2IQTwK7Tj32QvT6P3y+WgextO
	 rqM1kiMmkmquCJT0mETdGNC5A2rgo9VNPp3peNan57oqPsV2OoGDVOj0a2FYK31FPCZ5A
	 yNOkZbz46F2RG5ZF+Uwn4SFuWBGKKKFm0tRiCepJ175PZNpbw9TAPRhsZ2GVUFgsO7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=D3x+8wWl;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23280606A338
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23280606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=D3x+8wWl
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04f61282dso11677615ad.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625805; x=1798230605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=D3x+8wWl3hr9l3HxRNf0n9PQFYSFIxOQfnVtWwSDXY7pbEJPa/TLmA8NQDIgeH3PJT
         mg2SpwbWKjzQ2DrIjgNPKhoAj/9xSdoenP1y1e0IfiDdRsRkvSKuqN3SMa0iDdVYthR+
         xty2el1vtdcfEvuBua/GIPDDY5UtR2bfyWrZLltOIAV1+ZcYlQmzJaq8qNSYnarkbnK8
         xdngiMvag2z/DOcSpdcZzARNfP2La/JRnSRYpHd0ojMNboAF7BxS83DS1DuVHKopx97i
         qqveO246OSl5D5klD+q0uy0QVokQwp4E7MdoFmOtx2fzmaFisw0i56CI/rejmmS2YLCs
         3giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625805; x=1798230605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=NdWXei3FK5qD108csEMJlDib3Dy1JpVEP73ssHPInDPFJBscjOaJtJVxK2ZMVZ6Tnb
         J9j9AF/2feT42hcYjiv9+n5hiskbQKTpDVeoAG6UvnftKPR1+wSmrTqhDPXAFu8nuDMJ
         diILcD37Nq137dSw30r+4zP0bvVbFO7XksMH6X4z0eKmtlHPPhk8MrxKNjS0vBXfd5r8
         hE3JhzdThCHD3cGR9qbcBLpilp2pvfS048/qcuOoyO5rTWWxCPhjhqf8M2sBKsoh7K0X
         Y8arlLJyEQzm83WU3sr/DDVfZXo1Jd0rBlQG2GUjMupOfpds4816VNjy2haE7bXVCe5Q
         kqkg==
X-Gm-Message-State: AB4q+uEWYbUvPag0p2F1Ue9bH5SXsJtGDZbMBwqfCf4qHHEIsmzk+4WH
	CfAm4bZURt6QqFe173/8F/awDkzXO9eQ1mJ8+e4yUrCKI9DL87PKYeDsmsYRb1l/AHg=
X-Gm-Gg: AZFdTZc7W2aExwaXbjQ7Rf/Er5QmD9gQBtrZxWi9XRfNMObUI4t+9SiXheuH68979bT
	WwQmKXGIonzn500zL+hb/b3RXVWvnWXw1WCsK1V/5PZLfyeNYkotdrGv5Pg3hP8PRbO7zl+ukVb
	E3j+GzqL4bipVrQ7Tup8uGHkls836T34V6+k5oxNJhVYACb/p174GDv4yALiJ/61QeF8k04bh7e
	Gh92eIzkmRHko1UEYfvJhnJO15wxm/tExGX4ENQd/u/YAF+7bc0ZPvQCXWy4b1OeALuF8tCmXo1
	tI1SMtvmmYXL1cKvmyPfi0UjjhOwcj4p4bz/zf31BVcQZ1AiSDuK2WGlkckhPX6F5vb5LAhPeXN
	xUqPjtkJUxHxh/uC0TOVF2m1/2IMS78GcO2B3BJIXFzrBrJhAX+bijgkswSqL4xHHqp0mG6b/jA
	CY9sLwRBYOym/skccsPcA1sg+orHUPX8m5eHHYc05GbhLLurMN/TsKT+ENGuFOQEhZFZkCM6QJq
	m6h7GJGd7HtSyeUVYx3H6SAqjdyRX8GUtPY3CzixOZOR28T480kFfcKDau6yONbD6JAI2n6SnYL
	3jM5fj2IdsjMM8KWTYOKBWfjAaAYWaKgSMdQwA1AO9EOV5VuKCb/u8N4s4Ic0YWYYYx1l8F7P2z
	hu8IGq1N0BPV9sg==
X-Received: by 2002:a17:903:2ac4:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f549264a35mr61477685ad.52.1797625805408;
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:58 -0700
Message-ID: <20261218202953.3275-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1f..37ca74862331d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

