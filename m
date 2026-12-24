Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154949;
	b=mNS3hZcqnhMI1cdpnKLX53JGhUocsA3DPUB7tUa2Gia62rBi3fequa+9T2ST+5Y/2zNz
	 yagYQw3oLRUjqCvubXNOKmOR639NImBfwDi/svzXjmVpxoK+FIAI+hl76THVqjukTk0oh
	 lUabG/ZnTLcz58xeoqnZor25WmUgQPATmZzHeJK+AQPQYQKiRiUBJeoT/8Ro6Djo7WS6V
	 /RaVX1QoBOW9xDMKx2z0isH1GM8fuxSs6Rs1bCVCvA8yyNGJQ9GEcsYENL9HdlFsEnSCq
	 FIk9K//0VGqUZrPfv1JQNQWRBsCatGb6GM56lYSvjY4bLak+IzVMcnYqTVzum1EZb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154949;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DpUx7lwA8O95EBDy76e2f/D72zjnp5445nvOOSTIUEI=;
	b=vNnyOD1yW/PzRE83ujLSgBkgiDOFfK+3XGY6Owlj4CJEW05pmx0T6D5nW67a8wE8ZQXt
	 2oxBTDYmFK+HHok8ZvcHpnf4JE8CIvqPGkaU64RQwzCtZQMLD4X6S9KT2CIRYf/I7UVCI
	 hgmta3FLLWw19y3AHQCSZZPFFPrPG5H7i2WUSDOuKdpif7IwWwd8Eqx/T56OLf0IYfejc
	 kGps6HUNYIHMOgRs9r3HwkhdetpDTpVojXQ0gnQcHMpFDpEqv1Keye6z2/2hYE965EdHn
	 SbGeC2+P5iwjiOyj51DAbJq8ULKzW8x8gKmN0zkiU2JqYLLNYDYfJ0Q/OYjkomKcxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JnHpGoS2;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEC09606A324
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC09606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JnHpGoS2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=DpUx7lwA8O95EBDy76e2f/D72zjnp5445n
	vOOSTIUEI=; b=JnHpGoS298oP9FCPuzwXSfMUaxEHwNCfcOftx7o+9s9zs2DPho
	sW6u7aNA/nD3kEO1T9wzZbQrKkdiIwhURuhOFCz9JSiAyZbud/C/4tN588mVR/ax
	YIpNsDzusdDafQ/Jfp1t9PaR1hkLzueUe/sUldGK9PuV+an8iBLT8E9oI=
Received: from DESKTOP-F439VFF.tailf7878c.ts.net (unknown [222.195.81.67])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnMke1qi1rstGYAQ--.3271S4;
	Fri, 25 Dec 2026 07:28:58 +0800 (CST)
From: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	ameryhung@gmail.com,
	yonghong.song@linux.dev,
	haoluo@google.com
Subject: [PATCH bpf 2/2] selftests/bpf: Add nullable helper buffer non-zero size tests
Date: Fri, 25 Dec 2026 07:28:46 +0800
Message-ID: <20261224232846.904025-3-xyx2021@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224232846.904025-1-xyx2021@mail.ustc.edu.cn>
References: <20261224232846.904025-1-xyx2021@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnMke1qi1rstGYAQ--.3271S4
X-Coremail-Antispam: 1UD129KBjvJXoWxAr17try3CryfWFWkJw15XFb_yoWrWw4xpr
	1xCw45CrWjyr9Ivr93J3WkAFyfXrZY9rs0qrs7JayUCF48Cr1aqr109F4Sqrn8uF1rJwna
	vFn0q3WUArWUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x
	0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_uwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE
	7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWU
	CwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07jqq2NUUUUU=
X-CM-SenderInfo: h010jiysr6zt1loo32lwfovvfxof0/

Extend verifier_helper_access_var_len with coverage for typed
PTR_MAYBE_NULL helper buffers paired with a length argument:

- ptr_to_mem_or_null_14 checks that an unchecked PTR_MAYBE_NULL map
  value pointer remains accepted and returns 0 when size == 0;
- ptr_to_mem_or_null_15 checks that an unchecked PTR_MAYBE_NULL map
  value pointer is rejected when size is a positive constant;
- ptr_to_mem_or_null_16 checks that an unchecked PTR_MAYBE_NULL map
  value pointer is rejected when size is a bounded variable range [0, 4]
  whose upper bound is positive;
- ptr_to_mem_or_null_17 checks that bpf_read_branch_records() in
  BPF_F_GET_BRANCH_RECORDS_SIZE mode still loads with an unchecked
  PTR_MAYBE_NULL map value pointer and a positive size.

AI assistance was used in preparing this patch.

Signed-off-by: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
---
 .../progs/verifier_helper_access_var_len.c    | 104 ++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_helper_access_var_len.c b/tools/testing/selftests/bpf/progs/verifier_helper_access_var_len.c
