Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381107;
	b=MJzRC0p81cE+n+OnbYRQs+D+17BLGWEWyHhb0PWykkdt3i7t6CCzahrmB0ef60087jxP
	 DS4iFuNHAlRNzUOAM6FZAQwHNUb7L8WrJxIHlHXmCPJtL0tCEXYLXYbsGOv+4EGeLH8KT
	 YITDFPbgtHwO6XUoTeLETLZ8P/s8pvpaSqmeWLy7KBIqTYnWlcWDyTsq/1n8fi6ZF/e10
	 t3CVfjGcSJvGZrAIkejJyJYESHa4LQquQv9oE8kjQYCPVomEutAtt7U3ATiF5JqdKRncL
	 4xd6OkCUh4wjqgYAoTRZ7qyPyb5kpL2trMJyDQqYhrCcEGIBW7ViIk9w/ktXt4dhHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4yHmlxuxKCPUQi//GgbidoEDXJKSzGCqJtPcfiTUz3s=;
	b=cCjJoEj0tc1Z5tB56cZArLfNLA0y/nzufRmPatju8fLTyPT7zF2qnVDoCEgS+OsQoxLv
	 f76ZCl1XLS3x8en65S78GWQxKpEp/XzpU1D5Ho8FW89Amda0LTlC9bnCYggI0cExzK4Br
	 C8s1zlDL7eMyX8V0GYbuKPNH5OEyK9UJCH0Y55SpcYPMIvrrNrd8yOe2/3zSthuDVMbG4
	 vdfv6CvBZeOFsSC4L5djgkJ8HAHHb5v4/R1+ObSPYaz+sqiimJXqtzkosvu3ulYS1xiTs
	 FI9jhbfZg0CQDEv7d9MCaU95nI0N9LfGdN7WQcqZVN2q+xNDIcfzqHwuZruMReB6z1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XuFzOZnR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iLJ7a29h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3713F606A33B
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3713F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XuFzOZnR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iLJ7a29h
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H8I43647529
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 10:45:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4yHmlxuxKCPUQi//Ggbido
	EDXJKSzGCqJtPcfiTUz3s=; b=XuFzOZnR+VzPsjJQW7Yf1wRkyvKAt/qHdV5tUb
	1EjtNryuggnknHEKhUrNyXFj7UMsdDTTk+dNskC+di4LQFVVdMAkvs6nGfNfzD3A
	gknhJQsu1PWqP0L7/WuPBSYcRfsHT0JTCKbeYi5ClxCUxfZpsx9Q+5Huu143vJQh
	MbHODmWkp2m/WK8MJHLT5PumMr3loQ/LYmYXrVJNb9lXQ9V7Xp0DKmIpE1c9s6WT
	ESjwQd4WI4UkhofLDYDEiKu9UNOpBVfp2oYDJqlRev3ku6GYkFC0lnnrQF0y7K+E
	41r9WQ/DG/hTnDvKpOoSVQfPu9K1Lo0GTKviZQMCbUT18ELg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8ywp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:45:05 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dae63958ebso192652137.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381104; x=1796985904; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4yHmlxuxKCPUQi//GgbidoEDXJKSzGCqJtPcfiTUz3s=;
        b=iLJ7a29hQz0pIUQGiL+92n2hM4PAZsoeVCjYcf2anKyXM+30gXyovDHUxxajdQJPaC
         MdoHwMkuhsabEZTG+6Ga5KsF7Xdjdu45202ZPoA5Ofm8xdDz+yO7usd93UDJvhd7dR+F
         4P+5PCZfkd6x8LR3qh7V/hrn95LzoQCMq+O6XGUfZ8EIwRXxHAoEkJ3ass9tlXCHqFv0
         ECAT8ykGDTsb1eIZzkOMZThZCnzHlZXE3yhgSbIn9JKBYuxstyc4E0bThiqX6KflP1gl
         qm7FSFyoyr8t7p7VFQGDDA/4/7QuGs6AwaZZJriRznLNbUmThpxITsin8A6jrRX0M+rv
         y0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381104; x=1796985904;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4yHmlxuxKCPUQi//GgbidoEDXJKSzGCqJtPcfiTUz3s=;
        b=GU9tznmgyQp401KhH30QQIMR6YZfJFRsmn5ow8c+wHTnnfOdVyUFAtM07cz+6REM2n
         7Afba3CosxCAL81mTrl4Ah4wof85VmnzJQbzMQoouhObMX7Bbc+rGECQs4UnvF+7we7y
         VpYkSarYLYdCwA1reislZ+VLWe4BVe4+dWiQeUIBuUXpeetOW8Q6aw8xNcJ2cQLlixTw
         /UOM4zS1CNvvOl38gwtmb54AnxqfVCaT/KVywaBnrF18MQUYE4wflUUkQTPchwNSgc90
         b8+1JiHgaza0sQREkB5HMrtRNmyqk8v4aGQP5HaFlxtkHDCjnNJmCP+XpGCEKfU4cd86
         d3WQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ3tAsw1oYErrUchLz/YXnVS1IqAQr3px2WqgAQsUVgiILkIZomEq/iV2uNOgmk452pQ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z872sPzyoqEiC9aDV4F0MLmGN+zqHu4Qg4w+xXtSwC8lX6wItRE
	oMEIfmJeXhPPLP0aveRZt9je6rh6KuVoiJTwbMGy0njn40wzua/lSqjVOPFHQjxrlINk1ktJq3j
	S54Vk8DdbXRIbI7UbPugMmN21JyeZgTTZtQjx4gPI/+6eEUpOoHgsHJLvUlqSVAs=
