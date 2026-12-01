Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100139;
	b=asdrmI/HDdtOVICq+4msMaq4dik4/nMZA+nlc/Uoc0tTItGigEVi1YEDe9vZ86sfL1Gv
	 uQa+oU0YmZ1ZfqtapZ5NROxLylqFXMWs/4yQZ44oTlg4cvCrUBqt1nLSVcVqeJkm6j/I8
	 Skl8hmph3HMDZXVWCS2kRv5kpyHy3B9AemZ331kBemeHnQvu7KMe0PuYeQtaAP7wS86bP
	 I1ll52ZI7UAixta3NfmthHbrJ8tE2xWfAgPW67+Z9w50//tg3VC+bmE/rSwaO7UpCjcUD
	 lDVm4sSag7Mn83GqBOA53CmgO7foru+77yCsFfAdhM9dRst8GLI5P8o2g9YWn1FGLUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=oxjFfYeNRuQPgxNT/47TdztKq83nN5LtuplCDH7Sh5o=;
	b=V3muwIvu6GOTEVonRKInQni/A/X6O0HJB09Pvhl9aASslP6+S4IVRi0DG2r6I4Aj3CMw
	 kd7tMuT3usxLi9kpS+dbRYFHjwJRgq7tXhCiZDG9MsEO3PhazD8KDPej8PM84frp9D1im
	 PF6dOsNptAw1kI0Jzv7TbqnVLhrbUZAqISgASTJAXxNdgXrwvPL0Hzixu+saPS1MjtJ13
	 dzmezIWkX/GLNG83cOLRneQWb7nHasvbXkyKYkOTEyJAzsqVyJqGPMQYNEMxnk4lJB8+9
	 5sJcMynvTYeItESpxh+l+h1Sa01j0xjkg9g0h5qKJ2w43ELIbAdBQKRA4PJLL7mdoJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWIMTB0r;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB99606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWIMTB0r
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so2140720eaf.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100138; x=1796704938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oxjFfYeNRuQPgxNT/47TdztKq83nN5LtuplCDH7Sh5o=;
        b=pWIMTB0rwhIKDIBIRm4tRoA23OgJcdFQ4KzupvtI62d3HC+s52CIOr3tZs/8nq9sgT
         Ashmcqw4lli3sninM9MAaBaGrNG85utdKmDxHUkGj90Y26+g9rmPqsFZ3F7D5n4CBZyM
         ZNT67swEPMqmwACImRnvpm+euiGhm7T5lOcQ6XjH6jzMmOdBbXw3k4lv1XRf9z0bOkXh
         yHfB6C+iGCXrfGwohra/KITQ2I3TteOfaPQksQxkFOqpggDNTG5c0rSbNs6GQzpsZq4B
         h3vXBcmmVthKwANvsXRryfdOfHcsCLN1vJgig/TdPlEfpUaK4BRPfoX+J0Dr7EO59mFk
         qfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100138; x=1796704938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oxjFfYeNRuQPgxNT/47TdztKq83nN5LtuplCDH7Sh5o=;
        b=ucjVD1D22lxIrz4jaFQrEV4DfA3MzvwlVPXwcxLi0W8VXxtMRmgrPJX41b/v1Osh3u
         xoGMHFCPQKvCGd45BkZyhXUCGimFtFHQLxTWf5GzyO4mcE+ZFzDDG8asvaFRSAGfRs9F
         1MC3LhzRP89mGek22vjzWE0ZC0KBLBPLjrdREb4PTMDOflclgBruUY5543Ei9PZpXfYu
         1k5di09DxucPNaUre5H5nnElLywppLMDDKrYHrpVXa1QMqZBjStvp6hz1Yc3/KITjQWz
         ckofx0xZFlf3yqYWEWpq+m4eLTUeG2+0Nxx1AXFimwGV+AB9Ok769ncNqCFyNzUUGKWc
         EaIw==
X-Gm-Message-State: APuU4Z8KY5Y76wUO10Sajrqctgu2GE+he4VjkpN2PEe3Swt8HPWgcq/U
	9dT1ryvvMeB1Pkv6OKvq6ishdGxiAA2VqtDsbGMhf79kMi3cNsYmJeaofTKopAaaU/8=
X-Gm-Gg: AZFdTZfLf4rCxcGcPwY4LhFD0sXPSV+tOelaVsSSBz8WmGvf8P5nQ6E7zHE5PtE8MKN
	2lFzRMpYEKQLGmEGHYP3oNqk2Wp+G0iO1RxklE+oUxvnmETqge8358JtJCAFtCr7LNzKX5NzLGO
	dPX+LPmZhwgfKOE2ce3zwN150/kn+iare2JsvuIKh+F2ox43qj/r7DpIRiJ+PR8eXUPnkvFSoAE
	qxAzk9/Iz7iR1k8A87YTc9UmDRll/imCxWwlNRiiWUXppkod1kiaaYqPbCK4W4GKjzHFCZ0dcmf
	pPMtOr/6BeQnw7PIPviki8a/5SF+Fdug5CnCRXoHa1tOlQ0MoU7jrhGYDEHQK7KtGvm0/k3uhif
	/rOJo6TOcmVSyES4uk41reEXiNosaPmEfDv4QQXqhPgbk23MDwgiVpfaLgGpMnPgf50B9coTUQP
	AqqSW4X/RgLLc6cXAe3Bnm2S4vKCoQAL3hdB3JVj7iZY47kCsRqUOPxFm6mSTtGOrf81l8H9ziS
	sv1CuNv81JwADMLPpizX9VWvo8WwxxTTyKD/61FRNl3VfaAolSLlB1RSSiiRWRcE1nry7t+wJLP
	kdjg/hIhZj+1eLr3vWcALdu6JCdFxrjuoV3Lni6IYQwmRiP0F45DtAl5zSA9BjQhT0XATYT/KTq
	lvA3iLBTg6rV/f3zp0P71KpcnqJ/ej+D75CYE
