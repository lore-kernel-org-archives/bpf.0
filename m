Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022223;
	b=yu7E0OpS0WQ058do0BqWayhyHoo46kA8sd1ph7H96urKby4cLZ/tS7QqcXy8hX8juTrR
	 5m2uPIA1Fi0Ut7Y/AINM4nKsHFJbNyqV/tcyhx5amumKCVZ6koNoLS1BbS+hDrwAfxAgD
	 rwynn3hy+jAzkNoTiAYOVgQiVhOCzU6Er0kRJX+CDifaqrlDRxIAz1MRtqcY2eFG37Eq2
	 sDLN1xoxUkwBCBFS+q/r5kRiYFKrAcM6UcpgnMAqFoa0/vrvprw+ypVfLqINcH1I0/tH7
	 6Qrz17dW/3i9HouUfdqEOr/wJ7dopmK87C79/yTkN6zaHbDKSU+UrKbWCTc5z81T8Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wEr6R+duqW9IevVEavNBDwUVJHDiozi3GJcAdNMNOSU=;
	b=haE3tcSz0f3QKE+snh1qH/OntD1GKI3HJ8tdG4HfOdaehT0KsvRLShXhVNd3nyZPXUTi
	 lUyggDPkfoOBzzXhsWVgKoGfwYmmpbsEEb2bBTHoOsX1VbcYvSnNLXaH1mojuVZcM1Pc+
	 Wf8v3hhSGAj9KsKbCNidnacTyI/2LCKtvO7F1gfiiabNP6kM69kKx54quOO8CHvE6YrDK
	 +Inj+crHFQcD7nJOSKJl3hCF76Ywn0qC1iYAnqQcH7kq3/ctGJmUcz4CnezlYTca1QzE6
	 ElCt4ogRUSUhDp+Z7WwqYm/h32f/sEp4qLRiYX6sjtqXu9y45SsLG7D2ATBex+t+zdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="LCP8/Zx2";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E5E606A320;
	Mon, 30 Nov 2026 07:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LCP8/Zx2
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5YZGe690743;
	Mon, 30 Nov 2026 07:03:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=wEr6R+duqW9IevVEavNBDwUVJHDiozi3GJcAdNMNO
	SU=; b=LCP8/Zx2CCjDMzz5PTIAY1RjRCQ5OajFRfXBuHj09Ye01d02YHbLYoTor
	YmocEhnBRTIP9oozssQgI72Nn8Z+VSirUJhDxNd+vWF9c7xOBjh2ElNqCzXPuf6O
	lkxyVMnRMBrj90rvEUfgEVlmOsjORPI820lCSwid5lMcGeL00gyUMMuxTOKPJgFK
	rSsnWJ+4Az6mDBZmFnwA2h3T4oCqYrPWjgnomk5ld1JMolmwvGUQ0rDzFjapvIJ2
	AyBdkweV2qf5fJl0bA9IBI2V52fceBrnIFB0vbV0c/jX5bZOAldTwgOqSpuL91Ak
	24sIF5jEFo68X5AN81MUtE2owkC3A==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsxka2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:16 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JO8w634116;
	Mon, 30 Nov 2026 07:03:15 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgktx8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:15 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU73BFJ49283360
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 07:03:11 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 952112004B;
	Mon, 30 Nov 2026 07:03:11 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2355820040;
	Mon, 30 Nov 2026 07:03:09 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.bl1-in.ibm.com (unknown [9.123.2.4])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 07:03:08 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, chleroy@kernel.org,
        ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
        eddyz87@gmail.com, shuah@kernel.org, bpf@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] powerpc/bpf: Support indirect calls to BPF subprograms
