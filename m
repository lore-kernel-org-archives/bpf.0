Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325924;
	b=tsdP8R4L4H/gllfGaiRjrzWT83hY7+bWPJ4rb1jV3d6uh/tVvTTdStIqewIKZ7nT1HVJ
	 kz+H+KP/Wt0x+3sCEMdRrMOXuhuTKqaNYHHssxYF1rifbpBb8V9UsL0BTgjOURFd7ra8M
	 LuebHtNtNr/Yk4PgNBO7vRDQw7qVw9se1BhtoL/7zYLVJ6IggkcbvRH3BZz0+QqsDQgML
	 6uThV/J6fKOh8pK24ujez9Xjl5nHy7lRoplqPL7DyLDBAEdgViUsF/ejtY+rJNSkHCvTD
	 abAjsRXwzkwHXAAlo2+GLSdu+zOvK3vI3iIBR6cl2m9/duPTkpS8bC1AbpZg21/CV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
	b=vb1uLdgLIKarzeLkXxiK0f2KRbMmc+FIVIQNncqRUS+jiI6gXQ3w1RgYtuEIxxDt3JNx
	 +0ZQBYNrI7XHmKkXpMqjtFmYO/yd3fCtSrz/9dHg6V28ehdX+5ew/g021Qh6jHmxpKZeV
	 mA+uGuaxdxleN1RkiFyviTXQ4CGWAu2kFGtDkzyOKNxLQepHYy9x5JK1HG3a6JzrzMuBo
	 LVv0YDdUHQ3zeKpgN5FD/KXIlZAFSMkRc++8SbZ3WV6FRblUYEa59q4Ml2Vc86ei7WhrM
	 512kr5ppLzQaLBxEr/VYEo/+IH5YQ+X/n5yuGdeLRiuvdz3lIiuw/MI3MtlhdHKueIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVyfDFgr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBgZnu0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5373E606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5373E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVyfDFgr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBgZnu0S
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tw9v1465479
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SX4T2VFuW77vmdonK0A/T/oT
	caaNxYpqxLG5qiEPkYU=; b=nVyfDFgrif4W2aMAsnT6CiRzznF4f/eWCd0P35ka
	VKhYc1qE2Peyp/X0OUlstUcU8IPMOsJ/8k3THOC0oqa8NZhv+pv5eTCZ2Q8DaU+s
	BFJDZ8Yd3xqksXQQxZD0H8trpOWERzIlrz6RjGE73LQ2PkOGg4Q3kIYWBG6xUxwS
	SgqSsA+6wVlINuKq/ObTUD8DLUavf04/6OC7cl8AjoEeB2UTYmkH0l9p1AYSiaGJ
	N8B/MWTND/Y4xO18Sopj6li6N6jKU/+6Hz1/6COb667U9HeWtJGJzpJXv4tjYmPP
	90D0nu9+ZqBnR3p7tA1Wa+ItJwvgZqa0WMbTWbjct8kS+Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40xu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:12:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d7544d113so9986031cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325922; x=1797930722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=aBgZnu0SgUybkBv+A+8qCHsuMAdxCjqni3CI7LcwVHeh8gR7c4x2DSKP8HqHSO3p0M
         wqHrRdXVIeGQIRbXj2/+FR3LIO8TNSVvW7vLbnHISLMZWMyF3PQU4Wk2SNBu4LUPWkjO
         3J5/fxAjX+/7I9JRKHBbg5nmt38v3hrXVRamNUBdWq2LwbjIp1EYiT91W/cPyu8j+HF1
         +jbzMtD8dUoySDXjAnoCJD9dTNNi6UowTDFT86WFprVQy1Xa/b2xO5tJrJ8M92SHU/13
         XkYI+aTK5P0lOPyuQ5lOPtyooHd3WjFnZaI0jhQ+rKjlwHPIDd6JVLVbJcvC5EWkwc27
         jpTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325922; x=1797930722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=tdK9N7g1AQuoEpevdE4xlSE8lTMgBEzePcXnqoQN/TN3eyinD0HkMYXwHVX68nuy3r
         f/KJxjlXLcD2ViE6MJM+iXs1Yr6rh3gdNDyQ9yYS1soZprIIcLkHIAOCREUvz89W1ecm
         HhUm/N2a8ZDnV+rOS9RZnN6vTnoiDvMczVFkknQWV+3f96beowPLoA5vmCLUUnagDLiC
         TEPklJ/R1tPG8YYLU1QHhYlvNrFtyGzDKdmCsHXWtNG0L/WVSFBSSCp8zImjPX2JpWEt
         zWq/T8B4MR4QfVLjfcs3UrERJdgR5wEC30dg62Est4a1obfYxuxwztPzyk8RQ6nHMlwV
         dwPA==
