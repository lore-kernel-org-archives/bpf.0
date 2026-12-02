Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170638;
	b=pFMg7QWTp8v3eDfwrq6r9sq4rsbHcIUTXcWxVv1bovcBmt0dC3yEO4pJdeLkRiMtJE+A
	 SmmcnJIAHJL0spfc5ND9TnllEGDv143lTIlb6xxpIqWjmrjr95WZ0H71V+17qlD1K3ulH
	 uHn1m1IyolpN3QHn/skG8nEONB3+4vM4N9Q0l1o/R6Hg4OPONRrLhE0FurMJ6i0zxuKEU
	 I7g5DyFiUjGuf9cGbvWOXMNePqJhDSzO7jYrbDxIqMUWlRBr3r4rzIPc4LPf4HrTQ4z5K
	 EeI0JDpogDErQgpL5TukYXFQTTknbV72yIu7ATO3txIjRn6JTG7WaTPIA5gH/36RrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lg226J4JAZajyjrDAzKxKdstVH/khTmIvasVBg4rKfw=;
	b=u7myGCn+OfLhgrHG5fsNVsQ1XE/JfDdZ+AUv39JlaDVDJFwSkr7poV2d6+3cxBIJLwJQ
	 XLC51ZmBTSMSgfjkcRD/CHfRu4ujgJF8ftNg/hja/sQH2udrV2WbYElr//tDQnXhWCdEF
	 3YoO5EGpX8pGv71Enkxq5pfGPFgQgyhMlLRBK+YpAd+6CBCFiFBhChHtTaeDxMmjLfpi5
	 mfiueAOlPvVutwz7U2uiiN7Uk1XvCzhMpSwtl6DPMmOg+pzpvPPhMa6D9S7D1d4EBfD3R
	 47JibJ+otfGUYbC4hhklmaTEuZLeo7DLCgR3yWsBlw/QNelBZFqDtjDvgiljeGSblIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KEOwjtA;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B158606A320
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B158606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KEOwjtA
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so4939989b3a.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170637; x=1796775437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lg226J4JAZajyjrDAzKxKdstVH/khTmIvasVBg4rKfw=;
        b=0KEOwjtAcp/I7cGLQLIju/j1QV0VWY7rk6v4YzPzEEySJFq11+5u3Jlc0xQ+fhD0VL
         alKNY1W4L6S9BvRpqtRrWHcwLH3pLSka4USmlss9VVkstBcC/j+23RkmLgy3D4pcH1TP
         wr3Rp+ekyDfCy3G1dYsb9210OmrESOUeVaUkFG7ypGo+GMt2noeG7WzirMcP9hXppYOe
         9Eblua0CnfqTV9gVzs3DfGMzEiE7TzKv9i1cTtPtUY/f0n683KDT5vA1Ni3HLbk/p8m5
         NIEF9ceiXXBXLpWcbappxgPvYF3LqWJla438KmLFPIXdk0+SYsNXECWd6z1o+CFkZmHu
         Vecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170637; x=1796775437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lg226J4JAZajyjrDAzKxKdstVH/khTmIvasVBg4rKfw=;
        b=ACJe0uD/aWf7eSPTxRn/uwFVIZWOTjkh+J/3QLNNXm+Rgu0T8NrK0fPg3Oz3CtwmO9
         3T1zeHl7azJaHKM0I8of4hwe8mkipfQLHttpLd717/+q0uFTaNeVpCAL2O48cC49gW4T
         jbvfvhlp3DBvxzVYBYDY2cAKK6VuBcRBU26R3xWGHizQpPZrarpSTOrwJ3i6qctNOjPM
         soc0tQpcY3gmEpua2K9cjGD3hm/s5f+UiiZ5q9ol78yl0svYgq42NjrOP2WCq3jI06QC
         DhiOFCNUNoqDxYu/4BNl/DNuxV8PvNcAiJNVtAn8Wuo4pLsY5RTg5M/JYwkMJ09XmFCx
         WWxg==
X-Gm-Message-State: APuU4Z9redoVmuB7Fpa2AYhYVZItAyDAOgHrRXHhYGtISlC/sfrIq6+j
	GarV9n3nmASL2gGMDprWI7Mw5OhPgIPu7nzjzUvlcvPHsn09AvmYTsgs0aXOOw==
