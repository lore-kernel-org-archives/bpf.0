Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998765;
	b=ksS7OCo/STERHid39M2IcxSgfhucU9RPXhsNUEy/iJ6qhh1iROu9irxKw9RC9rqMvw9t
	 8142zdaHoUKq0hglkYN2lTn8QvDKAmVLQRzUM81o4o02O9gfQEVWex5rBtThB4c8iz03j
	 ZNjcvmwDaILghIhroO70cBJnEi6i+k5HTvlU2/HAwmPYNaN1T+cx03sCvCvTCESDrwaVZ
	 4O8QbXfHmYTF/TQFhzbG2nWnzg5SifRCh05eManrgbnb021jw6tKU7hSAVe6CFlqJtnPi
	 sWTFFSDhbrWoVgYSIHGTDgkiJcI86AXCwN7ZypCBzJLm1OLAxRxSri6QpKaVDH3WdAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=;
	b=z/mdY7jhuA/ae1OGiT277n2yq5zsJkX3DqeTUFCtsgr2qb0aWzuDUPp61DcTbYoMrHZK
	 312wbKsakTZhkYdbOR6R6ig/q71meLKC1eUDUEZPsDrwfRDxjBWsdfHJM+OsnGxZ6Fn3d
	 72haryvoHK92wsVilxs1RzxVhrb/ac/G21xtHtktKqRGyki+Qcj70FgZ5+GQRw1MnUXiD
	 1VLlD+faaK+BC0d3iMdHp6DAXa59cJX0RAF7gJqL26zHYEZ7ff74/UmNu74vKXlCxtnhm
	 NkEpMpZnr4gQrBheVPBO5lWpyAoofKY3M4ylJDMxFTYnKwqEYVnwIUMw8xhyDW+KkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a78C1Jod;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abukgvoM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BB0606A330
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a78C1Jod;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abukgvoM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5PH1473675
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z1cd2Gf3qoPrhTtOI0nXduBf
	VI/EeyoPo1G0FjcF3us=; b=a78C1Jod2K9jtTLHIOWo+1TnkzM/8kkDKZuQypmc
	6DJABU2ekMwZjsWVbG58GZc6MEFQt0IkTwe/ZFUJ5olSz779T8g/f4SqNabJZ/mm
	tG8A1i7QEzESb50UiShkonGomJOqm0VqhIRHLw9n9THHSw++6n4eNtmCzd+qacCr
	6ikOA2SyKu6bas55O/w88Q6XZhYxEdW+dYKAaI2ntAvyWjD+QpERB7oxNI5E7WBp
	u5ofxZB+sWcxETmZAA55YaGLj6WZbwTWA7QwMrmUPSskV705SyHLKfMPEpNtHysN
	U8T5Xmk44oZZjXjBAVjrqllN3v59v4E2HP+r8bIY0IgBag==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1k29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d27e34c97dso245607137.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998764; x=1797603564; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=;
        b=abukgvoMuJk2IxoWirz5eAofZ29xetpz0vlsE3h7FfPJR0KRhCd04qyhE5uahtMNtm
         lxzeE8uv3pxvOEY0Nxt556A+SBEwUr+/Tdq4mf5ximZlkzzFkNyg2OBD2kxLCC5CzAkx
         QrI3tp4SzrtLO+kF/By2JY79FLrg+gbxqM9BNcQYfRjM9/20SyOuAhaJaYbt8GzxfhyA
         LX5gII3ztHCcW7HIHnJaLB7+YwfRONleVW9f5IPCJ1WGqWCwYQVvFOOH055y2BCulSUT
         5RnZMtj8YuttN/Y2UQgCmh4hhz2VRRHg+tsT9e0qisFkUdO5TDUol67e2UQkrN9qOmEP
         Qn1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998764; x=1797603564;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=;
        b=mqc1mcdmwOWLgd30Nut8naPaAjV7xJn6tfDiRkDLsFMjjKzMB3MFi2j5BcJd62FTrb
         wNWPpef+iTmnsHhxu5+wVS4rT92zNOnczKk4hBIqg0UhiUG39xvh/1XtRuZXQg7gU1TP
         biL6yBNA0qGMjdEAgEcWUeh4HXrEeU2aYS+Y21sj+zVN4yFNdjeUBmn15Ev0tkD+i21S
         522ZkGiUxOterX0YckM/nGQj5HuhAPgJ6XNKOL1xZ7gT4acw23BVSbqOJ1xqrNvCa880
         QAwXF28IYwP17CaDlphyU7PnwfkBOvFRPyKK6sqmP1ydVTllKG4m5MlBXMYxEnvd6Dgf
         bpQA==
