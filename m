Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798617830;
	b=fZWUDqj3RscpjI8pYCCkZOJl3fQXlQjVWdVn1gsnxAvsX3gU5Othg/z4ZYiJrZ4cB7fM
	 CFBMid0maKnx4mYqbWsBOU4EeK/ZAheni+8PRIYjt83/nN9QfEFMdbVEwApvOE1JvDm4G
	 tz41E9BtqmLp7KeSY1PTOdGYIaGWzWAAvCxf0mdq3jhfFaKXHyIWknEU4nJx/w6hRhyRM
	 GhFXRP/5gJMUDx/naLxZK9vt/aN7L/BPXeevThBusMTEV6v9VP4Q++qnn/L2lcqAa8kq3
	 N/rf1u2tqvcbCJgbkW5K0ZK+2/e3NryePGDab5TWnLYCfz4VFNYloaf2TEAnAxbnEFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8B3JIO4ew5BD9npkdaH33yb+CsxUHok+jheZzGbieCI=;
	b=RMauwwFNeuZtJuuGMd6Ef1d1hmfgiTXF1Zfo27BDuBTG1Z4cxs1Jx6xd2w2fyv+9akI5
	 feGjpap0mxwUeAAV0P3Vmf5QzYuH2LIxt0zUhd3Yl9tgItLdV9yn8SyMo7RFuf2R90y21
	 oKGUdRo61SOVXasPrMC3pWfJ5tY+jnJe6fOD4GT9iTCU9a2DhnqVqMNkR2HpkI9J5v4yI
	 tQ8ehqxXHgbCinwjNcmTyjXsZtkJwNeTvCEthH/z1q82Mope6W+mk81Ojl82/Qw5ySPMp
	 hJrJoaGWR5T0qrqdYmE4j/Fsl5t+Tqq4+N/qxv03ojz6YZOGqU47Y7ks3yiKowSTnxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hf5Uodm0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YjlBXyZI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26D7606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hf5Uodm0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YjlBXyZI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a4p13440633
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8B3JIO4ew5BD9npkdaH33yb+CsxUHok+jheZzGbieCI=; b=Hf5Uodm090tNmoMi
	yGYgIn4M0meujxnAJtUUOoVeKlgtoUI9hHrQvRLJ0ioYF+2dppTPdZIKkqJJ4A9/
	kG0UcbEcZVhnNNfjI02bR9smTlVqzh5U6xcvEmNwtLtzwf5R1BfCm3gef+zYe+76
	D6WKz6m1OLTb+nKYP8LzEhW1PtVyuwS896aRkYYpxHu9o8frq627WJSMbcWhs+D7
	MLttx+8tE4Ee/eohR4nUIdhgG+wV22i2WmhbQIrSm57LlOsE+XrVkGLZNVENunWg
	K2wx1Cja9d8yNbdncbvMUiMkQ5VZyuavhSq+LzlUum88cnyZtX+XOX2JKO+22H4c
	6J/IlA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31x32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 08:03:48 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b8f15a023fso74517327b3.3
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:03:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798617827; cv=none;
        d=google.com; s=arc-20260327;
        b=YICFnpPRVK7nkbpUcCIblZwUjtaDv5s/zOGwyc4dL5zmGpcJ1/PGr4yJpt5EMjIlxI
         iOG+9DXNH7kXFMZuj8Lcr+uTWGqZff6KAoXM7gkXnH4D/rbJHqC8shQ4gSCP2FubBuvP
         r+30PLAe8XDE+t2McKYMhVseDU+GKwxzxrf3opyeUse+eLAuET/6u4H+/Lo5hPuRDRjD
         yubWaojDQrbeT938Mr+VznJ6PM8swMuZhJJlKDqmfqLX2xAW2Vko38Sr5jy9hJgAkhM/
         ecGt4sVcE1Obmz1NJXQCrZ7DLFrDPpHVuY+DkH5HSffYGOgeZ1qPicnEZsaRIKxIDt87
         +T3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8B3JIO4ew5BD9npkdaH33yb+CsxUHok+jheZzGbieCI=;
        fh=UYEJvSHZL+Z0q9gt3Jr+m8sRNO7mmHIQCb+sqPDXVc4=;
        b=ODBbncylNVJHk1Rf1nYtqc+M+OUACCvgKY+uxRunwTbf03K1CHVQ9MIw6NF8jpMjUg
         foGm2IzO57g88sJTD2SCKP0Nef6ZGoO7zl1xSOeAoyutfFKSBZ322vI9aKBredy7i1JL
         cEPY1SAbDMCllCHanGxjCt9tEcq2pXiw0DYU3mhg7HXn7wsWe+xzVKTEaqmQa0HMImwR
         FSUeshcyeq1+8j0F9Yn4Wu9MhRXxNqxJATWOuGTovzIsvJ3ADcIhBJyR6IitlfifUiGw
         YnzushfTsDqhAjXK+4cDtksc1xP8F9PlY3iisOOiiL+5Avbr12GH+W91baTcNbj1EmkW
         FkBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798617827; x=1799222627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8B3JIO4ew5BD9npkdaH33yb+CsxUHok+jheZzGbieCI=;
        b=YjlBXyZI+0stFisSNoQe/rarCcWjbsQDNz+9x5UiLR0OjL6rdHAFkHBB823k+wktNi
         6XH9ZTMaT9vojUNAQ+beAdiKMt+q5EePU9xVUg4B6ZAzZq0tArUwtcbOM1otDHLJ5FqP
         5orGnWu85SB4xQ7U0EPYFSoehdoZPj0cqNiP1m9RaW/+wB+WzCkTzIhgXVO6zwOhSFEq
         CVIKxs159F/Xew6lqNJnfCAofjthaHzVrTTohELOK0QwTvmRHctHABssGgWPy0oE5JN+
         UB4IgRaKX3cX7QsFM1bk7FlDd7vt1CWrbQUaHtLMgFXYyrZ2fkP9kLScLO53K7LqUPtJ
         CqIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617827; x=1799222627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8B3JIO4ew5BD9npkdaH33yb+CsxUHok+jheZzGbieCI=;
        b=al3haBg9IDgcrb7wKCnBVncBp1vPM/mI0+edRCKp0VHuh67QqBR0Vl/MQvk+FOpoSS
         83Gvy8UokRqt40isZPED6/4pgvqICPytwS1U1gIVajn9UA3UpTNE5M9Q5PydT5kkJ0sK
         hD/N96qyxOj9ejFvyudxBu3ZHiVD5zjzqEwxLy+ikDmtnWG8s7836PrWShat9BzIjSe+
         lOj6z1+rxC7AE3bm1odH7a0WuMS2P6g9+T/BD/2HKB54FQCci9lgFqGkzUUnp8mMa5zj
         QN6y/Wembx58Zvdtyja1sH5nYbepQDPMoD0TP4XFS/HdK26IdEoSmhTsS992BzwlGHF7
         q6lQ==
