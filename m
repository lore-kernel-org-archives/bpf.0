Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041570;
	b=lbiBCMNdNihD9pgMcnCcVqwf3XBgTo6DHfZXjYR8b0Th4DtvZyDO5yENcqWhBLypj4vU
	 WxjvkkoW9uUSFNBKg2kQgzypyPoOuNV45SRSp/l8b74MwRLRM8Tl9JVFQAjNn62fVrij9
	 liXmRIZO/9JM7gigr5WNGPKr2XFphyMdWSRfAa1lgU/FwiDmSBs2fTAeM7g0jOpwx3c1/
	 CTNynUo16BbalRG2c7MgFuE6ki1CmAJgnSgV/NdXvDS3p3YE9VS86Tdkq84hcsKDGKPjP
	 5tTnee4vBRwwPOcSuuVFCTOChh9bgGVlXXnMhmlZRanRliS7E3JMVDAgYr+XL0+MP6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
	b=v8nf9aqiXrtqLH+IYAZL0pCBrLoVn5y1D4VknVK5SBYgtXv5Yn2b2uGf02ics+An9VM+
	 TR4Zi8Nu7OZRcl/j0AHoc86NheMrpHCDcJuuyPX1kuc0EhUe3gipTqNB6lOxv6fx0BxU4
	 YcJgeKn1q7yZg/a6YorDJJBW0G/jg8Qfm4GgBzMre8WqDtP6nYh1yhQNLvV+2VNafPQ38
	 7Z2qlToG4iGeXNXWOnG4kkpT9Tn1tb2lzdBCN67RkuxdAZJoJVYuQqLIrb/Ddk/k7N2iX
	 oIbh8e7fdcDmRHhy6KvPy+9JpxeNLB8s7M83bypiufiGqIlrL9y2vb1Qo2oO6ujjZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1DWOMU1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0of8Lp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AF5606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1DWOMU1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0of8Lp4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpWIE1888734
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 15:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nQQ3Emi2VBMaEBtxqYH8rErG
	nPGftzp/H06re5nMlqY=; b=m1DWOMU19TNJgLFCvGivCL+EINkFBtUSrhdAs90v
	vbLPAtaXp773sLR9EbvE6jmm5qJ60wm0vZ2nQ88w026lwXim3rQBo9Zmmxg4j3i7
	nSMOpkTcGjWv6SwVRFT9LeJeC3OTkVONJM3nJ4TT0AtooU2D2o4boFRIjzGZZLDA
	f5RzuDlQ/v25rVG2HAww00/emnESgteTxS5wrqdiaYGvLaOl2XHrT6y5RbqBq5ew
	9cVTpqWB9w3w6QMcBI28Rzas68XYGTFRvZ3gSCu4i4/5OYupZDmyQP8bWb/yGgNh
	pGHN1pKogsXan4vqkZqbOSI23qkLrFGkK0tdJV90X+0dEw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcehb86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 15:59:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9534bc86563so346322585a.1
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 07:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798041567; x=1798646367; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=J0of8Lp4BSXYfJThsaFhFGQ1zxbFON7VNtCGNjOBFeRRhFEH0ldQh94VVbHF5PLcOk
         vSKUEcay6zUE7tAC2/ZEJj5P8HjQZwHNxIhnhBsFxekGqfCeLH/WIjo/KFPvLiAidogk
         jkS+eQM89VRz352kUFvy2XOJMISn/dxxOxeQekKJh4wIlrN1bNZ/X4QSXT0SAgvO0qzK
         wjs5bjS9VT7uGOMAP6Jff5bRjf2Ft573v8o3x029YNIulLqwl36Iz/IhdfRit+QMKlGz
         K0t7tuAO5QGZ4EYu7yGZER6XZz9epb6N28vG3/pTVg4nnZhcDhn2Np6lVHQLc9ZWdW8r
         m43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041567; x=1798646367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQQ3Emi2VBMaEBtxqYH8rErGnPGftzp/H06re5nMlqY=;
        b=VEBWdnm/Dmpq6jb18TRv4huBS8ht1zbgRt0gQMoXNk6qCxspUZBIc5uBDYUV+Uj6/c
         FtA/HZXscnrjvSRYuSJjkQRrxkS+C1uO0ij+LeUIA1wG4zfQ+83fDsuxfB2CJjZgSxqZ
         L6NP+yCIzxf1RNmWFkqn7qLV5rGvXS9rxA/Y6Xcv3DPGDAVydq0IHsMl06NksqQ11HfL
         TVg2Gogbvtu1n3TQBAK9g68btK+YW++M0hDKDi2pObIjWevJTkCRJS/LMJhE29PNen3Z
         g+wDVSxGvpfXpCrBN2NfyeLUC+qjEE2u4in35gWOO36FwEkYIdNwhmjNSthTXiuMQvQD
         qIYA==
