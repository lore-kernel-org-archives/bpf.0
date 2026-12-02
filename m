Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246908;
	b=d4uSB2BMesgoepUQBhmMEbNMK6j5lNbQ4d1t0InFKkeKvFYZOYQkDh1d7zINyoKF+e/D
	 lr2zzr5tdL9T1ufsQjYEwUN4nu/mIxPDVIOVakFY9CnhTCMeSfXY2lejpG1ZTd0traOTK
	 7BX+kn5y8FbKON8ZHNIADVN0l3/DTMmbk9yqaRkh9QwmC0OiBPHV8f/9JTYa8xwl/Sj0T
	 HWjzsdoy5QI7cxza9oU0OAxufTNjUHvUDrwwYrDIm0vBhu2A76L33RQU1tv4SgEGgmbw+
	 qziHKNxLQobXXq651TseVicMYQXpD4Wk1M88qIJfSYgYcsX8KM+MvxWkpQxwstxYkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKmxe4KzVCsEdZiaq8onULOthQHCSzFclX/HDc4Rtx4=;
	b=aGrxHkOGml0gZMxmXUuEVjQqsdwBL1Sy/U5JRtTn79M/4Gdw0MC8Ys+WgkDXU1bsgLBb
	 +8O60EFkrBDoEskhyqTCPj0pnNCrSULAQT4HDcQL3PRYz45BMZCkLTgYfwsW36F7ZFofx
	 XjD4IIghHLuQkjfZAsOfG6qcMikICQydE7LKmEuKfvrfuy4WQKFqsDi6xub0I6KMqyU0x
	 BPfpkKM3gXbJCeuCejR4vbEy2ws1x3A01w2NpTbtT3tPHkAwIhj7cFc9l6QgXyxf6Nb2N
	 ubGadhE6MS79RhisFGkLMW37d9vNfq8yECzcPiUwLOk3htUdQqlGeMP+Ko+Lm5H7WtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umYYC1dA;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24268606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24268606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umYYC1dA
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04fab527eso101968035ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246907; x=1796851707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKmxe4KzVCsEdZiaq8onULOthQHCSzFclX/HDc4Rtx4=;
        b=umYYC1dAqSO7x9R16sapO+FmAb8lF9Gxq2/sGwsDVSGDIudu9yC2ywycvylZslB3B7
         2gDsccKP13SsnDhqmE76RSyAk+49I5xsPd4yzCFetzDGkQIQ5GYq/5DykvXIWON6+DWa
         GWzRxEnDc8gH61JmI/E5vtMtjGECfneDiEUqfctkPDW/Qw74Wyb45UA8nhoDrvWNqKny
         RgIyVD/SrWgAoVwS/ndqe9OD8K3zKIhikAdLn5W4/ZRHrlZmcH5iuwQcnxMCGWkXMr2I
         ildBcQsi6qVwwX1uHYIM3bz04eSuGG/Y4idOEvP1dnjXkTFAceB1HhXExLKstAyyDly0
         8KHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246907; x=1796851707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKmxe4KzVCsEdZiaq8onULOthQHCSzFclX/HDc4Rtx4=;
        b=YB4APuPlJDkZAQUEGmUDYk93j0HQ3zV++tEQorIOkU0mNBmxY0pso/AvMRGEBbKZ08
         96Tn9j4/l9fQs1bgR8cWBoi1EZi3WwG3T0sY5wuHtVsD9sfZkLqN7YytnGODlcUIiEao
         PBmtzNJgvo5fA4bsZTgKzb/pWqkoRFOrL5tvmWvHnyhMHuZwocd480HneYTBa0a0jRkL
         XG6bj709y90fSkuXvH55qHAlXZc1t1ku8+IePvpsarM9PFjGA+aiUy8HFarNBS1CSAo0
         18/fYJUAM7+2rIlul6cbZpnurDecbIAY3wU8WDb6CZF8hXodtVQcyg7lgCfrmf5pVm3M
         eo4A==
X-Gm-Message-State: APuU4Z8p2o/VLX1hWuM1xhq8y5EsnrPYvMZo+mQUf8q7755hTz515oSl
	GgUo/BFy035lBEdvmGSz4QxrmvrW5UdgOdCDWukDmE9ExYsF2ZDqjfWYVk3VAA==
