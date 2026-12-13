Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201121;
	b=UFBcetiZkYsWCGA7yW9WSsjUQqsXiKmXVX1VmaswY2gBRwQZjvYMEk+NS4XqCwLHSA8o
	 5VU49gRDoWHMJOHWvmWA+kP1+7jnSYAoCcFcktaQqxPDRh50LAvprdA63q0itQaGBmTpM
	 pfBf9vkgl0ALuJ0k4SGASJ3aGB50gTOhHwlvKHHPZAR9c6WsKEkIJZIXo7nMC2na/aXWX
	 JS7wH7N0Tdkzek8+UZsnHPwwxqTTGgyKAcfI5tFUFT7HLJBLlqW03B3IgLlVSaTVOpfTV
	 akgL+1tWimJhsVCtLmolEA4v+799W8wFuQ2c8oKs6rol7OIQ/exChrAZMu+hIiWoUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PtCx89jP0EBUG7DB/z1i+XCMMxQ6yKX8/nI0Vn9iIBU=;
	b=szBw7tSz+LXEpaJBu960OgaoVIQGbOOeohZnKzK8O/HSOLYIWApehiYubroQcHdPcrXh
	 lugI/4v6bXNzLvqtM6Mzvim4mohfXhSnV/WA3qs8WmCIYJ0IIo5G7Tx3HrmPgIZqm89YL
	 0TcdErZI0d7u9SViBWKPZWKRraF471k8H8MgdSXkZgEksdww2aj7b4GXIUMzChIg6PRvV
	 uR67II9jrh6NeRTnEMIRTVev4VD9Ld3zbsGC5SW8LxfSFf8ot3E9X0pmqbovtVouqtkeq
	 FZxFeA0n7H7EcNDD617NSjbw+nECfSUWFN/0JpR4TFdMJZs4+utzZY5FJzumZdWICuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFVOWRvn;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BD0606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFVOWRvn
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso146468a12.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201120; x=1797805920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtCx89jP0EBUG7DB/z1i+XCMMxQ6yKX8/nI0Vn9iIBU=;
        b=ZFVOWRvnHI5v3L0rXM0zk50Waf83WQLzhnRyoDajLVzMeY39N2UpJwQA6vGXY6RuEJ
         K4vE2xc+PL46roPyMy3zzPsMeXLN8jyLWfiw990E9wDPy2Lv+4csLpiyCM4qevQeTEU0
         aEBk+NYj6OU97sbyl/4MoJ1f6o+X4DmoFYCTnb29pzM7HozaYLOTajHv6tmoiJUUdiqh
         NzaFOBQBmH9OCjynwUhKSoBXxGugnDtTKoan5K0pnVFDcBDwj628z1xbZ9CTncSs5nNW
         hUdmoZ1F9vrEmrORXMlY1oXttKGiNq3WiMiE24Hluh4by1zDz9ySyzb6vj4Vy1STz5OG
         Jlxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201120; x=1797805920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtCx89jP0EBUG7DB/z1i+XCMMxQ6yKX8/nI0Vn9iIBU=;
        b=VkDLQ3rJcxcUJrfHN4VlvUQ0/1XAjDtAwtFRpuSzyOx+lckghRxsXfxASo6AJcxsau
         ff0YW6WWBqpJtp1Sej6KEFP4OEnb/DSqYeb/Fgw0ZFUY3MiKzCNNR8lX9HB5aY+WQ2na
         i80Mf58OfvW5JwCHYaeYWrKAUUloep/rs+HcBvYi233HUZ1b8UnCYTrJ2baUiAGe+TD5
         p929j86WPE2f+e0pygXx7OZJUoEnGcRVf47OddFz3a3A40Ad7eO8B5AZBIyYOhLXt0QO
         1I16/mgO2vqMQPglLgRZoNTo7iH49x8I9u1yzOOkusb2c7z2C2Y4xLQbB6JP10/7UP8g
         vQLA==
X-Gm-Message-State: AB4q+uH41EJuOeH1I6Esik7bcsuora3Sebjwp8quKwP66gTaL3OJFy/z
	iTPuLd3vABO61rV+YvB+9CT1yLIgpWIljoCJLeQaJORL/2e/055NbxBZK8qeHQ==
