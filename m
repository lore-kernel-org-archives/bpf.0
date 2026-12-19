Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655735;
	b=QZ4tCQOPwanfqe1BipMyrokWQq3CZkmQwai0yEtMjNKKAl9/Vnd9bmADQX5vfNhHxqjw
	 IJr2lXKcHneM5rpx92er7Ld8rJKZFbWhJqrTMeRYYeFO7mjaiCLScqEC5KH0WqCAuKITQ
	 1XYxgPyolQ7LbCZn5HC2BzgN5uDlg5Z1GYiAQdEFZR6G8Qao+dOX/EGxDA82pyI7nArZ6
	 sh59adNLH9ZJDtUqFRtTi9TnyARELjailoBLXH/sOWEfWmb6t50oRJn/BcKGO/vny4yzR
	 HzxQwDu75vdBtinVbAnM0V5xnZzF5kQ/nr9eFLD/A3fytDibvVLlI6yWTYKeJz0buyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
	b=pkPt7Nuf0XcS3ag+ChaWaNbZecaXNxGe1wTo6ePNjzX1rUvUwvzyuJPbSbLAF3jyBJ6u
	 Bc1UgUpm/YDXbdCnx1Lv/YuWpgNSOlP7O0L39IUlM53OXHZPN3tAmyBEx3DsXUQ+gq79p
	 q8kkcPxHWfKiy487DQfDT9QbICtp5EP88Dxo7brD07UIHOzGSBP7wzC4wln3k2G/D12uP
	 CU2h2vJ3vTyEc+zT00ruVT5ab1M9q9RJH2HhvcVwKodvC7CsWqwmWvKgeUPoCZ2TkCpAK
	 gF4D82+VCsma3hITF+n0U3flvdtNtfNSZkXOMuIMdtzTB82b0hHg48pVtt6O+kZploQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkin0SK;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C9D606A33A
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 04:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C9D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkin0SK
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dd7b3ba458so932758137.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655734; x=1798260534; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
        b=lDkin0SKQ1eNpoPm9+A8FPn+psanbPJuctA+TpUDwmrvxCrTgtaR/mNALJKlNQvXJT
         WqQFc0XLdL4viMb6v+STDGvIZjBBzpKEC3b/Qv22GfbGAPM9A19CBopKDptOPqqGFVJD
         k5AnGyIitSxIziRmneiCbt70MXg+ciil6Y2pPlGd3xT2xxJAxQs7f0s5WBKKBMJCy0p6
         EB6SahR1Ihi7xJb/rIIt60yUBWFOWc4qhjZCr1hJ0Mc6qr8hYH2bLKMKc0f5xSb7vlIQ
         9kpT7QUNK/cdpqXoSId4sMYuETXKcXnXt6JymOCjRPZDQyTYypMH1i/oRMGWi+ytVthE
         azxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655734; x=1798260534;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
        b=kwHvGUNL83M5wpdHmFNyntRjMBYXEQWGFX16rz8smQFHyEor8+bzr/zSSbsz0hXWUl
         yA0YvPfhHa3mxCa4C8PiCJeTfE1Pb1izGykDzaTE0j7gqA72Uu7KZeJdaS4Bkn3b6dAp
         kvAi3a1t7Ys+K+Bje7SZXJM/Su/BbYlJeFCUWRaq1lHeAbjHTHv/0h3RKPk4TM0QXgBg
         PyM81t4ghkmdzV3lF5SCJXmQ1QtlSNMktq9+Le9i2qb3+kq9eo1hh1wQ7N5fPJA/nfoC
         LpBtk4MyG7DXhpUVXLrNLR349viV9MrN3UKTJ7PnDcOr/o75mJAQs3Jw6Fdiw6uybXQ7
         Qlxg==
X-Forwarded-Encrypted: i=1; AL+hErHkoOTfV7OyeTvyoWMcTbn1JshoBW0JasO3ivJ0er+gDpmi75e4id4eb6EgXWP/SteyGiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9VaXvQrIcrXvxjb23oT75V7L6GBjsDLuXzIAKGxtAHZGyEXB6
	pD3mLJKnrAofo56nMUsUBRyzEUSghOsjQDeSg5k8oK5fh84fuizE1qiX
