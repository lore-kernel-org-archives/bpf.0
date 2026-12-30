Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632650;
	b=JVQ9GN6uR6fT8v6Oz+A4eQMILCDQK5EQDVCtr/Zf2WhwfCLLBwJ83t0oE9bsVuFZU1lC
	 p8Vh8N0nHnL1vgZiLxPV+o+p3ao8aEl1EPz2tDp2Cb/6dnyOwVvva6ega5AsZBnvuZmAf
	 Fa8QREHay2g7Ywv6w9gZpePdqRS5o3PWLZVQd8yegYMUYPOC0wiQtY9JmTgcRq/o07urA
	 sG5hvDukeh02TNBaPiJrc0ax1Sx7Dj7y1PEVEpSjaX1ahgqME57qRSvJ3Sj8CJSoIMntU
	 i2u2t596KEvIErHEvaE6aA3C7EZ5tIHqMct+svP5IJGnJkAFt8ZXqxmgQahxcJ830/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632650;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UWHe5dmV70Dv5cYxq8GxxGlmoCmdeX7NWhfjzhXbeGQ=;
	b=wPSpaba3fx/pbZUQ1ZzAcP6fl3giz6UQ5ZDHLPWVsM7TRdtpDYbs9U+ZLRyFyiJb+pG7
	 lFYPG4xEzeKnEepxARZrepA8iupKZfzL0chLtMQzPNQgHicaMow5xSL21kDAxE7sLW+Or
	 VkpjJA7XFGDKWyZuAg053tP62V/dwuGm727+OmgxMDigo6gwgON8phxQaOm6PVaCUh8w1
	 SOPWC6oIf0aSupA1GGbLU28MheeFYmjBnPPfaIS2vkCvWEjS8qQhJDHiasDoid/DltTBD
	 LEPSjN0bXO3qOM4Ci0JM4I/eavGLHqo7pY2BYSXcx84cl0Nh3zYZ8Sjt2txOgzxCtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33FB606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 12:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33FB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 06c8a346044a11f29a56ed5b684f684d-20261230
X-CTIC-Tags:
	HR_CTE_8B, HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE
	HR_FROM_DIGIT_LEN, HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER
	HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, HR_TO_NO_NAME, SA_EXISTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:de8328cf-313f-4175-bfd9-4a5c77ea63b1,IP:-3,
	URL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-33
X-CID-INFO: VERSION:1.3.19,REQID:de8328cf-313f-4175-bfd9-4a5c77ea63b1,IP:-3,UR
	L:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:NOTI_GNA5D1EA,ACT
	ION:release,TS:-33
X-CID-META: VersionHash:7db8b62,CLOUDID:b3d7bc098ebb9deeb0d22a631b1b36e6,BulkI
	D:261230201043B27VB6LU,BulkQuantity:0,SF:10|38|66|78|102|127|136|153|850|8
	65|898,TC:nil,Content:0|15|50|99,EDM:2|-100,IP:nil,URL:0,File:nil,RT:nil,B
	ulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR
	:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 06c8a346044a11f29a56ed5b684f684d-20261230
X-User: lijun01@kylinos.cn
Received: from localhost.localdomain [(39.156.73.14)] by mailgw.kylinos.cn
	(envelope-from <lijun01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1388013111; Wed, 30 Dec 2026 20:10:38 +0800
From: Li Jun <lijun01@kylinos.cn>
To: lijun01@kylinos.cn,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	bpf@vger.kernel.org
Subject: [PATCH RESEND] libbpf: Support LoongArch in resolve_full_path()
Date: Wed, 30 Dec 2026 20:10:36 +0800
Message-Id: <20261230121037.184987-1-lijun01@kylinos.cn>
X-Mailer: git-send-email 2.34.1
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

attach_probe/uprobe-lib fails on LoongArch with:

  libbpf: prog 'handle_uprobe_byname2': failed to resolve full path for 'libc.so.6': -ENOENT

On LoongArch distributions using the Debian-style multiarch layout,
libc.so.6 is installed under /lib/loongarch64-linux-gnu. However,
arch_specific_lib_paths() has no LoongArch entry and returns NULL, so
resolve_full_path() never searches this directory.

Add the LoongArch multiarch path, matching the existing entries for
the other architectures.

Fixes: 568189310c20 ("libbpf: Support Debian in resolve_full_path()")

Signed-off-by: Li Jun <lijun01@kylinos.cn>
Tested-by: Li Jun <lijun01@kylinos.cn>
---
 tools/lib/bpf/libbpf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4bf1a9a..a5b519abc0ed 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -14367,6 +14367,8 @@ static const char *arch_specific_lib_paths(void)
 	return "/lib/sparc64-linux-gnu";
 #elif defined(__riscv) && __riscv_xlen == 64
 	return "/lib/riscv64-linux-gnu";
+#elif defined(__loongarch__) && __loongarch_grlen == 64
+	return "/lib/loongarch64-linux-gnu";
 #else
 	return NULL;
 #endif
-- 
2.34.1