X-Gm-Gg: AZFdTZdxacPUDWhgDj87ATHVV7WnbKSYP35C0pLuVhdw9y8lx6HJxQn5bSIJ0X3Igaf
	NcUkuUsONsCHsREqZOOpYwgZvDuu05z/YCbbC5epmNtTHiuV1PtkIEhUjufrGtU5akfKr27ac42
	ubSNymKPNM5K/39yd+ao151KRYHeFd5PfmbTKQUcGLwqBZzgU5xu/rBygnnS+HAyqlv9IFhIpZd
	EuiTWLCrVseIzBWOO63zk4n+8+uIlmJxVdXHe19MVNCBwEfI4AKtbt96Gt55y3j0wEgBO97A/yd
	ug0jQN0oaf3OZcmD0lCVG3a7ThAsD579yRHb1Py52UNxWQ2KvweRoF2InMPO8KoqRsX+IbhvKUo
	auwA3GdwwjqR7Yw6ADBRffMzMHeAdEakGVQgoqej3oeUOsAkAbDtBw6oO/5OdctATyOJOpb9W0I
	6VHZrlVcu71rqTzEXro7dCtC2fLiHIx5hHNfLKbwJbC4eRWZVJA/8Gk2x3nSOOhgqA5wqYO+Q15
	Xhm5Kl/rZHk52HmGeqG7vz+FcSkSG47YSHmwoaobn1WO1xNNSwXsW5iIsAMJCLV+wgyHWKXPz8X
	w3nT4VfbM5fg83Y/U/0EOjfED/dsIYxDNsVEyoJvteCk0MrYk+5qEGGHPFeXfYBTyC3Nq4T8Hp+
	1P4oL8poYgPqGdw/5EK1QLEjsniIGPWCWhwbV0hjjf7TCoRtOwtsjOQqQxFfDRzyJQkRfnqj0/t
	wpI+xt9I5v3koBhpZyNhSZ
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b8ea027877mr3293610a91.64.1797201119284;
        Sun, 13 Dec 2026 14:31:59 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm1145295a91.10.2026.12.13.14.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:31:58 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 04/22] resolve_btfids: Untag functions whose result is ignored
Date: Sun, 13 Dec 2026 22:31:08 +0000
Message-ID: <20261213223126.3689016-5-alexei.starovoitov@gmail.com>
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

A caller that ignores a result continues as if the call was successful:

  sctp_outq_init()
    sctp_sched_set_sched();   <- skipped: the queue has no scheduler
  sctp_stream_init()
    sched->unsched_all();     <- NULL dereference

Follow the result of each direct call to f() through the caller:

  a path checks the result for a failure  ->  keep the tag of f()
  a path uses or returns the result       ->  keep the tag of f()
  all paths ignore the result             ->  remove the tag ("untag")

A test for one errno, like "if (f() == -EBUSY)", is not enough to keep
the tag. That test misses all other errnos.

An fmod_ret program cannot attach to an untagged function. The exceptions
are syscalls, security_*() and ALLOW_ERROR_INJECTION() functions.

If f() returns the errno of a callee, untag that callee too:

  void a(void) { f(); }            <- ignores the result
  int  f(void) { return g(); }     <- untag
  int  g(void) { return -EIO; }    <- untag

This is a heuristic. It also untags a callee that can fail without harm.
It does not see a caller in a different module.

With -vv, resolve_btfids prints the call that caused each removal.

This removes 2691 of 21613 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/Build           |   4 +
 tools/bpf/resolve_btfids/fmodret.c       |   2 +
 tools/bpf/resolve_btfids/fmodret_calls.c | 112 ++++++++++++++++++++
 tools/bpf/resolve_btfids/fmodret_scan.c  |  52 ++++++++-
 tools/bpf/resolve_btfids/fmodret_scan.h  |   9 ++
 tools/bpf/resolve_btfids/text_flow.c     |  56 +++++++---
 tools/bpf/resolve_btfids/text_flow.h     |  20 ++++
 tools/bpf/resolve_btfids/text_insn.h     |   2 +
 tools/bpf/resolve_btfids/text_mc.cpp     |   3 +
 tools/bpf/resolve_btfids/text_mc_x86.c   |   5 +-
 tools/bpf/resolve_btfids/text_retval.c   | 128 +++++++++++++++++++++++
 11 files changed, 370 insertions(+), 23 deletions(-)
 create mode 100644 tools/bpf/resolve_btfids/fmodret_calls.c
 create mode 100644 tools/bpf/resolve_btfids/text_retval.c

diff --git a/tools/bpf/resolve_btfids/Build b/tools/bpf/resolve_btfids/Build
index bfbde4c49dde..3f45cac5f036 100644
--- a/tools/bpf/resolve_btfids/Build
+++ b/tools/bpf/resolve_btfids/Build
@@ -3,9 +3,11 @@ hostprogs := resolve_btfids
 resolve_btfids-y += main.o
 resolve_btfids-y += btf_colors.o
 resolve_btfids-y += fmodret.o
+resolve_btfids-y += fmodret_calls.o
 resolve_btfids-y += fmodret_scan.o
 resolve_btfids-y += image.o
 resolve_btfids-y += text_flow.o
+resolve_btfids-y += text_retval.o
 resolve_btfids-$(LLVM_MC) += text_mc.o
 resolve_btfids-$(LLVM_MC) += text_mc_$(SRCARCH).o
 resolve_btfids-y += rbtree.o
