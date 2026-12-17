Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533030;
	b=k9EUdp8ETLzLDRLZcpzQ9o/BBl24X8+4mQsIqK3wtyTEXi5QSdioshsIqLRwLwo/Gl3x
	 nSG7YWOofr1Ha/SErAEfKDFA4mEA3Cfb4xTvRnkpBShQPsJ1QcVsIRgFSJeYRTpRwnqeI
	 q5VtvPJpU+ST17TnkbClKL7zhjjyG1fNXjr2rxK8KkC7Om+yLirz4gwqCISqCxNBd/pH1
	 79hOvGQCd0pVFBVHTwbBKMnyvwl9C58sEPoyQUdl2XSWkVuZUHQRHWfwKM6bgueWRW8JM
	 9FgYtXRIWtqHhuKtkPVkFfdz6dw9rn2gFo6rWMYxaWBEOOfvHrfRW50PZxTZDZVK0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
	b=vmoc/s1W0YTtfFkXuIQslOOCpsW0q61/wphIQG0AmnB4JvgSsM7dNmmCX6tildBiVONQ
	 tt8BROITNzSZQsikU1O3HbTIY06TOglPU8tOZm6cC4ACM32fY/ty5vKwP7rR8mwuWu11K
	 TrARfdwQbxxexONTRYQfMWyWwIhLuARkYqHoCzVOeUbU0VuU9MArpoMRKyxtrLyXJdoZb
	 R8vefvKQFGO+ossHL+2vB5+dbHmd/zAoM20ZPd6Vdx5pY76l9jTwq9/h1Zx5s1HmQdxLh
	 dEgFLAI5XPKwI7VpAam4+u7nTnGJu84v+z3TpinWVXmWESbRNauYqCE7mPy6YEebfqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DuTNPwoZ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEA960A261B
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEA960A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DuTNPwoZ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so734445a91.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533030; x=1798137830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=DuTNPwoZxbIos2vCBhh3W4LYV1Acc29Zffj2fPWnwsTDddwMVIkLuPLm1gQDk7ecDR
         ANamc1uiFbMcKcMEY9D9qz6ca5vS3B+cjhinSMFsAEqQ784N0QmIbIuB5mtvW2Q6ys8B
         9bT1NH4WaLru/67r1J3wNS4EuxyHeW5rgTKtUIU4TmhtlCRTx7GdmVKhIqlwhJvethzV
         LrcdpIJp56FPIADgIomVwvGe+cqfePD3RQdRyJqAWTt8scaUUS8ZFIK+IePxYPctepTe
         oIsUOwsr1YHBdA+vVg10Wk+KIcmuIdlAePaCqFy34vzQLVs+CSuY0KzoQbjut1PAqcGR
         Bflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533030; x=1798137830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=p8K5YOW8GyGD7MHWyDaDlylM5o6e7+lclj7vmL+Lre+LEPzKQwYslNvj0iiyUXicoq
         EgjAZmLzFGk9PHKjD6ox1L3uZAa9i/zB6xIquyl+aLCF6CinuSsOxdj8L/ds/QcgRStc
         pP0jM6RMrD3356KHP5LGJjdhOjoBRBYshaCliHyP+u8aAudotKi3wZ9faMaR7+W+BzBF
         pnuJluH4E3zpQr9Od84iPl35QhKsMmRHqnZ157CzjqOe1FcPU98ih89wO0osMQAkuLVB
         7EVcnej6lUrWJKbhXG4YwTeGj5O3KuGXxPlyDjxuQqpda55j/+ZkOZ5Awbl73fkbQLV0
         be0A==
X-Gm-Message-State: AB4q+uE/ZWYYek7yYyvOH34tr78qxPjz/CPTViSyV/l1MDhOdWEV9z7l
	/rag0yFmj9RbgY1VppsnXdzUpLbvyKEyc58MQfdNCixBezEWyLacJDc02Aemu1slOI8=
X-Gm-Gg: AZFdTZeJbnhtezqd0T0DklVtjGmz8AxNKgNXLljWP2PZdnfZ1QSRQgVR1DPHoY2JDYQ
	iDWAS6z/SKbTvWmTrnKoDs1XPvT0w719lGxftw1ywlFnx4/0kQxrE+QM0eMs86hlE2QZnHZM1o6
	m1YbZut1ZMNwNnFPm54hGQ05ZdMYBAi5KxseGJw3gLuXzQLffpcHDOp0W2MDAui+ge2WXTU2Kme
	zjjXFL4jEJIHY6v/P7Jchb21ABtIwuSQsMQ8mAGe66UVQKyE9ZLwmGOWnBlWwklpjUSgKo9MTdl
	2AKWJ++BoE9MHKbZSa6x/9Xbg8x95Ml7Y4Wx29vAiMxBQj4HnqOQSanALYTzTz0BVv0oMqkwZ6W
	u5CLjHm8fu6rb0GTjkqNSLUakAZ0OqkgOq0yq3pISkUH3gMF6SxIQjzpVnyWO/rX6jOc62XsTMf
	buwc+QPCT7/7YHUeQb9BMviyWXmALxtKwjZR73E+jKmyT1qNwmD8cTaqG177oWTcbyiY8LgNpQw
	mODl1tFsq+JLesoMxCB1wmG1iYyRutmuwIHDzHV3L8WVLXpxZ+zPncuSX7Ia6e9IykxRjdzS1Xd
	Mjz0avTgWrfcjXgKvaTUGTHyL5NVqGSsCvDuOkNM7Gvu/NXT0mE8/nETiL0ty8jZ5Z31qGADhUB
	uM8jd6LXKbYoyNmurNqPhSDafx/O5ccwp
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id 98e67ed59e1d1-3b96fe68ab8mr2372292a91.6.1797533029676;
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:25 -0700
Message-ID: <20261217184316.28888-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..989e85ab6a1f 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -833,6 +833,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
-- 
2.47.3

