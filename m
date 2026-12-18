Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588350;
	b=13MhuFD8vG9tz5QQCvEtKZLZkVvcWXdyYLIMfxSZ+q1EmuXI4Aq4T25R4ClHerwekcCA
	 Aqr5ZklKBaiQFG1iSWo51v/ScbwhX8grx2N6FVwsSckRoA7Yc7xspiu+fmslc/CJfKAPC
	 3JWnA6HmI2lbZhuxA6TBP00CgwwxUTJiSJLK3rfNnAsX5Kiri/HWZc9ERghLSYfgVF0rQ
	 8OIiyOjQXqPU8SrOk5klmxmLnMjZ6RGFBBXS9KEuaz5i67NR+j/NjtdkUCNxjeWQ4Gtac
	 Bf0nf4SPvKR9kgLME7qz55+1wvrilbr7kxX6x+o0gFHshdYNBHOkI1DwW/ABM8mJO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
	b=GYxYTjNtLPR7QESGCZGQoPtkt6VCqKcqqbX9CWn57FxuFTgnV4uMkqBtzIfIpzXb7qBK
	 KW96N951Rn8l5xG8Jq5qPqtTMw2s/MiQ0XYWxmp0DsV8SlmbkIctsFv4gTalxD7XQTqo9
	 iDlhfaMly6MVOqQC8RjJqxhwb88s5CjRRQFcCZEyh+FC63BMr+JoYmgCT7bAFsUrmrJZJ
	 K4V0PT6bpm8eYNahXEIdXWSB71nMH27Nw9/esUTdBkEw0Jo/a8xH+VCAJc/U5strpjNvg
	 jdtigrhzSNKBkhFD8TCrLZG7ezc+B045jfhAlc13cqZI6tveMaxI4UjbwDIpuE0ZneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxFtvHq7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGF2icOK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC99A606A33B
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC99A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxFtvHq7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGF2icOK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PoBb4064034
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=AxFtvHq7I9h9KyQN
	ngCom2Wj7Pa7pPX+s2Xc0xNvSGkPaFVud8uvi2aFWGn7aeXfDav9TuvIqSdGkSv+
	PJMHAqs3rzkrRQ0wthIOnjMAtpBY0aejCc25i8ybdWYSDvGOFVvvURepEo/duYu6
	r0ut+QPJH1OlVMIEwXkE4S1ZLRaFygDljkv+KoNnOFoA8Mz1ZXj9wRW8QC4HMups
	38lhmbChYWMR6EUNPOV0ZsH+OnuCfjV7v21G2q947ZWT4dVGQbIIW6iseLNrKPVM
	G/nRh7ZEThmQgytfdFLKf0uJc8db/MbmWHAAchAbLy6/65s5Jl2uNdXNRh4MOQdf
	CUXCsg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9cjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:05:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so785320137.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588348; x=1798193148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=OGF2icOKRAYqwXE/1IYBa66gwd5QPVa0RFeQeMQw0qDaykt72hQywA0bhhZzjajCJO
         bzFtwosuwHvzCXQ3ZFfrHlUxKGlJFnQWWFZyUy4qqdTUd/xxgnHMVwFVLX4zCg7ZjP+D
         DgQ+AmRkkqkLlTpSU4krJEdLF4xuT6GnsN/UrZ72Fu5nkip0/br7zmXUl4AeZq4+0qWR
         FswKUJSGzrbSFHZkIPLE48CVba9o8wgTt4sBASSpNzztlKfLaebCw5F0V7AWrLnLbnpU
         LFIyr0Owgt+3E+fXgJ6PAnhabC4PdWbMXkilMdnGJKDrgPTqNw5BTj9LWyDdNyScAbXz
         Cwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588348; x=1798193148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=tuhCUppk2949GSaMZ+Qi3td7rKC68t+3blm+SvAmSkvdi6F34yNrDzTMoiunb5yued
         38rX5gHHov4oR0dQ2igCT8vpK1pgU7MPVyDgoXDJOcn9JNdNDdntYyzyP9kuPu4XrqNC
         VuQbqoB7JLGW3/tlOjdjsdgJhDlS/BJBbwsBiasBrE6Hs2qagsUMGvN/Z15wSaOFTKck
         2O9U+2PcwAG/1LHHWSxJpoeF+vcKwLvnQqGp8xYRPam7y/Lmqe2BPFHAceve7nRtmlQq
         lPdIYHfiSKX3zZ2OMAeam5u0sMKIeX0Y007sLaiSEnBp7SJipL0vtSzyvSW5qywWf03R
         G2gA==