X-Forwarded-Encrypted: i=1; AL+hErEBR7HeUclU53M+Q+ThQzRdRZyCWDKn0XxeHuAEb1Isdjub299H/3BTu1KszEgpvWlQt6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGzm1rL1iTNy4j5dEia2pMYVhIbReU+BrvAA2mVZYkwG6igE8+
	HAkrvSruCggzla/gWbrJ16XwFpJpsUZYF/ca8PAkiNaE990vWtu19+oElhgxOCaQ/Dagn8+0VpP
	QKfQBjvy0gC688Xg+NfV+JU5uhCRpoNqpOaQAD3JEwO8JbDHDq2I8Pbab2vuyfS5U+/jSu4QaIn
	N/i0mFq3PbmUcqoobE+yDyqVDEsTyHRw==
X-Gm-Gg: AZFdTZcH+eRtOaVYBNhC3VuuAHp5mP6k2buqRYrxHuiKC0xLvOc0LFdGwIH11XE38KL
	qBWWXh9/cxmZuG8CjzOLlNT4Z4GUHg85xxuthoc/xju6OEg8KTfFxH9w14EIzvyP5wFUMb6Eg8I
	g2gRcLh5o3CO43ROhAGgE4f/ISG6ELrg1oJBG7+OT+zttV8883hELGU24HqG/sbOEEsvHB
X-Received: by 2002:a05:690c:800e:20b0:8b9:e51:6e2f with SMTP id 00721157ae682-8b9190992f7mr56169627b3.8.1798617826574;
        Wed, 30 Dec 2026 00:03:46 -0800 (PST)
X-Received: by 2002:a05:690c:800e:20b0:8b9:e51:6e2f with SMTP id
 00721157ae682-8b9190992f7mr56169337b3.8.1798617825764; Wed, 30 Dec 2026
 00:03:45 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-stmmac-safety-fixes-v9-2-5545d6eacf21@oss.qualcomm.com> <179854098111.2435140.6085230588765620133@kernel.org>
