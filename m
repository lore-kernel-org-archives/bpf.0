Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550365;
	b=oGTDumtZYPhvCq7NokCFL5nII+zwNuyYkn/X1uYhDgOhHjaT5QzM+fHPAtrjw0Mskhhu
	 lFpqGvmwojKaFUKu5EPHVZm7odY5lnklOEWsa9NfI1jAqQF8P9X6aPfIg4Rj7V0AYkZJs
	 5Zn32S3S47MHHReAD2ZaeKbr3ZrEK8hAUtPI+B0NladAmevJGBK16aadqkT77nRD1Vs9F
	 B76rzTDbHjYlDsAk+DZ3OmwWEDl8rlFJ3jrvyKqvaWjJT4leIUPRmLZ0UiB/AO+Asuy8r
	 hR+s27HINbH09JHmYJVNJFxz5PeL0eFW5f896R6gLRs3hASRO6I/IdWWnxEuTfdfNvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
	b=SfCIg/GrZ+Lojsi+YvMBm2a4Jd7USRo8VIKwvs3/Anw18E469IwmlCEG03ElwvCQ4Fp8
	 TwJYZ/D/bgNSSC/yPjU1gA1zgrgq+F7WTBpZ/QvEsD6aGwSgW/1U7ytgjK7I9w++imI38
	 cKVKZK5omKehpCCfkL2ljpYIS0fC/PMCToRdqb3ZlGqW41kROhBVpVullnjCBRUI3jAa3
	 kidZBxP+ZUWQqm1Xn/lrdWFaOsFZoxgJ3UzaimdO7TjJt0bhkWZWcAS9fVoKPaFfmQs+A
	 DU0DaE40a+1I8p/U3jOk01LGI2DfRP9ll0XaJxglhH8zt/xcCCMdvgVzolEe3JC0qTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diVMzb0N;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164FA60A5BE7
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164FA60A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diVMzb0N
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71f0c240b0fso1052121eaf.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550364; x=1798155164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
        b=diVMzb0NKIELMLaTLJhSwN5LKAhXOBnhSI/d045FiNgLPMsE4n6Qd8N4oM4eYw8eG+
         c6jxWlOGlYHZCzCbnavFCXCPO6tIyjA9F5K5vwt1srvCWhrzaKuNt29GMW0oYPvOj2Jk
         bcMqYn2k72rpK9swnp02xWrO4K0YDEl8RP40eY+Zqgg66N/dlFglP8VWSZ/S2UKZoRKh
         pPeT6B0ve40yLeGQz8dtaecAMaBq6OQRIK7K0cSu7ZoWbWmUaKmny26JwWpo50CKUYHV
         zjtnQ2Cz6/Wc2Igcfg6TkDPzwjOaHODDj085cnk077hkb0Ij9bCwdZZ/x5jtQPMZr56L
         8HiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550364; x=1798155164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1smEq4ADMIkwTjRbUBaHFJUoinbG62Y974xKu3LjjFU=;
        b=p0HCzjIvaIBWtCpbuBNW2vlRGlESb3DUQgewOFcKFfEcTq0oGsZjxqb+aD5PGwONxK
         kK7EBp6OFlptBZ1DxthNYnefMQcMmVodth6VtIg6sEhsSzV6gyxFT9jzWS1/j/GxhtsQ
         LNO2Jt2FW7Un+/XobjdDXMN5AkXIRgD/5VujBRimSJl4l5tEei0PTP0hZ1Ce2IpywNjE
         Jg2cZhYnX/TQuOO1MLHXHaAwSdgMPSPm+TrK+BOrf2kI7zpAk4jUTZNWPYyYRqoUbMuL
         IYlQXHq+b/0fyJN24HpkkfXNCvd0QzmDtPLIASvhlBqZ8wkkiZH2B8vvOJYHUhvZ26pm
         RZrw==
