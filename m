Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616013;
	b=L0UPq1kAE3tgR2qpFtSmmRho6j7E8UnPoyp+h7V7NGIw0LfEAMkDu5tF1/qa9VsmrWiB
	 ltcl9vbo04Y+HWCBKGNqpaaFTqSnNPkChdI1kvxKBf6OOXK1JRONeRjcuWsXvLmWNKUoC
	 rtoP1zbcVm6H//CMZkKcTpEcwm8gppO5unNnq4o/Twxa4S+w2Z26mZXUeYoUW4xT6/ORV
	 +g7OEfYio146UQgJpx9izB8KbykBHhLlqXbIj4YQnu+hrzq7/Cj5OXg70pwQaizoxL2PQ
	 +HQiz6wr+g4EDRQ3FpA08Qi3mCZlhK9s1nhm2rCsnE5pGMLJ8QMw9V+Yb3dKDBqopjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
	b=5HTtccnUEwcQiINFzaEs6bMexPkiRXKxjVzIn4yTbISwnpHOTmZ75axoaGH8YVb9vw1y
	 c2ZgjxRZgFDAdxi+VISfyWnQyeE4/zdjIPBdj2ByQl4CAn41mM+jeN/SbLzCNWaLi7L0R
	 6DKWTfa4fhHnKsQ1WYhDhvRRi3xNzmaRk/vmwII36UaRWIpYKB+pAklVy33zJcIWZEXT2
	 hddWvEfrWwLadtuAJPPczWRYvh1OFghenKjtZn6sLVRKJhfxfhkThdSjJMr3rjqBIHywX
	 XLMQgg0vVlLiwAZOpPFcVT/uVKTlmL4UfeZ6fO4d7nKA6UonU215JZW3YO9CWAli2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFtovzSX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJRH1yQx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885F7606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFtovzSX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJRH1yQx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwO63034850
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5oCoDRM04M/6Ia3Z5uRtr/Ie
	5NQi5tW8EKZfXM0kxj4=; b=iFtovzSXQ56IuyCZO+CBCQQVK4JAQbX4KbIN2VsD
	yK3Wu8ElsHQ1Rt9V5NYEzHayGlZxIB6T1HAel89qQJqcQsjFbD8sTDsIH2Nv8XYw
	2P9PXvQrp2v5i1tiGTyjKPKRpuVnZDr7NU4P+lwBwHv2Ivc2sgzyj7u9drU8LGAW
	4ktian0XvhPpSK8ZblUioMnBnXTKl0X5cZpQjmYANhdMVNjI1y5P47RVUC4ckT1A
	lgq0bXUUeHpB6Ronc55Vth1smICZZhOkAPrDyiijciRTSIWK1FyaeDGZy+p/DDTF
	XPPKriyUPT8lDYYe7V4nfLiErYM8FRalzO4LsbS55zPOlQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2raf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 17:46:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so452217685a.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616011; x=1798220811; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=gJRH1yQxS5XxBf6Kx3uJD4izRHYsakFB8/10/VXgGGezTU7eVPw3u+k0hPgGEpC8E/
         Qdv3Mf9ZQ/Vxu7oM5E0vjGlPp8CYWBu7hE3GmrBapnXMlrfMZmE8gBVQsOkW4ZeE6i3i
         cQ6VCL9+d9bh0Jy4NXZkfFEx5BvDuPsHjB0CwweQfShXVOF4tuDhg3puqKyHWsRXpV8p
         ZiDGdzQoEX6quSbcJMqw6NCz5xhP4RZQQV5tR2NDGjlhuJo99Wz1s9D4pGsyBKky8Len
         6OuSY+6MPZMiiIfd0h0ef0KQBMthtuDtaMkRhlsslzdTt7vpj9LfWH7gwk3pHXJtXUOS
         blCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616011; x=1798220811;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=cWZJZsLP8XmwDUjqKDHX07iIGXOw1nt13VmCz9ycgPH+X0vcUmuUyf7mANwON/xqre
         xr8MtXDnsQDUSLCXE8X9/oTXfnUjy/CZIalqZlY9p2iyMldKTPqZROT+R8HFbLjmJX64
         bPPrN+YhXcKEhMx/65JfS4DeiehHRu/LliAIlWkcCAhP3lEIRWy7K7nx/MALstqchi29
         Kf6vFDkKIDVmkkq6d/RhB0GXtL6i5rRz59simLlns5uD5l02DBK1I+cEG9OKue/RPwAC
         PZfRHtJuRI8U3I4unjtubv7Sc0hWWhL9jl2noBO9i6rwS+2hjQr7t3H10Ayvd23mTj7I
         u85Q==
