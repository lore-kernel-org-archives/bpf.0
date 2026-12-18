Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629388;
	b=K45wae0VgSf4BSiQZ7TtO+x/NQ/8XKBRWgxImCoD0t1SmdTyAkDVpRtTaxGpsu7hamAK
	 hO4fBrxPO3Oq9HCLU3qbJfr6eYZMv2mwGN5tAfWSVfVPVVMv3xyucLS7Y64qalOUZ7BlV
	 nZNktsAGhb/zbbB6bYo2MTGRU9u42sPmPH3IcsOGNgnox7kK9ZJlZtvtnwv+QV88HII//
	 aELyIXiJb3PEMmgCkI5w8ftM2c53gAsTF3C2CH703uWFCaYSN77MtbbOMGVRzqUf9YYuM
	 kaaFRHBP8QVsVGr0oq73FgviXCQ4Hb3OPi4Yd5mQZ7EZy6cCDhWzj98IeE6vT1648iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cw27Zbgl7Gmy9swYJoEayhsXzyKeAbhGqjR1w2HqB/s=;
	b=MUaO8krViLK7zCzq5iVyloFnxNnR7V2WuyBFmsd/LMxz97dZ+bNRYTTakUcaeyS1O3XL
	 2H9XQlAQ8udeNS4pDXaRbdhHpxibRxa2nUVM2kvWLyOhBlzyigwgg/xeLXqz2540pbGfo
	 Ri/ky0z6Eptd26PlIVBslWaUsmkuhkN+2g5RRrBqt3DG3h3UvfbYJa8+gUr+w49jMNebV
	 oIQJWQFnbmoehFJt5dAVLOwpKjd9SJVkF4KNY1TwbtJWu6CWfuD1rdYMwCC+Efddj5a+e
	 z1+ImDVkrv/YrUE8mtoYUAZKlJwn3vWe34dDWm4vdIn3H8iteLCdBmrxQ02BVCMn/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=enn3jzOj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626AC606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=enn3jzOj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1214576b3a.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797629387; x=1798234187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cw27Zbgl7Gmy9swYJoEayhsXzyKeAbhGqjR1w2HqB/s=;
        b=enn3jzOj3NapG3XR4JJlVrDb7fwlvBcQuG7/efA8bCHbQMoe/AdLWbgjgSBIdYG46v
         KlohYYPpgiDxMe367zFtMu0voXVtA7/fQFvd91oWHtKqDM56Qeh/Zc7hrIzRb0N2iOX1
         MY6PSnxUQV0a5WXsbX9oywpX5k9m2DzK2411NzNJm+7RVnUpxmSIuhw8JmUAD/dvKcUM
         /XrFxcRhAorez1xlCfoiMKuSeRR2HTC4XWAoGh+AlsNS2VLitkBWd3+419PX2WpCAY8i
         HSUW13pFeWF6xWgHWm4hVoS3yft+IAZ3Upx6+oRqaFley81YFqDD6Tb0UzBHO1e4rGd2
         3/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629387; x=1798234187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cw27Zbgl7Gmy9swYJoEayhsXzyKeAbhGqjR1w2HqB/s=;
        b=om8K2GEdV015KP/fYsBq0AllfxyjyLHnbvZfwncki1F6X1Tqw4q5RLQ03dWDfxOX3G
         cXbPxw9l/uq2AHWB6hwpkY7sSFfMwhNlY/sdeyhJT1zEIcZgHkqcDo4WNkwGOWahyfSf
         VMl3BU3DqbtV/HtH40Y+Re6mzFY6k59pJ7ep7RP9gO9o+5huHEj0dhlpsWABs5Ybbcjb
         czpFZlAny/VHP7jZEU5UgR+4+kmmv3Ouu/SzqPLLgGur+eTWaIqlmLGUpwSP+JFG82Qn
         Kpz8Ktbyu8snyXeWyMma2j/L+SZOR5l47Mv7vwwBloDEIfw93EsD8wnQv/IyFe93uLFW
         Yg3g==
