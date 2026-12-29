Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530122;
	b=n64Jq1qlunc7fmWM/3hVMbQJjupr7g4mmw35PzdSCDoV3yMXY02ri9cT88TrH1RXOOK4
	 z0H3Zske4NtP9v14YNJyluft7y3IR+ThOmEyjvFbVOySq9XX3TZAdEpdn5uS/FVNXfDhq
	 O9x41hqgbJHecDge6lOu7ga4PrbFohfDPe5DQhgNlWstvWlh7QzO+xGJRuo3tKwkv6Hxl
	 9AKKJbD8iYjFFGCJsaVj4MkDuo5EmSdokS/xa66/p97NP1d0uKzWZh4qYW37SasxNLTkV
	 kee51+Nkby3IrzfcMCvUXAkXZJL8RfRBc6+UZ2mrh9jLQNu0PQrxqG25dCZMVv794Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=;
	b=ISi3iy6vZFPM11BiuxbzOKFpvowyGw3rLw+KqoPU7CxLib3UlIFNngp7kHs1Rk1geTTi
	 XoSD/U80s8tnwaWHKumFsJsA6A9YpSFSjXEy+ehZdT33vc2XCivs+llG5RUApEP1KpGCe
	 epg4NfkQpd4SWDcQ6f14r/OyFTRDWYqqynM2A+e2BXVbe7CQh/HI2ZMgHzhLE6Igr8g3s
	 ZbLzgsuWxSoyS4mHUbbriQcTaEz3EjumPZdSjGmFy1nKS9IxqOAyLmgZK5oqrBVZ5vBNu
	 BsiCVdCIslB9RkF8u0wmyB8tQ20WZSiPxZE0Kp2926s+wAuBDNvC4iTuCDEKK+l3hGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irPC+epK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FitzYM9q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05A0606A689
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05A0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irPC+epK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FitzYM9q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7YrNX3239705
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:42:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FgZGZKu/AwsNOs0xMtJ519
	3ecQSh7/fHH2f5aqQ/j58=; b=irPC+epKQtxKeii7HDy+bWIWcJ+uzBT8NX/cLb
	mcwMEwdzoNPjP1fiGv63cOWEpzSk6SdOH5y7OZ1R+mK+xBg+uc0vyAiBB+s6uIdx
	nyzbxkfnEdY5hnHzp3hceBrxlzm7J65Y4r+ecVhG6JJWxF2oDgNz62RnxbDD5+FF
	VZrYzs3NCBDqUxJxrW7OdFbuMRvnL+kh6UhuYOvKwLKwCeJ4bfLojeGhFXyHIrjq
	hqXmHS1zSKTRNs26yvVzZ3vi8nFNwrdxIjGvhmDndQyhAoeDfup0Wy1UbIc26zYs
	84Dt2T8U1fW/5ZBRSov3TINF7dF7/Sa70tnhbtPWF9cESztw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp80np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:42:00 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so4067823a12.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 23:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798530120; x=1799134920; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=;
        b=FitzYM9qnoW89qTRJeGEkPgP68Vr4cFT2oWBgEA536gaVz7bOz6pNu6QQRQPculBNP
         CY57qB3eVD7KbnLTfJDDcAooDfjIqRw9trYMyPBPiaJUg/HQYkxSqs6XX31mcIQb1Rdl
         PLUtj/E8eSZ0PHwAGV+VH8A/AoVGmyJv1YqpidF9YZyXBO+tley6E/LUHAHfJx10pD55
         lzohvMDHD/q2kJ1JxrcwhZdiHhQRh9PCLY7MIAoZKMLktXPaR/r1HMwHrKWj4WibEzkN
         81T7ivpV5kVcCoqct8PnQZ7XOtXbOlLe8e4IOTpvZvij48O5SPkKinnPryajJvv6CDcB
         DC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530120; x=1799134920;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FgZGZKu/AwsNOs0xMtJ5193ecQSh7/fHH2f5aqQ/j58=;
        b=ZRn/nODWj1CsPLWKocmwniiYQWuwU+ai9qG45m2jRB6b2Sx/X0eldQ438uHdJ0vENp
         cR7FYM2AzNwH/4aHyaW9Wbl/ADhnu4juBQNzI0z/Vv8NejFKDeQUPgroWnkvmsaEVjRY
         HqaOfK7dM9oIa25pvFqvpl6C5aU2XxuhOUeLA5K8pzJjebdBlJK8ksPLUsdrrFdoTMqn
         fiCkatlBw/0lxUJXbre0pnsPanQ+VSFh7h3bKKetwIfmOzXQfMmk0uMHc/4JFMgmV18K
         FPgM/eQA9vWdXPh9aF/lr25D9raBL+5SkmoiELlKYKW2VdDrf3aGO5qdzUXIAshOaR+V
         XYkw==
