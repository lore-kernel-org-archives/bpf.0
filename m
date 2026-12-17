Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527210;
	b=c+XdJKifGbf82J4dBLpwk5DsEpgstI4EuYgX4Ms2I8raegYdm5Jcb9nz2kA7E6AlvI8G
	 6iZA6XUgDv1w0czxadA2n+oelmvMGTLMqRRrdiqCAQRL4XX9ytbCoqyV2pgvO6Bc1cwXT
	 wp3C2EbHYVeZprYJNQfTpfvhIh5eXfo5vLGr8x+cueN3p8DoGraoAee9DRQJTfPem/gcd
	 Ui1eK6VbvoAoFKpSwu6hj44xcz4Pe4R050fjH2wtZjET9IytXEywpS3AJDiarzzCBQfYE
	 o1wJXtoCnOT57gkJ0stCa0UikUiVI4SaiIFzNnnxXOqahZ5bfW8HHVI53ZP0sK+JxzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=PCsbPLql4Wg8IfyiCOlbvXRZEsAmWbjtl+EVh22ImOc=;
	b=JAjddaGerrQ4OUWXRGt2FyjKIbwskEBrY/Miz/QKu2NLW+dNk/PEqKyjjU3SXoR/eK8t
	 jjEZgcLtgXrfzgac5T3qMp49kq+t8vejpLFZ/PXd3WJIne3Yz4KWXwFJXveCzDiqpmzmX
	 +zN8vf2jh+kVgAygoaH76taVT9yFOPcefMLveMYgMHa96mn2ECkHt867h1dqv3IzO1ZXw
	 5DkhM29WRhtK6ukJr2F/pjoPQEmSS1KdjMzaGLCiTpDlYJcmAbnB5NliFtOHEhZGDiG+Y
	 X8C0He5AIfhIuPAnIadBiBLbxGQPhh1wN7X8CWO3LM+Ozbz6FsPYaES4Os+lRULRCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YT4ExOd4;
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4F7606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YT4ExOd4
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94c6de10494so50173985a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527209; x=1798132009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCsbPLql4Wg8IfyiCOlbvXRZEsAmWbjtl+EVh22ImOc=;
        b=YT4ExOd4OeABL612fqgx+cEwdJuM+v47SoAVx4zG92Jx0Af5Snkykai24QQMMBVnh9
         pQflWDdv4tiWwBsdiHDKMQ3Ll88OnwMBtExZbGiKute0r6009x8yjKzCUKAKon7hCIUS
         k4QOUDrOKpsGNuDgCk+dqrR3nyXWnJPnDA+SBudi1REnk7qtbJTu0vRxDo+SJ0jEFTIg
         FVTQ4EXDTV1ZVu5vcyPPVaXvR0kUACoUPLHy656j5UlXlZTeYBLQfS+W3hnRxEX5DI8d
         IXj/JhrPNv0C78kD2GVmaWMwXlIoadBC6Ee5o42YHrPy8TgBOUCBn/GpLZqelTNTsOtc
         zELQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527209; x=1798132009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCsbPLql4Wg8IfyiCOlbvXRZEsAmWbjtl+EVh22ImOc=;
        b=tyt2Uafi68o1JcsskGfMYyzKJIAPrjrNLgrlv6uzwOoMhMMCnYEV8F6uXY55PvM/M7
         Jb8U0nNtFd47WpBDqPbUS6sC3AZRRyz4+4JzUuSyarZ8QWu2vJSlVplWfIUK1UnS1pbt
         8N5qN+6fgSizrkytZsQAvTV2a0yjdnzLYYKRPtdia7Xav2wFfz9sFTYlBom/up+aYo0S
         xI/921nL7/tIKcdKtRYwasXCk6S5s2Jkxt8qBSv3FdT9lNX2Jo4EyC8kNjmD5pZgumts
         mzfPOqNvVFgIvv99xSP5KPf01rpdBgqIt1bofh8rVmWjWneo+60R1/TLJlT/bhZWEeYP
         WMeA==
X-Gm-Message-State: AB4q+uG8qoPFFHEhXCCUvOIBgsFxBEZtbrI3pVA9alJPXR54T8Ntt4XY
	4Iww78DQ/u4mJwV7AhlIdblGixw1e4T6OVBn8zp3y0J7vuA7ydVyi/ZmYSh7W9cyyPs=