@@ -15,8 +17,10 @@ resolve_btfids-y += ctype.o
 resolve_btfids-y += str_error_r.o
 
 # The inner loops of --fmodret_scan
+HOSTCFLAGS_fmodret_calls.o += -O2
 HOSTCFLAGS_fmodret_scan.o += -O2
 HOSTCFLAGS_text_flow.o += -O2
+HOSTCFLAGS_text_retval.o += -O2
 
 # LLVM's C++ API may have moved on, see Makefile
 $(OUTPUT)text_mc.o: cmd_cxx_o_c += $(or_llvm_mc_help)
diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index dcf750275c8c..ed50f160858b 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -8,6 +8,7 @@
  * A program skips the function. That is not a failure of the function if it
  * works on an object of its caller before it returns the error: it unlocks,
  * frees or initializes it. Such an error does not count, see set_protos().
+ * Nor does one which is unsafe to inject at a call site, see fmodret_calls.c.
  *
  * A function which no program can attach to gets no tag: ftrace has to find a nop
  * at its entry, see scan_func(), and a BPF trampoline has to take its parameters.
@@ -358,6 +359,7 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 		fprintf(stderr, "FAILED: --fmodret_scan: %s\n", strerror(-err));
 		goto out;
 	}
+	prune_errnos(scan, verbose > 1);
 	err = -ENOMEM;
 	bpf_funcs = find_bpf_funcs(btf);
 	if (!bpf_funcs)
diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
new file mode 100644
index 000000000000..6ac855c36ace
--- /dev/null
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Prune the errnos which are unsafe to inject at some call site. That a function has an
+ * error path does not say that each caller expects it to fail:
+ *
+ *	unregister(obj);	The result is ignored: prune all errors.
+ *	kfree(obj);
+ *
+ * What holds for a function holds for each callee whose error it returns.
+ *
+ * This is a heuristic. It prunes a call which is a best effort as well. It does not
+ * see a caller in another image, or one which tests the result and then goes on.
+ */
+
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+
+#include "fmodret_scan.h"
+
+struct call_site {
+	struct func *callee;
+	struct text_retval_use retval;
+};
+
+/* The call site which causes the pruning */
+struct prune_ctx {
+	const struct func *caller;
+	const struct call_site *call;
+	const char *reason;
+	bool verbose;
+};
+
+/* Fill in where instruction I of F goes. Return false unless it calls something with a result */
+static bool find_callee(const struct scan *s, const struct func *f, u32 i, struct call_site *call)
+{
+	const struct text_insn *insn = &s->flow.insns[i];
+
+	if (insn->kind < TEXT_BRANCH || insn->kind == TEXT_RETURN || insn->target != TEXT_NO_INSN)
+		return false;
+	call->callee = scan_func_at(s, insn->imm);
+	return call->callee && !returns_void(call->callee);
+}
+
+int collect_call_sites(const struct scan *s, struct func *f)
+{
+	u32 i;
+
+	for (i = 0; i < s->flow.nr_insns; i++) {
+		struct call_site call = {}, *calls;
+
+		if (!find_callee(s, f, i, &call))
+			continue;
+		if (text_flow_track_retval(&s->flow, i, &call.retval))
+			return -ENOMEM;
+		if (returns_void(f))
+			call.retval.returned = false;
+		calls = realloc(f->calls, (f->nr_calls + 1) * sizeof(*calls));
+		if (!calls)
+			return -ENOMEM;
+		f->calls = calls;
+		f->calls[f->nr_calls++] = call;
+	}
+	return 0;
+}
+
+static void remove_errnos(const struct prune_ctx *ctx, struct func *f)
+{
+	u32 i;
+
+	for (i = f->nr_values; i--; ) {
+		if (ctx->verbose)
+			fprintf(stderr, "fmodret-prune: %s %d %s %s %s\n", f->sym->name,
+				(s32)f->values[i], ctx->caller->sym->name, ctx->reason,
+				ctx->call->callee->sym->name);
+		f->values[i] = f->values[--f->nr_values];
+	}
+}
+
+/* Prune the errors of F, which CALL goes to, and those which F returns for its callees */
+static void prune_callee(const struct prune_ctx *ctx, const struct call_site *call, struct func *f)
+{
+	u32 i;
+
+	if (f->pruned)
+		return;
+	f->pruned = true;
+	remove_errnos(ctx, f);
+	for (i = 0; i < f->nr_calls; i++)
+		if (f->calls[i].retval.returned)
+			prune_callee(ctx, &f->calls[i], f->calls[i].callee);
+}
+
+static void check_call_site(const struct func *caller, const struct call_site *call, bool verbose)
+{
+	struct prune_ctx ctx = { .caller = caller, .call = call, .verbose = verbose };
+
+	if (!call->retval.used && !call->retval.returned)
+		ctx.reason = "ignored";
+	if (ctx.reason)
+		prune_callee(&ctx, call, call->callee);
+}
+
+void prune_errnos(const struct scan *s, bool verbose)
+{
+	const struct func *f;
+	u32 i;
+
+	for_each_func(s, f)
+		for (i = 0; i < f->nr_calls; i++)
+			check_call_site(f, &f->calls[i], verbose);
+}
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 6a40b1b035cb..73225c46c902 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -10,6 +10,7 @@
 
 #define _GNU_SOURCE
 #include <errno.h>