X-Gm-Gg: AZFdTZdmPciCBcaQThNtctcbOyx5eFQWNsF+55MXnMDJgPxcJ8qPd8OpeuOziIEAprw
	+EU3W9GA+ASHHbkcGRMj/Ro7kxIK07zQHgmz+5XwpYJLgBf2TJ9lFim+SZe30cqbwgNBknq6BbA
	H6ctxpBC5N/KGKGom5wXhX9P6SC8DSLO6l2NkKsjawPoemplzOZIpPCSiasabCwgAEZ8zzfSqAz
	ezwW/OFPFSVYL019z8v/qeTG+pw2iyjkD2cRsquDQaVM804x/r5iSD5N+AUMoC7aA2kEYZO5GYT
	wW+4aA/SB4tlk751lOzKnMtSKL1hcjW1ykxkxhv/6RFvdOLoBxuV/WyEUY4mAGAEdvJkKjckR79
	urQV1te25MzYZP+iMLy9tPCIOeGgcqOcvgU3dcnSGSxiYWec4ArQCjbjwtVod8oRBhiX5mRWbHG
	ffhDn3d/kBluNx+uAVLm4dRV4iJwqUY+EY8RhlVAHbfaxOxi+Ng0s4OQQBNmaTD39JEkX+q8U4V
	9gXNcqBsFPVlt2+qMgU+kSR/qxMFx/8CSD75xHj3VMejzmvx2VoJjdOBmkADypn014F5mLVVyTD
	FLnQlLNLMRWHd2Uyy9/9mtn7cXpTjHyvGULZ4KV2f/jF5hitc7bEMc/kznz3MWfHM/8YFz00Ux5
	RItYpql68Ta07zKPNVEPHEHqxeKJFmQMP6ToowxqyTLbeHspHj2ymv5oyVx2ENh7ej3FWg/y90Q
	==
X-Received: by 2002:a17:903:2308:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f03f264db3mr417757975ad.55.1796246907110;
        Wed, 02 Dec 2026 13:28:27 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm195369455ad.39.2026.12.02.13.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 7/7] selftests/bpf: Test programs that share subprogs
Date: Wed,  2 Dec 2026 21:27:43 +0000
Message-ID: <20261202212743.647706-8-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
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

Run entries that call, print, throw and are cancelled. Check that
a function is not shared when it's not valid for one of the entries.
Load entries from a signed light skeleton.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/Makefile.skel     |   2 +-
 .../selftests/bpf/prog_tests/share_subprogs.c | 190 ++++++++++++++
 .../selftests/bpf/progs/share_subprogs.c      | 245 ++++++++++++++++++
 .../bpf/progs/share_subprogs_arena.c          |  41 +++
 .../bpf/progs/share_subprogs_signed.c         |  87 +++++++
 5 files changed, 564 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_signed.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 334342928d01..582a52a34a6f 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -37,7 +37,7 @@ LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
 	test_ringbuf_overwrite.c callx_rodata.c many_progs.c		\
 	struct_ops_vmlinux.c struct_ops_mod.c
 
-LSKELS_SIGNED := fentry_test.c fexit_test.c atomics.c
+LSKELS_SIGNED := fentry_test.c fexit_test.c share_subprogs_signed.c atomics.c
 
 # Generate both light skeleton and libbpf skeleton for these
 LSKELS_EXTRA := test_ksyms_module.c test_ksyms_weak.c kfunc_call_test.c \
