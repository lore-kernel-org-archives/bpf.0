Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807411;
	b=HyPJX7d2vvzMT/gIL3tx4hc8ytvD5r8SF/pJMNTlV/pXRZY5ykgpyXY0oxFphAp+opnr
	 i8m/l8Mt9hzubChfXpMB04Goi77Kmiq/P/WpXPiekCW2yU1mp7RiIzo+iKey6xAUywvcn
	 UHaFmXt+/eqcPoO+pjl1JdYtXE4PZ2Ie5Ax+Ki6yA0168FZiRFWqjWv15o58EyvDmEPx/
	 x6EiLdHrpnUrLrqzC+3R1z742/GlCzSgQzipUi6izoZnjTQQMydwfy3QVfMoVurZ1ZzpN
	 eEchxr3cGCcNNfWfXjBLzS1Fa3pyju1qkdragYFm2T+xZqBSg+xvFFGlIzsyBvyg/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
	b=ajclUukkiT2EhWHAtG02T+XTLVY6f73U0RY2L9AWAMhq7Gku6mNyAWYncIGjWH0M41qG
	 PdHDpg0/uQenqXQ8eyH5bg5q66tqw2kyJFwdcXdgMlaHBnFa+OvLM59aP8USDZAd3hVyn
	 qX8mUeTQXIZQMcXBebeORSpiiU7R71SnpEcBNLZUxcaoYWgCBByGQhneaDK+gSqk0vw//
	 VDM4S+U60Zzcl/rEGH1A2Ltg4pEfjQIFZi6ELcmOqxxj8m6lyNbDAoG2KV3oapwMZL0z2
	 0R+1kO6M46nsbIlLQIVEDGwKKDvJRh6jfHslhyRun5S7xAfLBHu71Y0ztFoKTrR3Rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aUfwwX6;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC1E606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aUfwwX6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf160dso398491c88.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807410; x=1797412210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
        b=0aUfwwX655yEClcdLZFf+M+EcIapQc4gAk4yVMBLNyC5y3NW8ce0Mh30/uhshD6tO1
         NVO03Jf5I6Hd2immhIJXa/ImORMiRkR3/oFI/QPGE6A5koQjUjF0uyxBARTDeHv1cp2Q
         24jq+8JzK7daxLx+dm5UWvX7y/5KFD0xbcRpJSjr3xLkARpB1VssN7Y4J6tLGa0hobkf
         L2qdGnymLwrp3/jrTs+pF+xLJZYjRnzVXFLC7b5o6pW+KqXiGwKihbDuohewuV+w7+8y
         tIJLmAi0pdnfSE1yl+/UbMogaRUex9XKgwnU7OdtGy7dc09WZ6gJUaqzMFPVc5KNydz4
         kn/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807410; x=1797412210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
        b=NuPu4i6tih7aVMSu22eKMXkQqXfQ34tWtJaRzgEzGz00mZAJ1MUs+jkF3zxlXgCqpz
         LI5o2jxgsssDHn28QCrptRTz8JAIl/GhqLO3wzGytcvOh7gC0rwK37am33m4ZT2J/MR0
         4P1lM8OcgSyRcOuok3RwDGnVrqSdXfs4EV8DIEFY1HdeW/BI47N5W4tyG1F0wyLCqdK2
         iw8PfWI2r1pFXKyfH0LjseWHZP17ple7lFCPN6QIvtXYd763f0lfLMpMit+kYgQclLaB
         b03Tfp7+UgwE4C8HANfS5msksN+wsebIf+rCCjC1raC0mYRzyKfAtJnOgN5enCcnKSOk
         IKoQ==
X-Forwarded-Encrypted: i=1; AL+hErFBVlPO6XW4uz5SZ2FjcLRtS5SG6KphayzHB1UlBq8NzpLpc2bJ2w0o7m/A1yzMwaqZ7Ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZHwtPae9n26NnQzNWWpgOQoWcaZvr3RB2ZrZwvNgNR+3oIt6f
	cZLosRETRwKpe/WRjmrxy9P3dXegIERH/G+5AjGXOR2pt6Qis1A778VE
X-Gm-Gg: AZFdTZecFfkjNYOrUAODDYLLi+3rCXC6sHWBL3hinMB8lf6eAW4a+N0D87CJ9AAtMpY
	70HwNol5hSNgSGdeIPhhh5kggVQKvfUOvS9SSuaAvfceCMENIwVJk8SOQGsdlxs3Ye5/FTTzeoa
	8ggJug/UgaJPB2IvnIu75zEO6Gh2DcWPYpZhHAnH5iUMZYO1dM6E/GOwh1O5qJIpHqgSxSXQ7dO
	5H5PCkgFq/fCfjjS8UPvNKm0XRGgN/5m4gh6WnChVx+5KQ6dHFzsEiIJ9oRZKkCa42qVOPvCRVF
	7oqSvehEC4ho1qnhdY58ruq3kUBsOrexY5+3dmbvtsvjWSvfFvwUlUXbwy2JDWmibIPqI+wegCJ
	gFh3OuTRkv5qM6xYF7aZN7lOAEYU8xpWFC+WRF/VC5zfNJ1ZqOWN/yuFmTRFI1uokVZY+Yx/Mfx
	zcwQS8IKYfM8akjUWQrH9rzRbhCMlwfsLyVZoYvrN+Yo1v6PRw9dNH5rgcb9AiOUXMAleSpM2Ez
	GIBIzh69syUqhwr5ykpX3bUN5SqY9ROj92jC1zfZDfvkYZYjQZhBKklHLLTe3H5r9ARIEPnnfiN
	Y5PZrfEi+69lJBC/fZZNX64qr7tsBsPbKpjc/ERn+qvWFXiT7Cq0AS+nR/f1AKLZWiUTEFKZeH7
	obDaq3/lExYWwRxHKMxj2UNoLfBH5HOlMxSV+dSPeKqeaj3szJIRrDqRe2+QL1a7cX9jagw2/2z
	w+Y9sLgResYZ1ZTev8ar4=
X-Received: by 2002:a05:701b:250e:b0:1b5:c931:c2e with SMTP id a92af1059eb24-1b5fe82cf48mr1671752c88.17.1796807409997;
        Wed, 09 Dec 2026 01:10:09 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:09 -0800 (PST)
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
Subject: [PATCH net-next 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Wed,  9 Dec 2026 17:09:32 +0800
Message-ID: <20261209090933.58563-8-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