X-Forwarded-Encrypted: i=1; AL+hErFVOUJq7d8fJgPAHebtcFS6TdgNskUF59RBsHnzX+zNnLAQvEKfFLZe75Xde/ixqsdCerM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/TPeXgWHfp0HVh5iU0w5kNAOUZ8wi9N39y3L53ye5ztfuLYJI
	mPlCg9zOc7z9yryysurZJbbv4+SQ1pyPnQA/zsdKudpyMwUVLadyiml2GWXiymjf7SPsNNV0GWg
	v4ffG2PA=
X-Gm-Gg: AZFdTZcConq//tiXcJdcGuTkbZrNZshFKlcApYFt5jnDIdWv5BQlFLLFDBn747sTmyc
	mdV4gMYgHo/iyCBAo4Mgw7iRctCnUFvvij9fiefWEj0mU9aqBw7e+FBgg0oHvlionUCxz+mri7m
	p9gp/swjj3gT/cxrByKwunWpRHicA4/C+fO0/D3BFWTd/VVZRwL3ePFTTkT1rX+WgfnfZKLITVi
	HvpN6/aLMKtxIBF8WNBW7hvcY5vVdyxF2MOLbDuiSr7EqeMh2/TjLvuBK6SV//cGkqDFJTmR1x+
	aDrsOFLjlyqO0Iz7IjV73sBq5dWYTEqT8upR/YKIb9xihJQYlCWIlTgVUl6/fJFuQG26GaJ/xiK
	F6rMnpHvrD9eTCeNuMykVB+or/jJL/wiaPV4vc+tO8ZZbGGnzSZn5Vtwf0Kdma0PBAdCdwdMup+
	rxwqsTeTplMfneRV/WJeXvGT0MkLgeePtMlkV+HPoX/1T8NfBUN+PikznxpkiKCnGDjIjSb5znm
	F12xgA5/Qr/ruiumS3eiYf/CAAkNarGivX60JlfjGvLLNM54x2GeQTjXrVJpiuBf+m0Y0dzytVW
	/rC/pWe5aBoF53nle7cag/zcK9z4jNAFBKjU3A2vLfnlCTES2tTFGHSJ7idhCBATGtaMc/SXuEA
	YtqJ+bCOOhEUxnmCUksjbl36vxWsYADH/yHWyNEy7v4UyobgUbT6AircdhtaWsw6MRXljr92qu7
	NnnRIDXqSWhUk26sM9tIkVybrw+YMj8t0bBQOg0zVgqYGkSgXLeTuDcGAuVRGRjvMt3fy3Q+KjU
	h/OQR2VYOagcjL9UWVY1NkSbOszDfrdomqz6p/saJu3rz+mfc2bl+g2hbYwlhQn8SaCOw==
X-Received: by 2002:a05:6a00:9497:b0:8f2:2617:d683 with SMTP id d2e1a72fcca58-8f22617e92bmr4004558b3a.53.1797629387327;
        Fri, 18 Dec 2026 13:29:47 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm12003772b3a.54.2026.12.18.13.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:46 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when selecting the runtime
Date: Fri, 18 Dec 2026 21:29:24 +0000
Message-ID: <20261218212936.2353958-2-langston@galois.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218212936.2353958-1-langston@galois.com>
References: <20261218212936.2353958-1-langston@galois.com>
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

From: Langston Barrett <langston@galois.com>

A tail call target runs in its caller's frame in the interpreter and in
some JITs that don't support tail calls from subprogs, such as x86_32
and arm32. do_misc_fixups() reserves MAX_BPF_STACK for a tail caller, but
the depth is later overwritten with the caller's own. A target can then
write below the caller's frame. With the interpreter:

  BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x9e84/0xb490
  Write of size 8 at addr ff11000105de7648 by task tailcall_stack/94
  Call Trace:
   ___bpf_prog_run+0x9e84/0xb490
   __bpf_prog_run32+0xbe/0x100
   bpf_test_run+0x434/0x940
   bpf_prog_test_run_skb+0x11df/0x2e30

The verifier also sizes this frame before it knows whether the JIT or
the interpreter runs the program. When the JIT supports subprog tail
calls it reserves nothing, so if the JIT then fails and the program
falls back to the interpreter, the caller again has only its own depth.

