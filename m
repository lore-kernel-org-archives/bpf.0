Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905989;
	b=QeFLyESZnAv1dGESNOytrPJst+QybjI3sLN1iZDFu3S4Y49jtDbyQl6yMBm0Ad44AyjU
	 Q5wvzzenJ0+LFDkf2Fmo7kTsK5cqZWOYhi0JWnbdrQ1yfSIKcGHDMlKdF0NEyQzWYt8Du
	 B97BbOYrvyJbmWtlxL4ToHFIcHgC4lAx7Mzhi91I5fLXYkXRSzUQAvNANE4CImU0hkata
	 yDvOgRkuZZCTKDCwPIew/AhIVldg7+djERu9LXpQ+bD1vQinW4Bw+S8PhS56+mBOzYnrd
	 y7xeQhyGuJIxO3TssOwLfG+Z8l+Cwk+CwQJ+q5s3sKsOKs2LQQATG1n7/T20rQXwiew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
	b=pnOO3G1sSrh7Obq1rzIezpjJiUqLHT1gXIIUGGEgXhMuBZ8ltYPWFSw+Zp/l8R+XY/Rg
	 QekO5I7EJOBN/lbovkUFGBs8hcMOdl4EdmUCjNQw86PxkR1gp0WZH5+OCxDp0Vbf2SsWX
	 NT9RdMiHiyS/FwTx4miXDweUzgXly6i/pfcCW8sNbEZE+cy8v5CdhXKX5T6g6tF1zzjRR
	 WWpkHKbPaoD3R0q6KiTq1RnWezmi8pf2AGQyO3mxZ3Jo3cHb4Uvt3kclQRFeutSRp9tVS
	 34zBmmwg+x3jIQJ+p6MjEB0LEC9fFjagrK/3kwbo1sMPPn7cV2CKoBuTH+e+lAVxwIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ld8HRgxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E742606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E742606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3v1NuN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ld8HRgxJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k1Xc3065780
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=; b=c3v1NuN0WVO1qT7J
	3eEO7Q6cLJSo4bBgWtFBq9Art4t9OFLJLiBSItPOQkh7BK2r1SOkkbw6wVK9DPd3
	jCJsfP98ZQkEZs9qo63rskGpQ74YON6D/6JjPjmUMsD09KMpzImLFG/WxGKN8woG
	x4vcq9Pa/aVDApmDOccWbAJcH4UIwVHElMSP2dFT7Wrpa4d3lYXYBvGJyfk5Ny0U
	mDyRGbi1zi8YR0EGWtW5cIHJiGa1FDzYYssmBsm1KhG7LZE+y8/gIkzwRgXvitpr
	unHpxLXjtEbawCGD1Byyeg6IH1KBzW5gYwyDDwwsyMg1qK/nvufauoOxigvZxO4b
	76JE4Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pj9qt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:19:47 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b903502fabso5263457b3.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:19:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905986; cv=none;
        d=google.com; s=arc-20260327;
        b=OUWiPcB92Mu7e3cz/mSp5phCapAIIluJ4wNGXi+vFMC2icjnKfLX2ldIRoSq9l3NH8
         8coOIOZYWWIB5C4fOZG1f1ZzxkcF9crqw5zkzTqMsUGY574hSOAC2bxFyaSmZUgVwXAz
         6XSYamqKJZkcZ0ljvmxIUWsuOWSk5ZnqdBBcLXhShNzz5JpzGKFtaM1CiS67Z98XcBZ/
         5jHSWBGhXRw3zdHCmuX0DxGZ8OqIgTx2umXkSZQC5iC8IBYuAm4aiOUF/WemcxtVoxKX
         NJ8LHbHPgtYmIoidAUaizuojVYklqDJSazTOTCrPT9tsBGJGm4Kq7QmY/JP36IvdFHkW
         n2Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        fh=Iy+UpJaYyEC6ufhCDm1Lj12qWWZilRGyPKuddsrKIBE=;
        b=W+1tIeLAXuWsIntsVme6ehkxrdSJGPmQgYUZl5sVta7vvk09q6GaK0Gh2JNTVZgF9o
         W1ge5yPr60NRrOyLJijCKPZziBmXKO4z74JlmDdYQm3nyT3G5Z7Jgz6r3+P9ur9D/Zv8
         NQSMlUY3/FlVLJrVcwpfIp0vvJ66YMjtZ99eCtN5RcjVuGbfJagEM2Lx3W2j3x8KLYQ6
         1GlV0E8t98KOIEApNGdZU3NAj7PTNMGd7tD/Wz/mav32OarMUdLwVTE5IBFvByDYp78u
         IMSRmdO71Hr25BrkF9CrIF/y65HLjvqEfmaWHVxo5gYLRaWUxthK0WnWO4MnxZdU1Uym
         nrbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797905986; x=1798510786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=Ld8HRgxJMAXy67Vja04rn3Oh4+5s/mSGHvAkT12ScpFIWKIRVbo8e789zyJngDU8KM
         H7q2E+Ud4E63FPuqh0NdM5hp5oBFvVCbtqS8LRT2wAAgwqMcBaJ23tODE6oaMCeMEh8E
         73lh8D9QNX65hAnGl0/3UJqVsQyhJYCCVpy0ei71XwHGozUaag+OoQjDw4raYJP5Snca
         76Qtb/h9GasEv58q2mZqMlDsniOAI/psZ/FOiYiAS+fhxrrQ/jgkmvO4Wr15XfUj8gj+
         qVQATSJtruUH8RIboyd/pbByP+klu4Yj+BF0qwK0xjhuSYMAHc9LBVLiycBYhaGkSias
         5Taw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905986; x=1798510786;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/OKDSSrr7tMWt2rHJ+AT9nuUAcQproEkw6FMGey3rA=;
        b=bJc3TGI/blFhVs+ERs44/c9N11n1cqnvXV1ruY8OMt0lOf+yis8JwtPYwCdSwuDwt1
         NetuFi0XzLWXDD7yvX5mlv4ieXBKRBP7nmfrlgDY2A3rPsh0LARlE1rHsFqSN3Z0F8vc
         Ri03qMBoEUDgRD2AxwAAxb/E7lkKOQVyT2O0vtHVrSN4vX4MXfVfk3J6UcYBETaijGkF
         2tOk62gszEECPF1q3f2K7HLGBNKxMnfXZBJldSvDhJZ1lx4ISI3smoEOmyIiPfepEIQd
         BeU+azKlPQxDcW3oornVGBQYTjgFMeNNGjmayjOGvWgCke3oj+1JpfL5mpOquQ+pxvkC
         9MEw==
