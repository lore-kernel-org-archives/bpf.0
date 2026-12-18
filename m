Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625808;
	b=e/892H3B9pDdpm8AZsMYjcw43mKUdJJtgQbdpT8o0okMJHZfK97uOVuqmQI5CWHmi2DD
	 ZKOf5HZccsaeKU/A7KdYW6SX5495fpRF/jAxBdV7E8k1dEUofzjHsz+vpzE1diU0+aWmZ
	 a0g8e1KNzQjBZULgVQ+8EmtNdSvC7aSvu0tkHcNkK3SUWVhVkAuOrqPqpsMrejR/OBCVG
	 GG+sEfnnEDlXTL9zCRoSr+60oc4Vb0InrmY5NazaPF0D2nw+XctXaYPgxYSCSH+PTm/Ta
	 BDT/3rxNX2gqrUB1DI/wbGKmLcQ/cxLmU/Tforj20ihyvELkW+7t5E+FWGAdZCTYgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
	b=cW1yPn51rB4AEmOKyMvswPKRfc6lXc6pMmT5uWoM1lZmzMHON4a3CUhPYfaCUtlmH1rg
	 zpWR/fy03Ar/l8Obr3STRk/cxzOgsXvlNZ8BrY/R90FWIglyHX609piGvi/cgrRXRSfQk
	 JabC27njTypKsQb3iiZ+6AUBP7gPOyOMfziCM0j7qs8rJEOyDV9Mba8WUKYC/To9TU8dP
	 eN/9CfkpD+6Ph4EzvGWMRxsiT1lCmjaITj5VeF2UwqTiqSemG4Tj5waAbAoD1voBJlm7Z
	 yE+H/njz4RozwSo7sG0KeaSaYsPNg+AsSEugUZG/u+OepfBpzqVCA8KJwIBtgf8wD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Yx61JH0P;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7146A606A33D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7146A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Yx61JH0P
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17323815ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625808; x=1798230608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=Yx61JH0PF2bSteg6gIJa1ceJ4Ya2uDh0AGcjU4+iYOEqMCliLqJ7cCa17j3gJe4yup
         cg/RLDEu0imARlhzrWOOf0s7vyBgWAQOmcBb3Wt82G6r1zATKxxv49AotDU7JIM5SGVu
         5BmIgkmvFCP3KzvoYQlD/YUWwYJTycSvWL61FSvvxcNK4H9YTZ4Hf1KlSNISuXvoUsxU
         byBgfofPsIM0lr76OISSkm7rXYD6ZivDPSgJOxOf35+r1e6TGQ/QC+LDT4xpfG4PqjCX
         KO+pkbqqfbia/4OBHqrXa9vYSW7csSNve599GWkWeVid92R6Mr3HgUkf5CRIp7vSOI+s
         iBbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625808; x=1798230608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=oL1LrYFGnchzbVlzIf9EK5iqfDclA1k6b0gMN+8mxaqQEyz/hhRJLNkvx+Ti0ZY8zA
         hJ1BxdWkSq3kuEMiQCvmOvW04Xit4ANuZwvrf3uWQdECsSMvastxSw/rPQEIrzNEYk5r
         xUyICetdM6ub/hNhO8FPrH+wIKY7zYBp0fxD6tgHnmodfJFjaGoRckkwS3/iJFn0zvBc
         ypGxfIwZ2yupn5M6uAVlOZ9slbAYUmg/fESqKnUEEKIouUnSO5tIPWqhAYKVDKmwobtG
         AQ/1iCde1IfCOU/e240aCVQV3GmzHjJO953cfcUzhA1b2w1PcOT7YvG8yvLV3pxOP+Kr
         MNUw==
X-Gm-Message-State: AB4q+uF8aPkygfKix+Cej/N5rRpJszh33azSUciALg7lMW62cZccEkFS
	lzGAiJjatiHLUPs7Q4WR1SbEQ5Wy7UOBEZ9RAo05EICDMcFcgoYGzHYjzDdOiKatDJs=
X-Gm-Gg: AZFdTZdQrdmuihpofbyFgrV2vVLknK4HLy69T19hIrcnKQSR/LFm/nA6WqVoVuQ9cq6
	UizJR+2IbZjTwCQvgUmmjwy1IZONcXygIDR0LURiAq2mPB7P4pcLNhRXP+7dUrqIiqKuvlZXVXI
	kW2T5h2WIXb7s7X88XxFQV1gjsdUE0aimPokx+FhVR9xCXwI3MlaLaAoAdzyWEpGErtMDG+UbQZ
	ErHQCqIqTxrp67iEGO9GFGhejL1/MmfSIIhKbxV4a8dTQkA8AQfK/paQE8iaO2FtbYWwJd1q3h9
	R/hrUm+eJVFJ6j4amYCKe3x0ntIkqMqQp71NBK8NpNtC5ymii5pvrR1NnoUg3patt3UkxfN7V2v
	Oub2KnDkTRDebV8PUW6kzst1uzc7SVv1elUBib2ZLoYRzMzNkKNnA3lyxlgr5DmKlEOLKnZqMAA
	+YJFBFZR6c6tolbWXYY+6TMiXRHSrgUG8pHqqAE7UvpoVd1OIg7m3zxURIA5XYW+VIRwftaq2Kc
	JxvlCnHV3S3y2tYlxBHjRqND5k7dWRCqXHw+JCkpXMI/IrFKubAFfocSRCw5aFD/EhSQsYX8BF9
	OW+4/d6zBGl7BKPgy55gxyI8C787KK6jTC/FNVoLWpRQ1ey+qWf6CWtLV57e9rBlGJbUIv3bCoP
	Szlyn/xHiUNd2vA+6tsgGUClSIX/ah+TGM0w=
X-Received: by 2002:a17:903:3884:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f54926f11cmr57116835ad.61.1797625807792;
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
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
Subject: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:00 -0700
Message-ID: <20261218202953.3275-17-gsmecher@t0.technology>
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
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..d40aa660325ea 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