X-Received: by 2002:a05:6820:2218:b0:71b:3f97:a6b7 with SMTP id 006d021491bc7-71bc241a19bmr3554074eaf.56.1796100137703;
        Mon, 30 Nov 2026 20:42:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm30297048fac.1.2026.11.30.20.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:16 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 44/73] bpf, arm64: Remove the exception boundary
Date: Tue,  1 Dec 2026 05:39:11 +0100
Message-ID: <6acf484c7ba69966f5aecd07de97d2dfc4545093.1796099738.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6620; i=memxor@gmail.com; h=from:subject:message-id; bh=UmQHbL9PCCktOpJoPnYB2dv7lVoR5gEchHuHvNW3kHw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4H8ut6fOelHPPOWXheezlH1UE57n+NKhnX7sndPX3ko Iml2RykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACbyuZuR4fh27vevGwoP/iiSbnzVer 7ojtiZv3n2x/bnF/ve/frcrZWR4ehs55avLyeds9b/9LQrOmEGs7LIuUt6J1w3ec/RLNjpzgEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

The arm64 JIT still has the code of the exception boundary, which served
the stack walk of bpf_throw(). A main program that could throw saved
x19-x28 in each invocation, used or not, so that the exception callback
could restore them. The callback had a prologue of its own, which took
over the frame of the main program. It also dropped the return address of
bpf_throw() from the shadow call stack.

A call of bpf_throw() is a jump to a landing pad now. Each frame leaves
through its own epilogue, and a landing pad of the main program calls the
exception callback like any subprog. Nothing sets exception_boundary and
exception_cb of a program any more.

Remove the code that reads them.

The native code does not change: both bits are 0 already.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 128 ++++++++++------------------------
 1 file changed, 37 insertions(+), 91 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 5e4e08a65ea3..475a7ae2c356 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -15,7 +15,6 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/printk.h>
-#include <linux/scs.h>
 #include <linux/slab.h>
 
 #include <asm/asm-extable.h>