X-Gm-Gg: AZFdTZd2g2d5vAEZxemcs/ewHy30Z2PDzkLeqNmfckGz+yjk/gByu+KMoXZLOIvdAmp
	HLeash0Z0WeFm0OrafyHYW0OXDIF72/Z32aLYyaZjb0bUtWQ/ceqpEkXYGHeeuquQcm65P/XQ6P
	MmhecJ97Jk8ikVsBGtUqlCSfyTXHhwZzQsiUGYGwtsOJ5WWF7wIpqpDdZOkyOQW7kICAtey/7gh
	2ISoxJKMVclRvxpxfdjfEs/uRwGK9HppfStSfu6BVQw5wOC1d8RhTjl6WtSjrmBcXYwcViyNqHq
	TdKIhsTLUhNCZI4NvjfYv0TlFwQ43S4EjCqdXouX4uZbeBWoE7/tE61acK01LL9eaxp60t+b8i7
	2ddqSOCSc2c968ZU9wXKAe0xuA4kPRIdDn7V8D3ZP1xz0HEOm8rr6+oYbOlmXjEEuZbq1KAPlk7
	bXkbFE3achHC09n6oHH1rSR8ZAh1jMEWGEa60vGF7BX0J9DhXoWRRSXk47QN5+d6+vZRM10xTfI
	XusXnA3J5nHT+8lKRQqwDICw0oYqqHT6A5S15ikZIKSRn47tnEdLw2MO5B9ytbQ23ZLYqMH7DIm
	uyG+j/djeqF8/8lvIf6dP90XZtiy0sL7QM60tEIEuBgZE0wQZ2xRsBfPrBccE9hplvOouUxlze8
	N8Yx6v3Adntz2ImvGDk9eZU+3G75okGWu854wlvg6iWDreukh3MPRylNw
X-Received: by 2002:a05:620a:a482:b0:94a:7d11:f25 with SMTP id af79cd13be357-94f11ff9b76mr349274485a.44.1797527208595;
        Thu, 17 Dec 2026 09:06:48 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm459870285a.8.2026.12.17.09.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:48 -0800 (PST)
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
Subject: [PATCH bpf-next v1 02/36] selftests/bpf: Exchange a task kptr with the atomic instruction
Date: Thu, 17 Dec 2026 18:06:04 +0100
Message-ID: <c0add5f483eac3e541c8e60639cd85cef77a57e7.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13660; h=from:subject:message-id; bh=A7dhkbFnLZPZtig15vZgMwZPeOoezatjcUhzhTYFPHQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTCXs++XOGvmfkybaKxVo9nzvOH46tjMo/1ntl5XW5Sq3 ti/rKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwER6lBgZfkX2vdzXefmnc0mz3EvviP U6Bm3T9rJ+3zB/yvvvvVbeBYwM02amlT7Xnbb7tMebmu0R1z1WJp4Qqdlh8r5uRkuAqcE+TgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

test_task_xchg_insn moves a task kptr out of a map value, into an
allocated object and back with __sync_lock_test_and_set(), which
compiles to the atomic exchange instruction. The instruction is
accepted only for a JITed program with CAP_BPF on a JIT that inlines
bpf_kptr_xchg(), so the program is optional and loaded only for its own
subtest, which is skipped elsewhere.

task_kfunc_xchg_insn_unowned exchanges the task of the tracepoint,
which the program does not own, and is rejected.

Two tests check the landing pads around the instruction.
task_kfunc_xchg_insn_slots releases a task with it in a function whose
landing pad needs a hidden slot for references, and is rejected,
because such a function gets none. arena_kptr_xchg_of_caller moves the
task of its caller into a map value between two loads from arena in a
subprog. The caller holds the task when the first load faults and not
when the second does, so the landing pad after the call cannot be
built, and the program is rejected.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../selftests/bpf/prog_tests/task_kfunc.c     |  37 ++++-
 .../selftests/bpf/progs/task_kfunc_failure.c  | 140 ++++++++++++++++++
 .../selftests/bpf/progs/task_kfunc_success.c  |  64 ++++++++
 .../selftests/bpf/progs/verifier_arena.c      |  77 ++++++++++
 4 files changed, 314 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
index b2be4701d08f..7fabf8b71fd5 100644
--- a/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
+++ b/tools/testing/selftests/bpf/prog_tests/task_kfunc.c
@@ -9,9 +9,11 @@
 #include "task_kfunc_failure.skel.h"
 #include "task_kfunc_success.skel.h"
 
