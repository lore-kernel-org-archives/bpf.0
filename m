Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878397;
	b=p6ie65OWNzim1zl1riZBbYfZ29H4+DfEhfABIgjaaphnnH+qvhTA0ttFFxwgeDrkYiWr
	 vR8W4QThlF1DG5YbX4gA94hOysDT4z2OcUcnzB5rp9MsBrqVFGiNI8SKgXLbs7MCpUeTa
	 s3GDSHmC0tJsguEnu5ucwLuIJg8WL5n6uVBbV+owSvbAddeh52enqeeVs/rJ5rvvNAgPx
	 OZZ6NEwKL4ncf6OpkAL6WiGLUk4Q29Qtqruht91fLHx2flx/RrcOYC42DKEK2NwOLNWWf
	 7fgztu4hZEE2ryLF9YGk3/QIyyB2UIf5bQuZ9X+i71pZInX8bV15qmeF1Y4123Uc9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
	b=T1ukB6xgbc9Z6WOTEUfCaTtzGwEeMr4K9pWVqvfRpH64nTk3wTYJ9jntk0t2fQTzMMQk
	 UxnPr4DE3caEjVxpdj6ap5npzUkUIkcYq4LHCWzDm1Kv3xzwpj7TjqEmXnG2s8oD18VP5
	 ae2UFt3gAhS9UOQls7+Z0qdqUS3zxtgP4amW/3IJfD37NC5BW3nV94luXTkHrqDxyShPI
	 Dt/oTwgjmNhSp3FNklgD7k1qlhdNU9xjosPhfdIrah2+wKHggKOOGUrcSiQH0oK7fRJ69
	 wt8t67txhv2jFy5rgyTLkxKoYmSYxJ1kQq9XJ71Do7syoXuBVAo6WBlq5y803a+ADPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Y3sFitku;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FEB60839FA
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FEB60839FA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Y3sFitku
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so19163b3a.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878396; x=1798483196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
        b=Y3sFitku+I8PzhixcsP/q3VyZXKpvEsaFmlySb+AwWMXEQjHLlXeY5p87Wf0x2CJMC
         RUu2xoZttgDf71spfnhEYAfY39sG8GqGBff7AJ6Hh0IGXX0OJ8k+naC+4lZquFIKhtDn
         XQAigNQ9HPJuZk+nwXMIbzIrsg64SW1vHFrPMNNo0LwV34gXFq/rdfKK+0gXO5JRsCgP
         x/zC8FmAcFnZaQnL6IMM7SeDkJpV8nq24FG7EGI1UzjABpz/NGbI9VtJyxtcUEGAsC7M
         m0nCBEDpTg3evA59XygSWbrBDkFz1NgqeGcj3OiamxyfSXgV4VDJ/n5yZ3RdVJAfuabg
         IvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878396; x=1798483196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
        b=xtpwikDKXX/Xfd8sGyU2FbyRK5D8DW0BQ+GbaFpu9u/mwCGcYLLinfavrsZkR8UZCr
         ZK7hf0tpkyC+qTyRokrFFn5Y3Awvft7RXUf2uZaKgCbgOyrVL4Ks7WYgLZt3GIvJmB9o
         CpGB4P3McuMksCW1sprm9I3BTHG+MrHfnRKjiOBINVRXcvVBZnLO7af3Ch25Otx4gZaa
         GWEJzS+NWcFeVcZWOQYOAVYl2m+ZCok4FKENjp3IDGWIdBQPNBYfEFYtRGdyiTIujWiD
         hX8mft5rikEWrDrUMBpUZ23c5d9fHKJQ4JRg8VnKJUi9uGn6SiKon6n2F7TolR5THOHv
         3lmw==
X-Gm-Message-State: AB4q+uHf+VeDnxwHPEOuKM0j/K2gM3fHsgkvJ7LJvmikWdtkgoRuZOYY
	fWp+5Sc6NBay8fmxL+PLzTVlfvGh3lBdbTHHzOaRFMxjgfqlcytb7Iaqk90SxDuUqqs=
X-Gm-Gg: AZFdTZeKLlyD/yRl/5NXE4U2Z3Jqi71jcipe41NjaH/98Sbu5M8W1RDkDgCMvAsCtzU
	OO/Dmb5lLvEca8eJCViG032Baf8zDGwCJKaWLXjJMY+2tOFAS9pIGr2Bu5O0XDfmQWTTXWu7u4U
	FIfKkjWNffLMj8ul9o9X/NFR6rsGT7pqSo5doYUSoTNYm8Kz8drc31tvr3KNgATMzhvt3nA19F3
	FLkB0Goqfp2Ze2jdq1CYnL+vThvjm4fTI6+TzhVwVoFQ6Vu7A8Q9NTChWB9AgHzEY+gWf/3Vihb
	AOFVmgbZKpsV1Izrpt7WU2QSBJBBQwHNx5sRKPPLoYTqG3xZe/SYJJqWeEvGLRznW5Vk1HjdkHM
	gXkQjw50J/AZP4olXM94D8Fh56zZworPb/9n6z+d6eZl7Uh+zL2b5+mgvm9EzBci1n9CFbMkuDk
	Oxp42i3qZ1F5pRQSoyB/I+bycb92+2OQvtkMT8I0e4Q5uDR7qnIF9hfdShNLfIl19avh1u+0usI
	wMtI5q2m4uOJrcPVhHHku4kuYL0vDZGfXWXkEn6Sudy0rwTssHE4JVSkQMDCwWhhcjv4aTnlI3r
	OLII1bScuOIJI15w/eSjH4Ww8q3oTowb7nEGzuRUTYCyC0iF4RSpwWp+Fx1MR2jB45F6r2cPUvu
	DGFwpkV49Lv7Nuw==
X-Received: by 2002:a05:6a00:a21d:b0:8f2:23d7:2cd3 with SMTP id d2e1a72fcca58-8f26fc4c9bamr505114b3a.41.1797878396178;
        Mon, 21 Dec 2026 10:39:56 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:55 -0800 (PST)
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
Subject: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:36 -0700
Message-ID: <20261221183927.15351-19-gsmecher@t0.technology>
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b1..b1ecdcd5d8227 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -801,7 +801,8 @@ EXPORT_SYMBOL_GPL(emac_xmit_xdp_frame);
  *
  * Return: XDP state
  */
-static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len)
+static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len,
+			bool is_zc)
 {
 	struct net_device *ndev = emac->ndev;
 	struct netdev_queue *netif_txq;
@@ -833,6 +834,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (is_zc)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
@@ -993,7 +997,7 @@ static int emac_rx_packet_zc(struct prueth_emac *emac, u32 flow_id,
 		xsk_buff_dma_sync_for_cpu(xdp);
 
 		if (prueth_xdp_is_enabled(emac)) {
-			ret = emac_run_xdp(emac, xdp, &pkt_len);
+			ret = emac_run_xdp(emac, xdp, &pkt_len, true);
 			switch (ret) {
 			case ICSSG_XDP_PASS:
 				/* prepare skb and send to n/w stack */
@@ -1096,7 +1100,7 @@ static int emac_rx_packet(struct prueth_emac *emac, u32 flow_id, u32 *xdp_state)
 		xdp_init_buff(&xdp, PAGE_SIZE, &rx_chn->xdp_rxq);
 		xdp_prepare_buff(&xdp, pa, PRUETH_HEADROOM, pkt_len, false);
 
-		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len);
+		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len, false);
 		if (*xdp_state == ICSSG_XDP_CONSUMED) {
 			page_pool_recycle_direct(pool, page);
 			goto requeue;
-- 
2.47.3