X-Forwarded-Encrypted: i=1; AL+hErHj0+DC5qTPlnK+45yIlsBWCq7NCEkiRQvgvnFmyJor9Baan1RkDMcxzczD3szF5HLL68o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlw++Ked5Jrx7st9FzYBCja4qq9+k8Kks+PE5mMatldfczaI7w
	1ghRa1dIm4ey011gVev+udbjxUM4mGSP6jlc8QluTQ2WBhqE4iUZWF2RdNtQy8SBTZqX4BMAcO1
	jdWfJFrpf1Q==
X-Received: from ioej25.prod.google.com ([2002:a5d:85b9:0:b0:9eb:cda4:61ab])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6ecc:b0:4d6:90d4:6bb
 with SMTP id 5614622812f47-582736dcc30mr3085372b6e.45.1797550363816; Thu, 17
 Dec 2026 15:32:43 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:47 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 18/36] selftests/bpf: Test userspace-initiated OOM termination
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Test a syscall-triggered proactive OOM termination, which links the
trigger program with a reactive OOM handler via a BPF map to convey the
target PID.

When a proactive caller queues a target PID and invokes
bpf_out_of_memory(), the handler pops the PID, resolves it with
bpf_task_from_vpid(), and terminates it via bpf_oom_kill_process().

When the map is empty or the OOM was not declared via BPF
(!oc->bpf_declared), the handler returns 0 and has no effect.

