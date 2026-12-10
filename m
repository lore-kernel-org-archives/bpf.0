Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890085;
	b=wZA+lVyD8hyLhfVJApAfUeyeZxSx2OJalavwDgW8eeqBDOVi1HqZCGscR1TX2vrvRcb3
	 wDJoHd8SNX8r7ayKX8saVSEQvRtoAe/QRZrHEc7LiueGF99wBsslRhkEY4x80Fvz+VM5o
	 eiNjosLXJQmSjsGPIhUf33RDh+Yxg4p3l3K7C5id6Lt7pqc5CX2GTMfAfZz0QjWVOvhxC
	 q7kWXiTa27oexE54uaAA13+kmu8FCmAedh7rrKRvLn3m8BPcinAkO2KjWJLwIbrKJvW9h
	 4pih9CgGMZ91S/3dasVE5fCrtsxp65ZfpV+7iaHHyRPl46AjfHC4whyebE6Hf/UuWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890085;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q+GmNfSFcD2INaPX77awiCGSHlJumkSfd9vTOwJeUpw=;
	b=HwMATZZdcEYIYQg84fL6GvFopRLeawSsPSmlYYo8odXhtve5ZxTU2i9E8SM/8dQJnVD9
	 MsUhHvhZcJPYwDczSIKJ5mE7vrF5pxLxGtZoRVqaAzNlfgMEA4sDX/usEYtCYmJVXkwWV
	 Xxa/5YqQeb5NDg3Y5K58NSjyl+zxq5Gxs/+dcRnofRG72pThb579Bo8CruWncExIapHF1
	 YL/V5Zd3L4U/fAXgt4PMgijQum+nBHkF4tn4QSc1cBEh6ZhzKBVV3eQ4bgQsCTWCzFprP
	 j3JY/jU5GrLFqoyBvNJw8uFfcB8GEgR1sWdQyAg8Ei1LKfGDa0NLdo7tpWP6RaHT9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mix2o25H;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5D6606A323;
	Thu, 10 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5D6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mix2o25H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=q+
	GmNfSFcD2INaPX77awiCGSHlJumkSfd9vTOwJeUpw=; b=mix2o25HyIaIVum0SK
	TfVlyWFVPPBSrhdGZNTpkvDYq8upvZW6R2KUhbay5JbC/kCeepm7U3MWDKLKJ3X5
	f7RziJ8cr1iL2we47/FRyxJ+xu02dxTZSnP7anR5zMY6oGX+rfE+mp786Y/TPTfh
	mzFJ6RgtX5XRs3G7o97Sne8zw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UC1XRprNEd5LA--.29974S2;
	Thu, 10 Dec 2026 16:07:19 +0800 (CST)
From: Feng Yang <yangfeng59949@163.com>
To: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	cong.wang@bytedance.com,
	ast@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 0/3] bpf, sockmap: Fix sockmap stall caused by empty UDP datagrams
Date: Thu, 10 Dec 2026 16:07:14 +0800
Message-Id: <20261210080717.714793-1-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PigvCgB39UC1XRprNEd5LA--.29974S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GF47Wr13Cr13Gryruw43Awb_yoWfJFg_Zr
	1Sgr95A3yxCF4DKFW09FZrJry8KFWj9rZ7tFsxtryv9rW3Zry5XFnY9r95Z34kJa4ftrZ0
	q3yrA34kA39YgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8e6wtUUUUU==
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbC0BjmX2saXbjsJgAA3v

From: Feng Yang <yangfeng@kylinos.cn>

Fix the issue where empty UDP datagrams stop packet forwarding in
both the ingress and egress paths of sockmap.

v2: Swap the order of the first and second patches.
Check for the zero length sk_msg on the copied == -EFAULT path after
sk_msg_recvmsg(), instead of peeking psock->ingress_msg up front.

v1: https://lore.kernel.org/all/20261209093013.813650-1-yangfeng59949@163.com/

Feng Yang (3):
  bpf, sockmap: Do not stop forwarding on a skb without data
  bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
  selftests/bpf: Test empty UDP datagram through sockmap

 net/core/skmsg.c                              |   4 +
 net/ipv4/udp_bpf.c                            |  13 ++
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 131 ++++++++++++++++++
 .../bpf/progs/test_sockmap_pass_prog.c        |   8 ++
 4 files changed, 156 insertions(+)

-- 
2.25.1