X-Gm-Gg: AZFdTZcLIocWBHjSoHK5WEbPWPaXUyfRxOwAukbqVxQfopkh6r2Vyw0Ss6VQpbtwLyA
	7HWO6uRG7TBW7PjagY6qQ5wdmKFo3vbrfOgkIblkPtdLBEhe80I9GsrZ2X1rxdnTqh6fDbPNP3d
	FPuVN1QFryX6d5nFDxZsqpRndN97EwoiBaCz9OPEXZWQ50TRxDkbAv6f/EbOHpzTWIsw7Hj6QKd
	qDofmfxQoS+LcIG81WQTmawZ5Av/MbibvIvLSYNr109vlwpjEtLgIZc4//5UjjtoWwNlHGEqsR0
	MkzNJC0f2Z1jVndnKGuFkyIhD8Rgts6okQWdjMKn1b6/Qbs1xq+w9MKwzbAMSJrqb/DpkBtxhPz
	nkaOVDgVu7BNRGQHoQW92mkeWMk4m9AR7nMAom8uii/s/j0rqYsC/2ZIAQgN6CPs=
X-Received: by 2002:a05:6102:6887:b0:7c8:1fd5:82b5 with SMTP id ada2fe7eead31-7daec7b434bmr1176045137.14.1796381104213;
        Fri, 04 Dec 2026 02:45:04 -0800 (PST)
X-Received: by 2002:a05:6102:6887:b0:7c8:1fd5:82b5 with SMTP id ada2fe7eead31-7daec7b434bmr1176017137.14.1796381103600;
        Fri, 04 Dec 2026 02:45:03 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm4390891f8f.45.2026.12.04.02.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:02 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v14 0/5] net: stmmac: introduce XDP rx multi-buff
 support
