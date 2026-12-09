Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791365;
	b=FL21qGyTfHxonctMdXBQiCJSd4TD6jbwGGvQafu4yoIts+5tjaIFJVaoOvkG7Rp81Wkc
	 eXToQ4RDzg21xJi5Tkcv9wGQk+88ZbbRFqGKWxDYsaNL7WczOmg3FxF1Ep0dKJE40Gk8g
	 pqSHB5M1s9dOtL0lIyyK3vS5+9sPF5WufoHN481JDalaBmon/YWD4Ny+jLsolwUeFZ3uZ
	 p4VIWRP0bW2U9AuGOwbibEMZDLQkc1hkQcZ12S75slQKigC6oIloTdZHZDJAGTqiv7hKG
	 13kxLaOXFLNyCZSmq0DleIkSVqWJ8jP5rNw4cUCBa6XT5c3JnhBMx04+jFa140XrUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tp+22QyeBfy2LEaUM6169Sv6wcowZIRb8uzNzuMYzl8=;
	b=KdJn9WhYVtkyUs+HEGEKyD0PQKn7RHkIKf6OVHZKUgSMeb/ZplrVkDYMQeoemFYab7yS
	 hXsmBkkj8dCBApr20LAvJ134iYz3hkdNQNPa4EZliK5Y/lmvl+aY9oegpW6fHySp1g2sW
	 aRYdOgfDk7NuTnO+CZcTx7MaHEsOH5aowWv2e8r1CXymqOkoqC0nLfIIW9G1EB4fQuKKW
	 bQVzKGye2aQ19QKq8t4iKn84/3qAbF2iLnk6vffh8AYoFtL4HUzUKpDzRENYMWh2x8Tat
	 cFUwiuw78GGXeL9mVsUgM6j3r26saUk1eYtj90T2e0qJUR4fda8j89IW1I9tyqKe2oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAdssYVW;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07305606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07305606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAdssYVW
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so293999b3a.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791364; x=1797396164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp+22QyeBfy2LEaUM6169Sv6wcowZIRb8uzNzuMYzl8=;
        b=KAdssYVWfFkn9dxzzZmucSzr2m0cDI63PEGS+8adAaJSWYz4jS/9c4Nzu5eVdmG1cP
         PDdb1gIhhN7k1uhPfLD6YtzxOaR75xV+JRA3th5wFughfC33Z0iXMXcwfkqitM2wSzl8
         5W2g4Z6/Ls7RT5X0+2d8eu0VJQPKDnaZA+FZk8OXvc1IDc5Kgv59fCFrXVFfowsw/TXs
         rbLlsMwNnangm/JFvn7uaITBU/fB08xczB+m+lUc6mXkNfKa29RIWnR0mLaetVZbntr1
         sB7RuzorfnfbSwFTD3Ps5Vg1v021n4H/CIZuI/WCNbI3Ao+gYRhsejryHo+ZXKMx0N2I
         WMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791364; x=1797396164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp+22QyeBfy2LEaUM6169Sv6wcowZIRb8uzNzuMYzl8=;
        b=2m8WsJLJstpDfQOqi9nbbJffaAUW3IFApUUvqTXpWjaglAXh/3TUmItYI4e6XfY2eg
         lYT7jJM6dgg7QZeYeTI3SThAxHK4V2wuQmopVYmf8A4TqxD7An5TTMCi8A505Ipwfiwx
         LZC4bUmthUUlIr42QMBpBXjs/sb1B+3mvIe9r+2jHNMPaOmHYPQ0yyhos0bT/D82jw+H
         uh4tKyBcEWCO6V0y8HJepUm5gpZndw0sp7r0h4pDXbXhTpod0UXunPCCDzZwoqOg4OQL
         z56VEeZnkDARTp4e9jbkWPGoUrOnGr6xzXIInwX3i9XgHkc0UhxN/ASiizOOjdxKEQA0
         t4og==
X-Gm-Message-State: AB4q+uE6blmGLGZX+THlBeQTa4cbqNM1FK7ljWNlm3HR3479FWOlNDQS
	+7eZyhHHqlpOt5MPjoVfmFk8CHXsRMTbldUWWgGFXupIIPB8v3nS/9Q6y9wD/A==