X-Forwarded-Encrypted: i=1; AL+hErGv1aInaoQCALfiJCsIS9nvdpLiiTgRd6D3GRfK6gA9llvKZHx+BzF1nZWuEDj5chyVtkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt4irfYaupfPEMhItXqeJDLQkDt2ASnYVbwTTKwEG9EMKQwkvo
	29cpWSkxJYIQV5oF65AEY6oRVthITz5FdeqQNMBaAH3ntCe0Sy3xUxaQlnevSghdx4lco16X5NV
	0e/1aNcemj+9V7ESRV79sJLSZO1nWxRKgwID8oOMZNg0IL15mnD7NV0I=
X-Gm-Gg: AZFdTZfOvfSNasMjKZtr8TUj7m7OnGFA5Ifny21MhfoZ2gwCcpgW4zynZ3c2jpkOlOT
	vMPLB4l/ogGlbw55KnagbrHWFyIgZXjUqQgUJYB646fNMJ56YbGXfH3bBLcbrDVywkWreVfkLze
	KRbGAIJI4od+P7Es/JdzsimTZZWpEY49MX0EOmkT9RIwwDh+TX32I+Bhpgw8S+B8/F31ilfTkUu
	L+9feiRJpnPst3AqkHx1nmNOltMtKH+MKc2Ccz6VfEoytFpXjysyW7NFDWedtmMZ4gxC+ZtVB6Y
	5yDeXdmfkHOIf9vnMi9ayJZizRXxfcSEXzzj+tufyG8+DkYpIlzbsuPBS4d7lw6Ct/UlrWI1U76
	Eh8zEYKUtF3gImtXgocZ821FG426+YoR63cHvoR6sfgZWUg8EiHOQpHWajjuNvWYxY/FqnGibFo
	k=
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577649137.2.1797588347659;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577644137.2.1797588347230;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm18608961f8f.30.2026.12.18.02.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:46 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:37 +0100
Subject: [PATCH net-next v16 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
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
Message-Id: <20261218-stmmac-rx-mb-v16-1-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX1NqeXQgwPr2r
 hZzfUj6IgK6E7Q13BcjGcpab5rOM+sWDFONmd+qfnVvNq3uwkVKe/wm1u4J5T2YaYhiIbTH4D2j
 /Ni5J5u75fStc77qjfkNIPHVzuz6q9c=
X-Proofpoint-GUID: jCF3gUK8iXB7_00RugnUpA0EYxJQ_sXj
X-Proofpoint-ORIG-GUID: jCF3gUK8iXB7_00RugnUpA0EYxJQ_sXj
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25057c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=n0w8uDsaLExeM0EjpvwA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX7Aj0YJOKFmJv
 p2wqQxugvSyrR2ISwJ56YgIzW5NLltvhrafBa0w8r/IUzK+H4GvV4V5ypvxr5RnSKG9Dmx5h8sD
 w8e5eZHtp7wxVNvc94mvk8DYxEUvCMgYPTSUhtcUu1kqxij+VDd96L6ujCcYsUokJvRacYyndLY
 sinKF9esD0vgGoxX3sH8Xsg7lCAtKvDRjwxvdnYREZbFrhPyNWK/YFWRwAPFqhFt965L9HZdj2+
 nvd2eql/oFXaUORvayWm5Ee9bKP+6XK29MgPjtPoiRptjGr9U8h/pWEcTwBjN++jdEzFiNPrMPl
 NSKbLXnifDb0XIlBzzzZLnFJ5EIvfLJCsY23L8AJyCeicRDGAzV4p7tRHPm/b3e8vxn/0nmkTWc
 itprN0knRtUuvQc82y+hFXAzQVCdFEATUfAVUhrID05v6GieDefWAI3Ork0XtI6HgxXmG8X5d21
 iD73QCek/2f2uEqntqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

This happens whenever the phylink config attribute
'eee_rx_clk_stop_enable' is set, e.g. on CONFIG_VLAN_8021Q=n builds
on platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..41a8493cf9dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
 		return;
 	}
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	for (i = 0; i < count; i++) {
 		ret = stmmac_selftests[i].fn(priv);
 		if (ret && (ret != -EOPNOTSUPP))
 			etest->flags |= ETH_TEST_FL_FAILED;
 		buf[i] = ret;
 	}
+	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
 }

-- 
2.56.1

