Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527221;
	b=KTPGm6Bvwh68qcLF/IunTFMLLq68aiLEi8DvXZPndbZUnj9C1xV1LqZCu4fl8DfEMF6I
	 XTf8bM59PcS9IVQdqw2KojPjCYIvRgLWBNU4rqNk29IeRYPCzx/PzHB3vSfxPovil6N9e
	 A6NINmZ+iD03DF83YqedddHsM5OkLBj3JCnuDcD7mcsXP+2ECM/vrkviaIwRU40r8tVWd
	 6A0d7IUo9iiUMXXGPJS6hY6wZH9QRTlD8lEWoQxMcgc2cjUYuTMw5/eEP10FHF8W5umDo
	 0xTPZGRi4vyjQWN5ne3H1zaw4Q2nseuDtb5PrRq9NINGml5AyPLwVPmqcW/dp3QOZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=tBlNX/uRXeyS8ek+chfDZxDsjzH9eZCl7t1FdoxG9Lg=;
	b=v2kEjlIYSLZTHZLIGdYqV9ZdifAP4R8PgHhA52kLEFhZQFIS4U1qknOgLHoTzlPqz+O1
	 FHyR1cTn3Q4rM2MCh6SGN9IfkmQtTNwJUpkSnk+fSsyeG1oHia1ZegVbRQaL6t4uhCeI+
	 8xz4Rm7Q7nDwBsS0vu4qGNG+X+Rlpx3/F9PiHn9LW3HZWs3FE7jRtzxxipjVmqF7LOudz
	 ejMG5+nkCorJqm7jL1ekRlmDbrjdAHj3YKKQ4jdBrzQAxy3c0hKsg2ZldMeypPpPHlqfB
	 z2uzNgrcfDuKDrJgOe7cLt7AnyH0k+fE2LmzW6eSPjMOGg7eKSfF4r3RA0SaWwp9wZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k9ZfRa/0";
	arc=none smtp.remote-ip=74.125.227.1
