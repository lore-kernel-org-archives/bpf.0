Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201196;
	b=yFryGGlw3S5jqNqOqVBP9hYuMwP6dyQaUO9UsJIHhd1z7JYFdpMbGRO6S7r+SUxqLgMf
	 ICq4exHtUf5ykm9R/5hddI/YbOj2Hh34fDoZfh/eI+GhPA7ES0LHjaQJUfCQfACGGWOSv
	 7OPJ0Uo0iai0YsXoTM9DTMyiHGDCsh9lQ2dI+Go9kp3Bgiau43dpn1YHUiWqeZl0QlO9l
	 ulwgzKwPRvR1voPPlQQjyst7g284kEc991RpSoBwXzsi4AHTAPD/VqxjXlwYN1vbu9K2/
	 xaJT5YlmTLN8uh5h/51MobQtCebnRw71sCTzDGxF2iepK8V5lhZag9+29CryINIJh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rh1MXumYqPLcim94fpLAEDHzK7LdP2+290BQkgShLoc=;
	b=1H2y8ijH1RcMvcrKsxRYlRc30NpNpkLugltH5JOZRlrEi+M5CN7drYaNfFHHWOYHyqJK
	 ugN7EEx9winB0DUT/KNDoavNDHdFzcXDkm05dcyj4Zcfdb0XQqhxOkpBfM8AWqcXdibFd
	 ELdo5QR2eizF2UhXlVy+VpJ3xcFv9xwPW7qy4Pfqgl3T5h7Q1QEjBcbiZUmRBwmIhMqQV
	 +f3zq9FBxk5P5U8di5FV3qKbZ+zOfhiwrfQiitutoPzyLd7zEsYKcfkhRnKbRG4cIlXOj
	 E3P324xH31aEkKwMJwHeExNwtgIHAsV6pdd1xA8BZE2RNf4jdUPuTI1E2gRosqmumyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBxnWcez;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AA0606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBxnWcez
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1a4443407so11465715ad.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201195; x=1797805995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rh1MXumYqPLcim94fpLAEDHzK7LdP2+290BQkgShLoc=;
        b=nBxnWcezU2/evs27Qtj8UizUD7C+kCGaGyUklxwMjzuAxR/vl74rLVidE99zNBK+ig
         FM6IdGQq5jq2on6WA0W94E/O3t+o2ziCNVC1HFao/ktKbrYh/6NzlF/ChehVKrxVXBEN
         Gx4OIrGg6E6aAhl4lDooZBHbdt1yI4LwlznWuq0amHtBZKhDXEFNDmLHZ+u06dF4XdAE
         P4CuYWiK0q/PAyRd4MB0TYVgIN5bB0/hYkyt+f01C9veKcW0CH55YDWvQ+9UggEjRhg/
         8FWIELgULzlKSBW/UfG54zfrwc5+w7+47ZSeRqIE+9DmtCSLaQDW8+ZpJDg2M3Y/3sAt
         uy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201195; x=1797805995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rh1MXumYqPLcim94fpLAEDHzK7LdP2+290BQkgShLoc=;
        b=BMFZtSdsL6qdo97kGbpSX+3OF3RfETv/GAc7+G7UtM1oSplX8FCiZuNtXYiB82xq5e
         +KCBZLnc1Y80h51+Dg8aG496uK/1SrbguYv+P3ir8B/LW6oRzWGXwKuRC6CJg+TZTAQx
         gd5Cn1vnianWerTKNJOgnq7H3NUhhbARQRNK78iUSb00JGFrck/D6miXKq79ImXPDY7B
         GmPGoPH3JZK3kbJrluwhqIUufwRkG//6mGXEjBwuEwZKe9SaOnjCPMnbz/KbwpfzrW//
         NDXd3jqA3rid3LdtuLjPwqriRUmzZMFa7SU+AV/UwyxQr14M0lVw30P+rvlMwU8Gi/SO
         /8oQ==
X-Gm-Message-State: AB4q+uFe0A4pI8Fn/ciVGdyPi1k/YK2Yr4DpApwPkSEeBEQ1LhIouQfi
	WFDM2WcHbGEpBPEFikWq9WwMPiRIEPlMxuAfnWeDjYpdhR/T9CWkw2QriBzskA==