@@ -862,64 +861,35 @@ static void push_callee_regs(struct jit_ctx *ctx)
 {
 	int reg1, reg2, i;
 
-	/*
-	 * Program acting as exception boundary should save all ARM64
-	 * Callee-saved registers as the exception callback needs to recover
-	 * all ARM64 Callee-saved registers in its epilogue.
-	 */
-	if (ctx->prog->aux->exception_boundary) {
-		emit(A64_PUSH(A64_R(19), A64_R(20), A64_SP), ctx);
-		emit(A64_PUSH(A64_R(21), A64_R(22), A64_SP), ctx);
-		emit(A64_PUSH(A64_R(23), A64_R(24), A64_SP), ctx);
-		emit(A64_PUSH(A64_R(25), A64_R(26), A64_SP), ctx);
-		emit(A64_PUSH(A64_R(27), A64_R(28), A64_SP), ctx);
-		ctx->fp_used = true;
-	} else {
-		find_used_callee_regs(ctx);
-		for (i = 0; i + 1 < ctx->nr_used_callee_reg; i += 2) {
-			reg1 = ctx->used_callee_reg[i];
-			reg2 = ctx->used_callee_reg[i + 1];
-			emit(A64_PUSH(reg1, reg2, A64_SP), ctx);
-		}
-		if (i < ctx->nr_used_callee_reg) {
-			reg1 = ctx->used_callee_reg[i];
-			/* keep SP 16-byte aligned */
-			emit(A64_PUSH(reg1, A64_ZR, A64_SP), ctx);
-		}
+	find_used_callee_regs(ctx);
+	for (i = 0; i + 1 < ctx->nr_used_callee_reg; i += 2) {
+		reg1 = ctx->used_callee_reg[i];
+		reg2 = ctx->used_callee_reg[i + 1];
+		emit(A64_PUSH(reg1, reg2, A64_SP), ctx);
+	}
+	if (i < ctx->nr_used_callee_reg) {
+		reg1 = ctx->used_callee_reg[i];
+		/* keep SP 16-byte aligned */
+		emit(A64_PUSH(reg1, A64_ZR, A64_SP), ctx);
 	}
 }
 
 /* Restore callee-saved registers */
 static void pop_callee_regs(struct jit_ctx *ctx)
 {
-	struct bpf_prog_aux *aux = ctx->prog->aux;
 	int reg1, reg2, i;
 
-	/*
-	 * Program acting as exception boundary pushes R23 and R24 in addition
-	 * to BPF callee-saved registers. Exception callback uses the boundary
-	 * program's stack frame, so recover these extra registers in the above
-	 * two cases.
-	 */
-	if (aux->exception_boundary || aux->exception_cb) {
-		emit(A64_POP(A64_R(27), A64_R(28), A64_SP), ctx);
-		emit(A64_POP(A64_R(25), A64_R(26), A64_SP), ctx);
-		emit(A64_POP(A64_R(23), A64_R(24), A64_SP), ctx);
-		emit(A64_POP(A64_R(21), A64_R(22), A64_SP), ctx);
-		emit(A64_POP(A64_R(19), A64_R(20), A64_SP), ctx);
-	} else {
-		i = ctx->nr_used_callee_reg - 1;
-		if (ctx->nr_used_callee_reg % 2 != 0) {
-			reg1 = ctx->used_callee_reg[i];
-			emit(A64_POP(reg1, A64_ZR, A64_SP), ctx);
-			i--;
-		}
-		while (i > 0) {
-			reg1 = ctx->used_callee_reg[i - 1];
-			reg2 = ctx->used_callee_reg[i];
-			emit(A64_POP(reg1, reg2, A64_SP), ctx);
-			i -= 2;
-		}
+	i = ctx->nr_used_callee_reg - 1;
+	if (ctx->nr_used_callee_reg % 2 != 0) {
+		reg1 = ctx->used_callee_reg[i];
+		emit(A64_POP(reg1, A64_ZR, A64_SP), ctx);
+		i--;
+	}
+	while (i > 0) {
+		reg1 = ctx->used_callee_reg[i - 1];
+		reg2 = ctx->used_callee_reg[i];
+		emit(A64_POP(reg1, reg2, A64_SP), ctx);
+		i -= 2;
 	}
 }
 
@@ -999,51 +969,27 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 	emit(A64_MOV(1, A64_R(9), A64_LR), ctx);
 	emit(A64_NOP, ctx);
 
-	if (!prog->aux->exception_cb) {
-		/* Sign lr */
-		if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
-			emit(A64_PACIASP, ctx);
+	/* Sign lr */
+	if (IS_ENABLED(CONFIG_ARM64_PTR_AUTH_KERNEL))
+		emit(A64_PACIASP, ctx);
 
-		/* Save FP and LR registers to stay align with ARM64 AAPCS */
-		emit(A64_PUSH(A64_FP, A64_LR, A64_SP), ctx);
-		emit(A64_MOV(1, A64_FP, A64_SP), ctx);
+	/* Save FP and LR registers to stay align with ARM64 AAPCS */
+	emit(A64_PUSH(A64_FP, A64_LR, A64_SP), ctx);
+	emit(A64_MOV(1, A64_FP, A64_SP), ctx);
 
-		prepare_bpf_tail_call_cnt(ctx);
+	prepare_bpf_tail_call_cnt(ctx);
 
-		if (!ebpf_from_cbpf && is_main_prog) {
-			cur_offset = ctx->idx - idx0;
-			if (cur_offset != PROLOGUE_OFFSET) {
-				pr_err_once("PROLOGUE_OFFSET = %d, expected %d!\n",
-						cur_offset, PROLOGUE_OFFSET);
-				return -1;
-			}
-			/* BTI landing pad for the tail call, done with a BR */
-			emit_bti(A64_BTI_J, ctx);
+	if (!ebpf_from_cbpf && is_main_prog) {
+		cur_offset = ctx->idx - idx0;
+		if (cur_offset != PROLOGUE_OFFSET) {
+			pr_err_once("PROLOGUE_OFFSET = %d, expected %d!\n",
+					cur_offset, PROLOGUE_OFFSET);
+			return -1;
 		}
-		push_callee_regs(ctx);
-	} else {
-		/*
-		 * Exception callback receives FP of Main Program as third
-		 * parameter
-		 */
-		emit(A64_MOV(1, A64_FP, A64_R(2)), ctx);
-		/*
-		 * Main Program already pushed the frame record and the
-		 * callee-saved registers. The exception callback will not push
-		 * anything and re-use the main program's stack.
-		 *
-		 * 12 registers are on the stack
-		 */
-		emit(A64_SUB_I(1, A64_SP, A64_FP, 96), ctx);
-		/*
-		 * Pop the return address of bpf_throw() from the shadow call
-		 * stack. The frames of the JIT put nothing there.
-		 */
-		if (scs_is_enabled())
-			emit(A64_SUB_I(1, A64_R(18), A64_R(18), 8), ctx);
-		/* The callback may use its own BPF stack, set up fp for it. */
-		ctx->fp_used = true;
+		/* BTI landing pad for the tail call, done with a BR */
+		emit_bti(A64_BTI_J, ctx);
 	}
+	push_callee_regs(ctx);
 
 	/* Stack must be multiples of 16B */
 	ctx->stack_size = round_up(prog->aux->stack_depth, 16);
-- 
2.53.1-Meta