Received: from mail-vs2-f1.google.com (mail-vs2-f1.google.com [74.125.227.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1ED606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9ZfRa/0
Received: by mail-vs2-f1.google.com with SMTP id ada2fe7eead31-754acd5ebe8so1144461137.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527220; x=1798132020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBlNX/uRXeyS8ek+chfDZxDsjzH9eZCl7t1FdoxG9Lg=;
        b=k9ZfRa/0xxzoY5zEa3KzuppbUUK7O9qPSoN9iTj45ejGv7JfBkhjVAVcoNRgNKRL7r
         EBxdOyWv0YrRvVHL1IR9+5c4Ma0z/XSbJh0QXep5p3tO89VeEGrLfVczjYXFRbXAPb0l
         pCmQJp7RS06cKTr272sE9DvP1js+XwIkDa9enAuRiN6AtBd3BfydRfh7hy87i2LbrM21
         7uiWhLBsQMLA+F49AQUUdli9eaMS6HFi68GvorXvaDYRHBbBP6EsJa+UUu1d2bY6+r7Y
         rty4et+j0ddlk3uCnIQBNDhgUotPVy7l96WXRo2bG9VMbD77oQeu2QH4oD9lu5ntUBgc
         Sfyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527220; x=1798132020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBlNX/uRXeyS8ek+chfDZxDsjzH9eZCl7t1FdoxG9Lg=;
        b=RcR1tWI51BmsK0/wDY+wxKQtNjFba8FuuaXBsMiZVsEEdQig65hsRj36jblA6QJiYE
         cV7hkxeIEO0XoO2VSKHVPy4srICdDXBtJRQeLRT9f03TzbVSiZvqJdgRKYkyvQdJX2GR
         pG0vy4eDylvCbJGac4JOxP1TDGnXdwHXK43OQ1r+Ldpugfq7sdA6hB9LAJlDNSi5r02/
         5K7WfPLfrhTWEFX2F//lRPW1JrwjKEIWSiJc2LpZ3RNyyvhNbHlL/dqggcxTuUDjcnDj
         ESj5QClQl2UfvOczDjhxhXBUU2qwmzahIsu+DT7FeGOMF8HGBVdvNXRjKc/mFoRM+xDk
         ZXTQ==
X-Gm-Message-State: AB4q+uEWrcYSeEDWeEOFAJYjaR2uneOmdLdcL+s7WLhlQ8zRrYYFuzaq
	Hze01W2LMEiEZp3CPXaeAs7sUjVRUJQhbVWEGjFa40B8lF6DVXbTLOVaxfgInRRtDqs=
X-Gm-Gg: AZFdTZclCJDdpvE5XmlcxgzzbKiNoEyeiv1+hfQ2rFaicZ9nSiACxL8OEU1XFh9CLiA
	2Q2re0jwJhbrVMxV2LxhRMQJtAKN9sUZ2oJQDEBbMyujfC3tw7AmR2y8LkB82Qpf8M0B7SC6TSL
	K4mFyJ5ugh7XUUZNxsfkVVaUiGZ9jSf112ArtrVlTzYGMrH8kszN0fTBsRJWhWrrCxtEn8/t2jW
	CiYZMJCLif/6qZ7wkZXplkbs9xKjYF8jf3IRoeVKPwfvmDLgAaEPVvhYAYss1DZKFUu4kFPPmMa
	uW70OoCiLQjzrJwnwfvfZuTIp+9r/CtZGb2AU8NNVBNLg5dN2RbswmyGVQBAcl6oW7ar1JDfssl
	C47hTD89JJSOYfFIRs8N+38r3RJs4N6+UQ6QwyM+fzPIdnCaYcjhq47uwb87Jmz+FGIuKoDDBhg
	vvnz0jnc8W1Q/SoRksiocdbU2WvXXaV/gRhZkaGbIkpYr/bgnPfc9CAAbTRSYdSsy56gAvrFAJn
	7szmyZe4lvIQ6nQS7Npl6qj0SLzvnfAUp0pzDuMd15BS/VmgKTEmWQBP4BiImx0oxW0/QPWWLrN
	1ngizOq7N1tTegCK2/5pFZp5tXgclvOFufYyC5qBSETvlOfVfJdDH8iMj6ywbk9wrY7FFu7mvmN
	SZrJTR+92ow+JMwJpGKRXwecs/uSUx560hfiZ5vlzta4=
X-Received: by 2002:a05:6122:893:b0:5c7:fbb5:6ea0 with SMTP id 71dfb90a1353d-5f1bfb40f6dmr1472439e0c.4.1797527220250;
        Thu, 17 Dec 2026 09:07:00 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4d::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm47992786d6.38.2026.12.17.09.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:59 -0800 (PST)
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
Subject: [PATCH bpf-next v1 09/36] selftests/bpf: Check that a kfunc fault in arena cancels the program
Date: Thu, 17 Dec 2026 18:06:11 +0100
Message-ID: <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=19775; h=from:subject:message-id; bh=NMPWroYCIJjpErpmGUwZl0l45i5FD2Pj3TOrCgppcU0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTNXrwJH3Kc5nHI8e2p9dnZPvpRUnzjZXcoNan9FpY08x x6COUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATERyJ8N/lzr214yr9V5Ib6010SxJOd CvVOl5nOvQnz+GHY84ujxtGBl2HFT9VPct4cKjILPGP7bvnykz1a25VO3j/qIi5c+bpiJeAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_arg_unpopulated passes a kfunc the address of the page after its
allocation. The arena has two pages, and the other one holds a global,
so the kfunc does not fault there. Pass an address past both pages, and
expect the program to be cancelled when the kfunc returns, with
-ECANCELED and the report in its stderr stream.
arena_arg_unpopulated_nested does the same with the access in a function
that the kfunc calls, so that the kfunc has saved its return address in
its own frame. arena_arg_unpopulated_ref holds a reference over the
call, and checks that the landing pad of the call releases it.

arena_arg_softirq_fault calls bpf_kfunc_arena_softirq_test(), which
schedules a tasklet that reads the arena address and lets it run with
local_bh_enable(). The fault is under the kfunc in the stack but not in
code that runs for the call, so the program must not be cancelled.

arena_kfunc_trace runs kfuncs with tracers of their return attached and
checks that each tracer ran and that the program was cancelled:
 - an fexit program, a kretprobe, a kretprobe.multi program, which uses
   the function graph tracer, and the last two together;
 - kretprobes and kretprobe.multi programs, in either order, on
   bpf_kfunc_arena_tail_test() and on bpf_testmod_arena_tail(), the
   function that it jumps to, so that four tracers hook the same
   return address; with an fexit program on the second
   function, its trampoline is in the stack too;
 - an fexit program on the function that faults, which the kfunc
   calls, alone and with one on the kfunc.
The kfunc forces the jump with musttail where the compiler has it,
because arm64 builds the kernel with -fno-optimize-sibling-calls. Each
run faults at a page that nothing touched before, because the scratch
page stays mapped after a fault.

A last case attaches an fexit program without an arena to
bpf_kfunc_arena_stash(), which keeps the address that it is given, and
the fexit program reads the address after the kfunc returned. The fault
is under the call in the stack but not in code that runs for the call,
so the program must not be cancelled.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../bpf/prog_tests/arena_kfunc_trace.c        | 113 +++++++++++++++
 .../testing/selftests/bpf/progs/arena_kfunc.c |  96 +++++++++++--
 .../selftests/bpf/progs/arena_kfunc_trace.c   | 129 ++++++++++++++++++
 .../bpf/progs/arena_kfunc_trace_fexit.c       |  24 ++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  82 +++++++++++
 .../bpf/test_kmods/bpf_testmod_kfunc.h        |   5 +
 6 files changed, 441 insertions(+), 8 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_kfunc_trace.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_kfunc_trace_fexit.c

diff --git a/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c b/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c
new file mode 100644
index 000000000000..647adb7acfce
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <test_progs.h>
+#include "arena_kfunc_trace.skel.h"
+#include "arena_kfunc_trace_fexit.skel.h"
+
+/*
+ * Attach @tracers, let @prog call a kfunc that faults at a page of the arena that
+ * nothing touched before, and check that the program is cancelled when the kfunc
+ * returns through the tracers.
+ */
+static void run_traced(struct arena_kfunc_trace *skel, struct bpf_program *prog,
+		       struct bpf_program **tracers, int page)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct bpf_link *links[4] = {};
+	int i, n, err;
+
+	for (n = 0; n < ARRAY_SIZE(links) && tracers[n]; n++) {
+		links[n] = bpf_program__attach(tracers[n]);
+		if (!ASSERT_OK_PTR(links[n], "attach"))
+			goto out;
+	}
+	skel->bss->page = page;
+	skel->bss->traced = 0;
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
+	ASSERT_OK(err, "run");
+	ASSERT_EQ(opts.retval, -ECANCELED, "cancelled");
+	ASSERT_EQ(skel->bss->traced, n, "traced");
+out:
+	for (i = 0; i < ARRAY_SIZE(links); i++)
+		bpf_link__destroy(links[i]);
+}
+
+/*
+ * The kfunc keeps the address, and an fexit program without an arena faults on
+ * it after the kfunc returned. That is not code that the program called with
+ * the address, so the program is not cancelled.
+ */
+static void run_kept_address(struct arena_kfunc_trace *skel, int page)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct arena_kfunc_trace_fexit *fx;
+	int err;
+
+	fx = arena_kfunc_trace_fexit__open_and_load();
+	if (!ASSERT_OK_PTR(fx, "open_and_load"))
+		return;
+	if (!ASSERT_OK(arena_kfunc_trace_fexit__attach(fx), "attach"))
+		goto out;
+	skel->bss->page = page;
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.stash_unpopulated), &opts);
+	ASSERT_OK(err, "run");
+	ASSERT_EQ(opts.retval, 0, "not cancelled");
+	ASSERT_EQ(fx->bss->traced, 1, "traced");
+out:
+	arena_kfunc_trace_fexit__destroy(fx);
+}
+
+void serial_test_arena_kfunc_trace(void)
+{
+#if defined(__x86_64__) || defined(__aarch64__)
+	struct arena_kfunc_trace *skel;
+	int i;
+
+	skel = arena_kfunc_trace__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	{
+		struct bpf_program *prog = skel->progs.touch_unpopulated;
+		struct bpf_program *nested = skel->progs.touch_unpopulated_nested;
+		struct bpf_program *tail = skel->progs.touch_unpopulated_tail;
+		struct bpf_program *kr = skel->progs.kretprobe_tail;
+		struct bpf_program *kr_callee = skel->progs.kretprobe_tail_callee;
+		struct bpf_program *multi = skel->progs.kretprobe_multi_tail;
+		struct bpf_program *multi_callee = skel->progs.kretprobe_multi_tail_callee;
+		struct {
+			const char *name;
+			struct bpf_program *prog;
+			struct bpf_program *tracers[4];
+		} cases[] = {
+			{ "fexit", prog, { skel->progs.fexit } },
+			{ "kretprobe", prog, { skel->progs.kretprobe } },
+			/* the function graph tracer */
+			{ "kretprobe_multi", prog, { skel->progs.kretprobe_multi } },
+			/* the second one takes the trampoline of the first */
+			{ "kretprobe_and_multi", prog,
+			  { skel->progs.kretprobe, skel->progs.kretprobe_multi } },
+			/*
+			 * The kfunc jumps to a function that returns in its place.
+			 * A tracer of each function saves what the previous one put
+			 * in the same return address slot.
+			 */
+			{ "tail_kretprobe_and_multi", tail, { kr, kr_callee, multi, multi_callee } },
+			{ "tail_multi_and_kretprobe", tail, { multi, multi_callee, kr, kr_callee } },
+			{ "tail_fexit", tail, { kr, multi, skel->progs.fexit_tail_callee } },
+			/* a trampoline on a function that the kfunc calls */
+			{ "callee_fexit", nested, { skel->progs.fexit_callee } },
+			{ "callee_and_kfunc_fexit", nested,
+			  { skel->progs.fexit_callee, skel->progs.fexit_nested } },
+		};
+
+		for (i = 0; i < ARRAY_SIZE(cases); i++)
+			if (test__start_subtest(cases[i].name))
+				run_traced(skel, cases[i].prog, cases[i].tracers, i + 1);
+	}
+	if (test__start_subtest("fexit_faults_on_kept_address"))
+		run_kept_address(skel, i + 1);
+	arena_kfunc_trace__destroy(skel);
+#else
+	test__skip();
+#endif
+}
diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc.c b/tools/testing/selftests/bpf/progs/arena_kfunc.c
index 757aa0618571..e74af480d46c 100644
--- a/tools/testing/selftests/bpf/progs/arena_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/arena_kfunc.c
@@ -9,6 +9,8 @@
 #include <bpf_arena_common.h>
 #include "../test_kmods/bpf_testmod_kfunc.h"
 
