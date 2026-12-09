Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805665;
	b=c1tA8bB0cUePPVQJXDPgm68G/gNqKBvidOl+Fy+nl5bKflCnFbQragFwyerp5gFZ64ij
	 wmeB+m0mJATx0EXYumgarRGTe2uLEqurDVbliRlnNRXlZRdakRbyMvEgmBnhswGCU7uH6
	 8af9Y73MBZMfxX4zEeWZ5Bs42pnp3qL9vd1QM/XmS+tuvCTpIZIkwJP0tKNcDHZEl0lP5
	 lWmPMTQbKRkwuu8EpfKh7Yq0dm13BITLhiL2G5Yng6U7IKdCPDR8GXg/0IbxF/n7emqcx
	 i1sgNeHO8ND4zWPcehsVwE7k/O3JZ5nuVgAPuZMMxfTd9u4zMUjCwY2mfC/p5Glugnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jAIMSulm4y278v9urGG9gl3rFXdYiIuqTunDJGAKea4=;
	b=f7PGHZwZ2Y5rGu7VgiByAoriQibu3rCM5wtNdbhJi40xX2z1xNvk+YBozq0lR+67ywZc
	 gi1Bt5o3H1lXwb0imfxUR3khsNEDz92OdTFEVAUqBTGFwJU+57XyPN4U41J5CaWRAMP5b
	 Zxlobs/FMA8XxrYQb0AFRaIf1UHEk7S9gJiV6inksQg3iPlNcm7RKoCYEDOeihA5kyndh
	 48yY+2bNKe/02AkyUh+s3Vl7y4fyRM7x9aTwGcx1Uc4D0Ud9L7FShDllugm0atH+bPuea
	 CKXPtRJl/VeCZDgx6VT6lqFSYMq7oQw+5ss1HCA9fHzMP8PW/5vJRmOmpGuy1+ctOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cq4ncyej;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F36F606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 08:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F36F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cq4ncyej
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso438281a91.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 00:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805665; x=1797410465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAIMSulm4y278v9urGG9gl3rFXdYiIuqTunDJGAKea4=;
        b=cq4ncyejNGWMDeDCt1ROSf/s4ZhiOn3Ei5tZLQqerapWa4BkeUkKnOwCHItxJ8q6fr
         iO7OmQse4F0uMdjkGWGDv9/FugwIm3hbf5fKmT5IOOL0rZMODTbSs5Nm9OIwfJyqMBGe
         yox6zxbpWqNY7QRQlK6tg9XEbngqG7szDSoNg2WaYLQlWXrLbc9pgURwKIkVO2rXomTd
         9Pwjipy3k/XMDlIEcNWUj1rFBjQXPShe/33BLCVY/zkqG7rUK0xF10U/5ZDH7j+zA8uV
         0Jbn2oKXTqFSXy3gvivxAC+7U3RgeKM9bLMtluMeWGCImby+4iW6cJyn9v4P79Tc5xrL
         opYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805665; x=1797410465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAIMSulm4y278v9urGG9gl3rFXdYiIuqTunDJGAKea4=;
        b=hVEa2GsQ2ku9dY6mTOVPpwjjyO6HMFRNWFwUNptGG5y6QAu8xRVusF7MaQlxBNyM8c
         VPmW5hJQ6/G9lHFVafxQC40Pjt4+Rt7MsgXIXHLd/zwNXfzXetuyqBTQkJVhfu3CWMKE
         rHKH2s3eIapgBZZpsIqKOTP0nCcje+JjWwXzLJn6WArEmSXM11r0MDWSs0+XKihwWAKb
         ZIavQ+CM/uv6X4KZQILn2n31ZHKllOdunrGjqiHhXNwXgkpHHJ0HaistLFE+bgUFpbPY
         Eh4IpmqYk1fNEmLl25hSMyMW4eOpV3qSw4/Ea1IaEuO31rnOHDhdy24xkMlu7YsH7GLw
         AqiA==
X-Forwarded-Encrypted: i=1; AL+hErH+7GW0LhMqV4BYszJ/JeMsY/lf8gr0JgzqA2ffkrESL3HTTgugkhWmA4g2zeo+n0LqvFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsBOGjRerwFQSvFRaqpkol2pDuIYfPR67e4hIKy5P9DO4wgb0+
	DXGeyvqW7I7RqbT0RxWoneoFJSlhWxFgu8tsQKE/CtHwfqFwiXrrkU9lsCidzV+o90k=