-static struct task_kfunc_success *open_load_task_kfunc_skel(void)
+/* Load the programs of the skeleton, and @optional_prog if it is not NULL. */
+static struct task_kfunc_success *open_load_task_kfunc_skel(const char *optional_prog)
 {
 	struct task_kfunc_success *skel;
+	struct bpf_program *prog;
 	int err;
 
 	skel = task_kfunc_success__open();
@@ -19,6 +21,12 @@ static struct task_kfunc_success *open_load_task_kfunc_skel(void)
 		return NULL;
 
 	skel->bss->pid = getpid();
+	if (optional_prog) {
+		prog = bpf_object__find_program_by_name(skel->obj, optional_prog);
+		if (!ASSERT_OK_PTR(prog, "find_optional_prog"))
+			goto cleanup;
+		bpf_program__set_autoload(prog, true);
+	}
 
 	err = task_kfunc_success__load(skel);
 	if (!ASSERT_OK(err, "skel_load"))
@@ -39,7 +47,7 @@ static void run_success_test(const char *prog_name)
 	struct bpf_program *prog;
 	struct bpf_link *link = NULL;
 
-	skel = open_load_task_kfunc_skel();
+	skel = open_load_task_kfunc_skel(NULL);
 	if (!ASSERT_OK_PTR(skel, "open_load_skel"))
 		return;
 
@@ -75,7 +83,7 @@ static void run_syscall_success_test(const char *prog_name)
 	struct bpf_program *prog;
 	int err;
 
-	skel = open_load_task_kfunc_skel();
+	skel = open_load_task_kfunc_skel(prog_name);
 	if (!ASSERT_OK_PTR(skel, "open_load_skel"))
 		return;
 
@@ -107,7 +115,7 @@ static int run_vpid_test(void *prog_name)
 	if (getpid() != 1)
 		return 1;
 
-	skel = open_load_task_kfunc_skel();
+	skel = open_load_task_kfunc_skel(NULL);
 	if (!skel)
 		return 2;
 
@@ -189,7 +197,23 @@ static const char * const success_tests[] = {
 	"test_task_kfunc_flavor_relo_not_found",
 };
 
+/*
+ * Only the JITs that inline bpf_kptr_xchg() have the atomic exchange insn for
+ * a kptr, see check_kptr_xchg(). The program that uses it is loaded only for
+ * its own subtest.
+ */
+static bool kptr_xchg_insn_supported(void)
+{
+#if defined(__x86_64__) || defined(__aarch64__) || \
+	(defined(__riscv) && __riscv_xlen == 64) || defined(__loongarch64)
+	return is_jit_enabled();
+#else
+	return false;
+#endif
+}
+
 static const char * const syscall_success_tests[] = {
+	"test_task_xchg_insn",
 	"test_task_xchg_release",
 };
 
@@ -212,6 +236,11 @@ void test_task_kfunc(void)
 	for (i = 0; i < ARRAY_SIZE(syscall_success_tests); i++) {
 		if (!test__start_subtest(syscall_success_tests[i]))
 			continue;
+		if (!strcmp(syscall_success_tests[i], "test_task_xchg_insn") &&
+		    !kptr_xchg_insn_supported()) {
+			test__skip();
+			continue;
+		}
 
 		run_syscall_success_test(syscall_success_tests[i]);
 	}
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
index 12c8ac6099ca..7c8b42de7d89 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
@@ -149,6 +149,71 @@ int BPF_PROG(task_kfunc_xchg_unreleased, struct task_struct *task, u64 clone_fla
 	return 0;
 }
 
+/* Only the JITs that inline bpf_kptr_xchg() have the exchange insn for a kptr. */
+SEC("tp_btf/task_newtask")
+__arch_x86_64 __arch_arm64 __arch_riscv64 __arch_loongarch __load_if_JITed()
+__failure __msg("R{{[0-9]}} must be NULL or a referenced pointer for the kptr at off=0")
+int BPF_PROG(task_kfunc_xchg_insn_unowned, struct task_struct *task, u64 clone_flags)
+{
+	struct __tasks_kfunc_map_value *v;
+	struct task_struct *old;
+
+	v = insert_lookup_task(task);
+	if (!v)
+		return 0;
+
+	/* The field takes over the reference, and the program holds none to task. */
+	old = __sync_lock_test_and_set(&v->task, task);
+	if (old)
+		bpf_task_release(old);
+	return 0;
+}
+
+struct kptr_node {
+	struct task_struct __kptr *task;
+};
+
+struct kptr_node_value {
+	struct kptr_node __kptr *node;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__type(key, int);
+	__type(value, struct kptr_node_value);
+	__uint(max_entries, 1);
+} kptr_node_map SEC(".maps");
+
+/*
+ * A node loaded from the map is a pointer that the program does not own. The owner of the node can
+ * drop it at any time, which frees its fields at once, and a task exchanged into it then is never
+ * released. bpf_kptr_xchg() does not take such a node, and neither does the exchange insn.
+ */
+SEC("tp_btf/task_newtask")
+__arch_x86_64 __arch_arm64 __arch_riscv64 __arch_loongarch __load_if_JITed()
+__failure __msg("direct access to kptr is disallowed")
+int BPF_PROG(task_kfunc_xchg_insn_unowned_dest, struct task_struct *task, u64 clone_flags)
+{
+	struct kptr_node_value *v;
+	struct kptr_node *n;
+	struct task_struct *t;
+	int key = 0;
+
+	v = bpf_map_lookup_elem(&kptr_node_map, &key);
+	if (!v)
+		return 0;
+	n = v->node;
+	if (!n)
+		return 0;
+	t = bpf_task_acquire(task);
+	if (!t)
+		return 0;
+	t = __sync_lock_test_and_set(&n->task, t);
+	if (t)
+		bpf_task_release(t);
+	return 0;
+}
+
 SEC("tp_btf/task_newtask")
 __failure __msg("Possibly NULL pointer passed to trusted R1")
 int BPF_PROG(task_kfunc_acquire_release_no_null_check, struct task_struct *task, u64 clone_flags)
@@ -451,3 +516,78 @@ int BPF_PROG(task_kfunc_acquire_after_irq_restore)
 		bpf_task_release(acquired);
 	return 0;
 }