Date: Mon, 30 Nov 2026 12:33:06 +0530
Message-ID: <20261130070307.126765-1-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: JOLp6SV0e8IOevKO83I18CVDpPZOtI-S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX+9m5XMlhWZ9j
 /ZFruhcDoQsI7Mj6iy3wNERplCIgk+cPVgMd7Xtl+k23JXp0qInHddO4dIAywuwpFVPrfJK6p1m
 u5Bijr7cV3XoZyPijA1aO/R8FeIOQW2cnc+cdeHevbOWFOT0ZFZ5lVV2c2y59ERtJq3IHdLlYzK
 oJcEWVfStMJtRANt63KVUQ32vepz8xHUDD9TZIJLRYaWqEStOpcCIrATg0UwbBIcd2ghugzSuDj
 8Nj26pv97uFwrLTTu4qkrh9FoVH807OmMngAvpniJ4PxrhO/BuoglFVhBVWbF7sI418DYCmF/Hy
 UDPdJw7iVyGAuOyyZePAX20k/ce/91yXJlNdKFYSCDpXFBu8ClqyFmbxtGoOoAiGGSMjHj/bO5g
 EYMCRJcfb068F9FVC894OgSR6uY7n0rePm2yoVa7lfSe5gmtjkYG4E9Vy7G5VJghgkDEB8uEJCV
 0nJPK+ccxfgUYqJ+Brg==
X-Proofpoint-GUID: 7QwcXJNEinppqWXi20Eszoro9gYGhJ9g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfXx9D2MovQidpJ
 BkZSLYn6Lfkn0Mj3NIMAEW00SpS0obcm2LXHmTwUBVS66qDSnihatWSHSSZm0vFrRXzwaAr2MzQ
 mxq5z+ONmho03D/48yzMIJaPMaDfCAU=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d1fb5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=TVIZ5HJPoGsvUMDor7cA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026

The BPF callx instruction allows indirect calls to BPF subprograms
through function pointers. Unlike direct calls, where the target
subprogram is known at JIT compilation time, callx requires the
target address to be obtained at runtime.

Add callx instruction support to the PowerPC BPF JIT for PPC64
ELF ABI v2.

Implement handling of BPF_CALL | BPF_X instructions by loading
the target register into the count register (CTR) using mtctr
and invoking the target subprogram using bctrl. Move the return
value from r3 into BPF_REG_0 after the call. Setting SEEN_FUNC
ensures the Link Register (LR) is preserved by the prologue and
epilogue.

Add bpf_jit_supports_callx() in bpf_jit_comp.c to indicate that
CALLX is supported when CONFIG_PPC64_ELF_ABI_V2 is enabled.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/net/bpf_jit_comp.c   |  5 +++++
 arch/powerpc/net/bpf_jit_comp64.c | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
index ce2966c52ac5..42762dc24198 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -564,6 +564,11 @@ bool bpf_jit_supports_subprog_tailcalls(void)
 	return IS_ENABLED(CONFIG_PPC64);
 }
 
+bool bpf_jit_supports_callx(void)
+{
+	return IS_ENABLED(CONFIG_PPC64_ELF_ABI_V2);
+}
+
 bool bpf_jit_supports_timed_may_goto(void)
 {
 	return IS_ENABLED(CONFIG_PPC64);
diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
index c1e86fe0bd79..e5fda9cbb44b 100644
--- a/arch/powerpc/net/bpf_jit_comp64.c
+++ b/arch/powerpc/net/bpf_jit_comp64.c
@@ -1745,6 +1745,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			/* else fall through to the epilogue */
 			break;
 
+		/*
+		 * Indirect call to a BPF subprogram
+		 * Supported only on PPC64 ELF ABI v2 (gated via
+		 * bpf_jit_supports_callx()).
+		 *
+		 * Note: The verifier guarantees that the target is a JITed BPF
+		 * subprog, whose prologue does not depend on r12 (the ELFv2
+		 * global entry point convention): r2 is reloaded from
+		 * paca->kernel_toc, or isn't used with PCREL. So the target
+		 * only needs to be in CTR, and r12 need not be set up.
+		 */
+		case BPF_JMP | BPF_CALL | BPF_X:
+			ctx->seen |= SEEN_FUNC;
+
+			EMIT(PPC_RAW_MTCTR(dst_reg));
+			EMIT(PPC_RAW_BCTRL());
+
+			/* Move return value from r3 to BPF_REG_0 */
+			EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_0), _R3));
+			break;
+
 		/*
 		 * Call kernel helper or bpf function
 		 */
-- 
2.52.0

