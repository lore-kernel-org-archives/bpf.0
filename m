Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984863;
	b=vmOOX/ueHLM1d9na7W2xAQXno15QuYAswsapMKJY+wvtqAuglgcdf4hKYbQNi3RuRae3
	 Wvq2tFyFpIiobRd7RzS4tbESHEClZvcLjAlO2ha6tIxLtP2p8Hd9liyuLGJ/jHLG78ohx
	 k3fMwgedt7GG9VWtEDR711I6MyivKFq1czvGRxpFvqOgXSqua5EOIbQre50pUQJV7XNnB
	 bck365ZwhecSfIPOAyq2k9rWJQb/TvPi80VZbQV9E6O1YYotEY/+Zrl9TiotaAHmHIiBM
	 GDUi/DODkVbLq/yqzr64QYVehuKSsn6F4RxR0F+UYjm0yZakdGqmgPoIUo+chGrYHtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=;
	b=kBLr90Y7M5zZdPu7ZHdYv3jm+GmHPG9hPJzRF5tb3ao+Bp/sElrlQh7slc7UxU1nM5HZ
	 KwHQle5OrSKOjEXh7zFgcpF4hGi1Ye9leCqJQvrxdQKq/2p4iR/pZ3CEdDTxpcU6nwrd/
	 AV6SxRXlqs+LFh8G+MtGkBoH23WvDKxF9uDX7jICMF/bwlp3upXY+Mbe5zIImCUBs7Th9
	 8/iB7eOi/Je1mpFBJf4WED/vBV4df3wZjQocpQVJxrmoECtePFJIgvq0wuWpwuGRpB7kZ
	 q5zXssNq3IanfTRfdtH1vfGnt0wdcaQcv3P4WwU+03Dji/dgRlOqbrTmtnWYXdQHDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJNSY6is;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQxgAJKf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D72606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJNSY6is;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQxgAJKf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pS9n2956579
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/PBcTcilGVK+3Io3Mjgskv
	LUQ/nLjky4LHp7KXoquXk=; b=dJNSY6isCTN3GKSWpJonEHPCs1gea3NkYVGbME
	vQB05sNmpE19y7IFbwQtbD3c/eobQFMAz+0hVcA7hIaOLKP+xbH61JdUNo/+m/GN
	RUF5YAempRr690iBbZzMv65lBtYb+cGPbKilmpjMF+r770O8z4ZFOa23lkjVAfKz
	kkNAxj2HEql8fhAIJjFPL2DbX4lzJdFAxoLrb5GLeq/BU7bB/cjRMkqOk+6uEYeY
	Dpm6YDVCCKgD3QDPLN6i9pOySTKnIecTPh5tEmdvaKfYRl20Pm6IV92Wz0FTAj7v
	gr8Y5+U5o76UQRrgQLoB5XfY0LEPK5E8MEYEYc3hdLPLGfaQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2jqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e521df962so7929781cf.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 02:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984861; x=1797589661; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=;
        b=KQxgAJKfB4oyPTaPqd5G8vCzAtrUe/eDlROHngu95/4XPm4w2MiFiSFQEqXUIGbgLh
         U1+KD7OJ9MHvU+qUJQ2RRUNZtNf/uuTdAL/HnFsoyNFBbSwlMBGnbYADmna03SYicniq
         sYQ87Y5LxtQ1aSqEERPpmyqwQx89NnZZiF4tmIoDxvolzsA/XfPBeONCDuXzO3TsytCW
         Hacc5RU0wGTfuZfW/S0XMgOk3so7707pKq+5XzQ5k2fgCJzgES7PacNbR3zeej3UTs7t
         wmNvx6bNVps7igULAoyPN6t2qQ8iKEJ+O8gy4Di6Pt4qJtpMRYgfTCEv39w+sbBeE0OU
         6dJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984861; x=1797589661;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/PBcTcilGVK+3Io3MjgskvLUQ/nLjky4LHp7KXoquXk=;
        b=kb2j81GmVs4UKLPXEKw5faL/JgkW5ADp42ZCH/FeJLJaSZDnrMvng4xguC3XsLq0V5
         HaJGye4tnAvvUePozDOjDHHkIeNtU7L7BxfptDl8q52jUSAkNF/6AAuSmX7Iyd72J8xa
         FP6VWyJec4ebJ9Y+U8FhphA9lqBcNq30isgRFr6oTu7DEYvLjSfR7gxDWpUgzTTsrkUC
         lwx7j5haudgU0C68enON0nLlYOJl5uyg18ucBU3WHhbG69WuRZ8JggWX7FIEVPEDSi2T
         tzB6m//6I6OTtePd/BPfgej0/dC8kr4/49YzmANJtdmCjOY119K7nGjPqCNM8arkaan4
         buLQ==
X-Forwarded-Encrypted: i=1; AL+hErGcWhCZsbUHp5hK8qMGc0vgEY3olscCobUp6V97FBUgfDwlLmj6mresg9SUl7L5EGJcUDM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t+IMMeebuKFkAtntkAt9FJq6Ny4dmpPOmTyvW6yE7c/aEQ+CA
	gT8CYYrjcZVFuHM7b1QEoAizebPUa3YPbdx41pEsZ1XJvv84DabxqHGhOFeFVKhnWS9Qq7RQTao
	RwrYis0rcOVOfXsQwifJusplwsNeuZBxwuf7RoLht7FDZadX8CiPufFo=