Size the frame in __bpf_prog_select_runtime() instead, which picks the
interpreter first and calls the JIT after that. The interpreter gets
MAX_BPF_STACK. A JIT without subprog tail calls gets MAX_BPF_STACK plus
the 8 bytes a target may need for may_goto and the 24 for an inlined
bpf_loop(). Not all of these JITs run the target in the caller's frame:
ppc32, mips and riscv32 give it its own frame and just reserve 32 bytes
more than they need. A JIT with subprog tail calls never shares the
frame, since a subprog's frame sits below the main program's frames.

This affects kernels built with the interpreter, i.e. with
CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0, when the
JIT fails, or on architectures without a JIT, and kernels using the
x86_32, arm32 or sparc64 JIT. Loading the programs generally requires
privileges, but once attached, e.g. as a socket filter, they may run on
packets received from the network.

The bug was found by Claude Opus 5.5, which also helped test this fix
and write this message.

Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
Fixes: e411901c0b77 ("bpf: allow for tailcalls in BPF subprograms for x64 JIT")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
Suggested-by: Alexei Starovoitov <ast@kernel.org>
---
 include/linux/bpf_verifier.h |  4 ++--
 kernel/bpf/core.c            | 12 +++++++++++-
 kernel/bpf/fixups.c          |  2 --
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index afb6fb2ba7..0415e0c653 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -2614,8 +2614,8 @@ static inline int bpf_get_spi(s32 off)
  * frame may reach that deep. Only a JIT that lays out such frames may go
  * beyond MAX_BPF_STACK, the interpreter's frame size, and only one whose
  * tail calls let the target set up its own frame: without subprogram
- * tail calls, do_misc_fixups() gives every program with tail calls a
- * MAX_BPF_STACK frame, which a deeper frame would overrun.
+ * tail calls, bpf_prog_jit_compile() gives every program with tail calls a
+ * frame of fixed size, which a deeper frame would overrun.
  */
 static inline u32 bpf_prog_stack_limit(const struct bpf_prog *prog)
 {
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc2000..f9296d8376 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3063,7 +3063,9 @@ static bool bpf_prog_select_interpreter(struct bpf_prog *fp)
 {
 	bool select_interpreter = false;
 #ifndef CONFIG_BPF_JIT_ALWAYS_ON
-	u32 stack_depth = max_t(u32, fp->aux->stack_depth, 1);
+	/* The target of a tail call runs in the frame of the caller */
+	u32 min_depth = fp->aux->tail_call_reachable ? MAX_BPF_STACK : 1;
+	u32 stack_depth = max(fp->aux->stack_depth, min_depth);
 	u32 idx = (round_up(stack_depth, 32) / 32) - 1;
 
 	/* may_goto may cause stack size > 512, leading to idx out-of-bounds.
@@ -3142,6 +3144,14 @@ static struct bpf_prog *bpf_prog_jit_compile(struct bpf_verifier_env *env, struc
 #ifdef CONFIG_BPF_JIT
 	struct bpf_prog *orig_prog;
 
+	/*
+	 * A JIT without subprog tail calls can run the target in the frame of
+	 * the caller. On top of MAX_BPF_STACK the target needs 8 bytes for
+	 * may_goto and 24 bytes for inlined bpf_loop().
+	 */
+	if (prog->aux->tail_call_reachable && !bpf_jit_supports_subprog_tailcalls())
+		prog->aux->stack_depth = MAX_BPF_STACK + 32;
+
 	prog->aux->uses_arena_insns = bpf_prog_has_arena_insns(prog);
 	if (!bpf_prog_need_blind(prog))
 		return bpf_int_jit_compile(env, prog);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 82eb9185c3..3dbc5dbd08 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -3568,8 +3568,6 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			if (prog_type == BPF_PROG_TYPE_TRACING &&
 			    (eatype == BPF_TRACE_FSESSION || eatype == BPF_TRACE_FSESSION_MULTI))
 				prog->call_session_cookie = 1;
-			if (!bpf_allow_tail_call_in_subprogs(env))
-				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
 
 			/* mark bpf_tail_call as different opcode to avoid
-- 
2.43.0

