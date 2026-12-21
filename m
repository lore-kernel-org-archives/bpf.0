Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841304;
	b=45cUM7za/OxlmJ4ilkboVp8JW5c6eumOmV2K1Io8zz4NZ/kcYe8zXaxy/lOe79oiJ/0+
	 B7PunNFnsnYfl/6QPHwBHkV9LbymJEIhMNacBQWDSCTr8lmdO668hPeDUJJ2TH5LqLzEO
	 vRwMLp8yWHw3BfYTdFivFY2iL8TZU3StiX9i59OllPuSHS3XHt8Sc1R5+XD/OT5X3mSnV
	 jh2SYTt/BdSJNQa92WMyBT0RWZFXBlrszGVQx9V1goe8DYW52aj57G9agraYzcszruS8F
	 DzZ0fdiq0XeATQOMLlIoY1oiYMGgdR7414a29xEEdPKhAfEKOubaNdEKM0ZeqliSJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EmNx/C2DNA5RQe0TJ7gXI+YJH5iPi1BxES1U+oenno4=;
	b=BksSiFbtzhdt/cwDO/QYdH2wo4SxcP3a768wj7LIIijM+zmj0Le5wr/3OiqJONXnmTZD
	 FqC5daxbZoEalMxjTKUIxJo7U/vLpl23giHHEISG1hIp783iqq9XsaTPQf31tENn+VE0L
	 iCmatorGkahS0JnPbxLiQAS1x3gPcqCdo7S+v6HJT/vexcsnA4trOnv3CydztQEelSriz
	 ILkdz7BOYBxSnWIUsVixgpi9u5igc4mRLAftQW+4iOaSCVSXCXjUuMT5ltp5l0UDkCFKX
	 +CB4Zc+7rbGXoUPaEDVDqxTMffNB8iom5U9JYoK/MiEBwJC/ICEUh36gyFugxTyTjVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=izBIe4YD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B94606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=izBIe4YD
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80IBi1069256;
	Mon, 21 Dec 2026 08:21:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=EmNx/C
	2DNA5RQe0TJ7gXI+YJH5iPi1BxES1U+oenno4=; b=izBIe4YDQIwQGaWu3YpFMa
	XbVjlS8KgnwgNm9S8SqIW8zWwqMd6MKi2gjxJuoidwdVQacCsZIHIWfQWTgGlUif
	qZ6uMqzUzTQ9rlUGiEgJF5Q1tlwThGxEcO9fAeq9HyZPu+SM6rzAPB8178VaRmQ7
	+l30pHj+ENrUMJhU3qmgNQUwRfBGRH01hXvq0fZqMqNfh7JTwiC0muYmtEjtnD5W
	VGMOwctNlISjbLBEOAXPXh6Qyd3wlsRjmr2Fv+NpgoM4WBIIDzqEze0fWDunk2TG
	tUzB3k3MHdii6V0VN8arNdqhuXewqba0LVnTzJPt788MZ3qVawOsA1KAJCY/v8iA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yqe7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:21:41 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oegI025976;
	Mon, 21 Dec 2026 08:21:40 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rguxgr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:21:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL8Kji365732980
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 08:20:45 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C311D58068;
	Mon, 21 Dec 2026 08:21:39 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E77355805D;
	Mon, 21 Dec 2026 08:21:37 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.43.50.64])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 08:21:37 +0000 (GMT)
Date: Mon, 21 Dec 2026 13:51:28 +0530
From: Saket Kumar Bhaskar <skb99@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lukas Stockner <lukas@lukasstockner.de>, bpf@vger.kernel.org
Subject: Re: [PATCH v2 5/7] powerpc32/bpf: fix MOV folding with in-place
 operations
Message-ID: <ayjhiGBR4a9U-eZx@linux.ibm.com>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
 <20261201165313.413960-6-lukas@lukasstockner.de>
 <sashiko-outbox-243804@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-243804@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX2huC6DmrMAZl
 Hk0GvQcXfuFUQ2Xj7OH1Pp5oOUGjjRMZCcvqdhAVjiHaJiJyaVEdYAlKQGy79O1Xs3TIu26qK+s
 Hd64KeBFQw9PkIHbIKOiizHEwnIGe94=