+#include <fnmatch.h>
 #include <pthread.h>
 #include <sched.h>
 #include <stdio.h>
@@ -17,6 +18,7 @@
 #include <string.h>
 
 #include <linux/bits.h>
+#include <linux/sizes.h>
 
 #include "fmodret_scan.h"
 #include "text_flow.h"
@@ -112,6 +114,12 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 		callee = scan_func_at(s, insn->imm);
 		if (callee && returns_void(callee))
 			insn->pointers = callee->pointers;
+		insn->no_args = callee && callee->proto && !btf_vlen(callee->proto);
+		/* There are more, but they are rarely on an error path */
+		insn->noreturn = callee && (!strcmp(callee->sym->name, "__stack_chk_fail") ||
+					    !strcmp(callee->sym->name, "panic"));
+		/* put_user() calls it from an asm, and values stay in caller-saved registers */
+		insn->preserve_all = callee && !fnmatch("__put_user_[1248]", callee->sym->name, 0);
 	}
 	return 0;
 }
@@ -123,6 +131,26 @@ static int cmp_addr(const void *va, const void *vb)
 	return (*a)->addr > (*b)->addr ? 1 : (*a)->addr < (*b)->addr ? -1 : 0;
 }
 
+static bool is_subfunc(const char *name)
+{
+	return strstr(name, ".cold") || strstr(name, ".__part.");
+}
+
+/* Static functions can share a name. Then subfunction G is that of the F which branches to it */
+static bool is_parent_func(struct scan *s, const struct image_func *f, const struct image_func *g)
+{
+	u32 i;
+
+	s->flow.nr_insns = 0;
+	if (image_func(s->img, f->name) || decode(s, f->addr, f->size))
+		return true;
+	for (i = 0; i < s->flow.nr_insns; i++)
+		if (s->flow.insns[i].kind >= TEXT_BRANCH &&
+		    s->flow.insns[i].imm - g->addr < g->size)
+			return true;
+	return false;
+}
+
 /*
  * Decode F and its cold subfunctions: compilers move unlikely blocks of F to a
  * symbol of their own, F.cold or F.__part.1. By name they follow F.
@@ -135,9 +163,10 @@ static int decode_func(struct scan *s, const struct image_func *f)
 	unsigned int nr = 1, i;
 	int err = 0;
 
-	for (g = f + 1; g < end && !strncmp(g->name, f->name, len) && g->name[len] == '.'; g++)
+	for (g = f + 1; g < end && !strncmp(g->name, f->name, len) && g->name[len] <= '.'; g++)
 		if (nr <= MAX_SUBFUNCS &&
-		    (!strncmp(g->name + len, ".cold", 5) || !strncmp(g->name + len, ".__part.", 8)))
+		    (!strncmp(g->name + len, ".cold", 5) ||
+		     !strncmp(g->name + len, ".__part.", 8)) && is_parent_func(s, f, g))
 			funcs[nr++] = g;
 	qsort(funcs, nr, sizeof(*funcs), cmp_addr);
 	s->flow.nr_insns = 0;
@@ -188,6 +217,10 @@ static int analyze_func(struct scan *s, struct func *f)
 
 	if (err)
 		return err;
+	text_flow_resolve_branches(&s->flow);
+	err = collect_call_sites(s, f);
+	if (err || !f->proto || returns_void(f))
+		return err;
 	if (!has_entry_nop(flow, f->addr))
 		return 0;
 	s->flow.entry = f->addr;
@@ -229,7 +262,9 @@ static void *scan_thread(void *arg)
 	while ((i = __atomic_fetch_add(s.next_func, 1, __ATOMIC_RELAXED)) < s.img->nr_funcs) {
 		struct func *f = &s.funcs[i];
 
-		if (f->proto && !returns_void(f))
+		/* Init code is gone before a program can attach, also as a caller */
+		if (f == scan_func_at(&s, f->addr) && !is_subfunc(f->sym->name) &&
+		    strcmp(f->sym->section, ".init.text"))
 			f->err = analyze_func(&s, f);
 	}
 	free(s.flow.insns);
