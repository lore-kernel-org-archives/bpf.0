Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946522;
	b=vouwWR4Ta3zPOVd1UDet53GqOaZfxRCsEtGuAXsdE7OVb9TfR7XYINSnz2PwIw9qxTXA
	 QhDgFd3+4kzI1vNCCTBnfh5ln91YHrseHXpv3UlsKLM02vHVXI8gkj3uYuzJEeL39OcCt
	 hX/+4EOV12GMnMZCaqlFu4vejRTSVIhMjEgYeaTe9/1AxxiT577eU0tkwc9BJbTrGQDSc
	 gSGIfSC0LebXo2U2QcXXrvbIFRPa/JgLNRiTqnnugD7tupYOaPnudVwsXjWWdMfb+nxa2
	 ONf/lIMEZYjQ11tceSTVEEmSNwmE/33a/kprJ7KfrAyRG9VZRo9Bt6uXslc9TFDmUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
	b=GwZggPaDmFAA6fySM5xRcV/vLnB8luq+MAZk3tcV8gj0YBzIQIEOGVBZa0luZoYKXatl
	 OS5i+7X/EyGrom8j8vRfJa1pNUGZnyUdl2jRkMdl1ez3FNtBpyZfF/+YClZEFFnNBkcx9
	 ipWTRjyiaPHsmdDHeB8LoweqdxZ3oOPzZ/RCE1Q0XonoalCprZrJtyig/j2l+7nbiTv/j
	 ITUlZC4+zRSIxbni7g++2I8WZsd+blRrfXIxRkGp63F9jugQEIvLsoL/l3vOuoz4VjLan
	 3CU+KfKgWG64Z4UUSzc7nUA3NXwsbPstqVa/qXEV9chBSZabXoFzmyQKO/XXRBEhyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJk7zfgQ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21D8606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJk7zfgQ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso2003245ad.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946521; x=1797551321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
        b=fJk7zfgQQlSX2KuwaK/gZVh/w5nuXn8WDET1PYmmGwORTlFTceDJXvNir3rahRcJQ1
         6Mfw/ZI05l9x1USG1fc/z1YgZJBRBwFehQRee/ieH24+WzNsFx5uLgCx/M+WjCxj2TEX
         EY6ueg0fXtY9w7FBQocJezn3q3sF+91Fdib/bqWN/D9wFy3xPqtTKf35qxsFIfipzfc/
         WgfyVI7XQ4fJ5rkKS4W07hK0qyOOeerFC/E06YDRBupI7NA4dqV/AJ/ScqAbGVVlvVaj
         ZHJrvl8PgA8oDCaPsj17lU1jnKyLEAe2vsgufl8e9CCVJIOm5qDenPxDSt25LBDLqvsy
         NNkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946521; x=1797551321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
        b=v6p4gwUtS+CiorC+WzSQ+68tIq5MZrUsadnEAeKWPqHyINX/nn0YU3TxSmsUV4FjAj
         tj950Bva6pbL9QXdMC2QjlYbJs7VanZd3OZ9ZvP8Yb4NgZTvO4Ld9K/7CTSZZPL6W3cZ
         prmkZpFR7gtdMAtIyAi0cedO7bIbeP7pofAzFrsGhQ2/9Nt4t9YnFlW8l9DPXvO8IHy0
         xZoXZ0vnDjjom5vqHBUAf3zcgoZT6YkA8U8MvmxNQCPucDBR7Jhx5eGcT196C1aFw3y6
         ZRCPgI3tOQKp+qWYZxuQap+djsl2K+QS9H1FKzOGPnZjcgnK0aIPiwQledArm7k2kH0t
         GTSA==
X-Forwarded-Encrypted: i=1; AL+hErFFAomu2E42uRaD09m4YFaDSWCiC/72D2KvtE6UYnMRb1Co9j0eWgNMYd+VlwtOarxZJCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+zv29S2sDOKUc3oFyD9UJ0epWPzhpE8ljJdvrsdSrIJOX4kfE
	8pZbEXsYDLBcQlUMA+IE1puglXZXDpzgJ/8laQcr+eSYtLr7/mCm4ZUy
X-Gm-Gg: AZFdTZePMEFlSXFELpTbYlEKbBwG/nhxVpZ+1IH4GBLONeBXzs1AGwalnQurCQ/65d1
	P0kDnLLV6HdY2tBWJBt60ZdyqzbOFbHaDiPJFr0CH5Mu8WuwOz5PVkjtL925sAD+n1C+m0Dz93e
	5dOdC7BansHq9/1Hw7FuWhVOc6zFRfHhr2WATEYog7nXTCJaDMyhc1QoL0GAc6odD3OmibTI9hA
	5Z968CpHFC8V7OgeO0XPyB8wRIxAB0EHzD5elAW79yRvn/bMw+B1h/B/HGDF95g9EE4/lMO9MQH
	TNyQQmAe+Q5nZASynSx44+ns92g1QU1LSlKdL/xOoCSUu7lrp7++Ujk+yjaazHyRv+iLXBAlOKx
	XkkoidbmeuL7TwbS3hWKvgxWioCX7YrmZn9C++ystAGCXFCLwIy3WQI01MUrCy6HZM2c2sr/EoY
	p8hNbziyOciMaHlv2UpzlrZb3neAoDiik9k0111/gqyTw3Xl1PD6fKScTnjEOKZvzJjdmohYsCo
	6lUVAP6H00/pjBoHdAVOKd47qhRTCYVwrKFZgpEdaVW7MZJhqznkCs5I23n45MUz7/FhAzfd7k9
	yxWiDpf5cQqkPnaVw77JwfC3KjnQH9iOTHuT9CVhZ3WJxY6J6xcg6UUUSU5HhXr+H9/mtB3xC6C
	GqSmqClRWmW60qyZy+6BgzViA2vqq6d8K1uDWePTgecmCikzRjld+oWTWfWE+
X-Received: by 2002:a17:902:ce11:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f47b7e1b17mr8581475ad.20.1796946521406;
        Thu, 10 Dec 2026 15:48:41 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:40 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next v2 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Fri, 11 Dec 2026 07:47:42 +0800
Message-ID: <20261210234743.71506-8-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In copy mode the skb destructor takes cq_prod_lock for every completed
packet.  Which CPU runs it is up to the driver: drivers that
skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
without napi_tx, run it right in the sendmsg() thread; virtio_net with
napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
rq NAPI; veth runs it when the peer consumes the skb, in a softirq
scheduled on the sending CPU. In none of these cases is it tied to
the Rx softirq of the bound queue.

The Rx softirq takes rx_lock and updates the free list for every
received packet, so the two must not share a line.  Nor can
cq_prod_lock join the zero-copy NAPI writers, next to
cached_need_wakeup which sendmsg() reads on every call.

Give it a ____cacheline_aligned_in_smp line of its own.  It is not
made a group: there is nothing to group it with and no size to assert.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index a05ee71edb5d..5e0dd5992209 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -99,6 +99,12 @@ struct xsk_buff_pool {
 	u8 cached_need_wakeup;
 	__cacheline_group_end_aligned(xsk_pool_write_txrx);
 
+	/* Mutual exclusion of the completion ring in the SKB mode.
+	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
+	 * destructor callback.
+	 */
+	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -106,11 +112,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	/* Mutual exclusion of the completion ring in the SKB mode.
-	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
-	 * destructor callback.
-	 */
-	spinlock_t cq_prod_lock;
 	struct xdp_buff_xsk *free_heads[];
 };
 
-- 
2.43.7