+#define ECANCELED 125
+
 struct {
 	__uint(type, BPF_MAP_TYPE_ARENA);
 	__uint(map_flags, BPF_F_MMAPABLE);
@@ -165,12 +167,8 @@ int arena_arg_mixed(void *ctx)
 	return 0;
 }
 
-/* kernel-side faults on unpopulated pages recover via the scratch page */
-SEC("syscall")
-__arch_x86_64
-__arch_arm64
-__success __retval(0)
-int arena_arg_unpopulated(void *ctx)
+/* A kfunc is given an address past the two pages of the arena. */
+static __always_inline int touch_unpopulated(bool nested)
 {
 	u64 __arena *val;
 
@@ -178,13 +176,95 @@ int arena_arg_unpopulated(void *ctx)
 	if (!val)
 		return 1;
 
-	stash = (u64)val + PAGE_SIZE;
-	bpf_kfunc_arena_arg_test((u64 *)stash);
+	stash = (u64)val + 2 * PAGE_SIZE;
+	if (nested)
+		bpf_kfunc_arena_arg_nested_test((u64 *)stash);
+	else
+		bpf_kfunc_arena_arg_test((u64 *)stash);
 
 	bpf_arena_free_pages(&arena, (void __arena *)val, 1);
 	return 0;
 }
 