X-Gm-Gg: AZFdTZcY6MPCQ2ZiggZvQEOf8xNx2mFalYIUrokbg0beqNlksxEcpg6de1h8IYfdWYk
	K3/t6kg5nOXSGH/cwWRAU29gAIOlyaX5j1XE5nffuyuMBmby45fZB5LMyrmIngPbRgMkhGAj1ag
	9x5h+QIC0nIc/uXccwm/bb5cUr4WnxLIkwCd+dSfX5l2tZFhRTyP+P8vH86Pm9eEzLpyrPsU1Tr
	KHhubexNJ1kUKa1T7WfZP5nsAp+dBkPAhd85Gw5r0hSYx5EboUS98DzGyVmzXMcbU5rGxY8IKhD
	5U2aTd2b0vIniQ8iVgVJDuMNx20sTCk0DZnRSH9l1JdUVeCet6N/xwtdsL3dCVgPNkXolcQyWB8
	KfasrMRWfJfDUp7LnsjNNqvyP+HrBNZBr9PiKjRt0sXK2tNJDPR7m2vANVX3ZXyi8zoOu62+u2Z
	hMiPn7oDs+0iGUhpquRTuHzz6bX0Rr2m0NKGCjmgDSL1cVIVPmH0L7m8PryGnWGssWfL4exytEY
	gtrzvWb+/1Uhg7vK7nGdT70WHR8f7tpwjzuOHvb8n/fAHuO0+sN2NDus5gCQ6fMgSPHw1v8HNl/
	ovjJxS/ebJ3fjQ395ZjsxNiUvjti6kLySW+ZWlkVThTQwM1dUod5QgkaF4MfjOFARkH8Vb2+MVU
	vZrFuo/SRpgfvJWsQuayjDNQr6oNLmvY7GfHfv93O5CohJUbJF6J8FzeLKDMc7uHlMybHg/A5eA
	==
X-Received: by 2002:a05:6a20:3ca2:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-4014a17aa7emr48001697637.7.1796170637242;
        Tue, 01 Dec 2026 16:17:17 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm20749470a12.15.2026.12.01.16.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:17:16 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 6/6] selftests/bpf: Test programs that share subprogs
Date: Wed,  2 Dec 2026 00:16:39 +0000
Message-ID: <20261202001639.2301557-7-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202001639.2301557-1-alexei.starovoitov@gmail.com>
References: <20261202001639.2301557-1-alexei.starovoitov@gmail.com>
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

Run entries that call, print and throw. Check that a function is not
shared when it's not valid for one of the entries. Load entries from
a signed light skeleton.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/Makefile.skel     |   2 +-
 .../selftests/bpf/prog_tests/share_subprogs.c | 134 ++++++++++++++++
 .../selftests/bpf/progs/share_subprogs.c      | 143 ++++++++++++++++++
 .../bpf/progs/share_subprogs_signed.c         |  87 +++++++++++
 4 files changed, 365 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs.c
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
index 000000000000..808b8c8fe09c
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <network_helpers.h>
+#include "share_subprogs.skel.h"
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
+	bpf_program__set_attach_target(tracer->progs.tracer, second, "add");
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
+	if (!skel && errno == ENOTSUPP) {
+		test__skip();
+		return;
+	}
+	if (!ASSERT_OK_PTR(skel, "load"))
+		return;
+	if (test__start_subtest("calls"))
+		test_calls(skel);
+	if (test__start_subtest("may_goto"))
+		ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.bounded)), 0, "copies");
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
index 000000000000..ea5198f9dd2b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/share_subprogs.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "bpf_tracing_net.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_experimental.h"
+#include "../test_kmods/bpf_testmod.h"
+
+char _license[] SEC("license") = "GPL";
+
+int zero, traced;
+
+static __noinline int inc(int x)
+{
+	return x + 1;
+}
+
+__noinline int add(int x, int y)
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
+	return add(1, 2);
+}
+
+SEC("tc")
+int second(struct __sk_buff *skb)
+{
+	return inc(zero) + add(10, 20);
+}
+
+SEC("tc")
+int third(struct __sk_buff *skb)
+{
+	return throws(inc(zero));
+}
+
+static __noinline __u64 down(__u64 n)
+{
+	while (n > 7) {
+		n--;
+		barrier_var(n);
+	}
+	return n;
+}
+
+__u64 buf[8];
+
+/* It is out of bounds when may_goto ends the loop */
+SEC("tc")
+int bounded(struct __sk_buff *skb)
+{
+	return buf[down(skb->len & 0xffff)];
+}
+
+SEC("tc")
+int unbounded(struct __sk_buff *skb)
+{
+	return down(buf[0]);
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
diff --git a/tools/testing/selftests/bpf/progs/share_subprogs_signed.c b/tools/testing/selftests/bpf/progs/share_subprogs_signed.c
new file mode 100644
index 000000000000..76a2bc9c21d9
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
+static __noinline int add(int x)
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
+	return add(1);
+}
+
+SEC("struct_ops")
+void BPF_PROG(test_2, int a, int b)
+{
+	add(a + b);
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