X-Gm-Gg: AZFdTZdtOB6jHSBIiTeH4dhyzhKu+9B3TXTqLN5JX4UX/6uxrjFAc5V5WUDkLlYpkzf
	EKty/650hqLa23DtnxcLv4Z50dnNgsojsuQGLj8SUKqdS/jmWsiQ6o6vJyil+S53zSG+R8xxbTB
	wSIrNndkDYQAUFOOoUH7FOd2ixQ1QVxtiRAJRa0SkLgqodzWS1VhIgOvM9mf6kW3DJqe7PwWb+0
	SLN15VxDuLrr1R5vbwZyHvVUqAyWpVrmgclUpcxJQ90/FlhQ60ZucaLPxRbYcljIcQUoie0C/m5
	yIJcFU73afFrIZVpCQS8FkP1QA3SYh9kVcv4b0IcrVLNEsaLmXsMsZwazqpYXumU6UG90a+G/R0
	9cNutSMEloGd+UeV7WLmssPhKuOVL/s13ljfrdl2x8yDX1OGltVrY2WW7tA9H82I9zn+Z6EPZFp
	QhzKuZ0ODIRY3wyZ+/wWddMiLycDLzXAVV3L8Y7Ie8JlZ5UIDU026iBh97O6crZn5O4pue3I5/X
	iy1Nerwfv2kwuCxa47FBvimnwsCKk8LCrb3I5NJm8iPgFmE+sKT2gsjtxucFgovnffV5JAIJGz2
	iD2R0TRnSSrboOpJqJQKPcPxImkk9Ib+PYy0npfg0GSBxFKXB8ale7yUbOm5sASOcJ/F8FOFdju
	9PHpp0SKM2ieJicnlfUalsxf/TY6wMx1GEB35HHpDR0wHYB/4mqJZMbS521fk7a9Etu/JRqw+1T
	s=
X-Received: by 2002:a17:902:d98e:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f4a93fb6fcmr34670345ad.45.1797201195162;
        Sun, 13 Dec 2026 14:33:15 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm24075025ad.43.2026.12.13.14.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:33:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 17/22] resolve_btfids: Untag functions that are not expected to fail
Date: Sun, 13 Dec 2026 22:31:21 +0000
Message-ID: <20261213223126.3689016-18-alexei.starovoitov@gmail.com>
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

Add two rules. They do not apply if the errno goes to user space, as it
does for mmap().

1. The function returns an unsigned type:

     val = regcache_get_val();   <- -EINVAL becomes a register value

   Untag the function. If it returns the errno of a callee, untag that
   callee too, unless the callee is an entry point. This rule also matches
   BPF helpers, because they return u64.

2. A failure gets to a WARN() after more branches:

     err = f();
     WARN_ON(err);               <- the scan already finds this
     WARN_ON(err && obj->busy);  <- new

   Follow the errno to the first WARN(). The errno must still be in a
   register or in a spill at that WARN():

     the WARN() can also fire when f() returns 0  ->  keep the tag
     the caller returns the errno                 ->  keep the tag
     all other cases                              ->  untag f()

   Do not treat the trap of a CFI check as a WARN().

This removes 38 of 16605 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret_calls.c | 13 ++++++++++++
 tools/bpf/resolve_btfids/text_flow.h     |  1 +
 tools/bpf/resolve_btfids/text_retval.c   | 26 ++++++++++++++++++++++++
 3 files changed, 40 insertions(+)

diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index d7a5c0907ffc..54b30b9ce41c 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -409,6 +409,15 @@ static bool has_param_type(const struct btf *btf, const struct func *f, const ch
 	return false;
 }
 