X-Proofpoint-GUID: zerDUBvI2CxoYrp-Q71ATKKBn-khJfQC
X-Proofpoint-ORIG-GUID: zerDUBvI2CxoYrp-Q71ATKKBn-khJfQC
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28e195 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=nH2VIJXTuwQfSNq0s-AA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX8/B1XhHag0/J
 BiETyBcpwjYXx5AdQ6uXgKxXyr0nQqQP8+zFFZwaasmVmnpo9O29FUSWf+BiuNGHuIu2EsdZgpO
 ncphYeT/bBCl7yR0Wtl9rRb62tdn7kqstjnFTLdqBlNGdFYO2fKio5mCgWueBhQouP5krBfe4aL
 lHJTwufD9Ueom0lx4Shj4EsBfLWbdVHHUUFUFY5IME5yPkFe6gtdsMcH7H1+PN+OKIbE/dEZ8Ni
 E9ImJmU5773wRUBpEEWvhC0WIBmnFfUJzzSWwYEYjTqwO2HK/jfUUQ6ZjQfyxT3GXGbx54Qirme
 sAMUdc3Zv4hwaeRATBHa7bXQnav249jGC5CSbOMF8OGoG6wBaa0FsHUMEUFbLuSveUjFO6jznvL
 tS8J/09/A70uoIlEmY83RZinWbtjKzcu6gLgEe+DJyM26UIpQRQFzVPC177HSCnGOLNHbhpEQJf
 YBWxHAfYYBNvRKnt2vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1011 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

On Tue, Dec 01, 2026 at 05:18:54PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] powerpc32/bpf: chained MOV folding via in-place MOV loses
>   source in bpf_jit_build_body()
> --
> 
> commit 2571d56115a2072d4ce2b83007a90bba1702c77c
> Author: Lukas Stockner <lukas@lukasstockner.de>
> 
> powerpc32/bpf: fix MOV folding with in-place operations
> 
> This commit updates the 3-operand MOV+ALU folding in bpf_jit_build_body() to
> use the MOV source register for both operands when the subsequent ALU
> instruction reads from the MOV destination register.
> 
> > diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> > index c6cc562cf88c8..2c3d94c94ed78 100644
> > --- a/arch/powerpc/net/bpf_jit_comp32.c
> > +++ b/arch/powerpc/net/bpf_jit_comp32.c
> > @@ -371,6 +371,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
> >  		    insn[i - 1].off == 0) {
> >  			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
> >  			src2_reg_h = src2_reg - 1;
> > +			if (BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i - 1].dst_reg) {
> > +				src_reg = src2_reg;
> > +				src_reg_h = src2_reg_h;
> > +			}
> >  			ctx->idx = addrs[i - 1] / 4;
> >  		}
> 
> [Severity: High]
> Can this lose the original MOV source register when an in-place MOV (such as
> "w2 = w2" for 32-bit zero-extension) sits between a MOV and a third ALU
> instruction on the same destination register?
> 
> For a sequence like "r2 = r1; w2 = w2; w2 += w3":
> 
> 1. At "w2 = w2" (i - 1), the new check folds it with "r2 = r1" (i - 2),
>    rewinds ctx->idx to addrs[i - 2] / 4, records addrs[i - 1] = addrs[i - 2],
>    and emits the move from r1 into r2.
> 2. At "w2 += w3" (i), insn[i - 1] is itself a BPF_MOV | BPF_X with
>    dst_reg == r2, so it matches the folding check again.  However, src2_reg
>    is read from the unmodified insn[i - 1].src_reg (r2 instead of r1), and
>    ctx->idx is rewound to addrs[i - 1] / 4 (which equals addrs[i - 2] / 4).
> 
> The emitted instruction for "w2 += w3" then overwrites the move from r1 and
> computes r2 = r2 + r3 using the stale value of r2 instead of r1.
> 
 		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
 		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
 		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
 		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
-		    insn[i - 1].off == 0) {
+		    insn[i - 1].off == 0 &&
+		    insn[i - 1].src_reg != insn[i - 1].dst_reg) {

This should fix issue flagged here.

- Saket
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201165313.413960-1-lukas@lukasstockner.de?part=5