X-Forwarded-Encrypted: i=1; AL+hErEpuuKqpf9wie6g4Ky0X11fjYrFfYKWyGzL0blj7X7jgtcKAgNRrENZIZWEW1dLi/npHRo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q1Y7+az31gciEmwD3nUHQLzDPuH9n2L2Pls/YW5NxEOjdOAPs
	Ddk1BgdLWgabbqRGmAww+EYNmwgcZ5HZGecwHKxr7AZAbiVH2Mv30uXIjxMUsYKeJQ/lKI6o0iJ
	rbWX8SG1Hezh2bP7iKhtPcpmhAuN6j0sRdr3f7tq8IefCVegD+2Vy6G4=
X-Gm-Gg: AZFdTZeYWAA7Tbr1mRj62bHGH+ZNRh4eOfLgX4LklREjJRPOnkzZLHeQHsRLIjqMLPq
	sEpg+jZ2bZJx15KBVHm/C6AfgJk9T+L9FtDggS6pmSjqSXSqCx//KA9R0y+s4UHq4HdBMed6yos
	th6wxAb+fF6B2bmsREGkShJxSM8L+nXp3cI5TtOsZ91yeEeyGKf6/wtTpc1iHHM0fpOuN9JtMKj
	A/VuRSxEG0UKwU2fyrC+etT0z9ZtroOJ7AyC4JsJKAG6f3iQvhqc2uNEnhgMUoa8Sgvnkn+KF/j
	3W+0CPXBPh1Lq4L4Zxfyvz7+uYC0Yl/EAdM2VFBnmdb2+0FpP/+FLnhHuwS9yE8ROgnNHBS4BNC
	7oBx0jY6N9r+7UCXPPczFPGIv9mI5Br3ie9AIiS66jMTnEmj+4kEux4NqCIOmJZUungkrZhBvWA
	8=
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362621cf.61.1797325922289;
        Tue, 15 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362051cf.61.1797325921715;
        Tue, 15 Dec 2026 01:12:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm50502815e9.1.2026.12.15.01.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:59 -0800 (PST)
Date: Tue, 15 Dec 2026 10:11:59 +0100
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
        Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayEEX-6Dr-4Mw2F_@lore-desk>
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
 <179732471391.3294.17878501813801075374@kernel.org>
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
	protocol="application/pgp-signature"; boundary="MbVUUlUnmfHeNY1U"
Content-Disposition: inline
In-Reply-To: <179732471391.3294.17878501813801075374@kernel.org>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210463 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=aIZG6MNf4ZqybCMPAnQA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 3l5DV35IldFP9ZGNFyRxa6nbp-HPXDFL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX8ULqu5bimfEO
 Ca/6x3LZmZMjdnFO1rgfn3NLO5zogl2Q3t0JWIwIK+KBQMZSrgAKJEdIMWBhP+RVcx8+zuQeAYs
 tDHjuEFUD/0BUyNlSVWN09XuqSp0v8CsSwSBCYaNkPgvqXeY0URW9msGCylXIh1YdR3whkaXrm5
 NIqMuIsGAJiMY0KWfmMAtuyBOpDfm1TLLHZeruSgfjrfqAaR8L4C1XYV/z9D3YU6CfR6XC746uk
 nuBPAmu/OgFAg2h2tw2xC7HrdLhFsI6BnFMvq1le5J/vjajqWc+2ChjLi/SbM+yqdGu293KMMNd
 SuXwh6YF+wLMMVLXOFatv4pJ5py19Ovb/uYItd8yHAyrQ6iDpF3Z0ZoO9eOQK4MFSLU/GSCHGbW
 ZGf2p4k05cKnBOeWTicav47vLyydJ5eLTkWAi+evKUdsZJIQuRh+0GitnUygGT3Y+7FvD1OU/tz
 d3zdH37UlAQnzEEpgAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX8Kiq66vljEj5
 JbHhnjjVlMVzN/b3AkjVAGdBJZzer6yc+BVBBkRmxoA9sU+HUlSic9paeq7Wf9+Pa2k47ez7UTe
 9ntLT21Le2cP1hBpQVVmhPWgJj27y6o=
X-Proofpoint-GUID: 3l5DV35IldFP9ZGNFyRxa6nbp-HPXDFL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

--MbVUUlUnmfHeNY1U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue has been reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a real issue reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board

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

--MbVUUlUnmfHeNY1U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEEXwAKCRA6cBh0uS2t
rDaPAP0ZzQpvgpMsjLd8RKzWK1O4QiK9vztD07ywSztXZy0ftAD+PloLeC66Kssu
QAqmzyZ1swgPSS+5T/5q/uNNBRdohQA=
=b/Mq
-----END PGP SIGNATURE-----

--MbVUUlUnmfHeNY1U--