diff --git a/tools/testing/selftests/bpf/prog_tests/share_subprogs.c b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
new file mode 100644
index 000000000000..d3382d40a118
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
@@ -0,0 +1,190 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <network_helpers.h>
+#include <linux/pkt_cls.h>
+#include "share_subprogs.skel.h"
+#include "share_subprogs_arena.skel.h"
+#include "share_subprogs_signed.lskel.h"
+
+static int run(int fd)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts, .data_in = &pkt_v4, .data_size_in = sizeof(pkt_v4));
+
+	return bpf_prog_test_run_opts(fd, &opts) ?: opts.retval;
+}
+
+static __u32 owner_of(int fd)
+{
+	struct bpf_prog_info info = {};
+	__u32 len = sizeof(info);
+
+	ASSERT_OK(bpf_prog_get_info_by_fd(fd, &info, &len), "info");
+	return info.owner_prog_id;
+}
+
+static const char *stdout_of(int fd)
+{
+	static char buf[16];
+
+	memset(buf, 0, sizeof(buf));
+	bpf_prog_stream_read(fd, BPF_STREAM_STDOUT, buf, sizeof(buf) - 1, NULL);
+	return buf;
+}
+
+static void test_calls(struct share_subprogs *skel)
+{
+	int first = bpf_program__fd(skel->progs.first);
+	int second = bpf_program__fd(skel->progs.second);
+	struct share_subprogs *tracer;
+	int owner;
+
+	ASSERT_EQ(owner_of(first), owner_of(second), "one owner");
+	owner = bpf_prog_get_fd_by_id(owner_of(first));
+	if (ASSERT_OK_FD(owner, "owner")) {
+		ASSERT_EQ(run(owner), -EINVAL, "run of the owner");
+		close(owner);
+	}
+
+	tracer = share_subprogs__open();
+	if (!ASSERT_OK_PTR(tracer, "open"))
+		return;
+	bpf_program__set_autoload(tracer->progs.tracer, true);
+	bpf_program__set_attach_target(tracer->progs.tracer, second, "add_up");
+	if (!ASSERT_OK(share_subprogs__load(tracer), "load"))
+		goto out;
+	tracer->links.tracer = bpf_program__attach(tracer->progs.tracer);
+	ASSERT_EQ(run(first), 4, "first");
+	ASSERT_EQ(run(second), 32, "second");
+	ASSERT_EQ(run(bpf_program__fd(skel->progs.third)), 5, "third");
+	ASSERT_EQ(tracer->bss->traced, 2, "traced");
+	ASSERT_STREQ(stdout_of(first), "1", "stream of first");
+	ASSERT_STREQ(stdout_of(second), "10", "stream of second");
+out:
+	share_subprogs__destroy(tracer);
+}
+
+static void test_cancel(struct share_subprogs *skel)
+{
+	int refs = run(bpf_program__fd(skel->progs.refs));
+
+	ASSERT_NEQ(owner_of(bpf_program__fd(skel->progs.keeps)), 0, "shared");
+	ASSERT_EQ(run(bpf_program__fd(skel->progs.keeps)), TC_ACT_SHOT, "keeps");
+	ASSERT_EQ(run(bpf_program__fd(skel->progs.gives)), TC_ACT_SHOT, "gives");
+	ASSERT_EQ(run(bpf_program__fd(skel->progs.refs)), refs, "refs");
+}
+
+static void test_arena(void)
+{
+	struct share_subprogs_arena *skel = share_subprogs_arena__open_and_load();
+
+	if (ASSERT_OK_PTR(skel, "load"))
+		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.arena_1)), 0, "copies");
+	share_subprogs_arena__destroy(skel);
+}
+
+static void test_value(void)
+{
+	struct share_subprogs *skel = share_subprogs__open();
+	struct bpf_insn *insns = NULL;
+	__u32 cnt;
+	int fd;
+
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	bpf_map__set_autocreate(skel->maps.value, true);
+	bpf_map__set_autocreate(skel->maps.thrown, true);
+	if (!ASSERT_OK(share_subprogs__load(skel), "load"))
+		goto out;
+	ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.thrown_1)), 0, "copies");
+	fd = bpf_program__fd(skel->progs.value_2);
+	ASSERT_NEQ(owner_of(fd), 0, "shared");
+	/* the landing pad is 'r0 = 1; exit' */
+	if (ASSERT_OK(get_xlated_program(fd, &insns, &cnt), "xlated"))
+		ASSERT_EQ(insns[cnt - 2].imm, 1, "value");
+	free(insns);
+out:
+	share_subprogs__destroy(skel);
+}
+
+static int run_tp(int fd)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+
+	return bpf_prog_test_run_opts(fd, &opts) ?: opts.retval;
+}
+
+static void test_signed(void)
+{
+	struct share_subprogs_signed_lskel *skel = share_subprogs_signed_lskel__open();
+
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	skel->keyring_id = KEY_SPEC_SESSION_KEYRING;
+	if (!ASSERT_OK(share_subprogs_signed_lskel__load(skel), "load"))
+		goto out;
+	ASSERT_NEQ(owner_of(skel->progs.test_2.prog_fd), 0, "struct_ops");
+	ASSERT_GT(share_subprogs_signed_lskel__ops__attach(skel), 0, "attach");
+	ASSERT_EQ(skel->bss->sum, 18, "sum");
+	ASSERT_NEQ(owner_of(skel->progs.tp_2.prog_fd), 0, "raw_tp");
+	ASSERT_EQ(run_tp(skel->progs.tp_2.prog_fd), run_tp(skel->progs.tp_alone.prog_fd), "count");
+	ASSERT_EQ(owner_of(skel->progs.invalid_together.prog_fd), 0, "copies");
+out:
+	share_subprogs_signed_lskel__destroy(skel);
+}
+
+static void test_pair(const char *name)
+{
+	struct share_subprogs *skel = share_subprogs__open();
+
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	bpf_map__set_autocreate(bpf_object__find_map_by_name(skel->obj, name), true);
+	ASSERT_ERR(share_subprogs__load(skel), "load");
+	share_subprogs__destroy(skel);
+}
+
+void serial_test_share_subprogs(void)
+{
+	static const char * const pairs[] = {
+		"helper", "kfunc", "context", "cookie", "sleep", "rcu",
+	};
+	struct share_subprogs *skel;
+	int i, fd;
+
+	skel = share_subprogs__open_and_load();
+	if (skel ? skel->kconfig->CONFIG_UNWINDER_FRAME_POINTER : errno == ENOTSUPP) {
+		share_subprogs__destroy(skel);
+		test__skip();
+		return;
+	}
+	if (!ASSERT_OK_PTR(skel, "load"))
+		return;
+	if (test__start_subtest("calls"))
+		test_calls(skel);
+	if (test__start_subtest("cancel"))
+		test_cancel(skel);
+	if (test__start_subtest("may_goto"))
+		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.may_goto_1)), 0, "copies");
+	if (test__start_subtest("global"))
+		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.global_1)), 0, "copies");
+	if (test__start_subtest("stuck"))
+		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.stuck_1)), 0, "copies");
+	if (test__start_subtest("arena"))
+		test_arena();
+	if (test__start_subtest("value"))
+		test_value();
+
+	fd = dup(bpf_program__fd(skel->progs.second));
+	share_subprogs__destroy(skel);
+	if (test__start_subtest("last_entry")) {
+		kern_sync_rcu();
+		ASSERT_EQ(run(fd), 32, "run");
+	}
+	close(fd);
+
+	if (test__start_subtest("signed"))
+		test_signed();
+	for (i = 0; i < ARRAY_SIZE(pairs); i++)
+		if (test__start_subtest(pairs[i]))
+			test_pair(pairs[i]);
+}
diff --git a/tools/testing/selftests/bpf/progs/share_subprogs.c b/tools/testing/selftests/bpf/progs/share_subprogs.c
new file mode 100644
index 000000000000..7382b9499370
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/share_subprogs.c
@@ -0,0 +1,245 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "bpf_tracing_net.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_experimental.h"
+#include "../test_kmods/bpf_testmod.h"
+
+char _license[] SEC("license") = "GPL";
+
+extern bool CONFIG_UNWINDER_FRAME_POINTER __kconfig __weak;
+int zero, traced;
+
+static __noinline int inc(int x)
+{
+	return x + 1;
+}
+
+__noinline int add_up(int x, int y)
+{
+	bpf_stream_printk(BPF_STDOUT, "%d", x);
+	return inc(x) + y;
+}
+
+__noinline int throws(int x)
+{
+	if (x)
+		bpf_throw(5);
+	return 0;
+}
+
+SEC("tc")
+int first(struct __sk_buff *skb)
+{
+	return add_up(1, 2);
+}
+
+SEC("tc")
+int second(struct __sk_buff *skb)
+{
+	return inc(zero) + add_up(10, 20);
+}
+
+SEC("tc")
+int third(struct __sk_buff *skb)
+{
+	return throws(inc(CONFIG_UNWINDER_FRAME_POINTER));
+}
+
+#define TC(name, expr) SEC("tc") int name(struct __sk_buff *skb) { return expr; }
+#define DOWN(name, to)						\
+	static __noinline __u64 name(__u64 n)				\
+	{								\
+		while (n > to) {					\
+			n--;						\
+			barrier_var(n);					\
+		}							\
+		return n;						\
+	}
+
+__u64 big = -1, buf[8];
+
+/* may_goto_1 is checked twice for spin(), the second time without may_goto in down1() */
+DOWN(down1, 1)
+
+__noinline int spin(void)
+{
+	while (*(volatile __u64 *)&big == 1)
+		;
+	return 0;
+}
+
+TC(may_goto_1, spin() + down1(skb->len & 0xffff))
+TC(may_goto_2, down1(big))
+
+/* The call in global_1 has no landing pad */
+DOWN(down2, 2)
+
+__noinline int bounded(int n)
+{
+	return down2(n & 0xffff);
+}
+
+TC(global_1, bounded(skb->len))
+TC(global_2, down2(big))
+
+/* may_goto jumps below a comparator that cannot be cancelled. It's out of bounds for stuck_1. */
+struct tree_node {
+	struct bpf_rb_node rb;
+	struct task_struct __kptr *task;
+};
+
+struct bpf_spin_lock lock SEC(".data.tree") __hidden;
+struct bpf_rb_root root SEC(".data.tree") __hidden __contains(tree_node, rb);
+
+static __noinline __u64 idx(void)
+{
+	while (can_loop)
+		if (*(volatile __u64 *)&big == 1)
+			return 1;
+	return 1 << 24;
+}
+
+static bool less(struct bpf_rb_node *a, const struct bpf_rb_node *b)
+{
+	return idx() < zero;
+}
+
+TC(stuck_1, buf[idx()])
+
+SEC("tc")
+int stuck_2(struct __sk_buff *skb)
+{
+	struct tree_node *n = bpf_obj_new(typeof(*n));
+
+	if (!n)
+		return 0;
+	bpf_spin_lock(&lock);
+	bpf_rbtree_add(&root, &n->rb, less);
+	bpf_spin_unlock(&lock);
+	return 0;
+}
+
+/* One landing pad in put() is right for both */
+static __noinline int put(struct task_struct *task, int release)
+{
+	struct task_struct *own = release ? NULL : bpf_task_acquire(task);
+
+	while (*(volatile __u64 *)&big)
+		;
+	if (own)
+		bpf_task_release(own);
+	if (release)
+		bpf_task_release(task);
+	return 0;
+}
+
+SEC("tc")
+int keeps(struct __sk_buff *skb)
+{
+	struct task_struct *task = bpf_task_from_pid(1);
+
+	if (!task)
+		return 0;
+	put(task, 0);
+	bpf_task_release(task);
+	return 0;
+}
+
+SEC("tc")
+int gives(struct __sk_buff *skb)
+{
+	struct task_struct *task = bpf_task_from_pid(1);
+
+	return task ? put(task, 1) : 0;
+}
+
+SEC("tc")
+int refs(struct __sk_buff *skb)
+{
+	struct task_struct *task = bpf_task_from_pid(1);
+	int cnt;
+
+	if (!task)
+		return 0;
+	cnt = task->rcu_users.refs.counter;
+	bpf_task_release(task);
+	return cnt;
+}
+
+SEC("?fentry")
+int BPF_PROG(tracer)
+{
+	traced++;
+	return 0;
+}
+
+/* The shared function is valid for one member, and not for the other one */
+#define PAIR(test, s, ops, member1, member2, func, arg)			\
+	SEC("?struct_ops" s) long test##_1(__u64 *ctx)				\
+	{									\
+		func(arg);							\
+		return 0;							\
+	}									\
+	SEC("?struct_ops") long test##_2(__u64 *ctx)				\
+	{									\
+		func(arg);							\
+		return 0;							\
+	}									\
+	SEC("?.struct_ops") struct ops test = {					\
+		.member1 = (void *)test##_1,					\
+		.member2 = (void *)test##_2,					\
+	}
+
+__noinline int set_opt(struct sock *sk __arg_trusted)
+{
+	int one = 1;
+
+	return bpf_setsockopt(sk, SOL_TCP, TCP_NODELAY, &one, sizeof(one));
+}
+
+void bpf_qdisc_watchdog_schedule(struct Qdisc *sch, u64 expire, u64 delta_ns) __ksym;
+
+__noinline int watchdog(struct Qdisc *sch __arg_trusted)
+{
+	bpf_qdisc_watchdog_schedule(sch, 0, 0);
+	return 0;
+}
+
+__noinline int pid(__u64 *ctx __arg_ctx)
+{
+	struct task_struct *task = (void *)ctx[1];
+
+	return traced = task ? task->pid : 0;
+}
+
+static __noinline int sleeps(int *p)
+{
+	return bpf_copy_from_user(p, sizeof(*p), NULL);
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_DEVMAP);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, int);
+} devmap SEC(".maps");
+
+static __noinline int lookup(int *key)
+{
+	bpf_rcu_read_lock();
+	traced = !bpf_map_lookup_elem(&devmap, key);
+	bpf_rcu_read_unlock();
+	return 0;
+}
+
+PAIR(sleep, ".s", bpf_testmod_ops3, test_2, test_1, sleeps, &traced);
+PAIR(rcu, ".s", bpf_testmod_ops3, test_2, test_1, lookup, &zero);
+PAIR(helper, "", tcp_congestion_ops, init, release, set_opt, (void *)ctx[0]);
+PAIR(kfunc, "", Qdisc_ops, dequeue, reset, watchdog, (void *)ctx[0]);
+PAIR(context, "", bpf_testmod_ops, test_maybe_null, test_2, pid, ctx);
+PAIR(cookie, "", Qdisc_ops, reset, dequeue, throws, zero);
+
+/* They return 2 and 1 when they are cancelled. What throws() leaves with is passed on. */
+PAIR(value, "", tcp_congestion_ops, ssthresh, undo_cwnd, down1, big);
+PAIR(thrown, "", tcp_congestion_ops, ssthresh, undo_cwnd, throws, zero);
diff --git a/tools/testing/selftests/bpf/progs/share_subprogs_arena.c b/tools/testing/selftests/bpf/progs/share_subprogs_arena.c
new file mode 100644
index 000000000000..88917e438dde
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/share_subprogs_arena.c
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_experimental.h"
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1);
+} arena SEC(".maps");
+
+/* Only arena_2 has something to release when the load faults */
+static __noinline int peek(int locks)
+{
+	int *p = NULL, v;
+
+	asm volatile ("" :: "r"(&arena));
+	bpf_addr_space_cast(p, 0, 1);
+	if (locks)
+		bpf_rcu_read_lock();
+	barrier_var(locks);
+	v = *(volatile int *)p;
+	barrier_var(locks);
+	if (locks)
+		bpf_rcu_read_unlock();
+	return v;
+}
+
+SEC("tc")
+int arena_1(struct __sk_buff *skb)
+{
+	return peek(0);
+}
+
+SEC("tc")
+int arena_2(struct __sk_buff *skb)
+{
+	return peek(1);
+}
diff --git a/tools/testing/selftests/bpf/progs/share_subprogs_signed.c b/tools/testing/selftests/bpf/progs/share_subprogs_signed.c
new file mode 100644
index 000000000000..caf630c57cff
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/share_subprogs_signed.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_experimental.h"
+#include "../test_kmods/bpf_testmod.h"
+
+char _license[] SEC("license") = "GPL";
+
+int sum;
+
+static __noinline int add_up(int x)
+{
+	bpf_rcu_read_lock();
+	sum += x;
+	bpf_rcu_read_unlock();
+	return 0;
+}
+
+SEC("struct_ops")
+int BPF_PROG(test_1)
+{
+	return add_up(1);
+}
+
+SEC("struct_ops")
+void BPF_PROG(test_2, int a, int b)
+{
+	add_up(a + b);
+}
+
+/* The kernel has the members in another order */
+struct bpf_testmod_ops___local {
+	int data;
+	void (*test_2)(int a, int b);
+	int (*test_1)(void);
+};
+
+SEC(".struct_ops.link")
+struct bpf_testmod_ops___local ops = {
+	.data = 13,
+	.test_2 = (void *)test_2,
+	.test_1 = (void *)test_1,
+};
+
+/* A program that asks for the cpu runs with preemption disabled */
+#define preempt_count() (bpf_get_smp_processor_id(), get_preempt_count() & 0xff)
+
+static __noinline int count(void)
+{
+	return preempt_count();
+}
+
+SEC("raw_tp/sys_enter")
+int tp_1(void *ctx)
+{
+	return count();
+}
+
+SEC("raw_tp/sys_enter")
+int tp_2(void *ctx)
+{
+	return count();
+}
+
+SEC("raw_tp/sys_enter")
+int tp_alone(void *ctx)
+{
+	return preempt_count();
+}
+
+static __noinline __u32 tstamp_type(struct __sk_buff *skb)
+{
+	return skb->tstamp_type;
+}
+
+SEC("tc")
+int valid_alone(struct __sk_buff *skb)
+{
+	return tstamp_type(skb);
+}
+
+SEC("tc")
+int invalid_together(struct __sk_buff *skb)
+{
+	return tstamp_type(skb);
+}
-- 
2.55.0