X-Forwarded-Encrypted: i=1; AL+hErFJqMQr9wJVN8bLYNLg9cMlD32AmMfBKYU+o3dQZyuxO7/152IpE7o5twOSTrpT8N7nG1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIzN5LqxJBEZABxpbb9wU9ZtZpXpmZdWQt0W6ovG+Hi1lOwPkX
	yzpogPkHJh2Tl/MCQ9Om2DiX3qHFoaa3xKN/bupPBv1cfEnBPXjcOwOh/7M3Yws0zx9MYTpy5Kk
	ujlECMXgQU30QKzDCkNuE+uI8MLJqlP0LDABWQlHgZA6M5vY/6JQxw14=
X-Gm-Gg: AZFdTZcNVdU62dw3aJ+Z2XtriuM+BUS2rTgbrijCMw0flTV3fsv24uFbIJseJ973BOl
	n92w2Lb1tTwL9d7Yymw0+Kg72LX+SUkt6qpDBsgCuZLjHJvvcZgXdqh1l5BJaL9iA2Cqha3kIw1
	Jk4RlgFkm8ZwVkbVUKAOxq+i5Wz6RBILza53mLaccSAx7xyonFCYgXLidLC7rE1xM0sDQk29Dia
	+w9vr21p2LE5kbppP/rQ8VNcoSiYyqo1seL7TR/Rd5vHacYMIw1M/zxj/fMKF82wK7951wkEBD0
	pOfkDnT8BGbMV0ExcAivArCgLeGT0cs6sv7HrcKUrSPFXhIb8D6MVgJz1l91jBcu3BB+7KI13AU
	8BckY2+RCu6/4RYCGS4mjR05N0WIfid6RxQOgeqiiSVT7SO1Wv5SO/744Fk+YKSw=
X-Received: by 2002:a05:6102:50a0:b0:7db:1765:cd74 with SMTP id ada2fe7eead31-7db7325802amr2013627137.25.1796998763264;
        Fri, 11 Dec 2026 06:19:23 -0800 (PST)
X-Received: by 2002:a05:6102:50a0:b0:7db:1765:cd74 with SMTP id ada2fe7eead31-7db7325802amr2013601137.25.1796998762638;
        Fri, 11 Dec 2026 06:19:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee10csm5690560f8f.3.2026.12.11.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:21 -0800 (PST)
Date: Fri, 11 Dec 2026 15:19:21 +0100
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
        Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        Peilin He <he.peilin@zte.com.cn>, Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net-next v15 0/5] net: stmmac: introduce XDP rx
 multi-buff support
Message-ID: <axwGacYcFSCzYZnw@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <179698515162.3307.13704169718840554349@kernel.org>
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
	protocol="application/pgp-signature"; boundary="+oJ7H7Uu/+SDnelv"
Content-Disposition: inline
In-Reply-To: <179698515162.3307.13704169718840554349@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8tsE08LFu2Cc
 cn5rDSCTVprR7cqvpztn0G7Hw7nBQuuxgfWI98DnOFkPKzPi5M9RHTizttXJ4AkWe6hLQUsm97/
 850olL98vKBuBkeGy3nlY/JA7xb5mmI=
X-Proofpoint-ORIG-GUID: PHDb-px0_fBjvRMULzHy3ShA2beRpgHz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwUaFMOqL7xHx
 wbOSuSyONFAgOSQ5sids83AMtYDVay2TFSNzxy4yK2taDqw1rVaIPrzmmN7op0DjUWV7aPUVjDi
 q6uz8gNOuYQk2QfCc09SDN0HwCOb+0+dwJofI9SpffvMZZvf+qV1WEUz8BmNnrFvsQUOOK1ZBH0
 xTPCDi4VftNMYnb5RA0hWgNbVQzh69wb5hcYL7H07k0yyd1hrSKtkp42u4kcF2ZTwgOLWs9AAuF
 Y5/3ZC9XVtMd0Hw6NlCyI0J2Awxofue5YKzl+H3rU02NJi3dSwmWpUZK5j+GsVLxxz7vrjr20xp
 ree+yt5TlEw/Yjdudt1SBTx953ZG6itl0xGwdaNDWbsl3eWnbH4I1/W5z2y3MsihzySwNNnGSEE
 TgV0Y3q8feEv+m5NARgylUFXL2Bxm0CVwrSxSXmLKFA3d2fjma7BS2ijHc6LIJKcg3EyFhb7Ya1
 IPS2fKF8+sGYTcWBEtA==
X-Proofpoint-GUID: PHDb-px0_fBjvRMULzHy3ShA2beRpgHz
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c066c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10 a=EP4NCcJkHK38aOTCqSYA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

--+oJ7H7Uu/+SDnelv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 11, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues are reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are real issues reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the series on a Qualcomm rb3-gen2 board.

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

--+oJ7H7Uu/+SDnelv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwGaQAKCRA6cBh0uS2t
rLKPAPjUmqxjZAdyTsKCgTy04e0NocGRkjadSw00NvJh1jHvAQCVv85khB5EhZ+9
C0qsoTJR2ODL/5F2CLV4EjMnCL+YBQ==
=0lRI
-----END PGP SIGNATURE-----

--+oJ7H7Uu/+SDnelv--
