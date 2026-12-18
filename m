Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560216;
	b=EZrUsNyxnUQaRJnrLpAPWRU49htKMiTyCD4VlKkWDi58tacOJJC6iexJ86cfN1+Gc8hv
	 APEa1x8Uv6K14bN5LJHiODtF81fvhGV0YIP6w1Ep3+ZPH9/Y787WospfpqobkcuKofVZn
	 gTDrzUZEJMKh7D7rP/qEbwhPZG6eWX2d/DxtACKSxLpYxvZ9N8flJJqGIRsaRWu7aw3m/
	 L3wWnbOhwxDn/qaQkZ/zTxSQsfRhFKL0MWwTurHL499Mi8p8y3wbz2s7QsZDeAl/Wo3dM
	 qUk22aoz+tT8gQ8yWYBRy3CZekbvoCl7g3UZPTN9RX+8FVPFgXuiR9mOg+gGrRvnRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
	b=Wlixuuky2TCAtdlKjHYH9eSa9tS2b//rMsQC345Ir5/TvrHNUTM9PUPl61W9OMklsZTT
	 b/jZGb47yL9TTDKqbyVfp3OcNGp/vJtrukYc7d0EwPVYo1xylk7/fkQa5rvyTMwM3f8MC
	 ULrTVPYkEDZYSFzZ84FjEK4ztGrNqFnIy34dH68Z8S5XOnI0evjDAJflJaoCCZLBhuGlR
	 PJ4xCHYDfROw+TCwzo2xth5a517ts5SuaIX8gnTdILEuevp7XE40WhTOoqeI8XFYUeShL
	 ukKm2ppDg9x64sb5K9qUnuC9Vgjjwh6oDQt+GYaSoU6reRZPDkg/DnjEuZK4nqxfWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuo74HLq;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BF7606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuo74HLq
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so1954380c88.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560215; x=1798165015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
        b=fuo74HLqP+87nbC2ML057GzltS0UKNXQZSE46aLgQNkYOQSC4KzM8sQTeFnSV9j3H8
         VYK/W7NdkojIzqzf/VbNxa+cEhlfIn+jlfSbhpOVJGJlLbxjYF0H4kJGsCKwGjn+oFB7
         V03057NMA00PAFT9QlO83HmwXOsToVqjZFZfqGyBZgcTuNt0fgq2Q9w/rMDguV29+71K
         C9yg0GFSJQSgFz1v86kCGUtj9y+zFNS7PNCsGF5f2FF70FDGUt9WyTI0mVwi+sCIYSvB
         21vWjHGHbuG8ITBaAvaUIunaew7Pq36HKxdLYWt+Yn9BscuogbsOdqrdb1ob2LbkekN3
         2lUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560215; x=1798165015;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HSXqJDWF3NT2BY9VYNaoYz1f5HJx/2WIOl1YyYkrDo=;
        b=R6kJemcs+MhHXCjyV02PclCni19DIcI2ch1KoW+uUHrAa8Z1tvs2JYZnNQ7uf4Vxk5
         jkeDXrXI3pSYFXN8jE5TEy2Y/qDYOb1ZHtMwKN7sM00f6NXDoJr+LSqc4YeaXyW8k2jt
         8/gY502rT0syDPoM3jlZ5Tu8wkWGhl66Oa4sWzeD0mJokwXEyilLeKKBJOi+dkwT8T6b
         ge3/9lwFsG+GAleeXG8cROlRIAwq4lNQEen3DYEs5+QOo2u2sX+wm33eM6rhftAIUcB6
         ItsLiY12HrMP3y87OBRCJFBAnKdudA/5wJ/gQL7kHwUg6ENlnuqCtlC1EROV0r30UZWQ
         +sMg==
X-Forwarded-Encrypted: i=1; AL+hErFK0Sm4yw6Q/DU+jc5L8/hMyrPvEuZ5+oZ+AwgAymhX+oDIUQIhsSrGR+px0fY2rQqYFnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPLPBlGL+0+Q2E5Yce6Z1y+z7qwww7LT+E1zII+vi21yEgjlkH
	Y9vvyW8ygaHAS7t064CAqZtS1vQu+l0hOPYgmuP24V/c0yrxh96SjJ5q