In-Reply-To: <179854098111.2435140.6085230588765620133@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:03:33 +0800
X-Gm-Features: Aa3M54q1ncv1qHCI7alwd3grcHARouzACYU1vWLmwcQyqMGj4ACwvMFCrzVzUDY
Message-ID: <CAPTcHHSaC0PbUDB5p+DBmBLtXA+AkWbuRmwGBu1BT_Zt9JgCpA@mail.gmail.com>
Subject: Re: [PATCH net v9 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX5Vw4hONTUgsy
 Es8QFbDzkkdqLyS/seMgnPqQpqrt7Z9HkGD3W9ZnBfOnqNAaoxOo0wVNFcI8U0jZSXFP4fgxPJL
 ter4Z/wKrLu5jswJ8aORht8VPQxWacPUtHAmL5TPVR/vPzVxZIVFWQ+qaMRUa4K2ytfbjYkUyHe
 ofukLlJbZEIkqKnucDiEzDc2r9/Dy8RyfrIREenRjErgPpWl4GW9N1BQm44q4O7M2k1rTt6MXQL
 VBy9WRRGYdSacsu5xORAeK95ClkjKFP6i/GCYJM5Zzsbz+YgCTb91FkH9e9ME2bIcGPTdbazYxj
 NexSut6ZNfKZRJ/S+lk7W0NgaHOKWNb85a63J3ZGPnxoRFwxrJi8c0fxrO0HH2gg55IQ+yLUES4
 uEAy5sOEnwKY8luYryAfaP9NTY5Yi9MSsRD0nLX6O4QUK+JjIzi4TOwrN+kLSIOnvntmCp4FBK+
 q8S1kCfSb9QPRnFVliA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX3yjEab5WIqn3
 qJl74rZFsEErQ1WMyK8frVYn+uqJK81Wdxj/EKZDHR+MIKWREzqTrWIs0xI/CK91wpaxl+quNtz
 0Zez29EMRpy2Htqk7nMyqcHrr5Ftdrk=
X-Proofpoint-ORIG-GUID: HxMyJhJVA-8E4QgzkZ_ra1Pwm5mac8CS
X-Proofpoint-GUID: HxMyJhJVA-8E4QgzkZ_ra1Pwm5mac8CS
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34bae4 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=pjuauYRTU51D1AynyfUA:9 a=qmUX2Dz-l-ay54cB:21 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=WgItmB6HBUc_1uVUp3mg:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300029

On Tue, Dec 29, 2026 at 6:43=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 13 potential
> issue(s) to consider.
>

Thanks for the review. v10 [1] has already been posted and addresses
the XGMAC-specific items below; replies inline.

[1] https://patch.msgid.link/20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db=
0@oss.qualcomm.com

> Critical: 0 =C2=B7 High: 3 (2) =C2=B7 Medium: 6 (2) =C2=B7 Low: 4 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The safety IRQ storm is still reachable on system resume.
> - [High] On the uncorrectable error recovery path, the new disable call
>   in stmmac_mac_link_down() is normally skipped.
> - [Medium] dwxgmac3_safety_feat_config() newly enables the MAC RXF
>   correctable ECC interrupt (XGMAC_RXFCEIE, BIT(16)), including for the=
=E2=80=A6
> - [Medium] dwxgmac3_safety_feat_config() sets XGMAC_CPEN (CSR parity
>   protection) in XGMAC_MAC_SCSR_CONTROL on every enable when asp !=3D 0x4=
,=E2=80=A6
> - [Medium] Attaching or detaching XDP while the physical link is down can
>   leave the safety checkers disabled after the link comes up.
> - [Medium] net: stmmac: XDP reopen cycles safety IRQs and races with
>   mac_link_up()
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in ECC
>   disable mask
> - [Low] The two safety_feat_config implementations treat a zero field in
>   struct stmmac_safety_feature_cfg differently.
> - [Low] If stmmac_request_irq() fails when __stmmac_open() is called from
>   stmmac_change_mtu(), the PHY is left powered up with phylink stopped.
> - [Low] net: stmmac: dwxgmac3_safety_feat_config() programs FSM timer
>   without tmouten
> - [Low] net: stmmac: safety_feat_config() uses fragile all-zero struct
>   sentinel
>
> Unanswered issues:
> - [Medium] The new status drain can silently discard a real uncorrectable
>   error.
>
> Disputed issues:
> - [High] Attaching the first XDP program, or detaching the last one, on a
>   running interface still requests the safety IRQ with the safety=E2=80=
=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but if the 'sfty'
>   interrupt resolves to the same IRQ number as 'macirq', no handler=E2=80=
=A6
> - [High] This problem wasn't introduced by this patch, but if
>   __stmmac_open() fails in stmmac_change_mtu(), the netdev stays up with=
=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but
>   dwxgmac3_safety_feat_irq_status() treats an MTL event as correctable=E2=
=80=A6
> - [Medium] This problem wasn't introduced by this patch, but a reset
>   request raised while stmmac_service_task() is still running can be=E2=
=80=A6
> - [Low] This problem wasn't introduced by this patch, but the debugfs
>   capability dump describes the DWMAC4/5 ASP value with the XGMAC table.
>
> --
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit keeps the stmmac safety checkers and their interrupts disable=
d
> until the link is up, so that stale or repeated safety errors cannot fire=
 the
> safety IRQ while stmmac_open() is still running. It adds a disable and dr=
ain
> step to the dwmac5 and dwxgmac3 safety_feat_config callbacks and drives t=
hem
> from stmmac_hw_setup(), stmmac_mac_link_up() and stmmac_mac_link_down(). =
It
> also moves phylink_start() after stmmac_request_irq() and gates the XGMAC
> checkers on the individual safety_feat_cfg fields.
>
> > stmmac_xdp_set_prog() can also hit the same storm. When an XDP
> > program is attached or detached on a running interface,
> > stmmac_xdp_release() frees the safety IRQ with the safety sources still
> > enabled, and stmmac_xdp_open() requests it again without masking or
> > draining them first. This path predates this series and is not covered
> > by this patch.
>
> [Severity: High]
> Could this path be closed in the same patch, since it leaves the storm na=
med
> in the subject reachable?
>
> When the first XDP program is attached, or the last one detached, on a
> running interface, stmmac_xdp_set_prog() in stmmac_xdp.c does:
>
> stmmac_xdp_release()
>    stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);   <- checkers still enabled
> stmmac_xdp_open()
>    stmmac_mac_set(priv, priv->ioaddr, true);
>    stmmac_start_all_dma(priv);
>    stmmac_request_irq(dev);                    <- no mask or drain before
>
> Neither function goes through phylink or stmmac_hw_setup() in stmmac_main=
.c,
> so none of the new disable calls run. An error latched between the free a=
nd
> the request fires as soon as the handler is registered, and an uncorrecta=
ble
> one then resets the interface through stmmac_global_err().
>
> Would it work to call stmmac_safety_feat_configuration(priv, false) befor=
e
> the IRQ is freed, and to enable the checkers again after stmmac_request_i=
rq()
> succeeds if the link is up?
>

