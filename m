Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645558;
	b=agsYvYnYXsv485OHhhS8eBuUTC2XJ7YmwRp+pdFyWV2vydMk1tG6k69Jgk2fJN/Vf31z
	 36+mk8Q2KIEw8FpmkWEReFJQlJHGAgoLJCzQ7rWTevaaxKr03G5Ntyrrjp8f32qbFUVZ7
	 GQ+phqskcCGHVpSP4+bOQLn9Ym+yQTLi6VNI2ND2hgrqKOLd6A9WFhPXlV5ctYGwN45Ij
	 L5z2YWCPoOhhFENFK41MAKCwsRsQuyeaf426uEcfaUTnu++oPfMcO9V9uMYmx9oam0wIO
	 6BgwBnGIXHe8MMCsawZcTru4WjXd9sMtFIaPuAKgRwq6itfI+mEb4Oy8bQgC8tUcNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
	b=3JzAGa2nTZlYlzf4qCN7TqO7f+en6SdW3YAumKocwTISwlIsdP9MQxzlzgCrvg+Kzu28
	 1ACjpsp13Xd7Q2Fx3KJRHuJVLv06CNLnmmTVEm7SGhMkKa9vUjvaHJsLS4+3lXRDL5lVw
	 suQmg6HMO5DRCWji0mrLZqhse1B+p5Ug/Mr8q9N1m6YyWaOjD/Fk2ZZCwsU1vB3p2GAyA
	 Q5JaXATl3q7cyPwnsvlgnJf0vTDrhFXYjuSoq4WcVtxqy8T7oT5zVkZJOJH7IR+CD13xe
	 1Z72hSEElpE+yxPs66vja1NNWO53s/a6xxFaAu6U64tnlMgFhxoi1hZIYpqFA+QkKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJFYfiYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9czntOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3C8606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 12:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJFYfiYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9czntOk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvhO1528280
	for <bpf@vger.kernel.org>; Mon, 7 Dec 2026 12:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CsCxjcbnXCxtHFvg7nFksZQL
	/dhnVgILI+Mq4k+AVSg=; b=RJFYfiYmsSmDt9inH4js9uDvg5PC6+d46ZkZTce0
	u/zgU34IFUxR4DxsGETrdFD09IaV4euN96BrnOugoHhRi4TcI5zzqj5CmhZYqY6t
	WtNkM3/hIUUYPAI/XSeP/CxrOapMeXC5lwdeZ666m+ikmsaJXa8po9tCFIiXUyAI
	cnSB7wmrm3NOtShClFzvTq5AzPKNezd0oEmZ4G3udKKVxALDpg+moaIqNnyBm6r/
	JN8DfYy5ahX4tktZ0/umnslPIBlmzKKK7t3svwT2SeOel3DH5bYYYOBGF1uXQFa4
	FcSzhUSosDUOG6pggVKCbsS5GsQnHq9rNMtN9ApnbbJAiQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgekq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:12:36 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6dc2so2692633137.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 04:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645556; x=1797250356; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=h9czntOkaD6SvwLp9diGEceCt+qpNPOgGaxrWx2ixicjULvG5SXAqps+nKwWY9Nwl9
         8A4p7fERIcukeCBL2akE+KtJLqx0a74Tud8DgF6UuNWaYxRyPn/MSO91qDn2rQ+24Yj5
         iEyh0G0yUmwPoJVvGUNnoHHE5XLJs/scufkFs7a2BWjMSaN0un8+z+VA2u48uq6NHdJZ
         FJIXyKojeUsEIyi26OFA0nkSWkQVtAXmmFa0bEzNleNneCLrqOgt1+GmYmEx/bJNA7M4
         E+kjgEexzaxEfSrgQTCIggaaycXKPxNMEi3dE78xGE/y+oyKwBwZ7648g8B89bK2B7SN
         E1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645556; x=1797250356;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=NpZEKYJ+da+nzpe3bROaKR7a91kd2wBbZzSRag6be13S5J22mnHF2E59FdVAv0mNFY
         PlIn/S+5hGY4eSWEWDizzeYwK0KHtBCaiBMVdDd8UQw5BzJBo3JsCY4BZkJ353qSRjQ1
         +yu0snNjhtqHznv4mw9uglJamVEBUYYOkXWzgrGknoPYd/bKUVhEbtJ4gKjaKqaiwx/w
         Q71dmiXEJMI/Z3POutq1M8swzcw6iXcxq+Bg64EY9KuBZJmIVi7hJ6Phj4RRS+Lqn2/E
         vu+fCKT/VVbnxdtVn5nBVwDtJezujlUfdjNJsV+wqR2E0N8ZamzLOpO/b5zLCkt9l4Wc
         oozA==