+static bool returns_unsigned(const struct btf *btf, const struct func *f)
+{
+	const struct btf_type *t = f->proto ? resolve_type(btf, f->proto->type) : NULL;
+
+	if (t && btf_is_any_enum(t))
+		return !btf_kflag(t);
+	return t && btf_is_int(t) && !(btf_int_encoding(t) & BTF_INT_SIGNED);
+}
+
 /* F runs a request of user space. Follow the direct calls whose error it returns */
 static void mark_user_visible(struct func *f)
 {
@@ -435,6 +444,8 @@ static void apply_heuristics(const struct btf *btf, struct func *f, bool verbose
 	if (teardown &&
 	    (!f->user_visible || (f->fptr_mask && has_param_type(btf, f, release_types))))
 		ctx.reason = "teardown";
+	else if (returns_unsigned(btf, f) && !f->user_visible)
+		ctx.reason = "unsigned_return";
 	if (ctx.reason) {
 		/* prune_callee() skips a ->release(), which is user_visible */
 		remove_errnos(&ctx, f);
@@ -446,6 +457,8 @@ static void apply_heuristics(const struct btf *btf, struct func *f, bool verbose
 		ctx.reason = NULL;
 		if (!ctx.call->retval.returned && teardown)
 			ctx.reason = "teardown";
+		else if (!ctx.call->retval.returned && ctx.call->retval.trap_on_error)
+			ctx.reason = "trap_on_error";
 		if (ctx.reason)
 			prune_call_targets(&ctx, ctx.call);
 	}
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index 50c5970f64f9..8e9d4805369a 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -80,6 +80,7 @@ struct text_retval_use {
 	bool used;		/* tested, used as an operand, stored or passed to a call */
 	bool returned;
 	bool trap_or_retry;	/* its test leads straight to a trap, or back to the call */
+	bool trap_on_error;	/* the first trap with the error live is not reachable with 0 */
 	DECLARE_BITMAP(cmp_errnos, TEXT_NR_ERRNOS);	/* bit N: compared with -N */
 };
 
diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
index 419e546783e5..7e11fe833577 100644
--- a/tools/bpf/resolve_btfids/text_retval.c
+++ b/tools/bpf/resolve_btfids/text_retval.c
@@ -3,6 +3,7 @@
 
 #include <errno.h>
 #include <stdlib.h>
+#include <string.h>
 
 #include <linux/err.h>
 
@@ -11,6 +12,8 @@
 #define FLAGS_UNKNOWN	0xff
 /* Pseudo register: the memory location where the error was last stored */
 #define MEM_SLOT	BIT_ULL(TEXT_MAX_REGS)
+/* Pseudo register, never clobbered: track a return value of 0 to the end of each path */
+#define RETVAL_ZERO	(MEM_SLOT << 1)
 
 struct path_state {
 	u64 retval_regs;	/* the registers which hold the return value */
@@ -25,6 +28,7 @@ struct walk_ctx {
 	struct path_state *visited;	/* the union of the paths to each instruction */
 	u32 arg_regs;
 	u32 call_idx;
+	u32 trap_idx;		/* first trap reached with the error live, or 0 */
 };
 
 /* Merge S into VISITED. Return true if that changed it and S still depends on the error */
@@ -44,6 +48,8 @@ static u8 eval_cmp(struct walk_ctx *w, const struct path_state *s, u32 reg, s32
 {
 	if (!(s->retval_regs & reg))
 		return FLAGS_UNKNOWN;
+	if (s->retval_regs & RETVAL_ZERO)
+		return imm > 0 ? TEXT_LT_BELOW : imm ? TEXT_GT_BELOW : TEXT_EQ;
 	if (imm >= 0 || imm <= -MAX_ERRNO) {
 		w->use->used = true;
 		return imm >= 0 ? TEXT_LT_ABOVE : TEXT_GT_ABOVE;
@@ -103,6 +109,15 @@ static void simulate_insn(struct walk_ctx *w, struct path_state *s, const struct
 						     s->retval_regs & ~dst_regs;
 }
 
+/* The trap of a CFI check comes right before the indirect call */
+static bool is_cfi_trap(const struct text_flow *flow, u32 i)
+{
+	const struct text_insn *next = &flow->insns[i + 1];
+
+	return i + 1 < flow->nr_insns && !next->imm &&
+	       (next->kind == TEXT_CALL || next->kind == TEXT_BRANCH);
+}
+
 static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
 {
 	for (; i != TEXT_NO_INSN && merge_state(&w->visited[i], &s);
@@ -118,6 +133,8 @@ static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
 			w->use->used = true;
 		if (s.err_branch && (insn->trap || i == w->call_idx))
 			w->use->trap_or_retry = true;
+		if (s.retval_regs && insn->trap && !w->trap_idx && !is_cfi_trap(w->flow, i))
+			w->trap_idx = i;
 		if (cond_branch)
 			s.err_branch = may_be_true != may_be_false;
 		simulate_insn(w, &s, insn, may_be_true, may_be_false);
@@ -143,6 +160,15 @@ int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct te
 	for (i = 0; i < flow->arch->nr_args; i++)
 		w.arg_regs |= BIT(flow->arch->args[i]);
 	walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
+	if (w.trap_idx) {
+		struct text_retval_use unused = {};
+
+		w.use = &unused;
+		s.retval_regs |= RETVAL_ZERO;
+		memset(w.visited, 0, flow->nr_insns * sizeof(*w.visited));
+		walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
+		use->trap_on_error = !w.visited[w.trap_idx].retval_regs;
+	}
 	free(w.visited);
 	return 0;
 }
-- 
2.55.0

