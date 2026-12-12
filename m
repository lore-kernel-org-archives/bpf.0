Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797042070;
	b=J9bR21F9pyrt62B6MMYihceVpByErzn9cgyIG+4ojUeAOiydQTbop36+fQOH40PO9J11
	 WrxBT1IFFMX5HPPrIL+BY+uphKrn9M3KHPTeCgyQktzmXmCuGQiCVGEzrx2lzoSchBsvn
	 wG9UXfT2sBjVFBn1gFInfQqnMx9s1LlUwnA2JDC/JUar+iFVK8x+X5fErkU8YCnScdeXT
	 uUz26Fyks/8AFFy298pHEsuroTLKBo75B0Jdv9it65gjlXe0GwLFO3fJJQF3m7FwFBy6e
	 R+ipl05btQ2aVm+TG2hA4wnrmd52EhzACV2WpyZ0ubwDvTzVirs7wMTGzZD7xagM65g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xLoqXr6Ehgc8okn2JVrn5SaupplTsgO8PhTKd6vd5Zs=;
	b=v1kOrEh+g34waAlIM9nZs0FRV4/U50TpH7XJSoqdg/exCemd0k9OmxpRgj0t78pf9oo8
	 UNtroVg1R7JXJ/L8/bpJ2nXSB/N00YbxY+PPEKPajWWrwaCzzyZRZYs0PtLOUGCjVvUwE
	 n/5EWAPgi6TEqV0Su7VogcDL6GeU65hNFVM35KpLOy327mpJrhmITvTSIrEE2ZhfWbYLT
	 FNsN8ceAUYP5HhcIzs46QmpcyF6YrM588PsZDyRv87w8+VFTPWagtpfRfRTxJ7a9sdFGf
	 aPz17+AzSEWbJfigf+vRxApxX5SDgndtvWWa3eJ1iY9ABHvoGJgf83LG4P8RI1rCHQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgwlB7LM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A64D606A32E;
	Sat, 12 Dec 2026 02:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgwlB7LM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797042070;
	b=lcXtBQccWqtw2YsoDcWDw7oeSg4/fv4aMZcf8toZIjZ+A4n4ZuuQ2WHkCm4nVTz9ZdZj
	 viWGqbKGzWM47lz2os0phjBnA1ssV6/uReaiZXkXzH1I5D2EX6c9mTqvqcng/tC5Rpms8
	 VTSv+hUP3dd4gk0M5rtPwJImf70MRMvaQeko1SJdbf6BNBFdt9aWXfTSpLP72ECMWWuRl
	 bTnk+wFDeuu+jrrKdhg/aNcgz2bxI2DrMOVCXLOX54a2xXg4bvKLh2+qfInWVw2eF2mCj
	 Hv5ePiuowm/eS8gFHItUgjmGKke22BNIkOKkJcMztHc5fwGFPbRnem44gDwch0Ap2mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xLoqXr6Ehgc8okn2JVrn5SaupplTsgO8PhTKd6vd5Zs=;
	b=et25nR7mIafNSJo2UPbg/kwnt2BLBwaNs56dNulA0rHEBSrjDD5rcS60BsQCNOC4j70M
	 aso737au97m1uE9CSP2VWoIv9UyTMWOYXi7e1/5PFciCm0Bkf75MTTAehxEPbIgJi4L66
	 ES28SvQxV3fY2JUbcqsOG+GOldErfwfXXBfQ2DtsXh3mfYVMJVD8YFSBgL5y9bZyfGsIq
	 jg8IN2JdX+jbs46yWIkWS2URthhh2AKP1dqSdlXgJY6n5WNe8rZlijnsnYsGWaKQGMDB/
	 SctUtTuHSO/kAJRAltk4o12dV4dLm4w5srTCbc/nZZcWaPswdDOniUi+VS98IlNWSvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DDEA1F01564;
	Sat, 12 Dec 2026 02:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042069;
	bh=xLoqXr6Ehgc8okn2JVrn5SaupplTsgO8PhTKd6vd5Zs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZgwlB7LM5oFNCE3f4QQluVLegbsi8q84vsinbWTilB20k5xHC8z2vLTp46HMVMuuL
	 u6rd0GpgNv/xRalFarnPsst8GiEwSLedWauLV5LnlSR3eG9669LTI6CkpqP2aTTIvy
	 +YF1LBvaaIscnrPGZa/JlBr3yIQ4AgPAxezv7u3Wp31YpxMNEzuT8sch7iW5F4QPRc
	 mCHuAD0G3R7ZXA7Zxj/iBN66HpVv0mauHGDqMv7T78gVPZEdN9LLLZGoJ0c6MC5V2z
	 Dli6j9gFvw7ni4ItJLr8ryQrB+SlsthJ0QcJrdj8fVCghCLT2kcV17d5o7PgmzQAvO
	 ziWdGjg/WKbjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1FC152BF7;
	Sat, 12 Dec 2026 02:21:08 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:19:47 +0000
