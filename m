Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154950;
	b=4/hsZKqzQefACUE94AURdxyx5bH7z7gjA4a0a6obzKsaqvOtTj3MxCBsXNditbG3uDtR
	 YoSNS/+zEXbKGlDvXXa7KfUmm+O4dHMdd5UaYEjL31RE6Fh/dQ7o41t3tBJnIby6da1SF
	 YaEnXBnn5R77gkGRGkCZhNMuF9kTsIQ9y5D8joo5mmL5W//QPXzAwntmONqRMnm5gRv3B
	 EMFfPrWFt5hlB8t6kaxIAyhXUTe+QgZGHlGwz77++GYw4UhrcsJsnh97Vz4Yr0cK0n1ho
	 Xf+NACSVXADSk7aaE3EyimwhW+nO678SEN/HVQ3n3RwPCWqknrvdsloQ9qmDs7W+aQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154950;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7yZ83+E69n9kz9YM7zMh0+AsHlNDpn8ZOw5c09D5Anc=;
	b=xBq3xv215+ITpfkM06qfSQacsQOmeDpuHbTuxw37UmZmYUur1/l/cYWRP3aNzrJ8V/2w
	 z5tdMd9UHyyC1x6VuMaQ4OklXHwdRfLOF/9NEezhb0B1OGwAti2E5ZD+0fb4yeLJcm3Cg
	 +W6Aw/JBSHfudWDgaYglN619q+N4IiJ0yDcarmGhzUq3OQvrq7kNK/2z/oVhfpweK+GwK
	 Pbgh/rRGpU0t5gp3f7mfvkfjYBrkZgyqLlYIFxJ0Z61srf3IaIBUzIr2of20PqA1Vsz7S
	 g59bz3FTVucJEiCW/wy0J+GFc63cEzdtqpofuA2/amUrt/IK9W9A0LoQwsoqezBWQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xk1+cghc;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E649F606A321
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 23:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E649F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xk1+cghc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=7yZ83+E69n9kz9YM7zMh0+AsHlNDpn8ZOw
	5c09D5Anc=; b=xk1+cghcTpwhREXI9P8s2xXQh7bQrEFxsYi+fogWuvg9QFZig9
	vv8OqsOABWhIsfkg2gQ9IIAUVZrT4dDEQBob5dt69RYH7RvK2BgQZVF2tqnWrdM6
	5QvvW+7SOcUsSnFmb+aBekYy/+ZXTeNPUMVm211nE4TC9d09bcqguwnd0=
Received: from DESKTOP-F439VFF.tailf7878c.ts.net (unknown [222.195.81.67])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnMke1qi1rstGYAQ--.3271S3;
	Fri, 25 Dec 2026 07:28:57 +0800 (CST)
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
Subject: [PATCH bpf 1/2] bpf: Reject nullable helper buffers for non-zero sizes
Date: Fri, 25 Dec 2026 07:28:45 +0800
Message-ID: <20261224232846.904025-2-xyx2021@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnMke1qi1rstGYAQ--.3271S3
X-Coremail-Antispam: 1UD129KBjvJXoWxCr17GrWfWFWxGFy7KF4rZrb_yoWrAFWkpr
	WrGw1UAr4kJF42yw1Ivan7Aa45G398X3y7CFWrJ3yIvF15ursFqr45Kr43XFn8CFs7A3sa
	vw1Yvw4kuw1UJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x
	0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_uwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE
	7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWU
	CwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07bcVysUUUUU=
X-CM-SenderInfo: h010jiysr6zt1loo32lwfovvfxof0/