+/*
+ * A kernel-side fault on an unpopulated page recovers via the scratch page,
+ * and the program is cancelled when the kfunc returns.
+ */
+SEC("syscall")
+__arch_x86_64
+__arch_arm64
+__success __retval(-ECANCELED)
+__stderr("ERROR: Arena READ access at unmapped address 0x{{[0-9a-f]+}}. The program is unwound")
+int arena_arg_unpopulated(void *ctx)
+{
+	return touch_unpopulated(false);
+}
+
+/* The same with the fault in a function that the kfunc calls */
+SEC("syscall")
+__arch_x86_64
+__arch_arm64
+__success __retval(-ECANCELED)
+__stderr("ERROR: Arena READ access at unmapped address 0x{{[0-9a-f]+}}. The program is unwound")
+int arena_arg_unpopulated_nested(void *ctx)
+{
+	return touch_unpopulated(true);
+}
+
+/*
+ * The program holds a reference over the call, and the landing pad of the call
+ * releases it.
+ */
+SEC("syscall")
+__arch_x86_64
+__arch_arm64
+__success __retval(-ECANCELED)
+__xlated("...")
+__xlated("cancel_goto pc+{{[0-9]+}}")
+__xlated("...")
+__xlated("exit")
+/* the landing pad after the last insn */
+__xlated("r1 = r{{[6-9]}}")
+__xlated("call kernel-function")
+__xlated("r0 = -125")
+__xlated("exit")
+int arena_arg_unpopulated_ref(void *ctx)
+{
+	struct prog_test_ref_kfunc *p;
+	unsigned long sp = 0;
+	int ret;
+
+	p = bpf_kfunc_call_test_acquire(&sp);
+	if (!p)
+		return 1;
+	ret = touch_unpopulated(false);
+	bpf_kfunc_call_test_release(p);
+	return ret;
+}
+
+/*
+ * The fault is in a softirq that the kfunc lets run, which runs on the stack of
+ * the kfunc but not on its behalf, so the program is not cancelled. The kfunc
+ * returns 1 if the softirq did not run while it waited.
+ */
+SEC("syscall")
+__arch_x86_64
+__arch_arm64
+__success __retval(0)
+int arena_arg_softirq_fault(void *ctx)
+{
+	u64 __arena *val;
+	int ret;
+
+	val = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
+	if (!val)
+		return 2;
+	stash = (u64)val + 2 * PAGE_SIZE;
+	ret = bpf_kfunc_arena_softirq_test((u64 *)stash);
+	bpf_arena_free_pages(&arena, (void __arena *)val, 1);
+	return ret;
+}
+
 /*
  * A subprogram whose only arena use is the argument of a kfunc needs the
  * arena base too, the JIT rebases the argument on it. The address arrives
diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc_trace.c b/tools/testing/selftests/bpf/progs/arena_kfunc_trace.c
new file mode 100644
index 000000000000..730229b37a8a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/arena_kfunc_trace.c
@@ -0,0 +1,129 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#define BPF_NO_KFUNC_PROTOTYPES
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+#include <bpf_arena_common.h>
+#include "../test_kmods/bpf_testmod_kfunc.h"
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1);
+} arena SEC(".maps");
+
+/* A global in page 0, through which the program uses the arena */
+u64 __arena calls;
+/* Where the kfunc touches the arena, in pages from its start. No page is there. */
+volatile u64 page;
+int traced;
+
+SEC("syscall")
+int touch_unpopulated(void *ctx)
+{
+	calls++;
+	bpf_kfunc_arena_arg_test((u64 *)(page * PAGE_SIZE));
+	return 0;
+}
+
+SEC("syscall")
+int touch_unpopulated_nested(void *ctx)
+{
+	calls++;
+	bpf_kfunc_arena_arg_nested_test((u64 *)(page * PAGE_SIZE));
+	return 0;
+}
+
+SEC("syscall")
+int stash_unpopulated(void *ctx)
+{
+	calls++;
+	bpf_kfunc_arena_stash((u64 *)(page * PAGE_SIZE));
+	return 0;
+}
+
+SEC("syscall")
+int touch_unpopulated_tail(void *ctx)
+{
+	calls++;
+	bpf_kfunc_arena_tail_test((u64 *)(page * PAGE_SIZE));
+	return 0;
+}
+
+SEC("fexit/bpf_kfunc_arena_arg_test")
+int BPF_PROG(fexit, u64 *val, u64 ret)
+{
+	traced++;
+	return 0;
+}
+
+SEC("kretprobe/bpf_kfunc_arena_arg_test")
+int BPF_KRETPROBE(kretprobe)
+{
+	traced++;
+	return 0;
+}
+
+SEC("kretprobe.multi/bpf_kfunc_arena_arg_test")
+int BPF_KRETPROBE(kretprobe_multi)
+{
+	traced++;
+	return 0;
+}
+
+/* A function that the kfunc calls, and the kfunc */
+SEC("fexit/bpf_testmod_arena_read")
+int BPF_PROG(fexit_callee, u64 *val, u64 ret)
+{
+	traced++;
+	return 0;
+}
+
+SEC("fexit/bpf_kfunc_arena_arg_nested_test")
+int BPF_PROG(fexit_nested, u64 *val, u64 ret)
+{
+	traced++;
+	return 0;
+}
+
+/* The kfunc that ends in a sibling call, and the function it jumps to */
+SEC("kretprobe/bpf_kfunc_arena_tail_test")
+int BPF_KRETPROBE(kretprobe_tail)
+{
+	traced++;
+	return 0;
+}
+
+SEC("kretprobe/bpf_testmod_arena_tail")
+int BPF_KRETPROBE(kretprobe_tail_callee)
+{
+	traced++;
+	return 0;
+}
+
+SEC("kretprobe.multi/bpf_kfunc_arena_tail_test")
+int BPF_KRETPROBE(kretprobe_multi_tail)
+{
+	traced++;
+	return 0;
+}
+
+SEC("kretprobe.multi/bpf_testmod_arena_tail")
+int BPF_KRETPROBE(kretprobe_multi_tail_callee)
+{
+	traced++;
+	return 0;
+}
+
+SEC("fexit/bpf_testmod_arena_tail")
+int BPF_PROG(fexit_tail_callee, u64 *val, u64 ret)
+{
+	traced++;
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc_trace_fexit.c b/tools/testing/selftests/bpf/progs/arena_kfunc_trace_fexit.c
new file mode 100644
index 000000000000..3e213cf632e5
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/arena_kfunc_trace_fexit.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#define BPF_NO_KFUNC_PROTOTYPES
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "../test_kmods/bpf_testmod_kfunc.h"
+
+int traced;
+
+/*
+ * In an object without an arena, so that the program has none: read the
+ * address that the kfunc kept, after the kfunc returned.
+ */
+SEC("fexit/bpf_kfunc_arena_stash")
+int BPF_PROG(fexit_stash_read, u64 *val)
+{
+	traced++;
+	bpf_kfunc_arena_stash_read();
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 7815dcc22576..d72b29f4d9a1 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -315,6 +315,82 @@ __bpf_kfunc u64 bpf_kfunc_arena_arg_test(u64 *val__arena)
 	return old;
 }
 
+/* Not inlined, so that the kfunc below saves its return address before the access */
+static noinline u64 bpf_testmod_arena_read(u64 *val)
+{
+	return READ_ONCE(*val);
+}
+
+__bpf_kfunc u64 bpf_kfunc_arena_arg_nested_test(u64 *val__arena)
+{
+	return bpf_testmod_arena_read(val__arena) + 1;
+}
+
+static u64 *bpf_testmod_arena_val;
+
+/* Keep an arena address for code that does not get it from the program */
+__bpf_kfunc void bpf_kfunc_arena_stash(u64 *val__arena)
+{
+	bpf_testmod_arena_val = val__arena;
+}
+
+/* Read the address that bpf_kfunc_arena_stash() kept */
+__bpf_kfunc u64 bpf_kfunc_arena_stash_read(void)
+{
+	return READ_ONCE(*bpf_testmod_arena_val);
+}
+
+/* set while the kfunc below runs the tasklet, and by the tasklet when it ran */
+static bool bpf_testmod_softirq_armed, bpf_testmod_softirq_ran;
+
+static void bpf_testmod_softirq_read(struct tasklet_struct *t)
+{
+	if (!READ_ONCE(bpf_testmod_softirq_armed))
+		return;
+	bpf_kfunc_arena_stash_read();
+	WRITE_ONCE(bpf_testmod_softirq_ran, true);
+}
+
+static DECLARE_TASKLET(bpf_testmod_softirq_tasklet, bpf_testmod_softirq_read);
+
+/*
+ * Let a softirq run that reads the arena. local_bh_enable() runs it on the
+ * stack of the kfunc, but not on its behalf. Return 1 if it did not run there
+ * but is left to ksoftirqd, which then does not read the arena.
+ */
+__bpf_kfunc u64 bpf_kfunc_arena_softirq_test(u64 *val__arena)
+{
+	bool ran;
+
+	bpf_kfunc_arena_stash(val__arena);
+	WRITE_ONCE(bpf_testmod_softirq_ran, false);
+	WRITE_ONCE(bpf_testmod_softirq_armed, true);
+	local_bh_disable();
+	tasklet_schedule(&bpf_testmod_softirq_tasklet);
+	local_bh_enable();
+	WRITE_ONCE(bpf_testmod_softirq_armed, false);
+	ran = READ_ONCE(bpf_testmod_softirq_ran);
+	return !ran;
+}
+
+/* Not static, so that tracers can find it by name */
+noinline u64 bpf_testmod_arena_tail(u64 *val)
+{
+	return READ_ONCE(*val);
+}
+
+/*
+ * Jump to the function above, which returns to the caller of the kfunc. A tracer
+ * of either function then sees the same return address.
+ */
+__bpf_kfunc u64 bpf_kfunc_arena_tail_test(u64 *val__arena)
+{
+#if __has_attribute(musttail)
+	__attribute__((musttail))
+#endif
+	return bpf_testmod_arena_tail(val__arena);
+}
+
 __bpf_kfunc u64 bpf_kfunc_arena_cap_test(u64 *val__arena)
 {
 	return (u64)val__arena;
@@ -1062,6 +1138,11 @@ BTF_ID_FLAGS(func, bpf_iter_testmod_current_next,
 BTF_ID_FLAGS(func, bpf_iter_testmod_current_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, bpf_kfunc_common_test)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_arg_test)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_arg_nested_test)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_tail_test)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_softirq_test)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_stash)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_stash_read)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_cap_test)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_cap_nullable_test)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_args5_test)
