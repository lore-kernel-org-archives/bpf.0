Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201132;
	b=Q21Q0KSprIgVppX3DrImV3gG0rmGER3yR5QxNZ/sk643RaLO6N2vddpowPux33BbjQeL
	 zUpQ5+aip5944FYG9jqiAn2oX232BKK5Vz4pWQrJhdXTOPFRdjpnKvQiqKTOIdeNyxWcL
	 kfu/aD+QNnL3RmJYkNFZs/UpY4CB/UVH7hBAGz6VnHJvtgbQPKqotX+n9SvPtDOcKk/L3
	 /IBv4o/Lw4nghgFL1GcfxJOleR/EzQT/KwPFZYQCFAKRliVRiuAU5t8BbdmL/ip3DgohK
	 4FouiT7u+RrAgcbDEyZkEfgpC+e8E0QuqOzz8tVrQX37ckIwqZpAucNb6/2fd7U6mSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=inspMzHjq7tsjYG3qTogQsnrgVpKSWZjE4lPEiWeXsA=;
	b=ovCokHMzSEvSyMZhoUptb8InKqAGHh0srXNpatMwvCxvXSvxOwUKSxxZFrmkt7kX5RxG
	 KJ8vyADBU70aQYelDMVKIHXbXBQp0USJyrXHEQs/9yycJm//xSYIpymdl/ueFghi6p+WS
	 JX/k471gDla2mZEixU07AnM5k0Idgvnj6UUnm8dsngwsZpmV0bVLQaJThSeXiMH/WH7Wi
	 6UVYOgFmU6xekp8CRSX3ViXfbxWSIwb1NlKYKjmFtz0bqto8wFYeeAnwUu7ly3FH0BE99
	 zfKJD9yP6e1PsOTI+thmNl3EGfYspftIE1eg+KTs/VopCyEOqMeERyCIcxr5Ooxdwfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v9fvaq/K";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3D6606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9fvaq/K
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1108684a12.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201131; x=1797805931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inspMzHjq7tsjYG3qTogQsnrgVpKSWZjE4lPEiWeXsA=;
        b=v9fvaq/KAQ2pH61m3iz7pB+4KDPv70JRwSY8gVsD7EsARpyj4ItUNv+UXPHLXBbOc4
         92VPzsoR8add4JDm5yIdjCfTnnjLkjh//rUGFuk0v/m7xgZOKNn2rJxAm7CV7K96odGg
         1ATGJEj7PJNX4zX1nPGw2vIzHkP7aBmUZqqW7HYeFTTNUvN0P4aOb2Av2ukFLLfZaVGq
         uFPCFNkOG7POqfRrfLg0+c3F8iXMxYSCE5i5Cvy9IQFybMkolGrKL5KSweLGt2fh64NF
         rNii4ydlkfiOYdvQHEP5XH+M8+af0ipkLj1zauujwhrBkdyOSX8lIPS+IpKlp3Y34AIi
         Rf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201131; x=1797805931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inspMzHjq7tsjYG3qTogQsnrgVpKSWZjE4lPEiWeXsA=;
        b=SQOu7nuus+AKnP8sPmWCgtmsncvDFQBcROnV8I52bFUvSv1+mQU54pUhEuxRo/uEIg
         54ZGW0rZhmARZwRAmLJAVPuw4QXitt8ToLDglt73MrJBzJiS6wK3v0dfvjYuQE0tqtko
         hTqOgJCzmS2AS3ibEyAgNYX1xgsDdp4OCB+8eGfj7EgtWf6ZvCGFiocHRw+41qf+625x
         kAzgzBMKs2CKsdeLtvLQGP3GInPaJ0N3kxnwwO9Q75/rV0qet+dRYaF/rVH2Iudil7Hr
         OGA2e7lbtZTW78Wla7JaRaX4s1RqmLZOLljRWQr+g4kVWXbcmaEpNpN+QwENzDh4Mm2n
         809Q==
X-Gm-Message-State: APuU4Z9kpvKx5f9gNvTErBQ/v4TP7cYfCERg3jJNP+TYtGvy9BtQ7JzD
	r/03bjkWGICA3pYFi2XzDueKeplTeOQ8H+I81rOoLgjckqtFo5wZPKLlWK7zzw==
