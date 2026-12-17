Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549205;
	b=g7aOk4a4VxkooTokQOlhfyVcMK+aa7MGt4c7ZdkFx4ENTBpvqb85dNU1hNM6biD8h+oM
	 jXUkcXlMtT/l8IpA60PZ4AOFIcKp4a8SMV/8evWhFPzKfge3qyMj06QOIQpMWulqRcqwd
	 G1uwY9P4eMRTX7pPYz8x+nMHZEYYs+zaw/G4c5WhEOLA7xo5or+TWptxXvCwu53YoTp5U
	 RDyq5D5LNk0A2kpxP85Eug+SrWrbO/Lxk1RLhqri0C9ZHxDhgKAENwV0ZejB/zk596rTL
	 LY7ZKGr0rBhH3lfFUKt2etyLeqf9X8Efo0KBJp7dhq0V4vRUyRZYPGrfSen72FjTNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xD7qhshPoc6IJXdZeHCY5ptFQz2Wk2tcsI8pSLq9RFI=;
	b=U2uuUwJUeJhvNdJV2mu54KN+cTMBEv0yeH1YEzg04pK9JfAZrzfQ8IFiNqwYgTQ7iAIo
	 VUqeoeoUTrcGuF/VpDIG4U3uYUbh5V3gVoXyFc5H+mhbxUo6RsMEWLSqUEzxZUnolNV10
	 QVQsN9DLR5m3CzDxedvWRPnoGUBARBU642VfNMPga5E0Q3ruN46oKI3MZYs6VPlwgGb4w
	 0jcifb3aSiecpDd+71ZavoCX/A86AR3JMKrkhZ4WjJ9HFhAKlTWuJlkRjb4CT9GhHVepS
	 hO5VQEhY5eoucweyOMi0OWdlu6gqPGREdrDaAGAXytxSoriPTkLJt/EvzuFfzJ93ePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=dtW+vkI7;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4FB606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=dtW+vkI7
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso647708a91.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797549204; x=1798154004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xD7qhshPoc6IJXdZeHCY5ptFQz2Wk2tcsI8pSLq9RFI=;
        b=dtW+vkI7EaZAW8x4TVMjvP4FzghFZqRyMj5eRB6r6K6vpUW2EclMP8OMUyC3xIJzfm
         m1WabTftQbJw4wgWo/3cF4a8GwEl3vQE0u2mnAJD8yvpvfjJNfIablkYi4xDeSzYMYxQ
         PICQL4cul4hT1P5/n7UtbYRbiz1oCZ2MtwRD4esDJIyUhJIvAWIiGXCCNYAbYSpmoC+r
         gXTb1LLC0xI65WA0bwhP8PwwD0Txy/m2+wJp+HPJIOznOn3AUOv6kdL8orCZAV8n8LIU
         GR2jWqYh8s1jrd6RLhd4rYfQcfNg+IM1V8pHDklgRqoRb+MRpzlfHNXevH8Fq+KMmETu
         iAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549204; x=1798154004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xD7qhshPoc6IJXdZeHCY5ptFQz2Wk2tcsI8pSLq9RFI=;
        b=d39HPAZWvWm2jw8qllFZJu9zSqB+5Si2wUE1A6RxUGyhxg3VhLls1Pr6QfPIH3xkmy
         S0/KQrXqfWDAL1zrPqdhalkt0qBvGKXrKIfNw4NWRiRWTkraNdGXFgQDD8SATEeuED+0
         aFDMCNGoQeH1HyACctvJS/T6hy+AJyTjG8O1hCAxVytSb4tCWk7yz51HaWurncJghNF/
         gNEPS6yyCUzGS6RSHnmpQH/txhMzbMo6JO6TUb24YaxV5ln/J9Yo/YSgyDBN3sDvrOXO
         AJfNE+UIGHaQvPEeiNgrQnMUKRQQoiFCl+j8rpQ5tdpV3ZQ6rqqeE/j5ufbBARfH/+F4
         AI0Q==
X-Forwarded-Encrypted: i=1; AL+hErGqSISW0TqdVusRbwCXcIRCgmK2BXPg5qN2j3J3LyDREFUlOEtHbq2vf02c4rl+ZcxC6s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZK8KjT/EQn1mkAnZDg0gxjRU2aqr+oJW2egsKQMCrXsBSye2O
	QEqMfxjX5c4H+ACkgjWOb0YdSFCwL8w6HVOhFl/G3Jml3Ns6OVSy9SyDFH4I1JaYtNg=
