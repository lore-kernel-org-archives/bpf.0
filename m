Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706670;
	b=OikgqhyOHbytc3SPL9HQPv2T8I4IgGL3oyShSdhBALRdKyctIpAeRYpqrpWMrSwBAH3c
	 GeNp0IlrJG7PmcgqUCKqvolpAR09oHmvkfQtW7AQOuZo7EbpP5cCS6Y1WsNzw4wn+y7rx
	 NaH+bYraOAAfyHF1PKjIiR9t5ALd/ReiqxU9cyfhHd7l5Qy77+sF/8QSEh4qsDrN4Naz6
	 QxY7qq7Odkz5C2sbcHHg1UdlxGUvyriiFvR9cfbI0WFI2cFxsvcTksEWMXnIlgunXPlwk
	 VXCsCAUe7dgZRMkel3gHNtPevklIde12iOUAEy+gXLlyBs+5ZNBzvR9MgN2AtGAiyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eTjGUVdMuQG8n9s5kKHU/GqdyvMSpIdxgiP7S25vOiM=;
	b=cBt+lIgm73gSMtHbzCPq8ZM8FYL2dBNZOcJw+famhiTGdPTKPrke335sj3J5judhH592
	 Jvyl4kPANV7UwFUK92UXK1THjNeRN868LG1ADJB7syKMk/QicC4Dn3HAnEYbPUt3rkrGn
	 dk/FoGavpU6FRTYUmVPRafNd7FK0zsytBu1yWVo0U4S4jOZjOETcrluyW/fC0ol+wfT9q
	 mbTV13iFl1kH6p+6f40bZd1edq7EifSa1WNpeFSbu2KPSYHBzmjS28I/RSex9fjv4lGZ+
	 wjjjmZmxAVkLQvFcsY20bf3k9vLq0rciEcXOhre052nZnUiaam12lhM/UQDeJLfDLRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="doUR//bV";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DD4606A31F
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 08:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=doUR//bV
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV60SJW328651;
	Thu, 31 Dec 2026 08:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=eTjGUVdMuQG8n9s5kKHU/GqdyvMSpIdxgiP7S25vO
	iM=; b=doUR//bVaX4sLz9jhcOvCIxVILgSY3xEUM/3slla0pQ2gwKmUqpkvo/Ce
	b5l3QFSlE135apK+Bd2a8QZ8/hBtSXBtI7IlHTwJWzj0gSjR3StrCd1k2vgINVdB
	4Kox7aJ82QkLwLPCMDYslO/iHmYy6JTq1WRrA+Uel2iEPAM1UPs3xKa/UUoefcy/
	4fkosS7hwpcZDQI+yH0V1A6efplZKIJTL+IQCZ81UTtfBZAJzj0p+pLbV3SIpnDt
	X6ciS6VuU3lnNBKmZMfTTK7clacQ/QI/dNECnItFegR03r4Hhwe0PLCZG9O0uhvJ
	eyaTcAq+4Km1pMtDvHiXR8CmLjNWg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j18s1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 08:43:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV64Yq42519579;
	Thu, 31 Dec 2026 08:43:54 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgxpms-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 08:43:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BV8gv9e21693156
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 31 Dec 2026 08:42:57 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 823AD58061;
	Thu, 31 Dec 2026 08:43:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7DAE658057;
	Thu, 31 Dec 2026 08:43:47 +0000 (GMT)
Received: from li-1cb9f04c-2ae1-11b2-a85c-a8a0a83790a8.ibm.com.com (unknown [9.43.112.55])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 31 Dec 2026 08:43:47 +0000 (GMT)
From: Saket Kumar Bhaskar <skb99@linux.ibm.com>
To: bpf@vger.kernel.org
Cc: hbathini@linux.ibm.com, ast@kernel.org, andrii@kernel.org,
        daniel@iogearbox.net, eddyz87@gmail.com, memxor@gmail.com,
        martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
        jolsa@kernel.org, emil@etsalapatis.com, venkat88@linux.ibm.com,
        yeswanth@linux.ibm.com, skb99@linux.ibm.com