@@ -242,6 +277,7 @@ int scan_run(struct scan *s)
 {
 	pthread_t threads[MAX_THREADS];
 	int nr_threads = 1, n;
+	pthread_attr_t attr;
 	size_t next_func = 0;
 	cpu_set_t cpus;
 	struct func *f;
@@ -249,15 +285,19 @@ int scan_run(struct scan *s)
 	/* The build waits for vmlinux, while make does the modules in parallel */
 	if (!s->img->relocatable && !sched_getaffinity(0, sizeof(cpus), &cpus))
 		nr_threads = CPU_COUNT(&cpus);
+	/* text_flow_track_retval() recurses at branches, and the default stack of musl is small */
+	pthread_attr_init(&attr);
+	pthread_attr_setstacksize(&attr, SZ_8M);
 	s->next_func = &next_func;
 	/* This one is thread 0. If another one does not start it only takes longer */
 	for (n = 1; n < nr_threads && n < MAX_THREADS; n++)
-		if (pthread_create(&threads[n], NULL, scan_thread, s))
+		if (pthread_create(&threads[n], &attr, scan_thread, s))
 			break;
 	scan_thread(s);
 	while (--n)
 		pthread_join(threads[n], NULL);
 	s->next_func = NULL;
+	pthread_attr_destroy(&attr);
 
 	for_each_func(s, f)
 		if (f->err == -ENOMEM)
@@ -310,8 +350,10 @@ void scan_close(struct scan *s)
 
 	if (!s)
 		return;
-	for_each_func(s, f)
+	for_each_func(s, f) {
 		free(f->values);
+		free(f->calls);
+	}
 	free(s->funcs);
 	free(s);
 }
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index b648d57e00ad..f1a10a26fff6 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -21,6 +21,10 @@ struct func {
 	u32 nr_values;
 	bool async;
 	int err;
+	/* For fmodret_calls.c */
+	struct call_site *calls;
+	u32 nr_calls;
+	bool pruned;
 };
 
 /* Each thread works on a copy */
@@ -68,4 +72,9 @@ int scan_run(struct scan *scan);
 int scan_func(struct scan *scan, const struct image_func *func, const int64_t **values,
 	      bool *async);
 
+/* Record the call sites of F, whose code is in scan->flow. Return 0 or -ENOMEM */
+int collect_call_sites(const struct scan *scan, struct func *f);
+/* After scan_run(): remove the errnos which are unsafe to inject. VERBOSE logs them */
+void prune_errnos(const struct scan *scan, bool verbose);
+
 #endif
diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_btfids/text_flow.c
index 44e772e2deb2..921ee6bb4462 100644
--- a/tools/bpf/resolve_btfids/text_flow.c
+++ b/tools/bpf/resolve_btfids/text_flow.c
@@ -19,6 +19,27 @@ static u32 next_insn(const struct text_flow *flow, u32 i)
 	       i + 1 : TEXT_NO_INSN;
 }
 