X-Gm-Gg: AZFdTZdAuuNJo/E1ZMeXxWNnNqdxNjPOTGtIapgf/1d6IPzlivGYQOZoZuFavbbI++U
	uderwqJ/ScsOVaA/bMz4ygfCuRgGy2X8+d5AosIJEgMR9wh4+jsAcLXnDKKZWY4oMZ46wO1boxa
	nkAOBJTimkh3PaVLN/0f9FgEGYvzqCOyfZ/HVMGTvrMY5NckRGEg5ncDebq1xRqwdMQseug6goc
	qjOWmZ0pjuk9ajv8h4dpC2UaKpkVfaJARTZjTNPuHVYGwGdYQlORy8j7gDL6kglTIPEwezGdY1U
	lQkiqv0lttDiHzAecBPne/anPLsy7Qhk5OMCuqO1aeQ1Q+J8Z+XNFelm4i2YMn5SHjq6lwvF8VE
	atkEdFnECeEaTNeDkeXQ5w5BGK8Wb7NXpFdd2kstg5srtU6uxd9GUsKSDXWy+2ewdP+FtKnwnKz
	mJOHhOihLSXi+E6rhv0C/vvJ/9qbZiH5h/PAjTApgdzta0mKMEZ2IcSjWj+ivmj45RqO/AVy52A
	KwHwmPenQhSvE/8mZ+vIAagO/raf5/rypcyP0yEyV9JZH+53HwvmGRJGIjS0Qd1gpRkXzXA1l76
	+HXq5T6AtjIzPV8GTBzxzdt1zessVHMEZVJFTOqhKcaux/M4DHVpRrvl/nrsF3e6s5wW2gPkCCb
	1aT6tQU99C8SAWYEGSJURKqKvg5agsoOxVFPnT2bmUWpu1qmcIWLHBpPMInJM0HH8kcPe+cCJBE
	/shT/ZvhVHYz5Xoje7grY=
X-Received: by 2002:a05:6a00:1397:b0:8b6:12fd:7286 with SMTP id d2e1a72fcca58-8e5004a08f0mr1949817b3a.58.1796791363951;
        Tue, 08 Dec 2026 20:42:43 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc27ed65sm826677b3a.37.2026.12.08.20.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:43 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 5/5] selftests/bpf: Test struct_ops programs that are called directly
Date: Wed,  9 Dec 2026 04:42:12 +0000
Message-ID: <20261209044212.1251242-6-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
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

Check arguments in registers and on the stack, the return value, run_ctx
and statistics. Without CFI narrow arguments come with garbage above them.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../bpf/prog_tests/struct_ops_direct.c        | 38 ++++++++++
 .../selftests/bpf/progs/struct_ops_direct.c   | 38 ++++++++++
 .../bpf/progs/struct_ops_direct_fail.c        | 19 +++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    | 71 +++++++++++++++++++
 .../selftests/bpf/test_kmods/bpf_testmod.h    |  6 ++
 5 files changed, 172 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c