X-Forwarded-Encrypted: i=1; AL+hErESRHyaN+d0xd47Ii8gzPB3ofaAhMdLgB8YP5D9RvXXzM7WyudASkm2IuoHBBp9N+3/UGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqt2WVO/sLin3Gi7JfBjDBeYLOhqxWMv2Nydex02FYa3q7Xubv
	b7n8oXXY6SS+52ZO3UO1uSWQFwKW4W+3yv1L8DDBWgBqBY5hk4rDqSwFnaxeBCzB4RmtpUpmL+l
	z7Mi5/72sggM8ZnIk6/sh5C3usHl2U9qNFy+XhzaVlvaCYRhrJ5o0gjs=
X-Gm-Gg: AZFdTZemFXYFwYUpaBYiK7w6thiNWO6MzKFwwwMmLNPQ9Wsa+oxeOReQYGeqjeOvDsI
	S4cqLY2xokrTJeMSNJcz9Eps5H8fwK0z6SFv2f+AWsH57zeCiveJC/XACG0Af1YhFrXDna4WRBQ
	WoAaqHKqnvBnMaMwjlVrGr9RnpFV+BFtS4j+j7+o4mT6gbPc8jao19x6RF+00zdYDaXLQVcNjlT
	aQANHToq1tELBAFrY6R1Ync5ICWtelRHi6Q5uUfmO38LMPR1macCw3iw8wOEiObRiF7lBZMEtXV
	kUt4rzXAFe9Zaz8TnjjZSTSwzi42SvwHf+Zix2ajzbpb8VqOYOkLP+RJ508JrBCwyFDFG3bx9mx
	nFIYzhEFYek2o72eOOf35HCr+IiL34irmIdLez/M7K8O9yihs5Uiq5r5brN55ZZadEXOkLCx/Ri
	RD+gQJ+IeDR903nLSG
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr18241705b3a.30.1798530119390;
        Mon, 28 Dec 2026 23:41:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr18241658b3a.30.1798530118748;
        Mon, 28 Dec 2026 23:41:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm22274831b3a.44.2026.12.28.23.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:41:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v10 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Tue, 29 Dec 2026 15:41:46 +0800
Message-Id: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpkM2sC/33OwW7DIAwG4FepOJcqJoXATnuPaQcCpqVqki2m0
 aoq7z43u+SQ7mIJY3+/H4JwzEjibfcQI06Z8tDzA6r9ToSz708oc+SGUJUyoKCRVLrOB0k+Ybn
 LlH+QZNM6wASuNQCCN79GXD548UP0WMTnX5Nu7QVDeXrPsXOmMoz3JXwyy/C/MZORlUzeA0Z7V
 Enh+0B0+L75axi67sBlCZqaNWW3qYap2rpgKx3rGuEFZVeUUtuUZaplCYx2Mer4gnJrSm9Tjim
 tjzoa9CGpravmef4FI2U7rbYBAAA=
X-Change-ID: 20261217-stmmac-safety-fixes-7b91ef19b611
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530110; l=9229;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=X08RayfwIc2oj4sxob35Zoh+qFHqQDyjAhatAydBgmE=;
 b=qEn/MlUYhSzMv7drpFxNxcx3mY/u/gtK0E3xVwyqhWn0vTGz2rSwjQjVCxg+KgZq2OoPEge6A
 3fSOjkoMVucBGyOdgZid6AvDeRsN50rtjeXB2OkGF1Ops+OC7kBok94
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: waAlFIlO-xiXAQ6dPdeiWRJID4etZr4d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOSBTYWx0ZWRfX92DYn10fw9Ci
 2bvu+fsXO/UsMMWkAKoGBQ6YADgBPy+C1chSm5EKhWB9AJQ19x7paJJkb4AEvH7I+ACNxfn0pJ0
 7syYsHpvnWUdS3spnzjCIFJwl2mX2zI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOSBTYWx0ZWRfXwad7K3KUhY3j
 oNB2kTOcxaLuoVhM1vkpDeBjqlRZZk7J0l49ITkpvle2nWmSnjl3t7HY0D5f7cWOGooXGu3Stdl
 ltdWt4xnXkLRcVW/j5UyLZXrqUiPAhWQE5f4erO07HghJI2Hl1Qpl44fkzR809jTCs+p0p67NpP
 nJxUunFYXIS7drNtUHrJb2OeUWQyqEj7I/ieGALEBEbW2z5cDJKi+i9qAM42HXmhfU981gen8iN
 CL3/BfaR06u6yIWp+nLLgmsTtJq3MWoiRDWGNZM+KYOMyGrhnFOW3w30uEEjm3akTY5Lxhxz7zv
 fO7FH8gDBRGmQOX7xPhnUluyG/q3Y+/BottMOfdN5vLcQsVgXYeG93y2glJzB6ISvQhZUt1HNEY
 XCMJ50yJLSAPf3mGWOHP5dH2onOu1PEWB1Q1z1PFgJ7vJZgV+h3JhSwUgvZDeyAWdJaTSq86JEj
 aL6zUp1RVyOdCc+uttA==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b336448 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ue2jlbql-e6wSx74InsA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: waAlFIlO-xiXAQ6dPdeiWRJID4etZr4d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290029

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset timeout in dwmac-qcom-ethqos. Commit
3c466d6537b9 enables the SGMII loopback before the DMA reset only at
probe and on runtime resume. Safety error recovery does
dev_close()/dev_open() back to back, so no runtime resume happens, the
loopback stays disabled from the last mac_finish, and the reset runs
while the PHY has not yet recovered its CDR lock. Add a pre_reset hook
that enables the loopback before every DMA reset.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The FuSa checkers are enabled
by default at power-on and keep reporting errors until the link is up,
so the safety IRQ fires as soon as it is requested in stmmac_open(),
and each error triggers stmmac_global_err() -> dev_close()/dev_open()
again. The fix keeps the checkers and their interrupts disabled from
stmmac_hw_setup() until link up, and disables them again on link down.
The issue was reported on a Qualcomm SA8797P device during a reboot
loop test.

