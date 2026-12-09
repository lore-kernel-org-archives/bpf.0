Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857121;
	b=sZluU9yR8CHXb+E/71jA92dsm38djsc0LF8FlOrp9lvu0gvYs9BriJR0vnanpSDuHtUF
	 sVOMnaVpCJ+7zp7H1q12mR/xtQOvY/Uu9iQfB5ma3qgEOkYEAxZIeRMN8oSfFv5hdyk/J
	 b61cksluM51mAvWjg40awZ0oNVD2i734xdqO5Vc9JHOLTqlC7KAB9nbTuTY6iyN9orrHs
	 RSZ0j6Cpe92XxmPi62i4/rO9+MOJoMzowve9In6aoug+8/ObdrtVOYtK/G57oYMpfLNt1
	 FCHXKj6ESm3/XACEyf64W6NvqxtcWndIPltEpYDXqfKgxgXWGcxXnnb8fc2MWGJaXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OlcIAYcQrJ5vAlZ79qkmyOdswiGEvA4SvXtgpgbrL7g=;
	b=OlpQN+FE8YDgblG9Fdk9se5wBHYPIiHM6xBNVEtldRI13sPKi0Swp6JwA5LFTG9sw/Kz
	 ffQpBj6Pv+DP6XE2mqYWy1CDcDn0kqACSjnp6Bwk/iPTdYyg7d4yPYGY3YF9pGaUamVkM
	 Pf7C3avBsgu5nwm3o3ktnG854CDGpzA7ftjEI/qN3a1aAKjqj+jnsCAIfuTaJomXu52pp
	 p/hRYy8qXAhNDwMAAWdR8maKpNCKQjvMYQesPrOuzUMtqLjKj+RQFAfKnYp/h3MEhXFJj
	 srrzTZLIoVtT4BAx70fpDaqUyATIGsCya9bMhRM6KKiTRnHyPFi2hMKyM86F9uIUs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guPp00Vo;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D692606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D692606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guPp00Vo
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso689974a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857121; x=1797461921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlcIAYcQrJ5vAlZ79qkmyOdswiGEvA4SvXtgpgbrL7g=;
        b=guPp00VowHBa8Hb3EuwKLLxXKMvLCHFjRHAm95CdNWCJTKMOTDAU0QwXvFkOAwi6Ny
         Km4ajOXcX0jkA4MIkEp0MtjZjDn5c43O8bu9xGB0tZriyI82Rt623s+X1kmlIW+aZlYK
         MjvfIn39Jm0RhyC/IJjhGSg5hkqX3dOhdzTpEJJ9fHfzeoFf1drBl5PO8DMlgfs0zryI
         ChehDqJnRtiGWc1CGgz9ZXqYyN2IcrJUh34Nw/PIzuidrT98sP5g6dbtY11V8RnXMFii
         UwCbo/ZlYbvk8wnKT//O79kOUkn+ajBjMN0t63x+k9Y1rcZXOuRs+dCzf0d9N5oeH+ik
         V1EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857121; x=1797461921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlcIAYcQrJ5vAlZ79qkmyOdswiGEvA4SvXtgpgbrL7g=;
        b=Z/1FDUJXVTLLpsBpjP9dpt3Pxh6cd0/YJRC5MjOcesEiIQSsumDp3s2flc7HMxzffr
         aYsVpUNWYuO3DBpHkwY+fwvRmlHDnHym66Z7B5aVxhcA92Po11sdAaA2dzwjbIPPJ+6T
         9LS7o8fC6X30kxYsU5QaxqHn4fiZOvV4V7Cr0HOucvgxdLxWvSxc3AA5dykz4nqsvpyS
         tUHo3ZP/eySdhmN9eRyL9J0R3FX/AX1JTqVAJNoSIwD4ke3v0la3gQ+6uxbCsG5wH+F1
         pSIWapAODTrk/MqN3Az98SuQL/VZjZwQvCOiab/TcXUT53/hvVPB1G2Wyg1HN3KmEc2Q
         qFmQ==
X-Gm-Message-State: AB4q+uG9mWj+dWeuiyz0+pK8UZkpBNTLsKYR9Rxvp7saOAJuISg+/d7Y
	PG39NvJlJVXIV/Ep4/7SgplR/qAYwsLL0mqSbkTe4COzyybCI5QWEjkjkXHq4w==
X-Gm-Gg: AZFdTZehnnqF9Ilzus7/AtFGjYLbZOulxEwgHs8iTdExt3czDFEj/vPqNgmwqo1iTbw
	8syHMgaNtadhF2DCCxWfxWO0quI977te7p10QTh+Of8wzfHPTw18iOXMaQEMNua7+CAM/UBYJmN
	xlpyIvrN5BBMsuYvhDupQttd5OzV3bj3VPsP4f4IrQ5tZzkKa/BT0p63pa4A+VywDvnxqjRrxWJ
	Kk9Nb8ac6andwt35rCgm5XP3RjyqJvjsPvmgBHzzP3Sdz3Tki8sfd2wVqND1p3QlQh54OnONCM7
	tRj4b1RMa+79b4Wltn0n80WPM43jIa0dDVoGqgLY2q2pwFfjJ6sWnmgYUqw76HliW6LcVOhePON
	TQ5SLj2Xpz1Qwoq35OmfXKSWLpYCFOE2ujH0rblJwesBmu/EB7Ai4ghXfxQkpuMbk9C7AA66Mf1
	xVe2pSTG4VNzsLJhbuSJVfl305Rc9WwCL365S9R9LAaAYjjHQNQW/vgqH6+0O6SXkJK35exBCNJ
	HmUlsMf/kdgQxldhY0QMRIUneCDNwvTmwGDKA0hG7qq8bbbQQiDoR1P4oOdUghz4I8ZfNABmop1
	e1KqHwF2MlmdPVcmGieqU7G7/RFVSqxZYqhPV4JnRacE95E27fCVOhuZnIET0tFr1WUmoXLURrp
	x+pxKfEpwSnDohOqzyrfpiDzl5Q6HwI7kfi6LqlwlUdE84pKFpJYwt69J+55hiJSrivgMO6YX9Q
	==
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr4300758a91.32.1796857120381;
        Wed, 09 Dec 2026 14:58:40 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm299822a91.0.2026.12.09.14.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:40 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 5/5] selftests/bpf: Test struct_ops programs that are called directly
Date: Wed,  9 Dec 2026 22:58:07 +0000
Message-ID: <20261209225807.3515667-6-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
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
 .../selftests/bpf/test_kmods/bpf_testmod.c    | 73 +++++++++++++++++++
 .../selftests/bpf/test_kmods/bpf_testmod.h    |  6 ++
 5 files changed, 174 insertions(+)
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
index 86d25638a727..7815dcc22576 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -2253,6 +2253,78 @@ struct bpf_struct_ops bpf_testmod_ops3 = {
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
+	if (!ops->args || !ops->sleep)
+		return -EINVAL;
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
@@ -2647,6 +2719,7 @@ static int bpf_testmod_init(void)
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
