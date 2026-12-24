Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154949;
	b=TBitUvjkFrsoLFWReA8VDkxrAmopEeHpYyZg7BcKfyrfEdmh3rzx6KF3nxiza50Dyis6
	 cvijeE2JQlue15BEA9JadtLUmodpY1Sl7ZhPka9mQuXihcr0XwOozRwcXwsRycSLrJhq7
	 aoT0MYt1+CggaDsOqdPnW8Hx7h3b1WsVydgl+G1bOJhH+jUUK7c0YQTQ96dRqDM75Cd28
	 syoFKS7uIshSctGxRZt1/oxmlQb52gBQqM7ncfpiN+WixKlz/XYZbgjECKxI++4WQM3dT
	 n6Bqtvoda7U2GutbiCjaM39NQXSnDkKvikQ46S7d6L2Nmm92EtlJI4d9hP9mWE3uPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154949;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V5FeWAWHKDAE5qB0niSO988cQv2j/j61faJA9qnOnGE=;
	b=iKQBWChfzCIaiTM2e067xRsZZC9WU41BqpyhpagaUucgGtrdTT+SxRC5kmWUq17IASGs
	 /zRYeisIJA0kwIYdvyJ6/S36wq45UhUdPr53o5Nzy12G8tMGV9vjsAVzkXUjR50wO7vpp
	 QqstVG6qyaJDR6Hlr2Hr7ylAWtT6hfhgkeT0sAz0yHrfwrp2fibL4hg46avxW9Ueoz3Sj
	 StFeqItrWiKB9347tRi/xKFXdtTYbQw221DXlALGlaNmm9qkP7qFQiCzZ67r6tdR2Vjlg
	 bgWnSQK0jCD6wwqeoQCvYxqYFl3Wi7qpgbgNABRGuCunY4bUAEc4okoyT32cRscLjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FYvrzmV7;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADAD0606A321
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAD0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FYvrzmV7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=V5FeWAWHKD
	AE5qB0niSO988cQv2j/j61faJA9qnOnGE=; b=FYvrzmV73EqQn3T1De7RWhKhy+
	1ZyYCBewZoSHTY68I8FI2tEM27dGOM8polqzqri2+FTEOrkqcvdPSk6UiSCuFNlX
	vcI40PpaDHHxOiKIOl0LqkxEB1ty2d1OrvrA9vw6VsAhceQ4JLChnKKizOUa1KQI
	qI73MiVEtJavGtNws=
Received: from DESKTOP-F439VFF.tailf7878c.ts.net (unknown [222.195.81.67])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnMke1qi1rstGYAQ--.3271S2;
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
Subject: [PATCH bpf 0/2] bpf: Reject nullable helper buffers for non-zero sizes
Date: Fri, 25 Dec 2026 07:28:44 +0800
Message-ID: <20261224232846.904025-1-xyx2021@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:3pYKCgCnMke1qi1rstGYAQ--.3271S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF17try3Xw4kXFW3urW3Jrb_yoW5Ar1DpF
	95KwnYv3yDAa4fu3W7Aa1xCa4YqF1rJw17uFykArZFy3WDXF9Iqryjkr15WFn8A3Z8Ww1F
	q3sIqFnru3WUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r
	1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6FWl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x07bzmRUUUUUU=
X-CM-SenderInfo: h010jiysr6zt1loo32lwfovvfxof0/

Classic BPF helpers declaring ARG_PTR_TO_MEM | PTR_MAYBE_NULL paired
with ARG_MEM_SIZE or ARG_MEM_SIZE_OR_ZERO currently strip PTR_MAYBE_NULL
during type matching and validate object bounds without checking whether
the buffer register may still be NULL. As a result, while a literal
scalar NULL with a positive length is rejected, a typed PTR_MAYBE_NULL
pointer with a positive or potentially positive length is accepted.

Patch 1 enforces non-NULL buffer proof after check_mem_size_reg()
succeeds whenever is_helper(meta) holds and reg_umax(size_reg) > 0,
while exempting bpf_read_branch_records() to preserve UAPI compatibility
for BPF_F_GET_BRANCH_RECORDS_SIZE queries with nullable buffers and
non-zero lengths. Format-argument arrays of bpf_snprintf(),
bpf_trace_vprintk(), and bpf_seq_printf() (where non-zero data_len with
NULL has no valid UAPI meaning, returns -EINVAL at runtime, and is
already rejected for literal NULL) are likewise checked when size > 0,
leaving valid (NULL, 0) calls intact. BTF kfuncs (__nullable with
__sz/__szk), BTF_FUNC_GLOBAL subprograms, and fixed-size
ARG_PTR_TO_MAP_VALUE_OR_NULL local-storage helpers remain unaffected.

Patch 2 adds four asm tests in verifier_helper_access_var_len.c covering
zero-size acceptance, constant and variable non-zero size rejection, and
the bpf_read_branch_records() query-mode compatibility case.

Validation on x86-64 in QEMU (base 204d9a62039b, JIT enabled,
CONFIG_WERROR=y, oops=panic):
- Built the patched kernel and ran test_progs across 16 built-in suites:
  verifier_helper_access_var_len (64/64), verifier_mem_size_reg (3/3),
  verifier_value_or_null (11/11), verifier_jeq_infer_not_null (17/17),
  verifier_global_subprogs (32/32), verifier_global_ptr_args (21/21),
  verifier_cgroup_storage, verifier_kfunc_packet_access,
  verifier_kfunc_perfmon, verifier_kfunc_prog_types (12/12),
  perf_branches, dynptr (156/156), kfunc_dynptr_param (4/4),
  test_local_storage, cgrp_local_storage, and task_local_storage
  (16/390 passed, 1 skipped without hardware LBR, 0 failed; no kernel
  WARN, Oops, or panic).
- test_progs was built with BPF_STRICT_BUILD=0 on Clang 18 (using empty
  stub skeletons only for 13 unselected Clang-19+ verifier sub-suites);
  the unfiltered full suite and bpf_testmod tests were not run.

Codex and Gemini assisted with patch drafting, review, test integration,
commit messages, and validation.

Xu Yunxiang (2):
  bpf: Reject nullable helper buffers for non-zero sizes
  selftests/bpf: Add nullable helper buffer non-zero size tests

 kernel/bpf/verifier.c                         |  17 ++-
 .../progs/verifier_helper_access_var_len.c    | 104 ++++++++++++++++++
 2 files changed, 119 insertions(+), 2 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