X-Gm-Gg: AZFdTZchPE1PniiRlDj2d3ML88RdR4mt2CcoDkYF45tkwsrk1Z2Iz6iPKibtPk2AZvh
	mqKt33fHxcL4M0w0i0R9A1Y5aAjhaMoGolKhvnQ6nLRrXRlrJbSMZSFnjYxoTpspQzYScZ44r2U
	D3dX7d/8QgJtlbiUR9MDWjftUtYIWWqmJPZvioXsruYQ+IyxDY6Yk4oZrTR/YT8z7kBFtfuQp87
	F+yUoZoX83jYNaLNSA+JVzFz3QPaAngmbHvEmGp7z2Wd5u+RCXfkMPcT5zMturtnlMzjCfKCuDn
	Ed+bIY/FhsXuQkC8AOLJlfRl6akXktf+q13WhRrPMANHqYENx95/T03EVSMcuA6d2kWA0grgi89
	CRvQAjFx6FQKolYbjKjDtn7fXNXPrbLO/IZCtjoPDKm9WD96QF+6IAAXxLiuKCahWBSG85+oscW
	13A6R0f84y8U23dXmBlPRcIT2PaijKwjzkj9v8lsOTlTIF+J9SaLBUvw3DVEM5LfCp7ta8GrXg5
	dHbAoICTM/QXI1kXJJxSduQuReJcUh7g9llk38tsgCi6GoPBxu7PcJXyiZrg5f2Q7DsNe4p2LeP
	h71UljLnvmRXxvOXWz8fWEl5chRbbBJGVSqc4OWUYdXW7Xb/Fof3dIZJfawaDYab508hnK/DYt5
	Z+mRaJIPXfopOGWRFQWwWhoWypvYU0ljRuM7pvcXesqvNihadfgewAePnY3B4MxUVO+S+CZbwId
	RKdnQXLNWjnIz5XlSYikVcvTVHbQKN3iMkJeOh9JMuJXU6vUM+pqaXMkDeiVOhd2892lJDKAIwQ
	xaKlT+Yi/2ye8Gg6JVosVci+ia94TlNv4cO30XXY+3CTNgBqUdxYzfdDL8vPj3rcxWATQ==
X-Received: by 2002:a17:90b:4ac2:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b97012e2famr2943506a91.12.1797549204392;
        Thu, 17 Dec 2026 15:13:24 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm19068573a91.11.2026.12.17.15.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:13:23 -0800 (PST)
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
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v6] bpf: Size the tail call frame when selecting the runtime
Date: Thu, 17 Dec 2026 23:13:05 +0000
Message-ID: <20261217231316.3596227-1-langston@galois.com>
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

From: Langston Barrett <langston@galois.com>

A tail call target runs in its caller's frame in the interpreter and in
JITs that don't support tail calls from subprogs, such as x86_32 and
arm32. do_misc_fixups() reserves MAX_BPF_STACK for a tail caller, but
the depth is later overwritten with the caller's own. A target can then
write below the caller's frame. With the interpreter:

  BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x9f52/0xb4a0
  Write of size 8 at addr ffa0000000c8f638 by task test_progs/118
  Call Trace:
   ___bpf_prog_run+0x9f52/0xb4a0
   __bpf_prog_run32+0xc3/0x100
   bpf_test_run+0x428/0xaa0
   bpf_prog_test_run_skb+0x11e4/0x2e40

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
and write this email.

Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
Fixes: e411901c0b77 ("bpf: allow for tailcalls in BPF subprograms for x64 JIT")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
Suggested-by: Alexei Starovoitov <ast@kernel.org>
---
Changes in v6:
- Size the frame in __bpf_prog_select_runtime() instead of the verifier,
  as Alexei suggested: the interpreter gets MAX_BPF_STACK and a JIT
  without subprog tail calls gets MAX_BPF_STACK + 32. No program stops
  loading.
- Fold in the fix for the fallback to the interpreter when the JIT fails.
- Drop the max_t() in do_misc_fixups() and patches 2 and 3 (verifier
  stack limit and tail call target check).

v5: https://lore.kernel.org/bpf/20261214224538.483666-1-langston@galois.com/
v4: https://lore.kernel.org/bpf/20261211175712.19533-1-langston@galois.com/
v3: https://lore.kernel.org/bpf/20261211163317.4035150-1-langston@galois.com/
v2: https://lore.kernel.org/bpf/CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com/
v1: https://lore.kernel.org/bpf/CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com/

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