X-Forwarded-Encrypted: i=1; AL+hErGRghUnKG4ugIfSgX31yDQRrrrXef28Gtc1EWR5gYcBQFDD+niV5nqbFy6jQAEcpwi+Ql8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIh3VZfkM2ooA1zi/0htRzA6QIc3vkOPyR8CE8Uc4a7msws17H
	Qyp9TMO+YsySjI2402Z/qH3r65fTxKkTui09CAxOMEp5WhIJRYt7IFN7yM4nSENVSS8AkydkjGW
	1Ifxoo1Cnwx5XFA1lfdlN3d+6vcNBdFVYAA6lsv7Re+iBCq5aHSodaYw=
X-Gm-Gg: AZFdTZdRLrv58J72GhXmgEHixO7Oroncj4+sjIgTk1VO3xXdLrZvfWMV/2Ajhn3dzj2
	QJfRTn9hHLqTMPyhIJc7O9CHkqNGmQHB2/fGTbvhXSwWTf6iqKB3iM0ew3wmpZD+MB5pTqNmThe
	N4zd2Pwn4Vt98ProVRHaQ/pEGomqnd6Xqm2uC5YhKQDgK3cTSXguxiF/jUpOymnwscUkfpCjZnT
	O8O60VyqPduFHkACPfqDnFQofL1bmfibTUx6np8EE9R7G3w/8xbXdHp06W9Z+rAAejtWfbdiHId
	Ks4osx5SqMeusXtzeJDSWetIHFKiNkGe7VCK+vUP3EvWalv19GPxiHFy4l+ObSoTdSGi1bxOGjy
	KFHPDHqvZsb2IXBwD6mMi9BJoPLVxZqtoofQl5yONt93U0l2CYlUVH9MhmFWgtrnZkdy/H8Eb4o
	c=
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130466385a.8.1797616010531;
        Fri, 18 Dec 2026 09:46:50 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130460385a.8.1797616009959;
        Fri, 18 Dec 2026 09:46:49 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5093sm9953375e9.1.2026.12.18.09.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:46:48 -0800 (PST)
Date: Fri, 18 Dec 2026 18:46:48 +0100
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
Subject: Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx
 multi-buff support
Message-ID: <ayVxiNbpJi5Exqsj@lore-desk>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <179761092846.382735.9681343076371487738@kernel.org>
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
	protocol="application/pgp-signature"; boundary="YcGVNJJVauiG6s5t"
Content-Disposition: inline
In-Reply-To: <179761092846.382735.9681343076371487738@kernel.org>
X-Proofpoint-GUID: KOk68uXJbkc8zmt1bKzv2mvcVxjzER_J
X-Proofpoint-ORIG-GUID: KOk68uXJbkc8zmt1bKzv2mvcVxjzER_J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXyRABSDKEVePg
 HyDVdy1dO7UaWN1tTzXEtgh5X/x3xYE7IFuxmWcfDOVMA2jtd7iSqDckZtPl/XJtqdJHMkipflX
 dI8pIWEYC7vYB8HGn5gswJp8yegGt8EXNd0rHxEPY8C6A1QBVMdCUb1/5UdwwkoPz49nOS+cFnM
 Qod5gV8LQgqniM7bFtPyrq6JdtHcFStpn4hHJoKVBa46XP+x+IfBboM2Vm3UXdSJYkzcLprH5Sq
 S/xJkatwXEBuzov5TDUeeyyAcNgPYcln6Uk6IcpTguavNoL+XrK45RcY4VqecPOw3cuPLFTTW1N
 LkOhMaH1Y0gW//tIXtm04BI5H1vIvjLJ2+LnUPG6UzptxduXhuL0BD1lYHK8LPnaQJRZoN7U2YU
 CKFt8TJ0hY3bNC1SDYE6PMO2l6J4W8l2Mi5qHbsZWO3MNSa3iBQTMavzjQFCd8r8OjDhPFizlhF
 ifRQt34/t+F8aomPcyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXwqKLOLowHlfX
 cmK6mlc62oVI6J7kJk9E/EDyvmR9T4jrcRfg2d3cRjxl/Mq08DrFbzasZvj6+fgNorCxcOl81XK
 UDROw25mcKH/LKP4SrTdbzsjBkaNbFA=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25718b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=5Ya0qptI5zJjs31VOUAA:9
 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10 a=FIC2d_jRH6GUlD4Jw6AA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

--YcGVNJJVauiG6s5t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I series has been tested on a Qualcomm rb3-gen2 board.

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

--YcGVNJJVauiG6s5t
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayVxiAAKCRA6cBh0uS2t
rCaPAQC8/NmqGpJEevRoX1teARw+2w/nc5wPUE2xOOjZSrJ1owEAzqLmNXa8orKM
7KCfQPabkw/ZnNPz5bBQYUcR5kr9yAY=
=+EOr
-----END PGP SIGNATURE-----

--YcGVNJJVauiG6s5t--