Subject: [PATCH 6.18.y 1/2] bpf: Fix overflow of jump offset in constant
 blinding
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-bpfjit-618-v1-1-7e65b6197763@certik.com>
References: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
In-Reply-To: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
To: stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041986; l=3092;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=P9/m9fCJCRuhjT7GAmDygOBQz8Rg/MYEDhdGlfAYF5I=;
 b=ugRUsALQ86gSUG9Kds9eMTglktlWbaZYScGnVsYRfpDDHFYZywY70LMoXkJcd1+4cFYrIwd8K
 RxZdGBHlgo0AqZQpzUPuqvh9D+bL0x8rxItN66ybxKPzXEqfy4nRg8X
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Alexei Starovoitov <ast@kernel.org>

commit ad139384ecddb6f3e7e3c3c12765aafae0e39670 upstream.

bpf_jit_blind_insn() rewrites 'if rX op imm goto off' into:

  AX = imm ^ rnd
  AX ^= rnd
  if rX op AX goto off

and subtracts 2 from off when the jump is backward. off is s16, so
-32767 and -32768 wrap and the jump goes 32767 insns forward, past the
end of the prog. The jump is inside the patch, hence bpf_adj_branches()
doesn't check it. The kernel crashes when such prog runs with
bpf_jit_harden=2.

Return -ERANGE in such case. bpf_jit_blind_constants() fails the same
way when blinding of other insns moves a jump out of range.

Fixes: 4f3446bb809f ("bpf: add generic constant blinding for use in jits")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260924182353.277516-1-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
[ adapted to 6.18.y: propagate blinding errors without verifier env ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y has no verifier env argument in bpf_jit_blind_constants(), so
the error goes straight to the existing IS_ERR() path.

Tested on v6.18.67 under QEMU/KVM; see the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 kernel/bpf/core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index f6caaa1014e3e..453839c17f119 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1342,7 +1342,7 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 {
 	struct bpf_insn *to = to_buff;
 	u32 imm_rnd = get_random_u32();
-	s16 off;
+	int off;
 
 	BUILD_BUG_ON(BPF_REG_AX  + 1 != MAX_BPF_JIT_REG);
 	BUILD_BUG_ON(MAX_BPF_REG + 1 != MAX_BPF_JIT_REG);
@@ -1418,6 +1418,8 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 		off = from->off;
 		if (off < 0)
 			off -= 2;
+		if (off < S16_MIN)
+			return -ERANGE;
 		*to++ = BPF_ALU64_IMM(BPF_MOV, BPF_REG_AX, imm_rnd ^ from->imm);
 		*to++ = BPF_ALU64_IMM(BPF_XOR, BPF_REG_AX, imm_rnd);
 		*to++ = BPF_JMP_REG(from->code, from->dst_reg, BPF_REG_AX, off);
@@ -1438,6 +1440,8 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 		off = from->off;
 		if (off < 0)
 			off -= 2;
+		if (off < S16_MIN)
+			return -ERANGE;
 		*to++ = BPF_ALU32_IMM(BPF_MOV, BPF_REG_AX, imm_rnd ^ from->imm);
 		*to++ = BPF_ALU32_IMM(BPF_XOR, BPF_REG_AX, imm_rnd);
 		*to++ = BPF_JMP32_REG(from->code, from->dst_reg, BPF_REG_AX,
@@ -1577,7 +1581,10 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_prog *prog)
 		if (!rewritten)
 			continue;
 
-		tmp = bpf_patch_insn_single(clone, i, insn_buff, rewritten);
+		if (rewritten < 0)
+			tmp = ERR_PTR(rewritten);
+		else
+			tmp = bpf_patch_insn_single(clone, i, insn_buff, rewritten);
 		if (IS_ERR(tmp)) {
 			/* Patching may have repointed aux->prog during
 			 * realloc from the original one, so we need to

-- 
2.43.0