+
+struct xchg_slot_value {
+	struct task_struct __kptr *task;
+	u64 value;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__type(key, int);
+	__type(value, struct xchg_slot_value);
+	__uint(max_entries, 1);
+} xchg_slot_map SEC(".maps");
+
+/*
+ * r9 is an owned task or the current task, as r8 says, so the landing pad of the may_goto at
+ * the end can tell only from a hidden slot whether to release it. The exchange insn releases r7
+ * while r2 holds r7 + 16. The insns that clear the slot of r7 would go in front of the exchange
+ * and use r0 as a temporary register, but r0 still points to the map value there. So the function
+ * gets no hidden slots for references, and the landing pad cannot be built.
+ */
+/* Only the JITs of x86-64 and arm64 make landing pads. */
+SEC("syscall")
+__arch_x86_64 __arch_arm64 __load_if_JITed()
+__failure __msg("landing pad of may_goto of the program at {{[0-9]+}}: conflict: a resource is held on some paths only")
+__naked void task_kfunc_xchg_insn_slots(void)
+{
+	asm volatile (
+	"call %[bpf_get_prandom_u32];"
+	"r8 = r0;"
+	"call %[bpf_get_current_task_btf];"
+	"r9 = r0;"
+	"if r8 == 0 goto 1f;"
+	"r1 = r0;"
+	"call %[bpf_task_acquire];"
+	"if r0 == 0 goto 9f;"
+	"r9 = r0;"
+"1:	call %[bpf_get_current_task_btf];"
+	"r1 = r0;"
+	"call %[bpf_task_acquire];"
+	"if r0 == 0 goto 8f;"
+	"r7 = r0;"
+	"r1 = 0;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"r1 = %[xchg_slot_map] ll;"
+	"r2 = r10;"
+	"r2 += -4;"
+	"call %[bpf_map_lookup_elem];"
+	"if r0 == 0 goto 7f;"
+	"r3 = r7;"
+	"r2 = r7;"
+	"r2 += 16;"
+	"r3 = xchg_64(r0 + 0, r3);"
+	"*(u64 *)(r10 - 16) = r2;"
+	"*(u64 *)(r0 + 8) = r8;"
+	"if r3 == 0 goto 6f;"
+	"r1 = r3;"
+	"call %[bpf_task_release];"
+"6:	may_goto 5f;"
+	"r4 = 0;"
+"5:	if r8 == 0 goto 9f;"
+	"r1 = r9;"
+	"call %[bpf_task_release];"
+	"goto 9f;"
+"7:	r1 = r7;"
+	"call %[bpf_task_release];"
+"8:	if r8 == 0 goto 9f;"
+	"r1 = r9;"
+	"call %[bpf_task_release];"
+"9:	r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_get_prandom_u32), __imm(bpf_get_current_task_btf), __imm(bpf_task_acquire),
+	  __imm(bpf_task_release), __imm(bpf_map_lookup_elem), __imm_addr(xchg_slot_map)
+	: __clobber_all);
+}
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 7e2d9397ceec..0a90a82e5c6b 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -141,6 +141,70 @@ int BPF_PROG(test_task_acquire_leave_in_map, struct task_struct *task, u64 clone
 	return 0;
 }
 