X-Gm-Gg: AZFdTZdUvpQWuBf0xENTmwt4ndpxW1G2sn4gBEDbiPBoErBhFIz2WKBF0KoRhgrHXXn
	ko19jfbkQBfdRq2ZUkM9joryis8/mucmTWgiFfiK4oLmaixzkZgRQmRZIF/bbZZKP9O3ydOxB7H
	KI9LailxVrnPfykBiceOlT591OGiRAs8ScWyqhDuOLUgdQVrfVDQMyVYpMY04+EKpicCMdhsBiH
	o+eLm3QlTBPRYx0E7p3J58NPkkdjqQQ8dHiiXZ4utQdtsww35+LGKVLwiyQVsdoeGuEO7QR+YKv
	FSJAiubomM9C75CsLG/CHXw2r3sRxWSa/r4HXy3LX6clflTDUbWr+1q0Su/CsB/NOzGltaDB0Rd
	dHfAfIK5UYPdd0mXO9HbKdw/PK5hyb5bzPOirycBTlS37NmSTJlMVyH84eK4s9dh5Df+u89bjrP
	0htupoyg9PyclsMfv+NdgvFD9870FcjsvwjAQTohkgYKeIB+TQ5rEQTFsi3KaU/gZ0MO46F9yKF
	EVMJEMjBSgTG2tbEFnnTdgEX513YGaqKTrfsw8/m3jLIPdwrRiOfIYVwvXIT/cmVnLnqSlH/nnj
	r+U3Kgh8l2xc2dFTiv4x1PwkTmcF5eah2YDdMRV8FB3mW4Xed7qkffVPAe2pm4r8Ph//+DRdJGa
	R0DZ980mGqEUnngye6jDTaNApuauMFkwAcdcJMgrP+CmFja6sb0g0lp0Cddf2qQCFKClrSCIByw
	==
X-Received: by 2002:a05:6a20:e292:b0:424:7416:6e19 with SMTP id adf61e73a8af0-424741671c7mr1607258637.37.1797201131053;
        Sun, 13 Dec 2026 14:32:11 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e25dsm1632239a12.3.2026.12.13.14.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:10 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 06/22] resolve_btfids: Untag functions that must not fail
Date: Sun, 13 Dec 2026 22:31:10 +0000
Message-ID: <20261213223126.3689016-7-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Some callers check the result, but cannot handle a failure:

  rawv6_push_pending_frames()
    BUG_ON(skb_store_bits());       <- a skip crashes the kernel

  cgroup_destroy_root()
    WARN_ON(rebind_subsystems());   <- after a skip the root is in use
    cgroup_free_root();

  while (f())                       <- skips make an endless loop
    ;

Untag f() if a caller does this, with no other check in between:

  f() fails  ->  check the result  ->  WARN(), BUG() or retry f()

The rule misses a compare with one errno or with a variable, such as
WARN_ON(err == -EINVAL) or BUG_ON(ret != len).

This removes 125 of 18947 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c |  4 ++++
 tools/bpf/resolve_btfids/fmodret_scan.c  |  3 +++
 tools/bpf/resolve_btfids/fmodret_scan.h  |  1 +
 tools/bpf/resolve_btfids/text_flow.h     |  1 +
 tools/bpf/resolve_btfids/text_insn.h     |  3 +++
 tools/bpf/resolve_btfids/text_mc.cpp     |  5 +++--
 tools/bpf/resolve_btfids/text_mc_arm64.c |  2 +-
 tools/bpf/resolve_btfids/text_mc_x86.c   |  3 ++-
 tools/bpf/resolve_btfids/text_retval.c   | 14 +++++++++++---
 9 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index c782220bb274..d0b1ccfdd5bb 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -6,6 +6,8 @@
  *	unregister(obj);	The result is ignored: prune all errors.
  *	kfree(obj);
  *
+ *	WARN_ON(restore());	It must not fail: prune all errors.
+ *
  * What holds for a function holds for each callee whose error it returns, unless the
  * callee is in a table.
  *
@@ -104,6 +106,8 @@ static void check_call_site(const struct func *caller, const struct call_site *c
 
 	if (!call->retval.used && !call->retval.returned)
 		ctx.reason = "ignored";
+	else if (call->retval.trap_or_retry)
+		ctx.reason = "trap_or_retry";
 	if (ctx.reason)
 		prune_callee(&ctx, call, call->callee);
 }
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 484f63b0db50..5f90c0317bf0 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -109,6 +109,7 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 			insn->kind = TEXT_OTHER;
 			insn->nop = true;
 		}
+		insn->trap = insn->imm && insn->imm == s->warn_thunk;
 		if (insn->kind != TEXT_CALL)
 			continue;
 		callee = scan_func_at(s, insn->imm);