As noted in the commit message, this path predates commit 5c2215167d12
and behaves the same before and after this patch. The XDP reopen path
has several related problems (see the XDP items below), and I'd rather
fix them together in a separate patch than grow this regression fix
further.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 1d1a36930ddff..72ce95641b2bb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
>
> [Severity: Low]
> Should the interrupt enables in dwmac5_safety_feat_config() also follow t=
he
> individual cfg fields?
>
> They are cleared here, but for any cfg that is not all-zero the later cod=
e in
> dwmac5.c sets them again unconditionally:
>
>         value =3D readl(ioaddr + MTL_ECC_INT_ENABLE);
>         value |=3D RPCEIE; /* RX Parser Memory Correctable Error */
>         value |=3D ECEIE; /* EST Memory Correctable Error */
>         value |=3D RXCEIE; /* RX Memory Correctable Error */
>         value |=3D TXCEIE; /* TX Memory Correctable Error */
>         writel(value, ioaddr + MTL_ECC_INT_ENABLE);
>
> TCEIE in DMA_ECC_INT_ENABLE is handled the same way.
>
> The commit message says a field of 0 now means "disabled", and
> dwxgmac3_safety_feat_config() gates the same enables on the cfg fields. W=
ith
> tgl_common_data() in dwmac-intel.c, which sets mrxpee =3D 0, RPCEIE is st=
ill
> enabled on link up. The matching checker is off, so no runtime effect is
> expected, but the two implementations now differ.
>

The unconditional interrupt enables in dwmac5 are unchanged from
upstream, and as you note there is no runtime effect. In v10 the XGMAC
per-field gating is dropped, so both implementations again enable the
interrupts as upstream does. Per-field gating for both cores will go to
net-next.

> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
>
> [ ... ]
>
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
>
> [Severity: Low]
> This isn't a bug introduced by this patch, but the debugfs dump disagrees
> with the meaning of asp used here.
>
> dwmac5_safety_feat_config() treats asp =3D=3D 1 as ECC only. For every co=
re type,
> stmmac_dma_cap_show() in stmmac_main.c prints:
>
>         seq_printf(seq, "\tSafety Features: %s\n",
>                    dwxgmac_safety_feature_desc[priv->dma_cap.asp]);
>
> On a GMAC4/5 core with asp =3D=3D 1, that gives "All Safety Features with=
 ECC and
> Parity Ports on External Application Interface". The "ECC Only" string is=
 at
> index 4, which the 2-bit GMAC4 field cannot reach.
>
> Should stmmac_dma_cap_show() use a separate table for GMAC4/5 cores?
>

Agreed, this is pre-existing and unrelated to this series. It can be
fixed separately.

> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 7f94b92125c35..032546abf0d88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -851,26 +851,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
>
> [ ... ]
>
> > +             /* 2. Disable and drain FSM/DPP interrupt sources */
> > +             if (asp !=3D 0x4) {
> > +                     value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +                     value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +                     writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +                     value |=3D XGMAC_DPP_DISABLE;
> > +                     writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
>
> [Severity: Medium]
> Does this block also need to clear XGMAC_CPEN in XGMAC_MAC_SCSR_CONTROL?
>
Yes. Fixed in v10: the disable path now clears XGMAC_CPEN, so CSR parity
is also off until link up.

> The enable path of dwxgmac3_safety_feat_config() in dwxgmac2_core.c sets =
it
> whenever asp !=3D 0x4:
>
>         value =3D readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
>         value |=3D XGMAC_CPEN; /* CSR Parity Feature */
>         writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
>
> Nothing in the driver clears it. After the first link up, a link down ret=
urns
> through the all-zero cfg path with the CSR parity checker still armed.
>
> A control register parity error in that state is reported as CPI in
> XGMAC_MAC_DPP_FSM_INT_STATUS. dwxgmac3_safety_feat_irq_status() always tr=
eats
> MAC errors as uncorrectable, so stmmac_global_err() would reset the adapt=
er
> while the safety features are meant to be off.
>
> > +                     value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_ST=
ATUS);
> > +                     writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STAT=
US);
>
> [ ... ]
>
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     if (safety_cfg->mrxfee)
> > +             value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error=
 */
>
> [Severity: Medium]
> Should dwxgmac3_mtl_errors[] in dwxgmac2_core.c gain entries for the RXF
> errors?
>
> XGMAC_RXFCEIE is BIT(16) and was not enabled before this patch. It is now=
 set