Date: Fri, 04 Dec 2026 11:44:43 +0100
Message-Id: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XSzW7bMAwH8FcxdA4LkvrOqe9R7CDL1Gpgjjc7C
 zIUefchObSCUp0J/Ej+yQ+1yzbLro7Dh9rkMu/zelLHgcxhUPk9nX4KzJM6DoqRHUYKsJ+XJWX
 YrrCMQM64mNiTkaQOg/q9SZmvD+9NneQMJ7me1Y/DoN7n/bxu/x6NLvSof09eCAhwNJb8ZNCk8
 rru+8ufv+lXXpflJa/Lw7twZTA1BgOBk8BOqBSNrmPoT4MQTWNoQLBYEnlKJUruGKY2XGMYQJC
 STE7RG9FTx7C1ERvDAkLWoSQjKZEOHcNVBnFjOEBgZosWI9lMHcPXRpuHv+cx8eSxoOXc2yXUR
 nvbcDeKDRlHtsHEjhG/DHrKNAJBxhhzZO2cGTsGYYU8BUIICJOe0IzOZjf2rktUK75VCBBiSTZ
 rI4WN7SlcKU/PSgwIOgkXPWYhb3qKrhXbKvd/xeLGlK2WMH03y+12+w+9j/NF8gMAAA==
X-Change-ID: 20260918-stmmac-rx-mb-16469a2714ea
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX/U74kCgf0oKb
 MPgIYkxVZ4Fz5rvs31NtCLFdt+bQKEjrdpMuisPdwMOose7lzIguJdMtJMBU5jHalZkCgb41Tdk
 XdGiDSztFa7cZ3o/QzuFpPXxdCfztvLyqjl5upwktNHdO1pSQmmoEDxgAwoQ65U8gYRe4m/DFXN
 odFk2mn7rgKrgC3OdZFq8UXuxk/X/ADazdHcLVovQagtS+U5FvBP62EL0QoE8WXSQLvYukXw9Qo
 hbNe23oGKCrrDJVlvqj4zYmqu5RjyM+6fJsF5z3UEXtFp4PNovTbFAy5GypZ+jwTPYRGv3MlPoX
 git6f2ypjq1ekYLHoMM0KlyW9yrhlop7BnyZ+t5FmLYlwuasitLJNSQ3/9mx/lem+wKZnbpEjcQ
 MIkZtMNmkERDMf9tbQp8HbZRwl85C4sae1erqtIT94f+7jntj5ogScm4/Qafv8nBzTFiUEFTFLx
 3Hnei7gVj9je9z7ZvUg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1299b1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=93y8aKn5o8w3FQiO0KoA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX4iNtJHCUCOSb
 I25sRODNLTNBzbVmJ+Aen5GtC6TvRLzru9lH3NFSil3QufpsxzZeKse/9zKYoLAqFJIsy9LcmMG
 3PBMzYmf3rYrK/6HA9v+Y52EIu27FOE=
X-Proofpoint-GUID: CreNWduhX6C64MsCR9OwyzsnRC1jpxrM
X-Proofpoint-ORIG-GUID: CreNWduhX6C64MsCR9OwyzsnRC1jpxrM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042

Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
up a frame, so the XDP program runs on the whole (possibly fragmented)
packet instead of the first buffer only. Fix possible rx_q state leaks
when closing/opening the interface.

---
Changes in v14:
- Rebase on top of net-next main branch.
- Link to v13: https://lore.kernel.org/r/20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com

Changes in v13:
- Drop __xdp_build_skb_from_buff() utility routine.
- Cherry-pick patch 1/5 and 2/5 to remove sw vlan stripping.
- Drop NETDEV_XDP_ACT_RX_SG XDP feature.
- Link to v12: https://lore.kernel.org/r/20261121-stmmac-rx-mb-v12-0-3ae2f3bce174@oss.qualcomm.com

Changes in v12:
- Rebase on top of net-next main branch.
- Link to v11: https://lore.kernel.org/r/20261117-stmmac-rx-mb-v11-0-9fa5c34ef245@oss.qualcomm.com

Changes in v11:
- Fix kernel-doc for __xdp_build_skb_from_buff().
- Add sanity checks for xdp_buff_shrink_tail().
- Link to v10: https://lore.kernel.org/r/20261112-stmmac-rx-mb-v10-0-d3d04b65c6bc@oss.qualcomm.com

Changes in v10:
- Introduce __xdp_return_buff(), xdp_buff_shrink_tail() and
  __xdp_build_skb_from_buff() helpers.