X-Gm-Gg: AZFdTZemczGoUbvAZgASFb/QQQCsFN8kPKuFLCdL9KeLRCAxr5gg3VLeWPr1TDij7/S
	kH8/U01YlMD7BpwfX4UznrXAFhg6raSG+45oIl50Bnxsz0OkmH58HS92SYtaxm5r9gN94bBlYPd
	0ja0Elni6APFs7wOEpO4D+O4WP9/CRhrzvu4hDryxaSTOdXSKsCrVWbooMJ59qNbOD96a++kXSb
	eo57W9Fa7tltari4PULbeR6yg9gRlfMRKxt3yd5+hLaYmPttseEWm+7THGJgqOF2zfB4jNNXDsr
	yz2SCan4UcA2rA1CZ2/kYR/uyn0LgA33Rza7OgVZLf2TJVKQWFgngVthj17zMJ5/i8pCTQg/l6n
	p2hHqoOwZo+0EuqqoHqkIGuP0sTObHQR/iOI4UANuYc6jlcp2n1gCc5DpaJ+8iHvp6PozWbBQLN
	c52Y1UQKp1c5vIUvGLvJcoghQ4H8XRq4A4tyho/ibp+97ra94Fm/y9xvE8ebTlMj92WOL/7EZAT
	p1nJz/4idETyhwl8nelkHfO8h9+Op0+tXN3HY02BTxmunQjF7B9QzlMbGRUm3Phgq9j76kqNEFo
	Oi3KdTSQF7jYHBrT7my7jMNFrZ3G3YDf0sKuukjJDUGMfbo/0fP7fu3Lt38zLRbp52K4rBEKDDg
	X1rUQxkwY+OhMq2ePd+BpDVC5xr9AF4Ki4DgSem77Qx7RuR0DgIj2grE=
X-Received: by 2002:a05:6102:cca:b0:7db:23ed:23a5 with SMTP id ada2fe7eead31-7dd90982463mr146193137.15.1797655734147;
        Fri, 18 Dec 2026 20:48:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm250385137.9.2026.12.18.20.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:48:50 -0800
Message-Id: <DNOFRTY0DANQ.2U5CAKMQS3EGH@gmail.com>
To: "Vinicius Sampaio" <vldsampaio@pm.me>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <puranjay@kernel.org>,
 <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tangyazhou518@outlook.com>,
 <shenghaoyuan0928@163.com>
Subject: Re: [RFC PATCH bpf-next 0/4] Normalize probe instructions in xlated
 dumps
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 09:44 AM Vinicius Sampaio <vldsampaio@pm.me> wrote:
> For signed probe loads, this results in malformed disassembly. For
> example, the BPF selftests report:
>
>   3: dx_41

That's worth fixing. bpftool prints BUG_ldx_41 for this insn.
Pls put the bpftool output in the commit log.

> I would particularly appreciate feedback on whether translated dumps
> should preserve this distinction for debugging purposes, or normalize
> probe atomics consistently with other probe memory accesses.

Normalize. Today the dump marks only one of these three arena accesses:

  (61) r2 = *(u32 *)(r1 +0)
  (63) *(u32 *)(r1 +0) = r2
  (e3) probe lock *(u32 *)(r1 +0) += r2

The probe modes are kernel internal. See Andrii's
commit 29fcb05bbf1a ("bpf: Undo internal BPF_PROBE_MEM in BPF insns dump").

> Should signed probe loads instead be handled directly in the
> disassembler, following the precedent established for atomics

No. bpf_insn_prepare_dump() is the right place.
The tools that can decode these insns:

  kernel  tool         fix in disasm.c  fix in syscall.c
  ------  -----------  ---------------  ----------------
  new     new bpftool  yes              yes
  new     old bpftool  no               yes
  new     other tools  no               yes
  old     new bpftool  yes              no

After patch 3 BPF_PROBE_ATOMIC and probe_pfx in disasm.c help only
the last row. Pls remove them.

>   bpf: Normalize probe atomics in xlated dumps
>   selftests/bpf: Test xlated dumps of probe atomics

Patch 3 breaks bisect. Until patch 4 zext_arena_cmpxchg32 expects:

  __xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")

That test covers opcode 0xe3. No need for arena_atomic_fetch_add32.

Patches 1 and 3 fix the same bug. Lets squash them and use one switch
instead of four ifs.

Pls respin as [PATCH bpf-next v2] with two patches: the fix and
the ldsx test. The diff below replaces patches 1, 3 and 4.

diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
index ffde0a4..9b460c0 100644
--- a/kernel/bpf/disasm.c
+++ b/kernel/bpf/disasm.c
@@ -8,7 +8,6 @@
 #include "disasm.h"
 
 /* Only defined by the non-UAPI linux/filter.h, which this file cannot use. */
-#define BPF_PROBE_ATOMIC 0xe0
 #define BPF_ATOMIC_LOCAL 0x1000
 #define BPF_CANCEL_GOTO 2
 #define BPF_CANCEL_EXIT 2