X-Forwarded-Encrypted: i=1; AL+hErFZR5BzhUdnqPxdbrlOXja3iuszp6agSN0zdgjbN/ZLQCbmneourQ5Q9sA1bAhPWZ91N98=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwgqT4cWe85zP23MA1j6thlC1i9IaGAcCUfXB1SEVySu6Lw7V6
	hIWPWauVYpdixk84Q9bBS674PK6dLIEUKQUK9e0sCBzy6SX0C9C1R7mfT2cXeFRLkGk0IzSdCgI
	QTRoKeJcTtW4YaqYicGe1AyAhbb99uldYlu5NvDbIgSxJiQ0os4Ct+ltsmzafub2Pbs/8sLY8HC
	f5QwDoCAHkMN+Rcjq50oTrEBGfik5iLg==
X-Gm-Gg: AZFdTZe2O4XK+MpSy9VJJmuxippWEVXQ4Jeslwa7B6oLhyrLtvN5VyI/rZL7854v/jI
	qjE3Ld7RzZE+V0IYW3Ghozp0G7NYHcCI1w+Z4bF5h8hieTWr6JLWvbQv28jRhhl08/HQLYmoKVb
	HmfIx4D/mzz7UjsJXXoJJTo+Uj1pSFyUqCMCrYusX+Ffnz5cskUs/jHFCmKONJ9Vbz2aaF
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b919297dfbmr2126127b3.43.1797905986140;
        Mon, 21 Dec 2026 18:19:46 -0800 (PST)
X-Received: by 2002:a05:690c:f82:b0:8b4:e905:e785 with SMTP id
 00721157ae682-8b919297dfbmr2125807b3.43.1797905985477; Mon, 21 Dec 2026
 18:19:45 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com> <179783995732.3147.10385315819650287785@kernel.org>
In-Reply-To: <179783995732.3147.10385315819650287785@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:19:33 +0800
X-Gm-Features: Aa3M54qS9KOAah4WwcPXRw5QmMy2LNqxttzD8oEP3_uG-xE0kvigEVY6vqh5X-w
Message-ID: <CAPTcHHSn6=VsbS-ehWKfw_VJmjfo+UguxEfQyVdSi6D9xuyY+w@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29de43 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=0wrxjEsnTtJ4lXzq7f4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX24iB47PCBd0W
 yEOPTDIIsVYpeUu99v6gp3481gOgaIfxpSgpHOroBLDfAjAQjzHLsnvD4AprPwh2CRiR2Sbw0t3
 /y6g1amMv19v1F0RxvSP+7lBrxg0hV0=