@@ -349,6 +350,8 @@ struct scan *scan_open(const struct image *img)
 	s->img = img;
 	if (s->flow.arch->return_thunk)
 		s->return_thunk = image_symbol(img, s->flow.arch->return_thunk);
+	if (s->flow.arch->warn_thunk)
+		s->warn_thunk = image_symbol(img, s->flow.arch->warn_thunk);
 	if (s->flow.arch->entry_hook)
 		s->entry_hook = image_symbol(img, s->flow.arch->entry_hook);
 	s->funcs = calloc(img->nr_funcs, sizeof(*s->funcs));
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index a150a7edf3ff..51477efaf2a7 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -35,6 +35,7 @@ struct func {
 struct scan {
 	const struct image *img;
 	uint64_t return_thunk;
+	uint64_t warn_thunk;
 	uint64_t entry_hook;
 	struct func *funcs;	/* one for each of img->funcs, sorted by address */
 	size_t *next_func;	/* the first one which no thread has taken */
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index b0de95ff0a59..1cf619b9a498 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -76,6 +76,7 @@ struct text_flow {
 struct text_retval_use {
 	bool used;		/* tested, used as an operand, stored or passed to a call */
 	bool returned;
+	bool trap_or_retry;	/* its test leads straight to a trap, or back to the call */
 };
 
 /* Set the targets of the branches. That comes first */
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 65e93c3ad6a8..6a06cd228be6 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -65,6 +65,7 @@ struct text_insn {
 	/* The registers which it reads. TEXT_ALL_REGS if the decoder does not know it */
 	u32 uses;
 	bool load;	/* It reads memory */
+	bool trap;	/* BUG() or WARN() */
 	bool sets_flags;
 	/*
 	 * The compare results for which it branches, or selects src. 0 if that is not known.
@@ -89,6 +90,8 @@ struct text_arch {
 	u32 stack_pointer;	/* a mask, 0 if it is not one of the registers */
 	/* A branch to this symbol is a return */
 	const char *return_thunk;
+	/* A call of this symbol is a WARN() */
+	const char *warn_thunk;
 	/*
 	 * The build may leave a call of this symbol where ftrace patches a nop, at
 	 * the entry of a function. It writes no register.
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 4cf99f4a23ee..9f0ed9a82e1c 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -405,6 +405,7 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	ti->defs = defs_of(inst, o);
 	ti->uses = uses_of(inst, o);
 	ti->load = d.MII->get(inst.getOpcode()).mayLoad();
+	ti->trap = d.MII->get(inst.getOpcode()).isTrap();
 	ti->sets_flags = o.sets_flags;
 	ti->cond = cond_of(inst, o);
 	for (const mc_pattern *pattern : o.patterns) {
@@ -427,7 +428,7 @@ void print(raw_ostream &os, const text_insn &ti)
 	   << " defs " << format_hex(ti.defs, 1) << " imm " << format_hex(ti.imm, 1)
 	   << " imm2 " << format_hex(ti.imm2, 1);
 	os << " uses " << format_hex(ti.uses, 1) << " load " << ti.load;
-	os << " cond " << format_hex(ti.cond, 1);
+	os << " cond " << format_hex(ti.cond, 1) << " trap " << ti.trap;
 }
 
 bool run_tests()
@@ -444,7 +445,7 @@ bool run_tests()
 		while (in >> std::hex >> byte)
 			code.push_back(byte);
 		if (!decode(code.data(), code.size(), MC_TEST_ADDR, &ti) && ti.len == code.size() &&
-		    ti.nop == want.nop &&
+		    ti.nop == want.nop && ti.trap == want.trap &&
 		    ti.kind == want.kind && ti.is32 == want.is32 && ti.dst == want.dst &&
 		    ti.src == want.src && ti.src2 == want.src2 &&
 		    ti.op == want.op &&
diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve_btfids/text_mc_arm64.c
index 639f2f7f33e2..96375c57c7ba 100644
--- a/tools/bpf/resolve_btfids/text_mc_arm64.c
+++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
@@ -85,7 +85,7 @@ static const struct mc_test arm64_tests[] = {
 	T("20 00 80 f9", TEXT_OTHER),					/* prfm pldl1keep, [x1] */
 	T("bf 3b 03 d5", TEXT_OTHER),					/* dmb ish */
 	/* The brk of BUG() has no next instruction. No return value passes a brk, like ud2 */
-	T("00 00 21 d4", TEXT_OTHER, .defs = TEXT_ALL_REGS),		/* brk #0x800 */
+	T("00 00 21 d4", TEXT_OTHER, .defs = TEXT_ALL_REGS, .trap = true),	/* brk #0x800 */
 	T("80 d0 38 d5", TEXT_OTHER, .defs = BIT(0)),			/* mrs x0, tpidr_el1 */
 	T("80 d0 18 d5", TEXT_OTHER),					/* msr tpidr_el1, x0 */
 	T("20 fc 9f 08", TEXT_OTHER),					/* stlrb w0, [x1] */
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index 785e1ac82a24..0d50f4adbe63 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -98,7 +98,7 @@ static const struct mc_test x86_tests[] = {
 	/* hasUnmodeledSideEffects() */
 	T("f3 48 a5",		  TEXT_OTHER, .defs = TEXT_ALL_REGS),		/* rep movsq */
 	T("0f 05",		  TEXT_OTHER, .defs = TEXT_ALL_REGS),		/* syscall */
-	T("0f 0b",		  TEXT_OTHER, .defs = TEXT_ALL_REGS),		/* ud2 */
+	T("0f 0b",		  TEXT_OTHER, .defs = TEXT_ALL_REGS, .trap = true),	/* ud2 */
 	/* A write of these which is missed would change the errors of a function in some kernel */
 	T("31 d8",		  TEXT_OTHER, .defs = BIT(RAX)),		/* xor %ebx, %eax */
 	T("8b 03",		  TEXT_OTHER, .defs = BIT(RAX)),		/* mov (%rbx), %eax */
@@ -152,6 +152,7 @@ const struct mc_arch mc_arch = {
 				BIT(R8) | BIT(R9) | BIT(R10) | BIT(R11),
 		.stack_pointer = BIT(RSP),
 		.return_thunk = "__x86_return_thunk",
+		.warn_thunk = "__SCT__WARN_trap",
 		.entry_hook = "__fentry__",
 	},
 	.machine = EM_X86_64,
diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
index 9ac2ff1f453b..2235a6a3834e 100644
--- a/tools/bpf/resolve_btfids/text_retval.c
+++ b/tools/bpf/resolve_btfids/text_retval.c
@@ -13,6 +13,7 @@
 struct path_state {
 	u64 retval_regs;	/* the registers which hold the return value */
 	u8 flags;		/* possible results of the last compare */
+	bool err_branch;	/* the error determined the last conditional branch */
 };
 
 struct walk_ctx {
@@ -20,16 +21,19 @@ struct walk_ctx {
 	struct text_retval_use *use;
 	struct path_state *visited;	/* the union of the paths to each instruction */
 	u32 arg_regs;
+	u32 call_idx;
 };
 
 /* Merge S into VISITED. Return true if that changed it and S still depends on the error */
 static bool merge_state(struct path_state *visited, const struct path_state *s)
 {
-	bool changed = s->retval_regs & ~visited->retval_regs || s->flags & ~visited->flags;
+	bool changed = s->retval_regs & ~visited->retval_regs || s->flags & ~visited->flags ||
+		       s->err_branch > visited->err_branch;
 
 	visited->retval_regs |= s->retval_regs;
 	visited->flags |= s->flags;
-	return changed && (s->retval_regs || s->flags != FLAGS_UNKNOWN);
+	visited->err_branch |= s->err_branch;
+	return changed && (s->retval_regs || s->flags != FLAGS_UNKNOWN || s->err_branch);
 }
 
 /* Return the possible results of comparing the register with the mask REG to IMM */
@@ -100,6 +104,10 @@ static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
 		/* "err == -N" does not tell the error from a success, "err < -N" may */
 		if (insn->cond && flags != FLAGS_UNKNOWN && may_be_true && may_be_false)
 			w->use->used = true;
+		if (s.err_branch && (insn->trap || i == w->call_idx))
+			w->use->trap_or_retry = true;
+		if (cond_branch)
+			s.err_branch = may_be_true != may_be_false;
 		simulate_insn(w, &s, insn, may_be_true, may_be_false);
 		if (may_be_true)
 			walk_path(w, insn->target, s);
@@ -111,7 +119,7 @@ static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
 int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct text_retval_use *use)
 {
 	struct path_state s = { .retval_regs = BIT(flow->arch->retval), .flags = FLAGS_UNKNOWN };
-	struct walk_ctx w = { .flow = flow, .use = use };
+	struct walk_ctx w = { .flow = flow, .use = use, .call_idx = call_idx };
 	unsigned int i;
 
 	*use = (struct text_retval_use){ .returned = flow->insns[call_idx].kind != TEXT_CALL };
-- 
2.55.0