X-Gm-Gg: AZFdTZfgoVdqVwFLOpBX6pyCq9KO6jZCpJ/iraRrylu4R9zhUXXuL/zjxen+bj/ODNS
	x6/9NB/9SkUlCQtU1AQv6Z/e/oZgH9OWYYI+AOPyqvloSSEPfNfZ0F0qvJs8Il6rlnx+umxOaKd
	zx8zYXJdvSVap9G/EQWJi2Zroi/dkdG2at9gOHOEzWcbYGNO6Gr9WNkJ1OulekpO4hZ7cUKLjLy
	nuuuDt1dnqe/6YastrbqYAp132XO6AIVI0mk5R2ELtjWCDVnYu8HuDGgOSqnXkiykbAg/UZ5eAc
	ld8PnYfgouStIHb8bNKvnJWU2VvqLvw0PHmEpgyajuYCHbgdbQ53b96pdrmpSSDbUYPhPSccHmp
	xJ0O+WB0bex0rb8JCD5v0B3V2KddwyvDDnVLMbKVtsdDZy9Rjg5gzSnzofK1sgU4=
X-Received: by 2002:a05:622a:316:b0:535:a5fa:ee02 with SMTP id d75a77b69052e-55e9913a36amr36814441cf.66.1796984860931;
        Fri, 11 Dec 2026 02:27:40 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:535:a5fa:ee02 with SMTP id d75a77b69052e-55e9913a36amr36814161cf.66.1796984860333;
        Fri, 11 Dec 2026 02:27:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm4904770f8f.51.2026.12.11.02.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:39 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v15 0/5] net: stmmac: introduce XDP rx multi-buff
 support
Date: Fri, 11 Dec 2026 11:27:24 +0100
Message-Id: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XSz27bMAwG8FcxdA4Lkvpn5dT3KHaQJWo1MMebn
 QUZirz7kBxaQanOBH6UPn4fapdtll0dhw+1yWXe5/WkjgPZw6DSezz9FJizOg6KkR0GGmE/L0t
 MsF1hmYCccSGyJyNRHQb1e5MyXx/emzrJGU5yPasfh0G9z/t53f49Fl3oMf+evBAQ4GQs+WzQx
 PK67vvLn7/xV1qX5SWty8O7cGUwNQYDgZORnVApGl3H0J8GIZrG0IBgsUTyFEuQ1DFMbbjGMIA
 gJZoUgzeic8ewtREawwJC0mOJRmIkPXYMVxnEjeEAgZktWgxkE3UMXxttHv6eR+bssaDl1PvLW
 Bvtbce7UeyYcGI7mtAxwpdBT5kGIEgYQgqsnTNTxyCskKdACAEh64xmcja5qXddolrxrUKAEEq
 0SRspbGxP4Up5KisxIOgoXPSUhLzpKbpWbKvc+4rFTTFZLWPuvqUqLD+Vnu6NtRadD65kHeQb5
 Xa7/QehodBjOAQAAA==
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX3KkTFG9glR9R
 vJd9P6OfJmEejRTaDkxi2R0Ky7jOx7X/4StfmFPXg3c6P3ixR6iup7+LnrCEyZ3k3HmMljA0O7N
 B4sHuZUvC5YyPAjN5az+8G0Q3z8uMC9865h0eQVBCskBtnA7V14y6F+Ekw1rOBzjKYc2uaQrpTJ
 MygwR6a4osiRhj2+OvkGevqSQ8ni+28j6u3Z+rRKtC3D7qstk45EVK8xNcYz83bIoH8ewxiW/8a
 jqVbFbpHmgHxwCAvW9ya8W4sAYXqT8H+fRuHB0gcian4rDg4UoHyyPPkhav90wyr5GRm8s+Z8bY
 yahoTRA5iP29QzmkUkg+9UDVgZAL/3vQI/xJfQvrMW+mWNMa9qn+7Rjca7RdJWsrneCtM4EL2m0
 jBNZmEkB5q9nx8q+Ls/Q2FBvOiCUgkHXHc2ee14TFHWKCrs54cQlouJJLf5tZ3rRkXPORsLzbfW
 s+pFb7NiDcPuvO5s+qQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd01d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=93y8aKn5o8w3FQiO0KoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: TcnrWTgUZU45KyrNvnbLfEnP0gJZ1iIV
X-Proofpoint-GUID: TcnrWTgUZU45KyrNvnbLfEnP0gJZ1iIV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX4XyFvvfPXnzy
 80U0gGIW8QHZ8E/7iNE5FRqUSE5s5jzFsHZWyHO+S8N71oxsv7VyoF4gMKUpBzyfAV8fBK0MXiG
 mZXDJ/LSrz6Sov9ilOtQrFIS50lqFj4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
up a frame, so the XDP program runs on the whole (possibly fragmented)
packet instead of the first buffer only. Fix possible rx_q state leaks
when closing/opening the interface.

---
Changes in v15:
- Fix vlan check in stmmac_phylink_setup() in patch 2/5.
- Add missing SoB to patch 1/5.
- Link to v14: https://lore.kernel.org/r/20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com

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
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 324 +++++++++------------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
 include/net/xdp.h                                  |  10 +-
 net/core/filter.c                                  |  80 +----
 net/core/xdp.c                                     |  98 ++++++-
 6 files changed, 264 insertions(+), 265 deletions(-)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20260918-stmmac-rx-mb-16469a2714ea

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

