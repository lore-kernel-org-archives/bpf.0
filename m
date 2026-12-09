Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807383;
	b=NtSaORsMsBPyAPms7Jxd7BACgBaReIGR0c+EOTOoS1e9C/qXJsY6DqgXLC91Gyhy0tT4
	 46scOfeTjGelFnMfoJKJPmdOvUIDt4Po9WR6SowTQeG2saMucw4HlqRiu8Vw3v19iU6Iy
	 HqUJt2RFodeNz3dHwLOdmjLBGgPV7N3ha+jWzmasXxyuh20nSA5Mro7Hgz+WzhidS5j33
	 wF/LXhzCAkcRo9+Tl49PEBkRg6wFB2Rgy9AL69xVYsYpgpgDshmtqFGohdnSZKNOsnpas
	 Eg23MTFy00B0mTMpKkLEu6rxntxxKT3El8e0Nst7a0rGRXigyfEJmY1EDofzzUqs/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
	b=4q4fG4a1DY3HvrT4zawBM0IBnPUepVwFAoFEQ2XsnC77cbd8WKDIA0T2O++efKW6D/Bc
	 yJ54aTsqiamk6RMB//4SEuJ8hyTdhMJ6zHH7lqD0zSnuVmEPjkFkNlFQ19HIRhdzljy8D
	 06A6OgP1lioevfY1XUtR0nD3vem8JA4Ei/K6sBT/M2DtA2Otw/Tv8g0z3hIJ523mLq16g
	 +58XlPNu+nEsloyQLMYr8D9ySU+0O3/BlZavYFd6xyxFmo3sCOHO5vhek8v8FaH8QIoA1
	 Dz5Izp/BfXWfnFUtwueDvkGkgDCwAaUmvTL68pNRrlAOpSKM2cZMc3THW8AXaQRNu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pISDCG6v;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79138606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79138606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pISDCG6v
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so870505eec.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807383; x=1797412183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
        b=pISDCG6vIkDwkIdFofyHgQVTbCs+cvZ4aTkCkDvEazez2E8QSi7DcsiHvR41H78lt4
         C/86Dn18q5t9ArBVMHbwLiT6zNEH6NT3gAwQWb0FAB+bkb5f1UJddlAqyidHG+oKGRdI
         0hEGRA2KA7jGHDwWIshmjSDaIK35oULFEYNwftjERHcMYaQgukMBzGHlxBIe5ctnKKxT
         3tTrptHY8nTzjG+pxjQ+XIoSMnBdMeDzT+pWxmA2ekZUlWcZSuAtUt2gcDOSxFvLHMHe
         CftT8vJ0hyP3xzjZO+u55nbrbfgjGgHUbCf4AlWMS6FoPY4h00tHSULZ607qT6Re5wL0
         pG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807383; x=1797412183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
        b=ChJKXQ0GPDjPRiUpLUTlKmk/3ILpFXu147GDjts50OQNxiaRFzUbxDDeHvfQ356OvF
         gZ440AX7oFPDJpLGzgEp6woofwAcofHU4ItuikibcV+PJTTZbeWQce6Xqh73BSPYZ4F8
         EJcSFMF0ln+2VxiY0tznzvDr+kjWKccqHC7Sh8Yu0zPknAPNrb15LUj8amJVWnSe/xZJ
         2Eouu5bEQhAYM0fqA5f9kRmWB33OYTHFDyMusJkYpymUXuRgu56CIpJEcT9vxR/tY46Q
         H5+b1A+HsuIoXjQSqNV7GGQyNHSUfsH3CVxdTdWLrMXjMKSlushDW9uLF/+I+wQhnWl9
         qLjQ==
X-Forwarded-Encrypted: i=1; AL+hErEnlII2NOWilOl8izP+uFEAbVmmSdxfuCiwUhzFJizbdyEP4gUJ4vmaC7XlKrZAjU+zuSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLDf48as4fC/3fTaxR2T7dlk8GPF2OI32pa4+jhfd0o3p+X7RO
	r5CH+duX8UoF8UJjQmANjKc/kNT8c7BpR1cHR+p/434G9OLaEReK8IYf
X-Gm-Gg: AZFdTZe762VbX8aUmuh0JLR0/GVxvx5k2VTQRxux8/ILk/6USAizXHAnV1kS31sjN4y
	qLlnFe4rsMAd7fVzRzFgaAUE786cecHhm69l86XHKwlIkOUUskx96fcSFZh3vr53w0foHzTjdnP
	KwT65vvaA3nV2KM8jrl8qi2NrjbwCPEDiadEX+jNJMoN/XH85okssW77XtwdkwcowGqlFM7wLeo
	hpIZ3XCNhIEy6JhG5siJGnz26+jreCAoeFpdhsqnyv2qsu5lnwNGvuLo/xGQJ9r3S6bIH3AJIBN
	UPOf5L+EBuVyN4z4c1mGQC/NC9W78HufVS9cz70qyeNCsKuxnBhdBrizF28sgW7bhxy871GkH4H
	LXbIbiXiPvRzkDK+c0CbmGxOyOEMQz3k0d+SqQZSttZLIwrfgZIIyBFkSyHptD5ge+BGMBI7n8N
	gVZQM2AUt8AwLfX31dwPc2/UU0MyLhPLOpArSvBia/5h2R21k+zmnsBRzSDIDFcJlWdXMmhqRvf
	q7b0Ep7QggFImnUNhdERrSe5YchoRk2YoeTvWZZLdRNYNHF2WzV1DrZfN8cwHuRKi7KjAO1R6gU
	LkENvuX1dMhnah/67n+lncsI2FFLsdSu6Ox0CAdtBJeXsDfGEntxBqn/BIAfVEz68m6uNiPEhoL
	SDQN0Ea+jxxIKYvQJcvLwclashNWgV1f7oi9Ck5I6b9bf0Ko337GvgjgP3+uSOFSy7Gs2EOgHyg
	==
X-Received: by 2002:a05:7300:c00b:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389bc378163mr2079645eec.28.1796807382533;
        Wed, 09 Dec 2026 01:09:42 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:41 -0800 (PST)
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
Subject: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:25 +0800
Message-ID: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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
---------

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
 net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
 net/xdp/xsk_buff_pool.c     | 12 -------
 4 files changed, 94 insertions(+), 55 deletions(-)

-- 
2.43.7