+/*
+ * The exchange as an atomic instruction, on a map value and on an allocated
+ * object. Only some JITs have the insn, see kptr_xchg_insn_supported() in
+ * prog_tests/task_kfunc.c.
+ */
+SEC("?syscall")
+int test_task_xchg_insn(const void *ctx)
+{
+	struct task_struct *task, *kptr;
+	struct __tasks_kfunc_map_value *v, *local;
+	long status;
+
+	(void)ctx;
+
+	task = bpf_get_current_task_btf();
+	status = tasks_kfunc_map_insert(task);
+	if (status) {
+		err = 1;
+		return 0;
+	}
+
+	v = tasks_kfunc_map_value_lookup(task);
+	if (!v) {
+		err = 2;
+		return 0;
+	}
+
+	kptr = __sync_lock_test_and_set(&v->task, NULL);
+	if (!kptr) {
+		err = 3;
+		return 0;
+	}
+
+	local = bpf_obj_new(typeof(*local));
+	if (!local) {
+		err = 4;
+		bpf_task_release(kptr);
+		return 0;
+	}
+
+	kptr = __sync_lock_test_and_set(&local->task, kptr);
+	if (kptr) {
+		err = 5;
+		bpf_obj_drop(local);
+		bpf_task_release(kptr);
+		return 0;
+	}
+
+	kptr = __sync_lock_test_and_set(&local->task, NULL);
+	bpf_obj_drop(local);
+	if (!kptr) {
+		err = 6;
+		return 0;
+	}
+
+	/* back where it was, and the old pointer there is NULL */
+	kptr = __sync_lock_test_and_set(&v->task, kptr);
+	if (kptr) {
+		err = 7;
+		bpf_task_release(kptr);
+	}
+	return 0;
+}
+
 SEC("syscall")
 int test_task_xchg_release(const void *ctx)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena.c b/tools/testing/selftests/bpf/progs/verifier_arena.c
index b9b34c526671..c47ad2d5440f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena.c
@@ -884,4 +884,81 @@ int check_arena_struct_ret(void *ctx)
 
 #endif
 
+struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
+void bpf_task_release(struct task_struct *p) __ksym;
+
+/* BTF FUNC records are not generated for kfuncs referenced from inline assembly */
+void __kfunc_btf_root(void)
+{
+	bpf_task_release(bpf_task_acquire(0));
+}
+
+struct task_slot {
+	struct task_struct __kptr *task;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct task_slot);
+} task_slot_map SEC(".maps");
+
+/*
+ * The subprog moves the task of its caller into the field, between two loads from arena. The
+ * caller still holds the task when the first load faults and no longer when the second does, so
+ * the landing pad after the call cannot know whether to release it.
+ */
+__noinline __used __naked static int move_task(void)
+{
+	asm volatile (
+	"r3 = *(u64 *)(r2 + 0);"
+	"r4 = 4096;"
+	"r4 = addr_space_cast(r4, 0, 1);"
+	"r5 = *(u64 *)(r4 + 0);"
+	"r3 = xchg_64(r1 + 0, r3);"
+	"r5 = *(u64 *)(r4 + 8);"
+	"if r3 == 0 goto 1f;"
+	"r1 = r3;"
+	"call %[bpf_task_release];"
+"1:	r0 = 0;"
+	"exit;"
+	:: __imm(bpf_task_release) : __clobber_all);
+}
+
+/* Only the JITs of x86-64 and arm64 make landing pads. */
+SEC("syscall")
+__arch_x86_64 __arch_arm64 __load_if_JITed()
+__failure __msg("landing pad of call at {{[0-9]+}}: conflict: a resource is held on some paths only")
+__naked void arena_kptr_xchg_of_caller(void)
+{
+	asm volatile (
+	"r1 = %[arena] ll;"
+	"r1 = 0;"
+	"*(u32 *)(r10 - 4) = r1;"
+	"r2 = r10;"
+	"r2 += -4;"
+	"r1 = %[task_slot_map] ll;"
+	"call %[bpf_map_lookup_elem];"
+	"if r0 == 0 goto 1f;"
+	"r6 = r0;"
+	"call %[bpf_get_current_task_btf];"
+	"r1 = r0;"
+	"call %[bpf_task_acquire];"
+	"if r0 == 0 goto 1f;"
+	"r7 = r0;"
+	"*(u64 *)(r10 - 16) = r7;"
+	"r1 = r6;"
+	"r2 = r10;"
+	"r2 += -16;"
+	"call move_task;"
+	"*(u64 *)(r10 - 24) = r7;"
+"1:	r0 = 0;"
+	"exit;"
+	:
+	: __imm(bpf_map_lookup_elem), __imm(bpf_get_current_task_btf), __imm(bpf_task_acquire),
+	  __imm_addr(arena), __imm_addr(task_slot_map)
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.1-Meta