@@ -2761,6 +2842,7 @@ static void bpf_testmod_exit(void)
 	/* Clean up irqwork and tasklet */
 	irq_work_sync(&ctx_check_irq);
 	tasklet_kill(&ctx_check_tasklet);
+	tasklet_kill(&bpf_testmod_softirq_tasklet);
 
 	bpf_kfunc_close_sock();
 	sysfs_remove_bin_file(kernel_kobj, &bin_attr_bpf_testmod_file);
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
index 0a7df1798603..ff2dd3d7aa2d 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
@@ -206,6 +206,11 @@ void bpf_kfunc_call_test_mem_len_pass1(void *mem, int len) __ksym;
 void bpf_kfunc_call_test_const_mem(const void *mem, int mem__sz) __ksym;
 void bpf_kfunc_call_test_const_struct(const struct prog_test_pass1 *p) __ksym;
 __u64 bpf_kfunc_arena_arg_test(__u64 *val__arena) __ksym;
+__u64 bpf_kfunc_arena_arg_nested_test(__u64 *val__arena) __ksym;
+__u64 bpf_kfunc_arena_tail_test(__u64 *val__arena) __ksym;
+__u64 bpf_kfunc_arena_softirq_test(__u64 *val__arena) __ksym;
+void bpf_kfunc_arena_stash(__u64 *val__arena) __ksym;
+__u64 bpf_kfunc_arena_stash_read(void) __ksym;
 __u64 bpf_kfunc_arena_cap_test(__u64 *val__arena) __ksym;
 __u64 bpf_kfunc_arena_cap_nullable_test(__u64 *val__arena__nullable) __ksym;
 __u64 bpf_kfunc_arena_args5_test(__u64 *a__arena, __u64 *b__arena,
-- 
2.53.1-Meta