Add independent selftest subtests verifying empty-map pass-through,
OOM_SCORE_ADJ_MIN rejection, memcg hierarchy containment, init (PID 1)
and invalid flags rejection, memcg and global proactive termination with
memory.events oom_kill accounting, and verifier rejection of calling
bpf_out_of_memory() from inside a bpf_oom_ops callback.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.
---
 .../bpf/prog_tests/test_oom_proactive_kill.c  | 359 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_oom.c         |  21 +
 .../bpf/progs/test_oom_proactive_kill.c       | 123 ++++++
 .../bpf/progs/test_oom_proactive_kill.h       |  12 +
 4 files changed, 515 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..9f8f7b27cefa
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
@@ -0,0 +1,359 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <fcntl.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+#include "test_oom_fail_ops_oom.skel.h"
+
+#define CG_A "/oom_proactive_a"
+#define CG_B "/oom_proactive_b"
+
+struct test_ctx {
+	struct test_oom_proactive_kill *skel;
+	struct bpf_link *link;
+	int root_fd;
+	int cg_a_fd;
+	int cg_b_fd;
+	unsigned long long id_a;
+	unsigned long long id_b;
+	int prog_fd;
+};
+
+static int test_setup(struct test_ctx *ctx)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, copts,
+		.flags = BPF_F_PREORDER,
+	);
+
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->root_fd = -1;
+	ctx->cg_a_fd = -1;
+	ctx->cg_b_fd = -1;
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		return -1;
+
+	ctx->root_fd = get_root_cgroup();
+	ctx->cg_a_fd = create_and_get_cgroup(CG_A);
+	ctx->cg_b_fd = create_and_get_cgroup(CG_B);
+	if (!ASSERT_GE(ctx->root_fd, 0, "get_root_fd") ||
+	    !ASSERT_GE(ctx->cg_a_fd, 0, "create_cg_a") ||
+	    !ASSERT_GE(ctx->cg_b_fd, 0, "create_cg_b"))
+		return -1;
+
+	ctx->id_a = get_cgroup_id(CG_A);
+	ctx->id_b = get_cgroup_id(CG_B);
+	if (!ASSERT_GT(ctx->id_a, 0, "get_cgroup_id_a") ||
+	    !ASSERT_GT(ctx->id_b, 0, "get_cgroup_id_b"))
+		return -1;
+
+	ctx->skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(ctx->skel, "open_and_load"))
+		return -1;
+
+	ctx->link = bpf_map__attach_cgroup_opts(ctx->skel->maps.proactive_kill_oom_ops,
+						ctx->root_fd, &copts);
+	if (!ASSERT_OK_PTR(ctx->link, "attach_oom_ops"))
+		return -1;
+
+	ctx->prog_fd = bpf_program__fd(ctx->skel->progs.proactive_kill_prog);
+	return 0;
+}
+
+static void test_teardown(struct test_ctx *ctx)
+{
+	bpf_link__destroy(ctx->link);
+	if (ctx->cg_a_fd >= 0)
+		close(ctx->cg_a_fd);
+	if (ctx->cg_b_fd >= 0)
+		close(ctx->cg_b_fd);
+	if (ctx->root_fd >= 0)
+		close(ctx->root_fd);
+	test_oom_proactive_kill__destroy(ctx->skel);
+	cleanup_cgroup_environment();
+}
+
+static bool is_init_cgroup_root(int root_fd)
+{
+	struct {
+		struct file_handle fh;
+		__u64 cgid;
+	} handle = { .fh.handle_bytes = sizeof(__u64) };
+	int mount_id;
+
+	if (name_to_handle_at(root_fd, "", &handle.fh, &mount_id,
+			      AT_EMPTY_PATH) < 0)
+		return false;
+	return handle.cgid == 1;
+}
+
+static int spawn_in_cgroup(struct memory_holder *h, const char *cg,
+			   int oom_score_adj)
+{
+	char pbuf[16];
+
+	if (!ASSERT_OK(memory_holder_spawn(h, 0, 0, oom_score_adj, false),
+		       "spawn_holder"))
+		return -1;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", h->pid);
+	if (!ASSERT_OK(write_cgroup_file(cg, "cgroup.procs", pbuf),
+		       "place_holder") ||
+	    !ASSERT_OK(memory_holder_start(h), "start_holder") ||
+	    !ASSERT_OK(memory_holder_wait_ready(h), "wait_holder"))
+		return -1;
+
+	return 0;
+}
+
+static int run_proactive_prog(int prog_fd, struct proactive_kill_args *args,
+			      int *retval)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = args,
+		.ctx_size_in = sizeof(*args),
+	);
+	int err;
+
+	err = bpf_prog_test_run_opts(prog_fd, &topts);
+	if (!err && retval)
+		*retval = (int)topts.retval;
+	return err;
+}
+
+static void test_empty_map_passthrough(void)
+{
+	struct test_ctx ctx;
+	struct proactive_kill_args args = {};
+	int retval = -1;
+
+	if (test_setup(&ctx))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_b;
+	args.pid = 0;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_empty_map")) {
+		ASSERT_EQ(retval, 0, "empty_map_retval");
+		ASSERT_EQ(ctx.skel->bss->handler_misses, 1, "empty_map_misses");
+	}
+
+cleanup:
+	test_teardown(&ctx);
+}
+
+static void test_reject_oom_score_adj_min(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_protected;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&w_protected);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_protected, CG_A, -1000))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_a;
+	args.pid = w_protected.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_protected"))
+		ASSERT_EQ(retval, -EINVAL, "reject_oom_score_adj_min");
+
+cleanup:
+	memory_holder_cleanup(&w_protected);
+	test_teardown(&ctx);
+}
+
+static void test_reject_wrong_hierarchy(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_target;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&w_target);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_target, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_b;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_wrong_cg"))
+		ASSERT_EQ(retval, -EINVAL, "reject_wrong_hierarchy");
+
+cleanup:
+	memory_holder_cleanup(&w_target);
+	test_teardown(&ctx);
+}
+
+static void test_memcg_termination(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder w_target;
+	struct proactive_kill_args args = {};
+	int retval = -1, status = 0;
+	char buf[4096] = {};
+
+	memory_holder_init(&w_target);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&w_target, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = ctx.id_a;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		       "run_terminate") ||
+	    !ASSERT_OK(retval, "proactive_terminate_retval"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(w_target.pid, &status, 0), w_target.pid,
+		      "waitpid_target")) {
+		w_target.pid = -1;
+		ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			    "target_sigkill");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(CG_A, "memory.events", buf, sizeof(buf)),
+		      "read_memory_events"))
+		ASSERT_TRUE(strstr(buf, "oom_kill 1") != NULL,
+			    "oom_kill_incremented");
+
+cleanup:
+	memory_holder_cleanup(&w_target);
+	test_teardown(&ctx);
+}
+
+static void test_reject_init(void)
+{
+	struct test_ctx ctx;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (!is_init_cgroup_root(ctx.root_fd)) {
+		printf("%s:SKIP: not in initial cgroup namespace\n", __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	/* Init (pid 1) must be rejected with -EPERM via oom_unkillable_task() */
+	args.cgroup_id = 0;
+	args.pid = 1;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval), "run_init"))
+		ASSERT_EQ(retval, -EPERM, "reject_init");
+
+cleanup:
+	test_teardown(&ctx);
+}
+
+static void test_reject_bad_flags(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder worker;
+	struct proactive_kill_args args = {};
+	int retval = 0;
+
+	memory_holder_init(&worker);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (spawn_in_cgroup(&worker, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = ~0ULL;
+	args.wait_on_oom_lock = 0;
+	if (ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		      "run_bad_flags"))
+		ASSERT_EQ(retval, -EINVAL, "reject_bad_flags");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_teardown(&ctx);
+}
+
+static void test_global_termination(void)
+{
+	struct test_ctx ctx;
+	struct memory_holder worker;
+	struct proactive_kill_args args = {};
+	int retval = -1, status = 0;
+
+	memory_holder_init(&worker);
+	if (test_setup(&ctx))
+		goto cleanup;
+	if (!is_init_cgroup_root(ctx.root_fd)) {
+		printf("%s:SKIP: not in initial cgroup namespace\n", __func__);
+		test__skip();
+		goto cleanup;
+	}
+	/*
+	 * Place the worker in an isolated cgroup under the test root so a
+	 * global termination (origin == NULL) cannot trigger memory.oom.group
+	 * on test_progs' own cgroup.
+	 */
+	if (spawn_in_cgroup(&worker, CG_A, 0))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = 0;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(run_proactive_prog(ctx.prog_fd, &args, &retval),
+		       "run_global") ||
+	    !ASSERT_OK(retval, "global_retval"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global")) {
+		worker.pid = -1;
+		ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			    "global_sigkill");
+	}
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_teardown(&ctx);
+}
+
+/*
+ * Serialized because bpf_out_of_memory() acquires the global oom_lock and
+ * terminates processes via the OOM path, which would collide with other OOM
+ * tests running in parallel under test_progs -j.
+ */
+void serial_test_oom_proactive_kill(void)
+{
+	if (test__start_subtest("empty_map_passthrough"))
+		test_empty_map_passthrough();
+	if (test__start_subtest("reject_oom_score_adj_min"))
+		test_reject_oom_score_adj_min();
+	if (test__start_subtest("reject_wrong_hierarchy"))
+		test_reject_wrong_hierarchy();
+	if (test__start_subtest("memcg_termination"))
+		test_memcg_termination();
+	if (test__start_subtest("reject_init"))
+		test_reject_init();
+	if (test__start_subtest("reject_bad_flags"))
+		test_reject_bad_flags();
+	if (test__start_subtest("global_termination"))
+		test_global_termination();
+
+	/* Verifier rejection check for bpf_out_of_memory() inside bpf_oom_ops */
+	RUN_TESTS(test_oom_fail_ops_oom);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
new file mode 100644
index 000000000000..ba6b15c6e407
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_out_of_memory is not allowed")
+int BPF_PROG(ops_call_out_of_memory, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	return bpf_out_of_memory(oc->memcg, 0, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_oom",
+	.handle_out_of_memory = (void *)ops_call_out_of_memory,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..cd79031992a4
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
@@ -0,0 +1,123 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+#include "test_oom_proactive_kill.h"
+
+char _license[] SEC("license") = "GPL";
+
+/*
+ * Maps target memcg cgroup ID (0 for global OOM) -> target vpid.
+ * When empty (or no entry matches the OOM domain), the handler returns 0
+ * and has no effect on OOM handling.
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 64);
+	__type(key, u64);
+	__type(value, s32);
+} target_pids SEC(".maps");
+
+int last_kill_ret;
+int handler_calls;
+int handler_skipped;
+int handler_misses;
+
+SEC("syscall")
+int proactive_kill_prog(struct proactive_kill_args *args)
+{
+	struct mem_cgroup *memcg = NULL;
+	u64 flags = args->flags;
+	u64 key = args->cgroup_id;
+	struct cgroup *cgrp;
+	s32 pid = args->pid;
+	int ret;
+
+	if (args->wait_on_oom_lock)
+		flags |= BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK;
+
+	if (args->cgroup_id) {
+		cgrp = bpf_cgroup_from_id(args->cgroup_id);
+		if (!cgrp)
+			return -ENOENT;
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+		if (!memcg)
+			return -ENODEV;
+	}
+
+	last_kill_ret = -ENOENT;
+	if (pid) {
+		ret = bpf_map_update_elem(&target_pids, &key, &pid, BPF_ANY);
+		if (ret) {
+			if (memcg)
+				bpf_put_mem_cgroup(memcg);
+			return ret;
+		}
+	}
+
+	/* Trigger an OOM in the cgroup so that the handler below is invoked. */
+	ret = bpf_out_of_memory(memcg, 0, flags);
+
+	if (pid)
+		bpf_map_delete_elem(&target_pids, &key);
+	if (memcg)
+		bpf_put_mem_cgroup(memcg);
+
+	if (ret < 0)
+		return ret;
+	return pid ? last_kill_ret : ret;
+}
+
+/*
+ * Serialized by oom_lock (held across all handle_out_of_memory() invocations),
+ * so updates to the global counters and last_kill_ret cannot race with another
+ * handler run.
+ */
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(proactive_kill_oom_handler, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct mem_cgroup *memcg = oc->memcg;
+	struct task_struct *task;
+	u64 key = 0;
+	s32 *pid_p, pid;
+
+	handler_calls++;
+
+	if (!oc->bpf_declared) {
+		handler_skipped++;
+		return 0;
+	}
+
+	if (memcg)
+		key = BPF_CORE_READ(memcg, css.cgroup, kn, id);
+
+	pid_p = bpf_map_lookup_elem(&target_pids, &key);
+	if (!pid_p) {
+		handler_misses++;
+		return 0;
+	}
+
+	pid = *pid_p;
+	bpf_map_delete_elem(&target_pids, &key);
+
+	task = (pid == 1) ? bpf_task_from_pid(1) : bpf_task_from_vpid(pid);
+	if (!task) {
+		last_kill_ret = -ESRCH;
+		return 1;
+	}
+
+	last_kill_ret = bpf_oom_kill_process(oc, task,
+					     "bpf proactive oom test");
+	bpf_task_release(task);
+	return 1;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops proactive_kill_oom_ops = {
+	.name = "proactive_kill_handler",
+	.handle_out_of_memory = (void *)proactive_kill_oom_handler,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
new file mode 100644
index 000000000000..d3bf7596de21
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOM_PROACTIVE_KILL_H
+#define __TEST_OOM_PROACTIVE_KILL_H
+
+struct proactive_kill_args {
+	__u64 cgroup_id;
+	__u64 flags;
+	__s32 pid;
+	__u32 wait_on_oom_lock;
+};
+
+#endif /* __TEST_OOM_PROACTIVE_KILL_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

