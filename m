Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878393;
	b=tOPkUhZctnDODk9TWQc2QItF12Y/RUGOcwPSSBlm7eBfu2SEB7pBCaz2gCfM/ezC6pzX
	 Ea2UBBJXphVCvO9+LGDeji7kc+im50sIaFt/ej72ZhUDyd4kYI7IPRcb5fIynxvCx+Owj
	 mH2+BoR+Bk2tthctgnsd7nTMrHp5jUc0cDXWQ5swX6caNY7cZo/xJpD97EwHICF3cVDEZ
	 Yw5OHFaTilF1UZglR+XuItznrDhWfiiUpznwdhX7YrOjgim0TlV/4ou3MO1wffYEuKXer
	 TRn5k3zVdywPqK1KSgSZdysQjqtchWKlJ4tPaeJcH4bDfc8Q33iBwE9uoCMKVY8ddEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=Cj01DBktgo45Pkc4l0iGM83ku/g3cPR1FRnOPWYcs5LWIUJn2fCji24gTCDFyaVaZvsH
	 O7ED4Dtq9zO5whw2VN9wkm5FvgK/zJ0OwrW7REgcx3ybqIR5ANmiwdx5xORTLvqzbAX05
	 2+ZcmjYHvrApeMVWThhnfcEkssb8lyeHjlxBRD7qcHr5zXoe5DEIHHygSERvg4rKmzCEP
	 hA6iuFWj1Dffm1uq0LyWzec3RzpY+UOfrov4Ss1B5dDbgZHVJ//pnOaYgE3pTh7HM0rlk
	 ql0oHrt2YAWkORR9qbIv16bHHu2WD+9ueVWdjnbDAfMJI8CRF6fvl40vpBQ36CTUEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OtaintvZ;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9F560839CB
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9F560839CB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OtaintvZ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so25416b3a.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878392; x=1798483192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=OtaintvZKNpER7JgEfckdJ/BfUNT5gUrJGlXgU2ajdylDDWmLoYlmBajxyfQxHF//k
         Pt95AYJCBpYZe9jLyWoCHyKdeL4RE9owBl34NGdBlnRBrDtfxAnWcWfHE3NfqlKy4NB6
         3GZbEGQ3p3SdxNFQ1wQTvNsvZFpqCIpivBCgbeYVA0h/KksRrcr0AyWzQzKPSbkIEUv6
         HvxcwehFDNNRd82e1Ogaz52yCd2yErXX0gduM0ffQ1Vuvdxw4JmxOpmB+vv9s3MQSuJR
         SN/L5z/+Gll3SvRV/esBjvFbe5YnBxCmO1+Pe/mVlrlKPZwYBAStQTkBhs+I+TLtMpxE
         u7vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878392; x=1798483192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=1DbzYOXhfOR3xw+lfMOlvAx9z+pVBNcjYMLPtXROm4u35jA8I+YYxMjYqYxWLQhxXd
         1dNOQDaYyNJOVC1s+aR/plTVB8yz3u0hkXa8zYl8fV1t8uiGZQsTpRtwPT3/KJ3g/4IW
         YmBxX//jl69g3zenxqPYzLcDOe3m/UgrBozacMKKWc2Fx0ylrlTcJARXxiQeDKnOcywk
         Fefv2fyDHZ7JlQOKoF8VIBH9SQY9b3JGSqV4EDacRTcqvh+9gV+4J7a8Ub2XYuaY8+S8
         rtvM5kIsYydgEagMawEygHsh5KMo/YM9s5UIcXlhsH8uC000R+x8LHUcmInNLcXaEaMT
         KEJQ==
X-Gm-Message-State: AB4q+uFSdbC2JIEV3sK5M+JOINK3kI591f/F0oISC63QqhmRWlOCj53X
	IfX+bYM03ZlO88cEmK4pCx+TnJbVOUqW4eg1QhuGqDyy6K6a/FPzcuj7ytUMBv933gA=
X-Gm-Gg: AZFdTZfZ5a0bGSQOu5OWwXr90qktVKfzpa6ZC8gTMtC/X4wDRhkstOxk3jjUmhNmpC+
	Z/mbY+8mDNz7PHyBhgyN+c8HRIjM3DRscIPlZhURyzE/pJEvaKXU/tQHUrfi3u0lFKbgT8l7DFK
	eUTbtnPPZBNqbtibCw/UzzzdB246lolY3IZqoSimbc+g8i9i5GtzQDaehATcA+jQ95d8lr3skdJ
	VBa5pGpG70t5E1XfMZVrtpY6cErW757OX9jeXNY89xGZVwAaRHww//WKHFboM8zu6dN00nyhT4R
	WXz4mk6pT96x3KBzZdZ1lgeycsJFRzmG/gIXfLVoBOgZnd/xZNOC/YjJwr58qdAJHd2Gg47NTgY
	ADB9o7HQoLMDIIoScf0I4cTRhVS7satIRKbLTuG3VwXfn91SUs+EUaPxHlLQ3ckZf51olKO+h/Z
	dLaCnAFRCXTaPhXH1FXCZHNXlxF+Z225yasfTKM5H6P4Mys4wp+AwWRu0DJyDHuPnF3g+pQi8AP
	oX8dBVLQaesbNE4qNLbAsRucD2YPXfJGo1Kr4zWDWcQuc5pHfvoPTjztnhTaXzV+FvK9KGdv8cs
	Y8iWqb2RnGibDbZ1HAkL/28w+14G+3P6f/lVkFfPbfyIBaX9cuksX4Ii0kaTNs95SCXTAmIOI1a
	G4Zu4orkRil6yP2pvsUqfU6VqW1HU5ecL/5dc
X-Received: by 2002:a05:6a00:348d:b0:8f2:3c99:cc7a with SMTP id d2e1a72fcca58-8f2460c9eadmr6725385b3a.12.1797878391777;
        Mon, 21 Dec 2026 10:39:51 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:51 -0800 (PST)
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
Subject: [PATCH net v4 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:33 -0700
Message-ID: <20261221183927.15351-16-gsmecher@t0.technology>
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