> on link up for a NULL safety_feat_cfg as well, because all_safety_feats h=
as
> mrxfee =3D 1. If the status bits follow the same layout as the enables, t=
he RXF
> errors land in these entries:
>
>         { false, "UNKNOWN", "Unknown Error" }, /* 16 */
>         { false, "UNKNOWN", "Unknown Error" }, /* 17 */
>         { false, "UNKNOWN", "Unknown Error" }, /* 18 */
>
> An RXF error would then be logged as an unknown error, and its counter wo=
uld
> never appear in ethtool -S, because dwxgmac3_safety_feat_dump() rejects i=
t:
>
>         if (!dwxgmac3_all_errors[module].desc[offset].valid)
>                 return -EINVAL;
>
> The new hdmaee checker has no named entry in dwxgmac3_dma_errors[] either=
.
>
> The commit message also says "A NULL cfg enables all features as before".=
 Is
> that still accurate with this additional interrupt?
>
Agreed. v10 no longer enables XGMAC_RXFCEIE and drops the new mrxfee
and hdmaee fields. The XGMAC enable path is now identical to upstream,
so a NULL cfg enables exactly what it did before. Adding the RXF/HDMA
error entries goes to net-next together with the per-field gating.

> [Severity: Medium]
> This is a pre-existing issue, but can a correctable error such as this on=
e
> hide an uncorrectable error that is pending at the same time?
>
> dwxgmac3_safety_feat_irq_status() in dwxgmac2_core.c does:
>
>         err =3D (mtl & (XGMAC_MEUIS | XGMAC_MECIS)) ||
>               (dma & (XGMAC_MSUIS | XGMAC_MSCIS));
>         corr =3D (mtl & XGMAC_MECIS) || (dma & XGMAC_MSCIS);
>         if (err) {
>                 dwxgmac3_handle_mtl_err(ndev, ioaddr, corr, stats);
>                 ret |=3D !corr;
>         }
>
> If XGMAC_MEUIS and XGMAC_MECIS are both set, corr is true.
> dwxgmac3_handle_mtl_err() then acknowledges the whole status and logs it =
as
> correctable, and ret stays 0. stmmac_safety_feat_interrupt() does not cal=
l
> stmmac_global_err() in that case.
>
> RXFCEIE adds one more correctable source that can do this. The same logic
> exists in dwmac5_safety_feat_irq_status().
>
> Would it be better to base the return value on the uncorrectable bits alo=
ne?
>
Agreed, this is pre-existing in both dwxgmac3 and dwmac5
safety_feat_irq_status() and is not changed by this series (and v10 no
longer adds RXFCEIE). Actually a separate path is already sent for
this: 20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a=
5@oss.qualcomm.com

> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index c311f4e5d2d5d..fdaa3eccfc3c4 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> > +
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
>
> [Severity: High]
> Is this disable call reached when the link goes down because of an
> uncorrectable safety error?
>
> stmmac_global_err() in stmmac_main.c turns the carrier off directly from =
the
> safety IRQ handler, without masking any source:
>
>         netif_carrier_off(priv->dev);
>         set_bit(STMMAC_RESET_REQUESTED, &priv->state);
>         stmmac_service_event_schedule(priv);
>
> phylink derives its current link state from the carrier:
>
>         return pl->netdev ? netif_carrier_ok(pl->netdev) : pl->old_link_s=
tate;
>
> The recovery path is then:
>
> stmmac_reset_subtask()
>    dev_close()
>       __stmmac_release()
>          phylink_stop()
>             phylink_resolve()
>                cur_link_state is false, link_state.link is false
>
> In phylink_resolve(), the check
>
>         if (link_state.link !=3D cur_link_state) {
>
> fails, so mac_link_down() is not called. The checkers stay enabled with t=
he
> handler registered until stmmac_free_irq().
>
> If errors keep occurring after link up, can the IRQ still fire continuous=
ly
> and starve the worker that has to run dev_close(), in particular on
> PREEMPT_RT?
>
> Would it help to mask the safety sources in the error path itself, before=
 the
> reset work is queued?
>
Correct, phylink skips mac_link_down() here because stmmac_global_err()
has already turned the carrier off. This is not a regression: before
this patch the checkers were never disabled at all on this path. The
storm fixed here happens before the link is up, when the checkers keep
reporting errors. After link up, the error leads to dev_close(), where
stmmac_free_irq() releases the handler, and stmmac_hw_setup() disables
the checkers again on reopen. Masking the safety sources directly in
the error path is a reasonable hardening, which I'll look at as a
follow-up.

> [Severity: Medium]
> Can this call also discard a real uncorrectable error on an ordinary link
> flap?
>
> stmmac_mac_link_down() runs from the phylink worker while the safety IRQ
> handler is registered and may be running on another CPU. The callbacks in
> dwmac5.c and dwxgmac2_core.c read and clear the status registers without =
a
> lock or synchronize_irq(), and drop the values:
>
>         value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
>         writel(value, ioaddr + MTL_ECC_INT_STATUS);
>
> For example:
>
> CPU0 (safety IRQ)                    CPU1 (phylink worker)
> error latched, IRQ raised
>                                      stmmac_mac_link_down()
>                                         safety_feat_config callback
>                                            clears the status
> stmmac_safety_feat_irq_status()
>    sees no bits, returns 0
>
> The error is then neither counted nor followed by a reset.
>
> Could the disable path mask the sources, call synchronize_irq(), and then
> pass any remaining status through the normal accounting?
>
The window is between the IRQ being raised and the handler reading the
status, at the moment the checkers are being turned off for link down.
In that window, the worst case is that one event is not counted and the
reset it would trigger is skipped, while the MAC is already being taken
down. I don't think that justifies adding synchronize_irq() and extra
accounting to the phylink callback in a fix; it can be revisited
together with the error-path masking above.

> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> >
> > @@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >                                  phy_modes(interface), speed, ERR_PTR(r=
et));
> >       }
> >
> > +     stmmac_safety_feat_configuration(priv, true);
> > +
>
> [Severity: Medium]
> Can this enable run while no safety IRQ handler is registered, if an XDP
> program is attached or detached at the same time?
>
> stmmac_xdp_set_prog() in stmmac_xdp.c calls stmmac_xdp_release() and
> stmmac_xdp_open() under RTNL, but it leaves phylink running.
> phylink_resolve() does not take RTNL, so this looks possible:
>
> CPU0 (stmmac_xdp_set_prog)           CPU1 (phylink worker)
> stmmac_xdp_release()
>    stmmac_free_irq()
>    netif_carrier_off()
>                                      phylink_resolve()
>                                         stmmac_mac_link_up()
>                                            checkers enabled
> stmmac_xdp_open()
>    stmmac_request_irq()
>
> An error latched in that window has no handler to service it, and it
> fires as soon as stmmac_request_irq() registers one. That is the storm
> this patch is meant to prevent.
>
> The commit message already mentions the case where the checkers simply
> stay enabled across the XDP release and open. This race is different: it
> is new with this patch, because stmmac_mac_link_up() did not touch the
> checkers before. Disabling them ahead of stmmac_free_irq() would not be
> enough on its own, since a concurrent link up can enable them again.
>
> Should the XDP path stop phylink around the reconfiguration, or should
> the enable here depend on the safety IRQ handler being registered?
>
Before this patch, the checkers were always enabled across
stmmac_xdp_release()/stmmac_xdp_open(), so an error latched while the
handler is not registered could already fire on request_irq(). This
race does not make that worse. It will be handled in the separate XDP
path fix mentioned above.