X-Forwarded-Encrypted: i=1; AL+hErFkvvsnFuWdr//JpJ4BMF0XihZ5+4jxlu7Hn0dT+6sa0CRN/JLaz6eBVXlHefo8yx6pjyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAvJmqnwX+e5OnEgDdry9PoESrPCtZmH/yI157QISHz4mEYw/X
	/WyBizc4OXxg/oBlzpyja88AlgJ18bLREj6hxOiy5hyAG6yAof4cDBzAJyUP5FEabJcOdw8gw11
	RAQdtb3KKmCUpHUBedBB8HD42VLUqsoNmgnEO2dTBHWL/iE8WiR26rJ0=
X-Gm-Gg: AZFdTZev1gA/lCZAKE6uf3lKqLjzZb99LnH91frvMhP4XGuAWY0dRW2w6O7LFN9uKLq
	Esnk/Lamyo1mbB12HBymtnyhzBQel6wKFPf6j3Bc8q+0cJ1f2h1Kl8bllBu8ynWYerv0cUHQlyc
	YKr7SI/4D8b5l+sVYpHHlirFfINIIEUrPprV1PxodVs0iRlFBZW3iIHvwo+/gdwXL9mXnzV2dez
	+Wadllck+293AZ/IRGIDi4GKLR8RPiktlquuMFDnQkmtgP+CXWJq26bh4du14V+g5qxEa/7BDpS
	vwozAPl+Bof2v1qs+2Mr8yjRn6aG+DfzntYFpdwkQHgH9s/qWkLJ8oS4Xhh+dg0+iwsWQuBXkXC
	nQfSC9K4bNmRABR+2pV+6eWYyVsSPGfs8KI9gUpQRF+myK4+wOJAaVcCoEWlXIg==
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446748137.21.1796645555763;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446717137.21.1796645555253;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm2055728f8f.58.2026.12.07.04.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:34 -0800 (PST)
Date: Mon, 7 Dec 2026 13:12:33 +0100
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
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Message-ID: <axaisUn7y2KWnUxn@lore-desk>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
 <179664531075.3307.18436633638051675762@kernel.org>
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
	protocol="application/pgp-signature"; boundary="pC78hkWSKbE4fbMO"
Content-Disposition: inline
In-Reply-To: <179664531075.3307.18436633638051675762@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX9KLtoC/RIgw5
 zIbI9mZ45LqPpjFzH+8a0UyN8XB2Z+h65+kh0T73MVdaHNr44XTTAFIRmCQ0Xl1WRP5tKshiVcI
 vQPEbTgEr4vVflHNObE5ZF6oWdZNhdc=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16a2b4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=tNWLXHXCNqi6Uo4PuuQA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: FmnmYoWVE4GnIOBiYfqLlwZhMEoOFG5F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXyhpDFfAwTqOP
 3iLFp5JsGIilMYAeOXNUJfHpVQipOaq98XxvHsaeqwBDs3a9V6REnQ819QJQuiVTVbWdrGj3US3
 IS9kXyRsEDgEl61WQY/KRdygEgiMxFarQSrpXnepGMx2FP/sXQSjjN3HC89CUirftv2XEd81ZD1
 CoC7TUQlbOppYDFjVh9qgA3yf2q45ft692lUM//NpZS1HzVXKPpMs3aI1B2GMshA/woVIo0wo+I
 qbSNlAvo9Q+XGymlgsr6YASxgKVqPlqQ/OHMANGIHfF923V+jdTA8irOC6GWBUMSJUivnMgOR0s
 1824czv7CQgHKUB7p0tNG8nfiBO85PeqT7in7L20LFQjc0h8Vvewl0LukaCV8LGML1znrr+9Hly
 HBXNXEnqPCn5JbyUn8o/ubBaj2aAac+rpRVTfDzFgqamBSG4530DDSnKVuVEEgOb60SEKtShgcd
 w5Qr6jJ3PLC7bpWVVkg==
X-Proofpoint-GUID: FmnmYoWVE4GnIOBiYfqLlwZhMEoOFG5F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

--pC78hkWSKbE4fbMO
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

I discovered this issue during code development.

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have never triggered it.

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

--pC78hkWSKbE4fbMO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaisQAKCRA6cBh0uS2t
rGcSAQDvQeE+4twqj5CKIGgDnr4oyldbEZlt9ba4ntJMHzv3DAEApqxPEAaoZ+eg
lIXriSOtvHXoVeC6B2EcDpPC2AYz9Ak=
=5dSb
-----END PGP SIGNATURE-----

--pC78hkWSKbE4fbMO--