X-Forwarded-Encrypted: i=1; AL+hErEpWSvTW+YGOKRuLU6tgBGWgLMK7h/nRllyaQ15K2YQxVkvt7R7Hy7vAa1wWK+cnW9UsZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcMm4I85P4XPbaX9HrS3k8y6yLnEs4ywoT/EpxVGYa8YbgFAMG
	wBRLjzIE/fu5fACh60Cre/grYFVmC7/Ep1WIt1BJ0OJc5ldg4LwRmghNeczYTwLx9jyUOrjiPBf
	jiW2TvCTnlfCcvQussqKEI4d7/TopI7GA17DKZvE9kWJk+o3Cayeh/zQ=
X-Gm-Gg: AZFdTZdBFRqZeH9Xn0GCwdD7y/hkNQdA0kM8QEFE40JC9Wj0S4BBXsE4uCqT4zb1dOZ
	lKzTdzwZ6Dbx32gqcKf7Kt29LUWMlhSHWBAGzR6b5ii05NsEi6oR8hG47AqDSRPSgfEW0u0FpAf
	/l0f3RnZO7/M8YQmi24HgzHXFF4QxgWQ49Ed+gD0Wvk/Uir6snmF9JR18H+jq38IuSPJCRv+Stl
	vKWmyb+pZjnZ4cgC+KeH/st/Qo+SWvl/Hf/lk6bqJ2zKKxPd9fQJ8YCH+jAgbX0v0TsNpcxpvlL
	xIncLLxxmQ5PbxKr2vGaOapg+4OhCLyyjk4QI3QTbQl6okzgqcNhriYxU+zvfhaVqnO2cTRnwGF
	q02zYBJ0QE/ns+XKTcwlBP4IM4GmFjPcD+DRSlNN8IoPTllmHn1Y4p/j5zPeagtBcw5tWig6KCN
	Q=
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092867985a.50.1798041566462;
        Wed, 23 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:955:b4f3:4b3 with SMTP id af79cd13be357-9562c9bc244mr1092863285a.50.1798041565992;
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm255971115e9.1.2026.12.23.07.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:59:25 -0800 (PST)
Date: Wed, 23 Dec 2026 16:59:24 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayvv3BS5IHt0xQ9w@lore-desk>
References: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
 <179803124857.3287.1220194533431381083@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="P7r5fw6Cy+RtWIWW"
Content-Disposition: inline
In-Reply-To: <179803124857.3287.1220194533431381083@kernel.org>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2befe0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10
 a=g_nqLY6ndgkNY4-M3IcA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: y9s2p3-hffkMz8aSftijZrBPehuS-SW_
X-Proofpoint-GUID: y9s2p3-hffkMz8aSftijZrBPehuS-SW_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX9Z+HtCO78HRv
 FeEuZcVcY8H573tktM0aJUkqETxD7Pp43dewFnRRH+2cKYAhpjV8tRvihftbhKHNUkrWNAFHxGS
 I0RHJRn8QK0BzAaFMjt/jF6UjGmZQ1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX7y2acoFSilWy
 mvyISn6FlOGersFT9pBS6vrvqHV7wOXUf7jPsfLzftIfdvG9hUtdA2b1VowWT5iDFxJImyesDWy
 +x0GlR+z+0l825DzqxUOITnNbGXRIowqel5xSyZxKVEN9U4r/nLTMN+BX9ZTGz//h3mJKrqrsDw
 j35XF+ZXROqLRgcGrZVU48JBTndoYvL371Szs3iU6HUyPwBjH1DExcRfE0OcpDJz1dsN6ugL7WN
 AkeD7093W3jv2dgxwdoCQQXpG9pVEQQipdNdQCOVMTCKlr1GtE8r8IzT2o/221G1U9hz91wFcIR
 5FkPJBJJS7ANArgKuUXUbK+7HI/KItPLyTdpz2GXPtdDNzvSpigoqcofqbL8Stm/syRFnmgpJIs
 QbwkmmFto+/0vHcElZ/hhLF1YDOk3uXKhIZuai1KF+lFUkS6wZSsuxiWZbJm+Dcv3sv7nUFss2S
 v5i7jlQCZRxll7n66TQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230061

--P7r5fw6Cy+RtWIWW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 23, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue has been reported by sashiko in
https://lore.kernel.org/netdev/willemb.2f46da59961e7@google.com/

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have not been able to reproduce it

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board.

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--P7r5fw6Cy+RtWIWW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvv3AAKCRA6cBh0uS2t
rH2oAP9xhzl26vzchGsnur2jCp6xS/es3oFrPJ20/WLOPUPgRAD+MD/LtoKXXHpX
dsQmkZLdL2kYk208pY+LRECJslyPigQ=
=AyBN
-----END PGP SIGNATURE-----

--P7r5fw6Cy+RtWIWW--