@@ -261,9 +260,7 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 				insn->imm);
 		}
 	} else if (class == BPF_STX) {
-		const char *probe_pfx = BPF_MODE(insn->code) == BPF_PROBE_ATOMIC ? "probe " : "";
-		bool atomic = BPF_MODE(insn->code) == BPF_ATOMIC ||
-			      BPF_MODE(insn->code) == BPF_PROBE_ATOMIC;
+		bool atomic = BPF_MODE(insn->code) == BPF_ATOMIC;
 
 		if (BPF_MODE(insn->code) == BPF_MEM)
 			verbose(cbs->private_data, "(%02x) *(%s *)(r%d %+d) = r%d",
@@ -280,8 +277,8 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 		else if (atomic &&
 			 (insn->imm == BPF_ADD || insn->imm == BPF_AND ||
 			  insn->imm == BPF_OR || insn->imm == BPF_XOR)) {
-			verbose(cbs->private_data, "(%02x) %slock *(%s *)(r%d %+d) %s r%d",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) lock *(%s *)(r%d %+d) %s r%d",
+				insn->code,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off,
 				bpf_alu_string[BPF_OP(insn->imm) >> 4],
@@ -291,33 +288,33 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 			    insn->imm == (BPF_AND | BPF_FETCH) ||
 			    insn->imm == (BPF_OR | BPF_FETCH) ||
 			    insn->imm == (BPF_XOR | BPF_FETCH))) {
-			verbose(cbs->private_data, "(%02x) %sr%d = atomic%s_fetch_%s((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx, insn->src_reg,
+			verbose(cbs->private_data, "(%02x) r%d = atomic%s_fetch_%s((%s *)(r%d %+d), r%d)",
+				insn->code, insn->src_reg,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_atomic_alu_string[BPF_OP(insn->imm) >> 4],
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else if (atomic && insn->imm == BPF_CMPXCHG) {
-			verbose(cbs->private_data, "(%02x) %sr0 = atomic%s_cmpxchg((%s *)(r%d %+d), r0, r%d)",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) r0 = atomic%s_cmpxchg((%s *)(r%d %+d), r0, r%d)",
+				insn->code,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off,
 				insn->src_reg);
 		} else if (atomic && insn->imm == BPF_XCHG) {
-			verbose(cbs->private_data, "(%02x) %sr%d = atomic%s_xchg((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx, insn->src_reg,
+			verbose(cbs->private_data, "(%02x) r%d = atomic%s_xchg((%s *)(r%d %+d), r%d)",
+				insn->code, insn->src_reg,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else if (atomic && insn->imm == BPF_LOAD_ACQ) {
-			verbose(cbs->private_data, "(%02x) %sr%d = load_acquire((%s *)(r%d %+d))",
-				insn->code, probe_pfx, insn->dst_reg,
+			verbose(cbs->private_data, "(%02x) r%d = load_acquire((%s *)(r%d %+d))",
+				insn->code, insn->dst_reg,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->src_reg, insn->off);
 		} else if (atomic && insn->imm == BPF_STORE_REL) {
-			verbose(cbs->private_data, "(%02x) %sstore_release((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) store_release((%s *)(r%d %+d), r%d)",
+				insn->code,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c..b958e31 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5393,15 +5393,21 @@ static struct bpf_insn *bpf_insn_prepare_dump(const struct bpf_prog *prog,
 				insns[i].imm = 0;
 			continue;
 		}
-		if (BPF_CLASS(code) == BPF_LDX && BPF_MODE(code) == BPF_PROBE_MEM) {
-			insns[i].code = BPF_LDX | BPF_SIZE(code) | BPF_MEM;
-			continue;
-		}
 
-		if ((BPF_CLASS(code) == BPF_LDX || BPF_CLASS(code) == BPF_STX ||
-		     BPF_CLASS(code) == BPF_ST) && BPF_MODE(code) == BPF_PROBE_MEM32) {
+		switch (BPF_CLASS(code) | BPF_MODE(code)) {
+		case BPF_LDX | BPF_PROBE_MEM:
+		case BPF_LDX | BPF_PROBE_MEM32:
+		case BPF_STX | BPF_PROBE_MEM32:
+		case BPF_ST | BPF_PROBE_MEM32:
 			insns[i].code = BPF_CLASS(code) | BPF_SIZE(code) | BPF_MEM;
 			continue;
+		case BPF_LDX | BPF_PROBE_MEMSX:
+		case BPF_LDX | BPF_PROBE_MEM32SX:
+			insns[i].code = BPF_LDX | BPF_SIZE(code) | BPF_MEMSX;
+			continue;
+		case BPF_STX | BPF_PROBE_ATOMIC:
+			insns[i].code = BPF_STX | BPF_SIZE(code) | BPF_ATOMIC;
+			continue;
 		}
 
 		if (code != (BPF_LD | BPF_IMM | BPF_DW))
diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/testing/selftests/bpf/progs/verifier_zext.c
index 9fce1dd..60cfbe9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -360,7 +360,7 @@ __naked void arena_ptr(void)
  */
 SEC("socket")
 __success
-__xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
+__xlated("r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
 __xlated("w0 = w0")
 __naked void zext_arena_cmpxchg32(void)
 {

pw-bot: cr