- Link to v9: https://lore.kernel.org/r/20261106-stmmac-rx-mb-v9-1-c099c923664b@oss.qualcomm.com

Changes in v9:
- Rebase on top of net-next main branch.
- Link to v8: https://lore.kernel.org/r/20261018-stmmac-rx-mb-v8-0-5f58c0b25849@oss.qualcomm.com

Changes in v8:
- Add patch 'net: stmmac: fix VLAN tag stripping on non-linear RX
  frames' to fix sw rx vlan parsing.
- Rebase on top of net-next main branch.
- Link to v7: https://lore.kernel.org/r/20261014-stmmac-rx-mb-v7-0-5d2d70f052cd@oss.qualcomm.com

Changes in v7:
- Take into account the case where buf2_len is not 0 for the single
  descriptor case if the interface is running in xdp mode.
- Report rx_not_ls bit if the packet is splitted over multiple
  descriptors for dwmac100 and dwmac1000 cores.
- Link to v6: https://lore.kernel.org/r/20261012-stmmac-rx-mb-v6-0-2225050915c1@oss.qualcomm.com

Changes in v6:
- Drop patch 'net: stmmac: allow non-linear xdp_buff in XDP mode' since
  it requires some XDP fixes.
- Introduce patch 'net: stmmac: drop split frames on AF_XDP zero-copy
  RX' to always drop XDP multi-buff frames for AF_XDP mode since it not
  yet supported there.
- Introduce patch 'net: stmmac: drop multi-buffer frames in XDP mode' to
  fix pending bugs due to missing XDP multi-buffer support before patch
  'net: stmmac: rework stmmac_rx to support XDP rx multi-buff'
- Link to v5: https://lore.kernel.org/r/20261009-stmmac-rx-mb-v5-0-c38fa4eaa138@oss.qualcomm.com

Changes in v5:
- Fix possible read after bound issue in patch 1/3.
- Do not allow parsing non-linear XDP buffers if the program loaded does
  not support frags.
- Add patch 3/3 to remove MTU constraint for XDP prog.
- Link to v4: https://lore.kernel.org/r/20261006-stmmac-rx-mb-v4-0-efa4ca974e3d@oss.qualcomm.com

Changes in v4:
- Reset in_progress flag when the packet is fully consumed.
- Advetise NETDEV_XDP_ACT_RX_SG capability.
- Link to v3: https://lore.kernel.org/r/20261004-stmmac-rx-mb-v3-0-50fa171af9ec@oss.qualcomm.com

Changes in v3:
- Return secondary page in case of error.
- Introduce stmmac_xdp_shrink_tail() to remove the ethernet FCS.
- Add patch 'net: stmmac: take ownership of saved RX state at poll
  entry' from James.
- Link to v2: https://lore.kernel.org/r/20260921-stmmac-rx-mb-v2-1-6e826e1ff306@oss.qualcomm.com

Changes in v2:
- Rely on xdp_buff_add_frag() to create xdp fragments
- Fix bugs in rx_q state recording
- Fix the corner case where we receive more than MAX_SKB_FRAGS fragments
- Cosmetics
- Link to v1: https://lore.kernel.org/r/20260918-stmmac-rx-mb-v1-1-0b4517d404af@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      net: stmmac: remove software VLAN tag stripping
      net: xdp: add xdp_buff_shrink_tail() helper
      net: xdp: add __xdp_return_buff() helper
      net: stmmac: rework stmmac_rx to support XDP rx multi-buff

Maxime Chevallier (1):
      net: stmmac: selftests: Prevent RXC from being disabled in LPI

 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  15 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 317 +++++++++------------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
 include/net/xdp.h                                  |  10 +-
 net/core/filter.c                                  |  80 +-----
 net/core/xdp.c                                     |  98 ++++++-
 6 files changed, 259 insertions(+), 263 deletions(-)
---
base-commit: 8a3d0368f58e34e34d402718c7655811902a6bd4
change-id: 20260918-stmmac-rx-mb-16469a2714ea

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