X-Proofpoint-GUID: sH47NcVUqAyI3H6lPTqp4uPQRvZYWk4c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX2HaWbmxnXK34
 VjZz5MMNGA2mXMO7pILD9zUzWQaFcWXl1eqIaTWlvAJvAiVrbSHc2VjhOHvXnyveXxw+mTRKJJL
 9QOOzTYf41pgdFbw2r3DA25/We4UKnkhGvKoo8nA6BOPJGfZpiDVQYnBSPFPLIDKjntctlhpEPo
 L1LKs0GRo0uoNic5Deb1yEJoDToYBOpEVUHv2fTJoi1S6q0+9InHCvWKASEpQEnssKO4TPXdz3R
 EXZMQodnRrxsIiFgZ7C2T8ucSyUvzqQg2R80cPTskXaztFNChJhSea3v1nqbTuF+yL3JQ89KSIl
 0vkcnfpn6htcezyeZRLZLIUSbXrWoIBZoT2gGSL6GSghkwlxthlHnd3dlVwViYWM4ykgMzKn7gg
 i/YKMvS2MIFNTryWIb/pBZvm9qTWle1gAXWzicfeKDKVLCCOGwACeQ9WoBmushw0RA81//YDalt
 wMapXZXqG+42ygetz0w==
X-Proofpoint-ORIG-GUID: sH47NcVUqAyI3H6lPTqp4uPQRvZYWk4c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220006

On Mon, Dec 21, 2026 at 3:59=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message understates where the fix applies and
>   misdescribes what the code does.
> - [Low] After this patch, the comment in ethqos_scmi_setup() (dwmac-qcom-
>   ethqos.c lines 848-859) no longer explains why the code is there.
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This patch adds a pre_reset hook to plat_stmmacenet_data, and
> stmmac_reset() calls it before the DMA reset. The Qualcomm ETHQOS glue
> uses the hook to turn on SGMII TX-to-RX loopback and the functional
> clock. Without this, the DMA soft reset can time out when the SerDes has
> just been powered back up after a safety error triggered
> dev_close()/dev_open().
>
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
>
> [Severity: Low]
> Is the safety error path the only way to reach this timeout? Two
> userspace paths do the same release/open back to back:
> stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
> (ethtool -L).
>
> stmmac_reinit_ringparam()
>     if (netif_running(dev))
>         stmmac_release(dev);
>     ...
>     if (netif_running(dev))
>         ret =3D stmmac_open(dev);
>
> Both paths run the same sequence: serdes_powerdown(), serdes_powerup(),
> then stmmac_reset(). By then ethqos_mac_finish_serdes() has already
> cleared the SGMII loopback.
>
> stmmac_release() drops its runtime PM reference with the asynchronous
> pm_runtime_put(). stmmac_open() takes it back right away with
> pm_runtime_resume_and_get(). So ethqos_clks_config(true) never runs in
> between.
>
> The new hook in stmmac_reset() covers these paths too. The only caller
> of stmmac_reset() is stmmac_init_dma_engine(), so the hook runs before
> every DMA reset on every ETHQOS variant. That includes RGMII-only parts,
> where qcom_ethqos_set_sgmii_loopback() returns early and only
> RGMII_CONFIG_FUNC_CLK_EN gets set.
>
> Could the commit message mention these other paths? Someone bisecting an
> ethtool -G or -L "Failed to reset the dma" failure could then find this
> fix.
>
> Also, plat->pre_reset() returns void and only writes two wrapper
> registers. Would "pre-reset setup" be more accurate than "performing
> the pre-reset check"?
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..6596b5b9d74ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
> [Severity: Low]
> This isn't a bug, but should the comment in ethqos_scmi_setup() be
> updated? It still says the explicit ethqos_clks_config() call is what
> sets up the wrapper before the first DMA reset:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_scmi_setup=
() {
>     ...
>          * whether the device has already gone through one real suspend/r=
esume
>          * cycle in the meantime. Call it here explicitly so the wrapper =
is
>          * always configured before the first DMA reset regardless of tha=
t
>          * timing.
>          */
>         plat_dat->clks_config =3D ethqos_clks_config;
>
>         ret =3D ethqos_clks_config(ethqos, true);
>     ...
> }
>
> With this patch, stmmac_reset() sets the SGMII loopback and FUNC_CLK_EN
> bits through pre_reset before every DMA reset. That guarantee now comes
> from the hook. The rgmii_base mapping and the link_clk handling in
> clks_config are still needed.
>
> Neither comment mentions the other mechanism. Could the ethqos_scmi_setup=
()
> comment point to pre_reset, or the new comment mention the older path?
>
> [ ... ]
>
Will update these commit message and API comment together with patch 2
code change.

pw-bot: cr

Best Regards,
Hongmei Xu
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com