Note for dwmac-intel: safety_feat_cfg fields set to 0 are now actively
disabled instead of being left at their reset value. This matches the
intent of commit 5ac712dcdfef ("net: stmmac: enable platform specific
safety features").

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v10:
- Rebased on latest net.
- Patch 2: drop the XGMAC per-field safety_feat_cfg gating and the new
  mrxfee/hdmaee fields; the XGMAC enable path is now unchanged from
  upstream (including writel(0) to MTL_ECC_CONTROL, superseding the v7
  RMW change), and per-field gating goes to net-next (Maxime, Sashiko).
- Patch 2: do not enable XGMAC_RXFCEIE, which has no
  dwxgmac3_mtl_errors[] entry (Sashiko).
- Patch 2: clear XGMAC CPEN in the disable path, so CSR parity is also
  off until link up (Sashiko).
- Patch 2: use memchr_inv() to detect the all-zero disable cfg instead
  of a field-by-field check (Sashiko).
- Patch 2: update the commit message to match.
- Link to v9: https://patch.msgid.link/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com

Changes in v9:
- Rebase onto the latest net tree
- Patch 1: reword the commit message and the pre_reset comment to
  describe why commit 3c466d6537b9 does not cover a back-to-back
  dev_close()/dev_open() (loopback left disabled by mac_finish, no
  runtime resume in between), and the scope of the hook. No functional
  change.
- Patch 2: drop the RCWE check on MAC_DPP_FSM_INT_STATUS. The
  unconditional write-back clears it in both clear-on-read and
  write-1-to-clear modes.
- Patch 2: revert the new RXFCES, SCES, SAMS, SUES, RXFAMS and RXFUES
  entries in dwxgmac3_mtl_errors[], they belong to net-next. Keep
  mrxfee and hdmaee in struct stmmac_safety_feature_cfg, as the
  per-field gating in dwxgmac3_safety_feat_config() would otherwise
  leave RXF and HDMA ECC disabled on enable.
- Patch 2: drop the !dma_cap.asp early return in
  stmmac_safety_feat_interrupt(). It was added to skip the spinlock,
  which has since been removed, and has no functional effect.
- Patch 2: document in the commit message that the
  stmmac_xdp_set_prog() path predates this series and is not covered.
- Patch 2: reword the root cause (checkers keep reporting errors until
  link up) and list all code changes in the commit message.
- Document that a safety_feat_cfg field of 0 now means "disabled",
  which affects dwmac-intel (raised in the v7 review).
- Cc dwmac-intel developers for the safety_feat_cfg semantics change.
- Link to v8: https://patch.msgid.link/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com

Changes in v8:
- Remove !stmmac_xdp_is_enabled(priv) guard in stmmac link down and up
  before doing safety configuration.
- Add target tree name in the subject.
- Link to v7: https://patch.msgid.link/20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com

Changes in v7:
- Use read-modify-write for XGMAC_MTL_ECC_CONTROL in both disable and
  enable paths to avoid clobbering unrelated control bits
- Remove safety_lock spinlock: in single-IRQ mode safety and DMA share
  the same IRQ, the lock adds overhead to every TX/RX interrupt; the
  drain/read race it protected against only risks missing one safety
  event which is acceptable
- Update commit message to accurately reflect all ABI changes: add
  missing hdmaee field, full list of new ethtool -S counters, XDP gate,
  and per-field safety_cfg gating; fix "zeroed safety_cfg" description
- No changes in patch 1, resent for completeness
- Link to v6: https://patch.msgid.link/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com

Changes in v6:
- Rebase onto latest net tree
- Add Reviewed-by tag for patch 1
- Link to v5: https://patch.msgid.link/20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com

Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 +++++++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 +++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  7 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  3 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 63 +++++++++++++---------
 include/linux/stmmac.h                             |  1 +
 7 files changed, 150 insertions(+), 32 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261217-stmmac-safety-fixes-7b91ef19b611

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

