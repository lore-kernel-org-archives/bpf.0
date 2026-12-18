Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625807;
	b=1v8RM0QIbrQm3qjf+ybQnS/ia54I+8rM9pZ5mWZW2bYMWBg13opYirk95AzblZ11gpZr
	 Py2l18AQWLtqlMCXBRD0p9tgNNxvF+8KSNvyuaXmEyz6P6KNpYx888+ru1tX+0bGHSAV8
	 k5Gr11dgizaIYVtEJGy+sLIGTjt2m8XfXqa0yFAUn0DtSjC2KgRDF1cIuZA7rg/oGlw1Q
	 DWX+6+hp/7rD8mhtAI4P0kZeQ/tdZQ5mJ3K/6M5/HRqonM9y9s0OhWA/b44CDsppgAKEA
	 n6XY1GiZ3aOzOGeHZCctfD/Omx7atyHcf5ypAq6m9WrC/g4xLQWMCCjEW3p1rJlRBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=hPVtygrSLNolzGaegNoEYkUNvmwUEBx43jCTvYi/igztekO23UfkX4oSk+BffLMiXeS+
	 +G/LMZiRicnE7alm6VRwOOym0hsBx63C7usMN37J4NmBotTCqjtAT+JDxB5L/gbT9Ot4E
	 yTFg77lrjcY2cdGrwQ5izvRMMSwdy1QqwBR5m8YfnpQjMFvR5+uOEiAYaQWAsgwk/JJHr
	 oJqg/bpZZB037o6/LnvvmKs8RxCBeHIe6bveb+UohJR+kjgaWPRdbSboE8+23OUQFBhe/
	 MPP0z5QPedxO96J3uA6vCf1lfnf+blqNsQ9dJLY1aKpvU9yPM+AZOiH9S9wo1DfN+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=K7XUH9wM;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637FE606A68B
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637FE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=K7XUH9wM
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47a869962so10137165ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625806; x=1798230606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=K7XUH9wMhAsLgDIxB9tJxLONdYxlOwrZHu8sofwRdHuPcVhUWchihSONXwtMzKGGDW
         NGghF6LAIsnM10xGD7EJIlssh2Dzhbdf6j8RMc5W8jojl2Ef3hLKoULbGaBZKlUsuTUi
         FXs1cVC34HqLImf/WC7NS+BtZ6+ydhJ1pNEDvmAWX0CBBufowhsn4iZYhBa/FCIiGkDP
         lvYvNyMT1OKbWUifm8r+XjrO0Kn37XYSPYalKkXDQ+BFxkCuj7TRfOd08Lw3ItdJnadY
         cxSG4iy84zx5CkF8PbHrIC4Cj5abwj3HeUL8vKYBYbcJmW76Iy77QZO6G2ZULXSXfXm/
         Jx1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625807; x=1798230607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=CjzNnSgTalCb/17/kWff0E6HqczgqwJxM60c5oWLzjKIMn129vWACVMQiVwXAAvubD
         4088hzbn/ykPIvAbldJIdZ0e8n6EjfCu/ovpQ7/CATXNbyrUVjpsvVVs8mBHsMzHyG/K
         GRXBPV4Uz2srFSRMQ/kOzCMCLBOsSjchit40C9LARSj5wIrcmJdi2suitEcZq785KWfM
         V2mjULct1XQdkaFIjfRM3vNIebJS4COKWsDsBpQXcNDq+HghUNxBvRWrVwhdZeg4rFb3
         uYymbniDnfbfwiVX9/XzXPRFaxxqlQkDww3pGIKvAtPDDiB5wNE26soGtkB+sAZW2wOF
         sMKw==
X-Gm-Message-State: AB4q+uE0inyPZcGJUmdpupd0Boe4xv5j4SAngEZSiekakY9U4QQkxBsZ
	N3ksxcHDmg90SSt87j/Lkwe2UXoeIx6yJcXALvhSFFAVtB5cr7+VNqkDzg4xzbjE0jU=
X-Gm-Gg: AZFdTZcnkRoJLRPRjKITi7f3nEhSH2mIgNAsas9eVGEx0X5LXnSvQTxqDTy/OAg38Gk
	I3TnxkaN7uleMwUoj2TCDXHpe23sBP8NCv1Q4kdMnoB3Jvqne6mKH1pC1a9dkmckK9x7vFoNcdq
	J+2TWL8X2cVB3QQWjy/vF48DagayvWIqnNBnon1fEtYLbwdOO/t/66YfUa955noZcobdz5EvdLM
	s5ZS+BJc2B4/pVwI9eVjyskMxCCoSrpswnavb1iIJxGEdoC8A+VPoCXLr2iKI+iRlCmCduiCwr5
	6XabhpJuUo/Z/t5yBrKntvSYrw6mShw0+IriuBTGF1vu7sFzaEPQbXb0fkYV9Iq8OEICT2nlLG9
	GzDzwAUcDWodLEKWpWmn6JYmYREQGw41T7mA+CeJWPwX4YRlzF6gM9h9ay3fScmk0IUn+0SOIES
	d8S8To2M+gcrwKEb30ZPJdlStDO9Xgdj2osAYEGQiZfvZr6gm5alYlhK+USOHGj4TB01cUb3Xh0
	CBCLO6mx8+zY1lKbXulVbUFHOUcBVYI//mgttxur0UpE8IR0goARKWR+G0wzxF1Lqab6v52bvtj
	5fy+YgHO5Pwg66JKeKBcDlED17HmYyNcJ/9u7AH4wiUVhQ3NlV4zJCV4JXqbO5bYHAdqEBYWy0z
	0JwRiH2CATWJX8g==
X-Received: by 2002:a17:903:38c3:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f54901dd6fmr55171795ad.33.1797625806600;
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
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
Subject: [PATCH net v3 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:59 -0700
Message-ID: <20261218202953.3275-16-gsmecher@t0.technology>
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
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba14..b6ccb8b9d88da 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

