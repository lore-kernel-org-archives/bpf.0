Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533026;
	b=xq+kmwFEJwHLSamSVG6lr/2qhFIAvJi1tN3YOJNpmIXbiNPhYMgH0arLzOi/5rU409IG
	 WWJSjBcjRobvN3Q9EcM5I4flEsSgN8CXhQOgt6QY8VunyXAHRmolS41vaavO4yMREOyIX
	 CaWeCb/yJxFAUoa7hA04s5utaTYHUt0F/Tx6gim2kP8BN2g3+qGs2/Ftz/IADIWgtMl/E
	 tb+zs182s2xwQQivG20vrjV84dvNvukMrRV3LdvPspGv9ivScLSt8vIq3RWqr1gbmeai+
	 BJrhNqgiAXv6wFTplllfHV6KlENJ4jFp8E44bm1dQHCmUak7h8++1rUF3uxazqXzqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
	b=dnr3BdDE3aBdRBIXD9bMmv/x5FWzf9MnL4OFwSAKk19nCiNdTmC+rs0T5g5wOn9DFz1r
	 uuXQUHsVLr7M1LtTzFXCdkfgv8eQeqyjm7nIwoei5QF9N1o7SJZ4HzR67xInh7Lzkz9hz
	 ywZ3MkMnfGCWwbCgnsRepL/LXpTRxa3GLOjjHTkMvmlX7FUVpg5HcwJrzDSJdusYVgcei
	 FeRQdR4WwaYZ4GhPql7Bq0VRX5pkztDpCWHrphjh4osPmqZuD9Sz6/xPipmEunOZeVKly
	 J+MsDywdk5h5gz5DCM6K58urIW1oSdqIxaYgfbkTL90kafBxDniha3lc7pD0f3Nh9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VAlgvQ4I;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFB0606A680
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFB0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VAlgvQ4I
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso595855a91.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533026; x=1798137826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=VAlgvQ4IexyyeQ88LOCgavNr02cISg4SGlNda1BNaWWo0TccGiwWAUNk0ew7fV60It
         AUArrlvd5/kdAkQ7mypd0lZwHuFzjvVCJj/Fnpm+1mbUWAHXzd32sDdPS5nYoHsAUPep
         9dSEHBVbihFamRbZce8lSil79mRlzWH7Pi+NWhsT6qsJe11HzohRwUqgutcI6df7a7i0
         Btr1nDVJWwkmMzswzwb9Ub9hqMsss5Q87aJZtBa+XuN+zb3CVZhn2I3YBPw40M9FsBat
         Ic9YBZH9MxKmwx1PqMrYimU/Mhz8j2umtVwToZAPW+oItSsjJuGJSEmUqapzpS+ddcZq
         BxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=MNOKD/QG6oH8mGBlf1mA/8TEMceZMcVFKcluseagMRJx3/bnehP7CGJGfeYzBpIABE
         an6jA6zvyvQXUhW1oLE8UlFMQpY68MpuYnz4uy+aXDJYcp6wDVXC0jfsA+3xDM9OvPj1
         F7L+48LyuLIviQl4U0K9kVt2DsMb52Rc9fBxItkGhQC/Cylbd+hRh1MX6gae7upYaj2J
         sOuJKFtA5dMqp6DowhnFYtsRm9ukr12dk+UsMjgwF8Nile90HyWsZVO8MWNmEbMv3T/5
         7gHtVltkWPDmGZsSOJnjYCxdFlM40bcurhBmFfJzEWJeFVtqLZtzruRdS7jh2gxEeVKp
         Pp9g==
X-Gm-Message-State: AB4q+uEygTQHMlYwPjc405oYb/bqAwa+U5z4JJgJsPU1rBPFhbYG5OmF
	OmlG3WmxnSPO0UpoCJCO/WrcbWW3wz9xKnh5rQ6AoIEItrK1KjdMx8m9mocL52fZuoA=
X-Gm-Gg: AZFdTZc83AXnNAI5kLQ0o9DW8sjD9IYFeIRgoTKDreVyCylZhLRiekTmjLC6Soy3Mgu
	AOuEqbA7Hws12a94Oc/xP9lblpceLt25aHNZ8nRSCgWTI4QB0AA7VbblxbC6ecG73nOZaOyIIDw
	rSp/khw6N6hmq6KNRPxhJgheVZRiQnCUkjxjXUJ+19ScxMjOuQvEiX0bXOdlRMZa3Ss6cixjXvp
	i2vRybeavjx/xFdJhjYZYpUFsKNJ9+5pzCzo3Yv+62rlJw1ncY/gaUXY84frOcNbmEdLLvQvcjR
	BtCYafQClkB1/kt9E3+O0osn591SG98rsMMzho3BTIovHnlYqLGSZSEV1bX5e2ZvL/lWLcW0Yn2
	ORVdJ4X6K7EQEf7rdNSRAJGhh+EYoLkbVYwcomCJoVc1cJzF6gTlFk/Owht8bKiYrYfs6geEqm7
	dqq9Q4d9vuCAI/nr5GKkLFXg3f0pfYjM7W2kqUU2zVBKDcyTRakBScsBHRWOknD6Ab20c48Nf0k
	pdyy1Pix8+dV72dM3EPWlKAkejl6uu/j4eR+Sv9E826QMH7ZaYscKY0gHS5dsYx9zek/b6CfrfH
	I0qB7EAYFw7bIjrI/KGXxCMeOsOicxvpwEbUgZo9o/K0hV84wSQ1dY2MT6qKJFbItiM/4ZuEPIp
	TVu04BH0ezac=
X-Received: by 2002:a17:90b:4fd2:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b96f59b011mr2803936a91.6.1797533025739;
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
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
Subject: [PATCH net v2 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:22 -0700
Message-ID: <20261217184316.28888-16-gsmecher@t0.technology>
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
index 131df3e09ba1..b6ccb8b9d88d 100644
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