index 2782faf0a..a2bf4b40c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_helper_access_var_len.c
+++ b/tools/testing/selftests/bpf/progs/verifier_helper_access_var_len.c
@@ -747,6 +747,110 @@ l0_%=:	exit;						\
 	: __clobber_all);
 }
 
+SEC("tc")
+__description("ARG_PTR_TO_MEM_OR_NULL: size = 0 allowed on PTR_MAYBE_NULL map value pointer")
+__success __retval(0)
+__naked void ptr_to_mem_or_null_14(void)
+{
+	asm volatile ("r1 = 0;\n"
+		      "*(u64 *)(r10 - 8) = r1;\n"
+		      "r2 = r10;\n"
+		      "r2 += -8;\n"
+		      "r1 = %[map_hash_8b] ll;\n"
+		      "call %[bpf_map_lookup_elem];\n"
+		      "r1 = r0;\n"
+		      "r2 = 0;\n"
+		      "r3 = 0;\n"
+		      "r4 = 0;\n"
+		      "r5 = 0;\n"
+		      "call %[bpf_csum_diff];\n"
+		      "exit;\n"
+		      :
+		      : __imm(bpf_csum_diff),
+			__imm(bpf_map_lookup_elem),
+			__imm_addr(map_hash_8b)
+		      : __clobber_all);
+}
+
+SEC("tc")
+__description("ARG_PTR_TO_MEM_OR_NULL: size > 0 rejected on PTR_MAYBE_NULL map value pointer")
+__failure __msg("Possibly NULL pointer passed to trusted R1")
+__naked void ptr_to_mem_or_null_15(void)
+{
+	asm volatile ("r1 = 0;\n"
+		      "*(u64 *)(r10 - 8) = r1;\n"
+		      "r2 = r10;\n"
+		      "r2 += -8;\n"
+		      "r1 = %[map_hash_8b] ll;\n"
+		      "call %[bpf_map_lookup_elem];\n"
+		      "r1 = r0;\n"
+		      "r2 = 4;\n"
+		      "r3 = 0;\n"
+		      "r4 = 0;\n"
+		      "r5 = 0;\n"
+		      "call %[bpf_csum_diff];\n"
+		      "exit;\n"
+		      :
+		      : __imm(bpf_csum_diff),
+			__imm(bpf_map_lookup_elem),
+			__imm_addr(map_hash_8b)
+		      : __clobber_all);
+}
+
+SEC("tc")
+__description("ARG_PTR_TO_MEM_OR_NULL: size [0, 4] rejected on PTR_MAYBE_NULL map value pointer")
+__failure __msg("Possibly NULL pointer passed to trusted R1")
+__naked void ptr_to_mem_or_null_16(void)
+{
+	asm volatile ("r6 = *(u32 *)(r1 + 0);\n"
+		      "r1 = 0;\n"
+		      "*(u64 *)(r10 - 8) = r1;\n"
+		      "r2 = r10;\n"
+		      "r2 += -8;\n"
+		      "r1 = %[map_hash_8b] ll;\n"
+		      "call %[bpf_map_lookup_elem];\n"
+		      "r1 = r0;\n"
+		      "r2 = r6;\n"
+		      "r2 &= 4;\n"
+		      "r3 = 0;\n"
+		      "r4 = 0;\n"
+		      "r5 = 0;\n"
+		      "call %[bpf_csum_diff];\n"
+		      "exit;\n"
+		      :
+		      : __imm(bpf_csum_diff),
+			__imm(bpf_map_lookup_elem),
+			__imm_addr(map_hash_8b)
+		      : __clobber_all);
+}
+
+SEC("perf_event")
+__description("bpf_read_branch_records: size > 0 allowed on PTR_MAYBE_NULL map value pointer")
+__success
+__naked void ptr_to_mem_or_null_17(void)
+{
+	asm volatile ("r6 = r1;\n"
+		      "r1 = 0;\n"
+		      "*(u64 *)(r10 - 8) = r1;\n"
+		      "r2 = r10;\n"
+		      "r2 += -8;\n"
+		      "r1 = %[map_hash_48b] ll;\n"
+		      "call %[bpf_map_lookup_elem];\n"
+		      "r1 = r6;\n"
+		      "r2 = r0;\n"
+		      "r3 = 24;\n"
+		      "r4 = %[flag];\n"
+		      "call %[bpf_read_branch_records];\n"
+		      "r0 = 0;\n"
+		      "exit;\n"
+		      :
+		      : __imm(bpf_map_lookup_elem),
+			__imm(bpf_read_branch_records),
+			__imm_addr(map_hash_48b),
+			__imm_const(flag, BPF_F_GET_BRANCH_RECORDS_SIZE)
+		      : __clobber_all);
+}
+
 SEC("socket")
 __description("helper access to variable memory: 8 bytes leak")
 /* in privileged mode reads from uninitialized stack locations are permitted */
-- 
2.43.0