Since commit 216e3cd2f28d ("bpf: Add MEM_RDONLY for helper args that are
pointers to rdonly mem."), check_reg_type() strips PTR_MAYBE_NULL from a
copy of the register type when matching ARG_PTR_TO_MEM | PTR_MAYBE_NULL.
When that buffer argument is paired with ARG_MEM_SIZE or
ARG_MEM_SIZE_OR_ZERO, check_helper_mem_access() switches on
base_type(reg->type) and validates the memory extent without checking
whether the buffer register still carries PTR_MAYBE_NULL.

While a literal scalar NULL (R == 0) with a non-zero size is rejected in
check_helper_mem_access(), a typed pointer carrying PTR_MAYBE_NULL (for
example an unchecked map lookup or nullable kfunc result) passes both
type matching and paired-size validation even when the size is positive
or may be positive at runtime. At runtime, NULL can then reach classic
helpers such as bpf_csum_diff(), bpf_redirect_neigh(), and
bpf_snprintf() (for its output buffer), which may dereference the buffer
for non-zero lengths.

After check_mem_size_reg() validates the paired size and object range,
require the buffer register to be proven non-NULL via
check_func_arg_nullability() with PTR_MAYBE_NULL cleared on the expected
argument type whenever is_helper(meta) holds and reg_umax(reg) > 0.
Exempt bpf_read_branch_records(): its UAPI contract allows a NULL buffer
in BPF_F_GET_BRANCH_RECORDS_SIZE query mode without requiring size == 0,
and its implementation returns early on that flag and checks !buf before
copying on non-query calls.

For the format-argument arrays of bpf_snprintf(), bpf_trace_vprintk(),
and bpf_seq_printf(), passing a NULL pointer with a non-zero data_len
currently fails at runtime with -EINVAL and is already rejected at load
time for literal scalar NULL; rejecting PTR_MAYBE_NULL pointers there as
well restores pre-216e3cd2f28d consistency without restricting valid
(NULL, 0) calls. BTF kfuncs (__nullable with __sz/__szk),
BTF_FUNC_GLOBAL subprograms, and fixed-size ARG_PTR_TO_MAP_VALUE_OR_NULL
local-storage helpers do not take the is_helper(meta) paired-size path
and remain unchanged.

This issue was found during BPF verifier testing with an in-house
runtime semantic checker.

AI assistance was used in preparing this patch.

Fixes: 216e3cd2f28d ("bpf: Add MEM_RDONLY for helper args that are pointers to rdonly mem.")
Signed-off-by: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
---
 kernel/bpf/verifier.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7..6d369eb74 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -10578,6 +10578,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 	{
 		struct bpf_reg_state *buff_reg = get_func_arg_reg(caller, regs, prev_slot);
 		argno_t buff_argno = argno_from_arg(prev_slot + 1);
+		enum bpf_arg_type buff_arg_type;
 		enum bpf_mem_size_failure failure;
 		const char *buff_arg, *size_arg;
 		bool zero_size_allowed;
@@ -10586,14 +10587,26 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 		if (meta->btf && bpf_register_is_null(buff_reg))
 			break;
 
-		access_type = func_arg_access_type(fn->arg_type[arg - 1]);
+		buff_arg_type = fn->arg_type[arg - 1];
+		access_type = func_arg_access_type(buff_arg_type);
 
 		zero_size_allowed = meta->btf || base_type(arg_type) == ARG_MEM_SIZE_OR_ZERO;
 
 		err = check_mem_size_reg(env, buff_reg, reg, buff_argno, argno,
 					 access_type, zero_size_allowed, meta, &failure);
-		if (!err)
+		if (!err) {
+			/* Classic helpers other than bpf_read_branch_records()
+			 * accept a NULL buffer only for size zero.
+			 */
+			if (is_helper(meta) &&
+			    !is_helper_call(meta, BPF_FUNC_read_branch_records) &&
+			    reg_umax(reg) && type_may_be_null(buff_reg->type))
+				err = check_func_arg_nullability(env, buff_reg, arg - 1,
+								 buff_argno,
+								 buff_arg_type & ~PTR_MAYBE_NULL,
+								 meta, insn_idx);
 			break;
+		}
 
 		buff_arg = bpf_diag_arg_name(env, buff_argno);
 		size_arg = bpf_diag_arg_name(env, argno);
-- 
2.43.0