Subject: [PATCH bpf-next] libbpf: Use the local entry point for uprobes on PPC64 ELFv2
Date: Thu, 31 Dec 2026 14:13:46 +0530
Message-ID: <20261231084346.1600065-1-skb99@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMyBTYWx0ZWRfX2kt6o0Gs80dv
 eKUQER4Ta0B5W0gJsvmIAbDmNFl21Jbqu+eHkREPWsBFR0smUeTlCOtjHtmeBSxajrdQ3BvfxdQ
 w6Mx/EkiuiSSedTzUNQ+FNyYzr/DVi8=
X-Proofpoint-GUID: STKaxxVx3bxm8uUiJF-vPGA262QdSK6S
X-Proofpoint-ORIG-GUID: TGj2ycWiFuOlF8zGWdfrIvUpnzXkyHwi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMyBTYWx0ZWRfXzMO3+mlFZnQ1
 ionBqEQywsynpjCLKjLuBfBsbKmSfeY/gne7DrwRvGywmZ4ASuWsYItZpM7uhtlraUdNp3POp1Y
 OeyLUTzb48W2n+VCyTn4YUl4kKxsfQnptZ1iJOU50hiWGZ9Zx969g8KsCxCVpXiYKBrnqiw7dsw
 b0paFpsQK3rx3iM+piE7jkNfZk0gCykkCkkhO8ddhrXgE/rUwS49o7CkVseoeEAgQnVMOaG4uHD
 FtDB+fQ1BTOnBL8Dvk0AEofAhSUbwHMapDZqAZUOhNHWDV1prugv1MXxn7nnd0g4oKk+fpTgLZV
 xIw3ivf+I0Chqq/gDBai24bOldTL4Wa7ZsPKfG2UnbKf/xguC0FNa9eu8bts9UPBRWp+6RuMRYs
 OzNxRg6w9zpp90zIEOqrqZnNe49735AjKRYjH7QTOgiTDjIx5bkgMt5QCegmuCoZIrcKm+vaOWB
 tuxhr43jPU2B3pTx9wA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b3615cb cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=-Ky6AtdEcWG7MiB7lHUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310033

On PPC64 ELFv2, st_value is a function's global entry point, which sets
up the TOC pointer (r2) before falling through to the local entry point.
st_other bits [7:5] encode the offset to the local entry. Calls within
the same binary branch directly to the local entry, so a uprobe placed
at st_value is never hit by them.

elf_sym_offset() returns st_value, so name-based uprobes land on the
global entry:

  0000000010564b90 <uprobe_session_recursive>:
      10564b90:  lis   r2,4491        <- uprobe placed here
      10564b94:  addi  r2,r2,28672
      10564b98:  mflr  r0             <- local entry

This makes uprobe_multi_test/session_cookie_recursive fail, as its
recursive calls never trigger the entry uprobe.

Add PPC64_LOCAL_ENTRY_OFFSET() to the symbol value in elf_sym_offset().
Functions without a separate local entry are unchanged.

Co-developed-by: Shivani Nittor <shivani@linux.ibm.com>
Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
Signed-off-by: Saket Kumar Bhaskar <skb99@linux.ibm.com>
---
 tools/lib/bpf/elf.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
index 700c3911a0d5..2d40ec9810de 100644
--- a/tools/lib/bpf/elf.c
+++ b/tools/lib/bpf/elf.c
@@ -265,7 +265,19 @@ static bool symbol_match(struct elf_sym_iter *iter, int sh_type, struct elf_sym
  */
 static unsigned long elf_sym_offset(struct elf_sym *sym)
 {
-	return sym->sym.st_value - sym->sh.sh_addr + sym->sh.sh_offset;
+	unsigned long offset = sym->sym.st_value;
+
+#if defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF == 2
+	/*
+	 * On PPC64 ELFv2, st_value points to the global entry point, which
+	 * sets up the TOC pointer (r2) before falling through to the local
+	 * entry point. Calls within the same binary branch directly to the
+	 * local entry and would bypass a uprobe at the global entry. Use
+	 * the local entry so that all callers are intercepted.
+	 */
+	offset += PPC64_LOCAL_ENTRY_OFFSET(sym->sym.st_other);
+#endif
+	return offset - sym->sh.sh_addr + sym->sh.sh_offset;
 }
 
 /* Find offset of function name in the provided ELF object. "binary_path" is
-- 
2.55.0