X-Gm-Gg: AZFdTZeMgMddU0PwPVv0ESDZ8t6/LS6t07zC5inmJdlA7eGIIcFqHVxfDOMQ5FSgVYm
	Pz5UA9PpvBe78D0qgrYvx4eGVkSF77XETM+7CIkFqM4PxvucE0BaXRQOzCztQXfTdMZOFiwkXTH
	Z8H4uvgkcP40/9ynkhiRlwFOtzqzJFKMZfqMhVv3eV7AkAaapDLhRe/FdMeZTHXFvSgPJVEYU5W
	3JTjC2Nrzo9sOQqUWcrFuTrEhez95+HZ3FHDibAAGJmrv9aXz6/MrI4y2IgHegDxYjVDnqUCg3r
	+60Y2RYjgbg2E8LjEtt+34gAkVUaWPq4Rtard7D5Vxcr0QZzwQvlg/NRR/GFsdV+bGBcWrBxE/D
	IggL73XQWIYKSdhSPUT7SNrmRBRjuG90TguAr+nuYZoD9uKsiDIYPS2NtGROx9uetmoyAN74gzc
	SpdMdBKYfyZeVlHM+ZlC+HZ4SksOKFq8e8L4UqIbc8CwKOM2I8g6P5vILgGujfCOSVEMHvz6DNh
	06nBaGAIwwgvDfJodngH8e1btL13ZQvtaFbHTHJS1m0c6afNYAZMqIcIxSSZdElRQn+C2N08lTP
	cGWtiQWKNOE6NuEMzsrW36L8Jr2Ce/d7Z50HYgFIxodq6TPWzNeFH0vzi6evBTTJe13rOoE7p3m
	4NCpeuPZ64Ljs+5y4tvC59nlw54S00bFtjL/sJedk3fB973s7EkneDTuM3al6cf4Wp8jpneHib9
	NLWFGXILEW2kxIk65RQA==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1bc0b6773d6mr3766620c88.19.1797560214648;
        Thu, 17 Dec 2026 18:16:54 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:16:54 -0800 (PST)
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
Subject: [PATCH net-next v3 0/8] xsk: reorganize struct xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:37 +0800
Message-ID: <20261218021645.7963-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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

struct xsk_buff_pool is shared by the application thread calling
sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
processing, but its members are laid out in the order they were added.
As a result, read-mostly geometry fields that every packet needs sit
on the same cache line as fields that the other CPU writes.

The worst case is cq_prod_lock. In copy mode the skb destructor on the
NAPI CPU takes it for every completed packet, while the sending CPU
reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
64 bytes in xp_raw_get_data() and __xsk_generic_xmit().

perf c2c on net-next shows this line as the hottest shared line of
the whole xdpsock txonly -S run:

  cache line            : xsk_buff_pool bytes 256-319
  local HITM            : 2476 (15.9% of all local HITM)
  loads (sending CPU)   : +0x27 unaligned     69.2%
                          +0x28 tx_sw_csum    28.0%
                          +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
                          +0x30 addrs, +0x08 chunk_size   <3%
  stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%

With the application thread on the other NUMA node the same line shows
1394 remote HITM at roughly 380 cycles each.

After the series the pool no longer appears in the perf c2c HITM table
in either mode: the cq_prod_lock line is only touched by the NAPI CPU
and the read-mostly lines are only read.

This series is derived from the previous work[1] that was discovered
when implementing batch xmit. The whole idea was originally from tcp[2]
which is beneficial for different workloads.

[1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
[2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")

Benchmark

  Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
  NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
  Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
              10 rounds, mean pps over the 10 rounds

  copy mode (-S), application on cpu2 (remote NUMA node 0)
    before : 1189320 pps
    after  : 1265621 pps
    delta  : +6.4%

  copy mode (-S), application on cpu30 (same NUMA node as NAPI)
    before : 2263538 pps
    after  : 2289144 pps
    delta  : +1.1%

  zero-copy (-z), application on cpu2 (remote NUMA node 0)
    before : 16.82 M pps
    after  : 17.50 M pps
    delta  : +4.0%

  zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
    before : 19.99 M pps
    after  : 20.38 M pps
    delta  : +2.0%

---
V3
Link: https://lore.kernel.org/all/20261210234743.71506-1-kerneljasonxing@gmail.com/
1. rebase onto recent net changes (cached_{rx,tx}_need_wakeup split
   and pool->sinfo addition)

V2
Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxing@gmail.com/
1. correct the minor description in patch 2
2. add acked-by tag from Magnus and reviewed-by tag from Björn

Jason Xing (8):
  xsk: drop unused control buffer fill helpers
  xsk: group control path only members of xsk_buff_pool together
  xsk: group the read-mostly members shared by Tx and Rx in
    xsk_buff_pool
  xsk: group the Tx read-mostly members of xsk_buff_pool
  xsk: group the Rx read-mostly members of xsk_buff_pool
  xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
    threads
  xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
  xsk: group the Rx read-write members of xsk_buff_pool

 include/net/xdp_sock_drv.h  | 17 ---------
 include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
 net/xdp/xsk.c               | 52 +++++++++++++++++++++++++++
 net/xdp/xsk_buff_pool.c     | 12 -------
 4 files changed, 96 insertions(+), 55 deletions(-)

-- 
2.43.7