> [Severity: Medium]
> Can the checkers stay disabled if XDP is attached or detached while the
> physical link is down?
>
> stmmac_mac_link_up() is now the only place that enables them, but
> stmmac_xdp_open() in stmmac_main.c turns the carrier on unconditionally:
>
>         stmmac_enable_all_queues(priv);
>         netif_carrier_on(dev);
>
> The sequence would be:
>
> stmmac_open() without a link
>    stmmac_hw_setup() disables the checkers
> stmmac_xdp_set_prog()
>    stmmac_xdp_release()
>    stmmac_xdp_open()
>       netif_carrier_on()
> PHY reports link up
>    phylink_resolve()
>       cur_link_state and link_state.link are both true
>       mac_link_up() is skipped
>
> The interface would then run without its configured ECC, FSM and data pat=
h
> parity protection until the next full link transition. Before this patch,
> stmmac_hw_setup() enabled the checkers regardless of the link state.
>
The root cause is that stmmac_xdp_open() forces netif_carrier_on()
regardless of the PHY link state, which already makes phylink skip
mac_link_up() and the MAC link configuration today. Agreed the safety
side effect is new; it will be covered in the same XDP path fix, which
should stop forcing the carrier on and re-enable the checkers after
request_irq() when the link is up.

> [Severity: High]
> This is a pre-existing issue, but which handler services the safety statu=
s
> once the checkers are enabled here, if the sfty and macirq interrupts res=
olve
> to the same IRQ number?
>
> stmmac_request_irq_single() in stmmac_main.c skips the safety handler whe=
n
> the numbers match:
>
>         if (priv->sfty_irq > 0 && priv->sfty_irq !=3D dev->irq) {
>                 ret =3D request_irq(priv->sfty_irq, stmmac_safety_interru=
pt,
>
> stmmac_interrupt() checks the safety status only when there is no safety =
IRQ
> at all:
>
>         if (priv->sfty_irq <=3D 0 && stmmac_safety_feat_interrupt(priv))
>                 return IRQ_HANDLED;
>
> With equal positive numbers, neither path reads or clears the status. A
> level-triggered line would stay asserted while stmmac_interrupt() keeps
> returning IRQ_HANDLED.
>
> The in-tree arm64 device trees that define sfty use separate lines, but t=
he
> registration code allows for equal numbers. Should stmmac_interrupt() als=
o
> check the safety status when priv->sfty_irq =3D=3D dev->irq?
>
Agreed, pre-existing and unrelated to this series. No in-tree user
shares the lines, but it can be fixed separately.

> [Severity: Medium]
> This is a pre-existing issue, but can a reset request be lost if a safety
> error arrives after this enable while stmmac_service_task() in stmmac_mai=
n.c
> is still running?
>
> stmmac_service_task()
>    stmmac_reset_subtask()
>       test_and_clear_bit(STMMAC_RESET_REQUESTED)
>       dev_close()
>       dev_open()
>          link comes up from the phylink worker, checkers enabled
>          safety IRQ -> stmmac_global_err()
>             netif_carrier_off()
>             set_bit(STMMAC_RESET_REQUESTED)
>             stmmac_service_event_schedule()
>                STMMAC_SERVICE_SCHED still set, work not queued
>    clear_bit(STMMAC_SERVICE_SCHED)
>
> The task exits without looking at STMMAC_RESET_REQUESTED again. The carri=
er
> then stays off with a reset pending until another error, a phylink resolv=
e or
> a manual down/up.
>
> Could stmmac_service_task() recheck STMMAC_RESET_REQUESTED after clearing
> STMMAC_SERVICE_SCHED?
>
Agreed, pre-existing in stmmac_service_task() and independent of this
series. It can be fixed separately.

> >       stmmac_mac_set(priv, priv->ioaddr, true);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, true);
>
> [ ... ]
>
> > @@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       goto clk_unblock;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
>
> [Severity: Medium]
> Is a disable bit for the DMA descriptor cache ECC checker missing from
> this list?
>
> The new defines skip BIT(5), between TSOED and HDMAED. Elsewhere in the
> driver the descriptor cache comes right after TSO: XGMAC_DCEIE follows
> XGMAC_TCEIE in XGMAC_DMA_ECC_INT_ENABLE, and dwxgmac3_dma_errors[] lists
> DCES, DAMS and DUES after the TSO entries. That hints at BIT(5), but it
> is only an inference from the layout, and you said in an earlier version
> that your databook leaves this bit undefined.
>
> The question matters because the disable path in
> dwxgmac3_safety_feat_config() would otherwise leave that checker running
> on cores that have it. Clearing XGMAC_DMA_ECC_INT_ENABLE masks only the
> correctable errors, so an uncorrectable (DUES) or address mismatch
> (DAMS) error could still assert the safety IRQ before
> stmmac_request_irq() or while the link is down.
>
> Could you check how this checker is turned off on cores with descriptor
> cache ECC? If the databook has no control for it, a short comment next
> to these defines would help.
>
I checked again: BIT(5) of MTL_ECC_CONTROL is reserved in the XGMAC
databook, and there is no separate descriptor cache ECC checker disable
bit in this register. I can add a comment next to the defines if there
is a respin.

> [Severity: High]
> Does this comment hold for stmmac_resume(), which also calls
> stmmac_hw_setup()?
>
> stmmac_suspend() in stmmac_main.c neither frees nor disables the safety I=
RQ,
> so stmmac_safety_interrupt() is still registered at this point:
>
> stmmac_resume()
>    stmmac_mdio_reset(), stmmac_legacy_serdes_power_up(), rtnl_lock()
>    stmmac_hw_setup()
>       stmmac_init_dma_engine()
>          stmmac_reset()
>       stmmac_core_init()
>       stmmac_mtl_configuration()
>       stmmac_rxp_config()
>       stmmac_safety_feat_configuration(priv, false)
>
> If the block lost power during suspend, or if the software reset restores=
 the
> default-enabled checkers, the live handler can fire repeatedly before the
> disable call is reached. Can that lead to the same storm and RCU stalls
> during resume, plus a dev_close()/dev_open() cycle queued by
> stmmac_global_err()?
>
> Would it be possible to keep the safety IRQ disabled across the reset, or=
 to
> mask the sources as soon as the registers are accessible and again right
> after the reset?
>
This is not a regression. Without WoL, stmmac_suspend() goes through
phylink_suspend() -> phylink_stop() -> mac_link_down(), so the checkers
are already disabled before suspend. If the block loses power, the
window between stmmac_reset() and the disable call in stmmac_hw_setup()
is only a handful of register writes. stmmac_global_err() only sets a
bit and schedules the service task, which needs RTNL that
stmmac_resume() holds, so the worst case is one extra reset after
resume. Before this patch, stmmac_hw_setup() enabled all checkers on
resume regardless of the link state, so this patch narrows the window
rather than opening it.

> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (priv->hw->rx_csum && !ret) {
> > @@ -4289,14 +4304,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
> > @@ -4304,8 +4319,6 @@ static int __stmmac_open(struct net_device *dev,
> >       return 0;
> >
> >  irq_error:
> > -     phylink_stop(priv->phylink);
> > -
>
> [Severity: Low]
> Dropping phylink_stop() matches the new ordering, but is the PHY now left
> powered up when stmmac_request_irq() fails during an MTU change?
>
> __stmmac_open() in stmmac_main.c resumes a suspended PHY early on:
>
>         phylink_prepare_resume(priv->phylink);
>
> Previously phylink_stop() -> phy_stop() suspended it again on this path. =
The
> stmmac_open() caller still disconnects the PHY on error, but
> stmmac_change_mtu() only frees the DMA configuration. The PHY then stays
> powered with phylink stopped.
>
> The ptp_error and est_error paths already had this gap. Should the error
> paths in __stmmac_open() undo the phylink_prepare_resume() call?
>
phylink_stop() was dropped because phylink_start() now runs after
stmmac_request_irq(), so calling it on this path would be unbalanced.
As you note, the ptp_error and est_error paths already have the same
gap, and the stmmac_change_mtu() failure handling has larger
pre-existing problems (next item). Both can be addressed together
separately.

> [Severity: High]
> This is a pre-existing issue, but can a failure here during an MTU change
> make a later interface down hang with RTNL held?
>
> stmmac_change_mtu() in stmmac_main.c does the following for a jumbo MTU
> change on a running interface:
>
>         __stmmac_release(dev);
>         ...
>         ret =3D __stmmac_open(dev, dma_conf);
>         if (ret) {
>                 WRITE_ONCE(dev->mtu, old_mtu);
>                 free_dma_desc_resources(priv, dma_conf);
>                 kfree(dma_conf);
>                 ...
>                 return ret;
>         }
>
> The device is not closed on failure, so netif_running() stays true with N=
API
> disabled, the IRQs freed and the rings released. A later down runs the
> release a second time:
>
> __stmmac_release()
>    stmmac_disable_all_queues()
>       napi_disable()
>          napi_disable_locked()
>
> which waits without a timeout on bits left set by the first disable:
>
>         while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
>                 usleep_range(20, 200);
>                 val =3D READ_ONCE(n->state);
>         }
>
> Past that point, __stmmac_release() would also free IRQs that are no long=
er
> registered and use the stale ring pointers copied into priv->dma_conf.
>
> A stmmac_hw_setup() failure, such as a DMA reset timeout, reaches the sam=
e
> state. Should stmmac_change_mtu() close the device when the reopen fails?
>
Agreed, pre-existing in stmmac_change_mtu() and not related to this
series. It can be fixed separately.

> >       stmmac_stop_all_dma(priv);
> >
> >       for (chan =3D 0; chan < priv->plat->tx_queues_to_use; chan++)
>
> [ ... ]
>
> > @@ -879,10 +963,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> >
> >       /* Program the FSM active timer so the timeout checker actually f=
ires.
>
> [Severity: Low]
> Should the FSM active timer setup that follows also depend on
> safety_cfg->tmouten?
>
v10 drops the per-field gating, so XGMAC_TMOUTEN is set unconditionally
again as in upstream and the timer setup is consistent with it.

> XGMAC_TMOUTEN is now set only when the cfg asks for it, but
> dwxgmac3_safety_feat_config() still programs the timer whenever the
> clock rate is known:
>
>         if (csr_clk_mhz) {
>                 value =3D readl(ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
>
> With a non-NULL cfg that has tmouten =3D 0 and some other feature enabled=
,
> XGMAC_MAC_FSM_ACT_TIMER is set up with the 4s timeout for a checker that
> stays off. dwmac5_safety_feat_config() in dwmac5.c tests both:
>
>         if (safety_feat_cfg->tmouten && csr_clk_mhz) {
>
> No in-tree XGMAC platform passes such a cfg, so there is no functional
> impact today, but using the same condition here would keep the two
> implementations consistent.
>
> [ ... ]
>
> > @@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     unsigned int csr_clk_mhz =3D 0;
> > +
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_dbg(priv->dev, "Enabling Safety Features\n=
");
> > +                     if (priv->plat->stmmac_clk)
> > +                             csr_clk_mhz =3D clk_get_rate(priv->plat->=
stmmac_clk) /
> > +                                               1000000;
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg,
> > +                                               csr_clk_mhz);
> > +             } else {
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     netdev_dbg(priv->dev, "Disabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg, csr_clk_mhz);
> > +             }
> > +     } else {
> > +             netdev_dbg(priv->dev, "No Safety Features support found\n=
");
> > +     }
> > +}
> > +
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> > +
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> >
>
> [Severity: Low]
> Would it be cleaner to tell the callback explicitly whether to enable or
> disable, instead of passing an all-zero cfg?
>
> stmmac_safety_feat_configuration() already has the bool en, but it is
> turned into a zeroed struct that both implementations then have to
> recognize field by field. The cfg pointer now has three meanings:
>
>   NULL                   enable everything, no disable or drain first
>   non-NULL, all zero     disable and drain, then return
>   non-NULL, not all zero disable and drain, then enable selectively
>
> The open-coded checks are easy to get out of sync with struct
> stmmac_safety_feature_cfg. They already differ:
> dwmac5_safety_feat_config() does not look at mrxfee and hdmaee, and
> dwxgmac3_safety_feat_config() does not look at epsi. That is harmless
> now, but if a field is added later and missed in one of the checks, a
> cfg that sets only that field would silently disable everything.
>
> safety_feat_config has only these two implementations, and
> stmmac_safety_feat_configuration() is its only caller. This patch
> already changes all three, and no platform glue driver calls it. Could
> the callback take a bool enable argument, or could there be a separate
> disable callback?
>
v10 detects the all-zero cfg with memchr_inv() in both implementations
instead of field-by-field checks, so a new field cannot be missed. An
explicit enable/disable argument changes the stmmac_ops callback
signature, which I'd rather do in a net-next follow-up than in this fix.

Regards,
Hongmei
