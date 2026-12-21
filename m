Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878395;
	b=R/90lG/QEpxLOET+JszJBfOQmE/LuFXBNUtRyfSxaj2gp3ehbbNfxh8gs+T+SdLDCpN5
	 iKGtMV7Js9U+XGREUrw8pQvB8XZz0v7HBT+UjprjzSeAEij8NcfVRdY7GjubrJip/HpRg
	 I3Ibu7cN0Njy54tH3fETd2JNbO4CRfjKw1VIac1AM8PV4iMOHxX1763s7HPz3+p9Ba2HO
	 SeB/CWykHkXPE5MOAGJfc1/h1U5C7fcrF2dv3eHG5OHv9Vij6wKBKDl3NLUba34SIglsw
	 iMDnx+/CJwflG9rALlGUs9Yqg0bYYSo4iayirJyA4HhFNN0FB9NU2jff3NXrxdET5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=evpF3PXyvPMLODydd0N3ki97KGoDl27oppD0KGDIkS2Uy6jf9MQ8ysSzvQz4R7nyooaK
	 ouNoXjXTyT5WQ6WMOa6GxcqrHesTm+8PUZKyLVL8bWtk6Zu3wSh6Kbtq0K5+sbbmopOC6
	 rQQ6e/FQNkh3+QEf+979RZzV7YUhuASBTcVnbaRfgiCE1K+3YinhdmpVwF8Km7/h0GNZV
	 /SFt9qXgt3/J5ibf4J0tIDNLt+trwyxAHv94lL/4nYpXXhf9vmS1H/1sVc1Qwm6qYwD9Q
	 TCfq7T7N4XRsXQuG5oAqFCeoXmSyF3mRN24FfnHJI5jKaerMoFlnGQlLU+aaQfEnahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IUr5LLQs;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4979D60839E9
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4979D60839E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IUr5LLQs
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so19127b3a.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878395; x=1798483195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=IUr5LLQsRJ1yvXQgon7/XHkkQPGzlGSONKpLbW7SKSfE91HWH5kZUYFKmrwKqA6JtC
         XGBZw2yUrm2b0N/hrHgII9wcpGGq5XeA3zs8Q+zJvQk/F5jbgZVF+x5vJuGQl6Z4PLvL
         lXfFy70i4ziGZGVGEXhrsg4Pv/RirvRfsAiGgTfbPhiMT3TIOhfj4uFNF2cpKRHOzlZh
         VRJCISEXyyZaS3V7i+1HrJGGoBKe+t0ZUlmjnH8NA4MoQr00FbmM9LlpB6nYXvvOBBFG
         XyT2DybJxh4Z3TndtLO2bh8qyDDS+PXDJz2/Npy2vj8ir/IZ+zZydlxgSwVzIXeA7OsI
         ZQCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878395; x=1798483195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=sTe7TEAslSSR0ITRQdXO/oKpJb7pEEFjC6toVKipDaThPCqTOPypDZ1u+YUUFGmREg
         ayzMFIhvO1jft/phfST4wvw/4k+gRX9CmNjt8XheOAye7ISl1UVNB49/lCzkjAI1QAmh
         ZT1EsrYJBDZGSemzYxKKLZXRZqM2xBVGWZO495E24fTXy6Iw2zguGuW7JsKZnGX9lr4+
         wxTKWB90GPmUA4vE9OSfpQHe4z50ey2/Gp3ALbeDDJN1+cMS/nXVV+py959FF7+iA1Kw
         i4Z0bnjziUk1K4k+BNZsjoibOxP/GVcjWHc0Q8ItzSAbk0sZOCEGZwG4YRWGmRtEGzL0
         x+KQ==
X-Gm-Message-State: AB4q+uEhoRm7jV2nbSVUSSZxr/jgHnbOrVKqV2ng/DpR48siTyFeoMXF
	fOpswOc5mfssV5GrWrl/6K6YBxSyL8QBNEseAX9z7fNJirUJn8I1VVrkAW3yQR0tEB14n9Dh0Bn
	aX26RJGpiaw==
X-Gm-Gg: AZFdTZd2uGlVMyQDrOfY6XhjrpxboS19Rs+h5Rw8MXvzctRBbHhLgCBwf29n7UTQtOz
	MH6lIJjbqz02Q3Obnj1AarQvaPognNbsM6PwZYOHWAtuneebRl3SRoQhkRczYD6NzwGcAWHhyF0
	G2DPA8XSj4bEgEbcihCS5i/n3AjwaCrMtMmCxK4q09jQXKE7O5J1n0ge0UULBCjQ/pK8v6dTfV5
	gF6EAo91n+EEMt1eoln3OneVEnMk9w5YspBKIeYmQy3TREdva5Fl9/zmJ2rRK5L4Vq7cIBinDqj
	dixji6bYj7s5HwHQabMq+WKFHbG/ioFB+1asAx1W9tDvsru2iu9/CNNL0T/5KGTfVbM+3YW0SsU
	n8gen+0q9c7eLVxMvmzWgl/vuU08Qu0oDMFxAlcNKcNlq2X//N/V6w7du8aoqajCLx2CwrT/E4t
	UYRkelazJ/tpuo+ywBob85+3J7lZ3Z4ayVpUfQkWeLGaqkLwqNWqO+dVmQLc/BzIOVT+hFnWkyV
	OFyAfv8zyBnEIXmSw0UxtYNx+nM1v2Y3pzsq9tA/ZmFFLyvNVpxgQ5w839xcEAuD3gqolfmhHM7
	fAIZH1PCLfdLp2E/d5QJ3BeCin1NKUO7uDlj9Q/pPFVGLOYt0NZSa0qw1xlySfLIsRdbuGXTQlx
	mq3LcafzwFM2Ndw==
X-Received: by 2002:a05:6a00:2193:b0:8f2:3cc7:2ded with SMTP id d2e1a72fcca58-8f26f646621mr452009b3a.15.1797878394684;
        Mon, 21 Dec 2026 10:39:54 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:54 -0800 (PST)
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
Subject: [PATCH net v4 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:35 -0700
Message-ID: <20261221183927.15351-18-gsmecher@t0.technology>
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
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