diff --git a/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c b/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
new file mode 100644
index 000000000000..97106a477889
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "struct_ops_direct.skel.h"
+#include "struct_ops_direct_fail.skel.h"
+
+static u64 run_cnt(const struct bpf_program *prog)
+{
+	struct bpf_prog_info info = {};
+	u32 len = sizeof(info);
+
+	ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(prog), &info, &len), "prog_info");
+	return info.run_cnt;
+}
+
+void test_struct_ops_direct(void)
+{
+	struct struct_ops_direct *skel;
+	int stats_fd;
+
+#if !defined(__x86_64__) && !defined(__aarch64__)
+	test__skip();
+	return;
+#endif
+	RUN_TESTS(struct_ops_direct_fail);
+
+	skel = struct_ops_direct__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	stats_fd = bpf_enable_stats(BPF_STATS_RUN_TIME);
+	ASSERT_OK_FD(stats_fd, "enable_stats");
+	/* This runs the programs */
+	ASSERT_OK(struct_ops_direct__attach(skel), "attach");
+	ASSERT_EQ(skel->bss->args_ok, 2, "args_ok");
+	ASSERT_EQ(run_cnt(skel->progs.args), 2, "run_cnt");
+	ASSERT_EQ(run_cnt(skel->progs.sleep), 1, "run_cnt of sleepable");
+	close(stats_fd);
+	struct_ops_direct__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_direct.c b/tools/testing/selftests/bpf/progs/struct_ops_direct.c
new file mode 100644
index 000000000000..e017dab19d78
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_direct.c
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include "../test_kmods/bpf_testmod.h"
+#include "../test_kmods/bpf_testmod_kfunc.h"
+
+char _license[] SEC("license") = "GPL";
+
+int args_ok;
+
+SEC("struct_ops")
+#ifdef __BPF_FEATURE_STACK_ARGUMENT
+bool args(struct task_struct *task, u8 a, s8 b, u16 c, int x, s16 d, u64 e, u8 f, s8 g)
+{
+	if (d != (s16)0x8004 || e != 5 || f != 0x86 || g != (s8)0x87)
+		return false;
+#else
+bool args(struct task_struct *task, u8 a, s8 b, u16 c, int x)
+{
+#endif
+	if (task && task->pid == (u32)bpf_get_current_pid_tgid() && task->bpf_ctx &&
+	    a == 0x81 && b == (s8)0x82 && c == 0x8003)
+		args_ok++;
+	return x & 1;	/* clang returns x */
+}
+
+SEC("struct_ops.s")
+int sleep(void)
+{
+	bpf_kfunc_call_test_sleepable();
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct bpf_testmod_direct_ops ops = {
+	.args = (void *)args,	/* not all clangs support nine arguments */
+	.sleep = sleep,
+};
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c b/tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c
new file mode 100644
index 000000000000..fcc4d30614a7
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include "../test_kmods/bpf_testmod.h"
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops")
+__failure __msg("R1 invalid mem access 'trusted_ptr_or_null_'")
+bool no_null_check(struct task_struct *task)
+{
+	return task->pid;
+}
+
+SEC(".struct_ops.link")
+struct bpf_testmod_direct_ops ops = {
+	.args = (void *)no_null_check,
+};
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 86d25638a727..111cb2725a06 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -2253,6 +2253,76 @@ struct bpf_struct_ops bpf_testmod_ops3 = {
 	.owner = THIS_MODULE,
 };
 
+static bool direct_ops__args(struct task_struct *task__nullable, u8 a, s8 b, u16 c, int x,
+			     s16 d, u64 e, u8 f, s8 g)
+{
+	return false;
+}
+
+static int direct_ops__sleep(void)
+{
+	return 0;
+}
+
+static struct bpf_testmod_direct_ops __bpf_testmod_direct_ops = {
+	.args = direct_ops__args,
+	.sleep = direct_ops__sleep,
+};
+
+static int direct_ops_check_member(const struct btf_type *t, const struct btf_member *member,
+				   const struct bpf_prog *prog)
+{
+	bool sleep = member->offset == offsetof(struct bpf_testmod_direct_ops, sleep) * 8;
+
+	return prog->sleepable == sleep ? 0 : -EINVAL;
+}
+
+/* C code can leave garbage above narrow arguments. CFI wants the exact type. */
+#ifdef CONFIG_CFI
+typedef typeof_member(struct bpf_testmod_direct_ops, args) direct_args_t;
+#else
+typedef bool (*direct_args_t)(void *, u64, u64, u64, int, u64, u64, u64, u64);
+#endif
+
+static int direct_ops_reg(void *kdata, struct bpf_link *link)
+{
+	struct bpf_testmod_direct_ops *ops = kdata;
+	direct_args_t args = (void *)ops->args;
+	u64 start, junk = 0xabababababab0000;
+	struct bpf_run_ctx ctx;
+	int x, err = 0;
+	bool odd;
+
+	OPTIMIZER_HIDE_VAR(junk);
+	for (x = 2; x <= 3; x++) {
+		rcu_read_lock_dont_migrate();
+		start = bpf_struct_ops_enter(&ctx);
+		odd = args(current, junk | 0xcd81, junk | 0xcd82, junk | 0x8003, x,
+			   junk | 0x8004, 5, junk | 0xcd86, junk | 0xcd87);
+		bpf_struct_ops_exit(args, start, &ctx);
+		rcu_read_unlock_migrate();
+		if (odd != (x == 3) || has_current_bpf_ctx())
+			err = -EINVAL;
+	}
+	start = bpf_struct_ops_enter_sleepable(&ctx);
+	ops->sleep();
+	bpf_struct_ops_exit_sleepable(ops->sleep, start, &ctx);
+	return err;
+}
+
+static struct bpf_struct_ops bpf_testmod_direct_ops = {
+	.verifier_ops = &bpf_testmod_verifier_ops,
+	.init = bpf_testmod_ops_init,
+	.init_member = bpf_testmod_ops_init_member,
+	.check_member = direct_ops_check_member,
+	.reg = direct_ops_reg,
+	.unreg = bpf_dummy_unreg,
+	.direct_call = true,
+	.cfi_stubs = &__bpf_testmod_direct_ops,
+	.name = "bpf_testmod_direct_ops",
+	.owner = THIS_MODULE,
+};
+
 static int bpf_test_mod_st_ops__test_prologue(struct st_ops_args *args)
 {
 	return 0;
@@ -2647,6 +2717,7 @@ static int bpf_testmod_init(void)
 	ret = ret ?: register_bpf_struct_ops(&bpf_bpf_testmod_ops, bpf_testmod_ops);
 	ret = ret ?: register_bpf_struct_ops(&bpf_testmod_ops2, bpf_testmod_ops2);
 	ret = ret ?: register_bpf_struct_ops(&bpf_testmod_ops3, bpf_testmod_ops3);
+	ret = ret ?: register_bpf_struct_ops(&bpf_testmod_direct_ops, bpf_testmod_direct_ops);
 	ret = ret ?: register_bpf_struct_ops(&testmod_st_ops, bpf_testmod_st_ops);
 	ret = ret ?: register_bpf_struct_ops(&testmod_multi_st_ops, bpf_testmod_multi_st_ops);
 	ret = ret ?: register_btf_id_dtor_kfuncs(bpf_testmod_dtors,
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
index aef780261ef4..bbf95e38c35f 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
@@ -112,6 +112,12 @@ struct bpf_testmod_ops2 {
 	int (*test_1)(void);
 };
 
+/* Called without trampolines */
+struct bpf_testmod_direct_ops {
+	bool (*args)(struct task_struct *task, u8 a, s8 b, u16 c, int x, s16 d, u64 e, u8 f, s8 g);
+	int (*sleep)(void);
+};
+
 /* 16 bytes, so it takes two argument slots when passed by value */
 struct bpf_testmod_arena_pair {
 	u64 a;
