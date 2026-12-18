Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625804;
	b=unWXa8eWcCOrPbhrcpcCjwE8qRlMg6smjPSUFfed00Wr4YwrNSR/LteVzDrzwYnYqyLs
	 7wvRHJXq0Ikdpdp28757onjaiHyHprBvn0GGx8BeNJRDNPfyR6FQYH37ra0B+nwnbq3lH
	 FdS9LHF+AZ6WGAjT0yHeYsUpsGfTLLpTq1/+7aMUQAp6h9V6PeQBnEzwhAbDfFRBDoFFq
	 CkAEg+No6ax61UjWl9TaZ8vHPWazSkWbAWUGPLy+z+AGq0s6QMTgbSxPnso64wXiX/WR6
	 48CHa+d56gZPhqrN6NIHIBsvmljwfPaHur8my2K4jBVNiI7lyPq7aP9ayKzTIBd6CiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	b=Vz65iNI5H8H3k4UFa9lEG1VFRyqbvEAsSi7G/Zyepka6+flwXA/O8UZjpexF3Z99Qwo6
	 N0lQPVv2frjYUUOv/OPSFX1LyFEJ1ufOzc4MXXI/S/m4y4WY8CCC2ZmrZ6pZTEJW2ru0G
	 TuGI5jGIjJ9OJls9HjIimDb+JlBd1gDsuxWNWf1iLLHXsyAuDQiaZS8PGWBvQ1JQF9/YS
	 Cp7uVQ7EtaEUbdyZEQQTqiru1Z6b37a7rJqePgeRSzaofhgwWgTnyenwVwAPDCOhYuHDQ
	 UvAoDd9JQrj2sDXZm52ZL1d3Iws6aaMFXwQscRDUsrGIHmRqh6tRVz1BODuO7eKc11Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="OE/+6kYH";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FD7606A338
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FD7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OE/+6kYH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f55eda5cfbso8133965ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625803; x=1798230603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=OE/+6kYHxMXv+dPK/Vp2m0vxJ7tXxPTejTg/O0Y5H8w3gWP2WygrWsn+lLTD+mBp6A
         CUOEs7TXSZ4PnIZdIenDAUWU4aIQffk/xidhPtnotGP/7WW9xOj8HBhZDufxbjk2ukMc
         660+Lj1w7QQq2fdlGfvnrXv5lr6qB3ZHG4KN5NPluWsYNBQLp9ICty/R6U4rNVI9hLeA
         syL8mPllK0jR9prOkLHeHQOC6eYNk3FbCRCSIh8z2hH7aZk6dVuUEqWKjFTuSleUGuPr
         WxdJhmHw5TzSAxZk/PKFL8/Cw59EtlKpg0buS+cDU2ZlXIUXYIKNvxlkk/4LcnsXauOX
         cTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625803; x=1798230603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=If5AcUuR+4f3iEAm5yC7vn7+5wzSK9q+wBv7YtCcFKPQVVbtJ+kMHD5XQFo+VBdeSa
         0CjJTtxsVeMvO511uVhwNJH6LPlcUYZMzNsQ9SzbXtr5Cw2phFcSadeGHpFR0Q9DxdZ4
         nEzGs5WjszPwGlOmH5PqXebh1KpYy4szc2J8HjQSc9/qKfyo580SkrWSdj5ttwiT+42w
         hL/RnDbSOWMoM00ZcNxh5NsjnVT5uqHNWraNDDrSrpA2MeewZVkn0R9wEfbibqxVz/Hx
         lln3Q0sbcuIcbb7NrO4YiYMFMcNU5WktJvC+cC9rhCLf+A0Q4zDJON6NvNt/64eJRi/T
         4H6g==
X-Gm-Message-State: AB4q+uHXuQzC8q8X61TpjZhymoH4/Ioyycm/42ovOy2M9KZLwT1RAoaO
	0nS/VMMRwwYuZA8IX2OHgAn/hF8xJpzGevMkMfsKTs7hhUwUOGj/h4/1+W7Lq6c6cnw=
X-Gm-Gg: AZFdTZeJ7rU/YkyxdeA2jqHn4S0Hi6cGkZW9PG8Rl5xghsoGI9kNA0nqcd9HNL5Bqd0
	4q6OvkZL4aX8BslXBOkv7A1cKplTgqsiOvZ8r0xM1hk7hxAqJqCH/xbq/wcC1eMcH1nKJ7LsydR
	KiltTv8Q64chrEf0++08JcdG1CvOgK1sEmftUCCeyLsxaNslDZW2c/H2+kzI5R1pgvCxBr1OiR0
	Eo+ZBCySn4S3vf9MNxoTbo3kGFpZu4m4ni7/eyDPtwyFfU7Fn5Gpp9EKuraJcKZ1LXE2lVlTi1g
	cL8sHutcMhhTUxUyIQ3NzDP+XhmNMQpLHL7l1sNDUJS9A3Em0+QlVDsEjeY1SmyVbXbryl6alqi
	71D0Uvnbgb0YakwbaSW4ixKpTjbC/ak0gci7y1MfkoUHNHSmWh5vMIYiEXCI/g93LZhBd19H6DG
	bCzFt/CdrxRLKYMen3u6xsHbxX6OlmmZ/Auu4baFXSfCksfO/ac26EhtncEWU3GxqLs9rUBJvK9
	14oqyLhlI/dGOxQ65FX0zNEq6CejTgLZlBzyCexFH/mx4cM66zGj6q6FAb50TxWJe3nqVa3G3Ir
	cqytkw7OAgFdKjdf1VQxcsCDqE8/4nK8mcj0Gv8ZH/+EfwMxFGatT1QAv21caPngLZxlnk/5I9E
	D7SgkUiWSPD2NAA==
X-Received: by 2002:a17:903:4685:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f56b44eb49mr30747295ad.2.1797625803028;
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:02 -0800 (PST)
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
Subject: [PATCH net v3 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:56 -0700
Message-ID: <20261218202953.3275-13-gsmecher@t0.technology>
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9e..2a51fd4820334 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3

