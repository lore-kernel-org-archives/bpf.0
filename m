Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878388;
	b=d0WL247/aSlZnSEhpEpuJcQq43v0bA6kbJ237bZfWxI1hvhQ1fxojoGWnwvLSusJugZ9
	 so07dK2cVU76sE03hoLYG927mFi65MT/y758LY3rxOUcNvTtewOblp5zwB4j59ajE/+SZ
	 Psub+/uMDcWRE0Kf0Dhe/1D4cHk79KA5N6TaSRxxzSo2BSX6BSSZbmD8UoCjRWSeBuG6E
	 xa3+aOwp7g8vfiNq6OOL+LtUSDHGi1tu7XV4nne/0WJ2kmlPhMXMqTrUEdPfy1UsVIG0L
	 wOoIiIw1UeKKBTdf6wSaGbRt1ybgQj1rLjHSU5St1aPytA42Hz5kJGqJqZjgtFf6htQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	b=2sOkeEbUI4i+arwpalJh2pPlSOiH2GBMDdDFa+VrZXBlhxEPupTnCpnR/kdOvbHosebk
	 hwlWZDEVxxs2weZLpPWyw4+UgKyzSSSJF1ULQWTRErnBjsYY0Xzd7y2GfW0ZagtQf8L+n
	 TszuqrBDV22A/Rtov7bYBBz0PlxpJqqujZpeD1dZ1L5bzvgyssyja9GM7iXBTH5l4cWc3
	 P4EOo/nsAutLQJiphTwKwOi6+gJvXhhSB4gpB59zpjQCD3Rfp5lg6O94cFupqtmKkMY8x
	 Zu073rKUfcaX1zNnb8XptzFNBSpsZMMkHid5B1WjddtiaxVv3Nq78mJibWsX4q6VNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="NYPd0ay/";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B245D60730EA
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B245D60730EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NYPd0ay/
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2799327a91.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878387; x=1798483187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=NYPd0ay/lwoksCs5e2L58pwGaXv9OVq4PHP6lBXC67diClbc2sQhjx2IbDWU0F7WqB
         kDoqQKBPI3w/9snxrQ7ZwZg+7QviRNtSeP39JQVsvKaMbZhjI9hHDuXJP9TekHWhUMt9
         sXan8z4tu5syV3+MeUAETvq/4TBhA2yyf2Iq3e2SuT2wExYazwR35XJ9mfXwWHtZnoqA
         tAMt3IkTLx59NtskXNYBv6ZuUAlwgP2vP8LEKEbHf28mOTl9xH9dsMtgpKFoinjlaDv5
         cO80M5r/at4NPbEyJwK3+4DS66Osyvd1oce5ldqu7ySgo4SK/dRGaOtqZuF36A7cRN+v
         22iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878387; x=1798483187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=Sk6xyFDoqAyrNeQFj3rh4d4tj534f2mCKJCg63pwM5mW+zBKeIJZ7aTpaBEzz0MF82
         Da9hKS5xaUfEzyXGVtQvatlQpBmDvkANxeasOGx8hMdpPPoEJR//bHkgH7X+glQeWTly
         5NwqtEqsGx06joZtoqBJhcZW/koLiDsUWih5/nO5tPks2Of/6mtu/wxwNXWHp2KlLK1j
         eOIfavt5u53YLwoUDM3eWnN3Jbyrcfz81MO3UyTyp/pOwnulPbagF2QRg5L1kDM3PA2q
         eMnj0MPH/LNYeZB0RJQoZfVsWyVXpXNb8aF5Uqe/Xj/UnBL88bYWCK76kbxUq04KTxLt
         iQJg==
X-Gm-Message-State: AB4q+uGfwX3IOjngKCzqFkg+k0F01hBDQlmatzahQvaQiWAhIAPJ3N4H
	oR6ZDHPnc5CsF7JoYrhIsYYNmGuBMkcE9DJ859F0PBpCIbVb0qf5BveyE1G8/9idxio=
X-Gm-Gg: AZFdTZeNg1QfaVMvPtXdO6cB265kHn/8GKiIrYvA/JNIntLC5SFWLVOHfKWK//9PG3T
	Y1LRnmtOde1WGrbGQ30S9KrseTVLAI93HlwvXzE2zg+OyzBkWrYnhukgDIaAFKYvlDIj2FBAzOJ
	6LN6OoaZ1BgQvPHi72s4bUA4DgjkLaip6P8XtAYUig2B1MOJXej6EmkP7OqMiYzoW4Ua6P82zLX
	XD1k35dE5twzPpkOMAVXJb9Dx5chtszBAKhtlZjFr7JB8G0dD+fJGsFWh40jMZXpbAbG2gz9cTO
	RIKBGp4QZgBAPL7o3XCkHr233c94iXygVUm60EXlK/nkZrk0CbnG+zh1hEcAPzEUdca2EwC5ch6
	OBrXnjs3FXvzjvWZ6wp8ZjqaOYgt5YGELTN7ZkHjF0QJe+nJxEz5nfXxQhaxNA2rSFkJzU730Cg
	3zx4X7IYEs0cYRk/DhdoLAeIdX37P21lOMT9F7LUzh5waKnSM5oC5JICLsnQa0g8iRo65pIc9k/
	1Z+uCk8mlgiGmdHqLdzndJ329R7ut3lgLoEjpBY2Xk9zB62ZMHnLFZp9Zu/6wRjQnQy1+Jf804v
	NoK3zYG6kf7XEtFYjC1iMcf8Oeu0paun1H13/fhfMxF8ABJME0mpPBPwe9bcIZ+4l4yO8E0SRhP
	WZdBzqVdhm67JrZg5jQc/qhoMkHE66U/myNY=
X-Received: by 2002:a17:90b:3806:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b9b692517cmr5843889a91.47.1797878387079;
        Mon, 21 Dec 2026 10:39:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:46 -0800 (PST)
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
Subject: [PATCH net v4 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:30 -0700
Message-ID: <20261221183927.15351-13-gsmecher@t0.technology>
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