X-Gm-Gg: AZFdTZeAtTRt8EK/FqhCwGmiRMp6dg6x919fZSdhw6RiH1gqwUWVRNOnzSg5LjqiAyd
	ZTKRxx6h26t7M3b60eAUnK+4Jt0Qr2CZ0sargzBVdvTX8a5uncuz20JBcdNBK2One/KMcbWels+
	4m03zpyBM5yECeCzb0zDp4ZREGaTbTVLjpjT2IKTwgIwtBb39jB5oDwK+/AOMQ8qX5UZLTqBtSN
	TqYlnSKW6qARm/k7408ohtEprt6tin0RnTXdxN90peoEQRcrP+GWvLX32+4bTulN00rQ4Yrc7Y+
	HnPww899fUn/4PoosCcLVjO7unYRiMVByGNuiysoLQG2qEMmtkMgIrJe4pYGcY7oInq3P19z4uf
	Hs/U/I7bbaaRTWGuqpvzTsgM8whAfvfOWBNEPUQsV85e5Bf61cSaKcMhKfjZ21ZEDUvPGqL/x4g
	rml1zUtDB7fsHkFczA6Xht8d3w2/d0CCgicZt6OAf94IvX39x6UDZppNZKc3TuqdgWJDfeNi2Wb
	JXE1kLvUro+GbPM8JQoZR8ZKWSwc2S5vgIvhtfKfZKWZ0Q8RL4wrXT862rJLxT+MhKVq+0B+5EB
	esXxZmX1av+ycnLMWRNlX8eaLfG1RSrGlUWHrTan9JjnTt5LophJ7lH2tjkn9cAlCpdYVMgjaj+
	Vo7r0YbW5/GcxSn/W
X-Received: by 2002:a17:90b:57cf:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b86f38ca4amr2434834a91.25.1796805664747;
        Wed, 09 Dec 2026 00:41:04 -0800 (PST)
Received: from secrnd-cstp.tailb7f510.ts.net ([125.131.91.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8907442e7sm159088a91.5.2026.12.09.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:41:04 -0800 (PST)
From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	bpf@vger.kernel.org
Cc: Sanghyun Park <sanghyun.park.cnu@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Cong Wang <cong.wang@bytedance.com>,
	Qitao Xu <qitao.xu@bytedance.com>
Subject: [PATCH bpf-next] bpf: Do not trust the skb of tp_btf/qdisc_enqueue
Date: Wed,  9 Dec 2026 17:40:01 +0900
Message-ID: <20261209084001.4075815-2-sanghyun.park.cnu@gmail.com>
X-Mailer: git-send-email 2.48.1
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

A qdisc enqueue callback takes ownership of the skb. It may consume the
original skb and still return NET_XMIT_SUCCESS. dev_qdisc_enqueue() then
passes the same pointer to the qdisc_enqueue tracepoint.

CAKE does this when it splits a GSO packet, and a BPF qdisc can free the
skb before returning success. tp_btf/qdisc_enqueue exposes the pointer as
trusted, so a tracing program can pass the freed skb to
bpf_dynptr_from_skb(), which reads skb->len.

Mark the skb argument as untrusted. The verifier then blocks calls that
need a trusted skb, turns direct field reads into probed loads, and marks
pointers read from the skb untrusted. This relies on the raw_tp_null_args
0x4 (untrusted) bit added by commit 2c517088d2ef ("bpf: Do not trust the
neighbour of tp_btf/neigh_create"). On trees without that commit, the
verifier does not act on the 0x4 bit, so the skb stays trusted and the
backport must include the same handling.

Fixes: 70713dddf3d2 ("net_sched: introduce tracepoint trace_qdisc_enqueue()")
Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
---
 kernel/bpf/btf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b55943..bdd2596b1f5dd 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7372,6 +7372,7 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "device_pm_callback_start", 0x10 },
 	/* qdisc */
 	{ "qdisc_dequeue", 0x1000 },
+	{ "qdisc_enqueue", 0x400 },
 	/* rxrpc */
 	{ "rxrpc_recvdata", 0x1 },
 	{ "rxrpc_resend", 0x10 },
-- 
2.48.1