+u32 text_flow_fallthrough(const struct text_flow *flow, u32 i)
+{
+	const struct text_insn *insn = &flow->insns[i];
+
+	if (insn->kind == TEXT_BRANCH || insn->kind == TEXT_RETURN || insn->noreturn)
+		return TEXT_NO_INSN;
+	return next_insn(flow, i);
+}
+
+u32 text_flow_defs(const struct text_flow *flow, const struct text_insn *insn)
+{
+	/* endbr64, the ud2 or brk of WARN(): LLVM does not say what it writes. It may be nothing */
+	if (insn->defs == TEXT_ALL_REGS)
+		return 0;
+	if (insn->kind == TEXT_CALL)
+		return insn->defs | flow->arch->caller_saved;
+	if (insn->kind != TEXT_OTHER && insn->kind != TEXT_CMP_IMM && insn->kind < TEXT_BRANCH)
+		return insn->defs | BIT(insn->dst);
+	return insn->defs;
+}
+
 static u64 alu(const struct text_insn *insn, u64 v)
 {
 	switch (insn->op) {
@@ -83,6 +104,19 @@ static u32 insn_at(const struct text_flow *flow, u64 addr)
 	return lo < flow->nr_insns && flow->insns[lo].addr == addr ? lo : TEXT_NO_INSN;
 }
 
+void text_flow_resolve_branches(struct text_flow *flow)
+{
+	u32 i;
+
+	for (i = 0; i < flow->nr_insns; i++) {
+		struct text_insn *insn = &flow->insns[i];
+
+		insn->target = TEXT_NO_INSN;
+		if ((insn->kind == TEXT_BRANCH || insn->kind == TEXT_COND_BRANCH) && insn->imm)
+			insn->target = insn_at(flow, insn->imm);
+	}
+}
+
 static void join(struct text_facts *facts, const struct text_flow *flow, u32 i)
 {
 	if (i == TEXT_NO_INSN)
@@ -146,6 +180,7 @@ static struct text_facts transfer(const struct text_flow *flow, u32 i)
 		break;
 	case TEXT_MOV_IMM:
 	case TEXT_ALU_IMM:
+	case TEXT_AND_REG:
 		kill(&in, BIT(insn->dst));
 		break;
 	case TEXT_MOV:
@@ -171,16 +206,10 @@ static struct text_facts transfer(const struct text_flow *flow, u32 i)
 /* Return the registers which hold a based pointer behind INSN, if BASED do before it */
 static u32 transfer_based(const struct text_flow *flow, const struct text_insn *insn, u32 based)
 {
-	u32 defs = insn->defs;
+	u32 defs = text_flow_defs(flow, insn);
 
-	/* endbr64, the ud2 or brk of WARN(): LLVM does not say what it writes. It may be nothing */
-	if (defs == TEXT_ALL_REGS)
-		return based;
-	if (insn->kind == TEXT_CALL)
-		return based & ~(defs | flow->arch->caller_saved);
-	if (insn->kind != TEXT_OTHER && insn->kind != TEXT_CMP_IMM && insn->kind < TEXT_BRANCH)
-		defs |= BIT(insn->dst);
-	if (insn->kind == TEXT_MOV_IMM || insn->load || !(insn->uses & based))
+	if (insn->kind == TEXT_CALL || insn->kind == TEXT_MOV_IMM || insn->load ||
+	    !(insn->uses & based))
 		return based & ~defs;
 	/* push %rdi reads a based pointer and writes the stack pointer */
 	return (based | defs) & ~flow->arch->stack_pointer;
@@ -236,14 +265,7 @@ void text_flow_solve(struct text_flow *flow)
 	bool changed;
 	u32 i;
 
-	for (i = 0; i < flow->nr_insns; i++) {
-		struct text_insn *insn = &flow->insns[i];
-
-		flow->facts[i] = (struct text_facts){};
-		insn->target = TEXT_NO_INSN;
-		if ((insn->kind == TEXT_BRANCH || insn->kind == TEXT_COND_BRANCH) && insn->imm)
-			insn->target = insn_at(flow, insn->imm);
-	}
+	memset(flow->facts, 0, flow->nr_insns * sizeof(*flow->facts));
 	/* Where do the pointers go? A call which gets none is not an effect. Then the paths */
 	solve_forward(flow);
 	for (i = 0; i < flow->nr_insns; i++)
diff --git a/tools/bpf/resolve_btfids/text_flow.h b/tools/bpf/resolve_btfids/text_flow.h
index beff2bc45538..b0de95ff0a59 100644
--- a/tools/bpf/resolve_btfids/text_flow.h
+++ b/tools/bpf/resolve_btfids/text_flow.h
@@ -2,6 +2,8 @@
 #ifndef __TEXT_FLOW_H
 #define __TEXT_FLOW_H
 
+#include <linux/bits.h>
+
 #include "text_insn.h"
 
 /*
@@ -66,6 +68,24 @@ struct text_flow {
 	struct text_reach *reach;
 };
 
+/*
+ * How a function uses the return value of a failed call. The value is an errno which
+ * the code does not compare with, and is tracked through copies along direct branches.
+ * A field is set if it holds on some path.
+ */
+struct text_retval_use {
+	bool used;		/* tested, used as an operand, stored or passed to a call */
+	bool returned;
+};
+
+/* Set the targets of the branches. That comes first */
+void text_flow_resolve_branches(struct text_flow *flow);
+/* Return the instruction which can run after I without a branch, or TEXT_NO_INSN */
+u32 text_flow_fallthrough(const struct text_flow *flow, u32 i);
+/* Return the registers which INSN, or its callee, is known to write */
+u32 text_flow_defs(const struct text_flow *flow, const struct text_insn *insn);
+/* Fill in USE for the call or tail call at CALL_IDX. Return 0 or -ENOMEM */
+int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct text_retval_use *use);
 /*
  * Fold constants: "dst = imm or imm2" and a later "dst = src op imm" in the same
  * straight line of code give "dst = imm' or imm2'". Compilers select one of two
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 7a24a84900af..65e93c3ad6a8 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -19,6 +19,7 @@ enum text_insn_kind {
 	TEXT_OTHER,
 	TEXT_MOV_IMM,		/* dst = imm or imm2 */
 	TEXT_ALU_IMM,		/* dst = src op imm */
+	TEXT_AND_REG,		/* dst &= src */
 	TEXT_MOV,		/* dst = src */
 	TEXT_SEXT32,		/* dst = (s32)src */
 	TEXT_SELECT,		/* dst = src or src2 */
@@ -76,6 +77,7 @@ struct text_insn {
 	u32 target;	/* the index of the instruction at imm */
 	/* Of a TEXT_CALL: the registers with pointers to objects which the callee changes */
 	u32 pointers;
+	bool no_args, noreturn, preserve_all;	/* Of a TEXT_CALL: what is known about the callee */
 };
 
 struct text_arch {
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index a0623117d6dc..4cf99f4a23ee 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -313,6 +313,9 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 	ti->op = pattern.op;
 	ti->imm = imm;
 	ti->imm2 = pattern.or_zero ? 0 : imm;
+	/* "xor %eax, %eax" does not depend on the register, "sar $31, %eax" does */
+	if (kind == TEXT_MOV_IMM && (!pattern.or_zero || pattern.predicates[0].kind == MC_SAME_REG))
+		ti->uses = 0;
 	return true;
 }
 
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index a1bf8344939f..785e1ac82a24 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -32,6 +32,7 @@ static const struct mc_pattern x86_patterns[] = {
 	{ "SUB32ri8",		TEXT_ALU_IMM, .src = 1, .imm = 2, .op = TEXT_SUB },
 	{ "SUB64ri8",		TEXT_ALU_IMM, .src = 1, .imm = 2, .op = TEXT_SUB },
 	{ "NOT32r",		TEXT_ALU_IMM, .src = 1, .op = TEXT_XOR, VALUE(-1) },
+	{ "AND32rr",		TEXT_AND_REG, .src = 2, VALUE(0) },
 	/* The compares of IS_ERR() */
 	{ "CMP64ri32",		TEXT_CMP_IMM, .imm = 1 },
 	{ "CMP64i32",		TEXT_CMP_IMM, .dst = I, .src = I },
@@ -46,6 +47,7 @@ static const struct mc_pattern x86_patterns[] = {
 	{ "CMOV32rr", COND(3) }, { "CMOV64rr", COND(3) },
 	{ "LOCK_PREFIX",	TEXT_OTHER },
 	{ "NOOPL",		TEXT_OTHER, .nop = true },
+	{ "NOOPW",		TEXT_OTHER, .nop = true },
 	/* A rep prefix is not a part of the MCInst */
 	{ "STOSQ",		TEXT_OTHER, .defs = BIT(RCX) },
 	{ "RET64",		TEXT_RETURN },
@@ -91,6 +93,7 @@ static const struct mc_test x86_tests[] = {
 	T("48 0f 42 c3",	  TEXT_SELECT, .cond = TEXT_BELOW, .src = RBX),	/* cmovb %rbx, %rax */
 	T("f0",			  TEXT_OTHER),					/* lock */
 	T("0f 1f 44 00 00",	  TEXT_OTHER, .nop = true),			/* nopl 0x0(%rax,%rax,1) */
+	T("66 0f 1f 44 00 00",	  TEXT_OTHER, .nop = true),			/* nopw 0x0(%rax,%rax,1) */
 	T("f3 48 ab",		  TEXT_OTHER, .defs = BIT(RCX) | BIT(RDI)),	/* rep stosq */
 	/* hasUnmodeledSideEffects() */
 	T("f3 48 a5",		  TEXT_OTHER, .defs = TEXT_ALL_REGS),		/* rep movsq */
@@ -108,7 +111,7 @@ static const struct mc_test x86_tests[] = {
 	T("81 c3 00 01 00 00",	  TEXT_OTHER, .defs = BIT(RBX)),		/* add $256, %ebx */
 	T("48 81 c3 00 01 00 00", TEXT_OTHER, .defs = BIT(RBX)),		/* add $256, %rbx */
 	T("29 d8",		  TEXT_OTHER, .defs = BIT(RAX)),		/* sub %ebx, %eax */
-	T("21 d8",		  TEXT_OTHER, .defs = BIT(RAX)),		/* and %ebx, %eax */
+	T("21 d8",		  TEXT_AND_REG, .is32 = true, SRC(RBX)),	/* and %ebx, %eax */
 	T("25 00 01 00 00",	  TEXT_OTHER, .defs = BIT(RAX)),		/* and $256, %eax */
 	T("81 e3 00 01 00 00",	  TEXT_OTHER, .defs = BIT(RBX)),		/* and $256, %ebx */
 	T("48 81 e3 00 01 00 00", TEXT_OTHER, .defs = BIT(RBX)),		/* and $256, %rbx */
diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
new file mode 100644
index 000000000000..9ac2ff1f453b
--- /dev/null
+++ b/tools/bpf/resolve_btfids/text_retval.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Track the return value of a failed call through the caller, see text_flow.h */
+
+#include <errno.h>
+#include <stdlib.h>
+
+#include <linux/err.h>
+
+#include "text_flow.h"
+
+#define FLAGS_UNKNOWN	0xff
+
+struct path_state {
+	u64 retval_regs;	/* the registers which hold the return value */
+	u8 flags;		/* possible results of the last compare */
+};
+
+struct walk_ctx {
+	const struct text_flow *flow;
+	struct text_retval_use *use;
+	struct path_state *visited;	/* the union of the paths to each instruction */
+	u32 arg_regs;
+};
+
+/* Merge S into VISITED. Return true if that changed it and S still depends on the error */
+static bool merge_state(struct path_state *visited, const struct path_state *s)
+{
+	bool changed = s->retval_regs & ~visited->retval_regs || s->flags & ~visited->flags;
+
+	visited->retval_regs |= s->retval_regs;
+	visited->flags |= s->flags;
+	return changed && (s->retval_regs || s->flags != FLAGS_UNKNOWN);
+}
+
+/* Return the possible results of comparing the register with the mask REG to IMM */
+static u8 eval_cmp(struct walk_ctx *w, const struct path_state *s, u32 reg, s32 imm)
+{
+	if (!(s->retval_regs & reg))
+		return FLAGS_UNKNOWN;
+	if (imm >= 0 || imm <= -MAX_ERRNO) {
+		w->use->used = true;
+		return imm >= 0 ? TEXT_LT_ABOVE : TEXT_GT_ABOVE;
+	}
+	/* IMM is another error */
+	return TEXT_LT_BELOW | TEXT_GT_ABOVE;
+}
+
+/* Apply INSN to S. MAY_BE_TRUE and MAY_BE_FALSE refer to its condition */
+static void simulate_insn(struct walk_ctx *w, struct path_state *s, const struct text_insn *insn,
+			  bool may_be_true, bool may_be_false)
+{
+	u32 uses = insn->uses == TEXT_ALL_REGS || insn->nop ? 0 : insn->uses;
+	u64 src_regs = 0, dst_regs = insn->preserve_all ? 0 : text_flow_defs(w->flow, insn);
+
+	if (insn->sets_flags)
+		s->flags = FLAGS_UNKNOWN;
+	switch (insn->kind) {
+	case TEXT_MOV:
+	case TEXT_SEXT32:
+	case TEXT_SELECT:
+	case TEXT_SELECT_IMM:
+		src_regs = (may_be_true ? BIT(insn->src) : 0) |
+			   (may_be_false ? uses & ~BIT(insn->src) : 0);
+		uses = 0;
+		break;
+	case TEXT_AND_REG:
+		/* clang turns "err < 0 ? err : 0" into "err & (err >> 31)" */
+		src_regs = uses;
+		break;
+	case TEXT_CMP_IMM:
+		s->flags = eval_cmp(w, s, BIT(insn->src), insn->imm);
+		return;
+	case TEXT_BRANCH:
+	case TEXT_COND_BRANCH:
+	case TEXT_CALL:
+		if (insn->target == TEXT_NO_INSN && !insn->no_args)
+			uses |= w->arg_regs;
+		break;
+	case TEXT_RETURN:
+		if (s->retval_regs & BIT(w->flow->arch->retval))
+			w->use->returned = true;
+		return;
+	}
+	if (s->retval_regs & uses)
+		w->use->used = true;
+	s->retval_regs = s->retval_regs & src_regs ? s->retval_regs | dst_regs :
+						     s->retval_regs & ~dst_regs;
+}
+
+static void walk_path(struct walk_ctx *w, u32 i, struct path_state s)
+{
+	for (; i != TEXT_NO_INSN && merge_state(&w->visited[i], &s);
+	     i = text_flow_fallthrough(w->flow, i)) {
+		const struct text_insn *insn = &w->flow->insns[i];
+		bool cond_branch = insn->kind == TEXT_COND_BRANCH;
+		u8 flags = cond_branch && insn->uses ? eval_cmp(w, &s, insn->uses, 0) : s.flags;
+		bool may_be_true = !insn->cond || flags & insn->cond;
+		bool may_be_false = flags & ~insn->cond;
+
+		/* "err == -N" does not tell the error from a success, "err < -N" may */
+		if (insn->cond && flags != FLAGS_UNKNOWN && may_be_true && may_be_false)
+			w->use->used = true;
+		simulate_insn(w, &s, insn, may_be_true, may_be_false);
+		if (may_be_true)
+			walk_path(w, insn->target, s);
+		if (cond_branch && !may_be_false)
+			return;
+	}
+}
+
+int text_flow_track_retval(const struct text_flow *flow, u32 call_idx, struct text_retval_use *use)
+{
+	struct path_state s = { .retval_regs = BIT(flow->arch->retval), .flags = FLAGS_UNKNOWN };
+	struct walk_ctx w = { .flow = flow, .use = use };
+	unsigned int i;
+
+	*use = (struct text_retval_use){ .returned = flow->insns[call_idx].kind != TEXT_CALL };
+	if (use->returned)
+		return 0;
+	w.visited = calloc(flow->nr_insns, sizeof(*w.visited));
+	if (!w.visited)
+		return -ENOMEM;
+	for (i = 0; i < flow->arch->nr_args; i++)
+		w.arg_regs |= BIT(flow->arch->args[i]);
+	walk_path(&w, text_flow_fallthrough(flow, call_idx), s);
+	free(w.visited);
+	return 0;
+}
-- 
2.55.0

