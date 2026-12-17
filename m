Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520683;
	b=BQcoAnn0WztZOItEw/PHEDwmacfi8f3N7NsUFnUzM2Fp9ZOolZvxOGWGnvkX8D/WNnmC
	 opndqWoX0GFlMi4qt5d4XtDrvhoMLpnLWtSicTMZejmtZki6rWrYXjRn0S4ZdIBEeCOKu
	 HsetgBBBRDQ4O+Cee7oI7YIu6nroslagQMhTsuEUHY6OFoq+YBqiQAL1yY0BkKgvh21h5
	 dtR1w6rKmZeLc7j9u7Bu3qYOQAg4J+VYcwMgxWpmgKla5fJ859micz34/OyZy/Bhp7iO8
	 xX7mipkb9nK0ncQ6+vNMslifRytWacaR/mc66ZBYPqDOj/6QMz1kfdJBx+v/B1ks9Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520683;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5gC7cBQ/hhLXOEZy/FxHU0eTjllW3r6kEhBji1my+Mo=;
	b=aYwin/CLDUI1xzn9jzdhT53IWj9gaZn2Bc8O87gtu9fWWMLhDE1fQI4QRnppWeQi7Cuq
	 zVpRV8EybPqYNLs84xJV0nD1W5zZacVMzdIvXPyoeGFW6ul41lBJKsgChEwaVVtPkUh/Z
	 D/0RsD062ZX+mkuWJHGzSJdkaPY9e53aHokNWO0wYjnmwa9PDgzDtZZzQXKXSn2F+Kd3g
	 gVjAYP309FxByYHIcyFLbemuY5ZcA51JUgsFgmA6lb/7VB0luUifHyaAANmgOl4c5G6DO
	 bFb2wsGrqhG3RuXeBj1t7lJIoT57PJIeatyqZfVnPDtwYafeCgpGOXaXM+AM2iIts0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="tLO/NVLT";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90652606A339
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90652606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tLO/NVLT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4A3A04E4198B;
	Thu, 17 Dec 2026 15:18:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 16C85604ED;
	Thu, 17 Dec 2026 15:18:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C23BB103C110D;
	Thu, 17 Dec 2026 16:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520678; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5gC7cBQ/hhLXOEZy/FxHU0eTjllW3r6kEhBji1my+Mo=;
	b=tLO/NVLTpjTAeYFQQyo91uBvORm95nv3Xd3yPU7ysuau1Dspi4foojKD+bXS8SaGwy/x0J
	0dXgU6VDnoFgFT+CSK7ifq+KBIUQpnzzS9l9B7P15WMjL8WOBiLkiz/sMiVrDRZkXhKvBK
	oEoMeDxjCTEqPGQH+KhOAOB4ppiiTdOwBjmayYVu7Top2YYzLSu7u+Fq8twt5igJjsjEnw
	7Ryr/QvoOm8gPNv9eq4DSFdAJOcOXspdnlTmAP1E+jWNrmIEEh6KkoEDM24V31QBjVtl+Y
	wKdqVs8b/KwoIGHCoyTMyphUrrMbxE5fRHkWt0uGiWwTvSxPGvT8uVLMP050pQ==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:29 +0100
Subject: [PATCH bpf-next 7/8] samples/bpf: drop the offwaketime sample
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drop_kprobe_samples-v1-7-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
In-Reply-To: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Rong Tao <rongtao@cestc.cn>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The offwaketime sample showcases how to measure the off-cpu time for
tasks by hooking kprobe programs on scheduler core functions and by
maintaining the off-time and waker statistics in maps. Userspace then
retrieves those data and aggregates/prints the stacks in a
flamegraph-compatible layout.

The BPF features exercized by this sample are already covered in bpf
selftests:
- many selftests rely on kprobe programs that parse function arguments
- bpf_get_stackid and stack trace maps are exercized in stacktrace_map
- basic bpf-helpers (map lookup/update, get_current_comm, get_current
  pid_tgid) are used in plenty of selftests

Drop the sample, as it is already covered by selftests.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore         |   1 -
 samples/bpf/Makefile           |   3 -
 samples/bpf/offwaketime.bpf.c  | 141 -------------------------------------
 samples/bpf/offwaketime_user.c | 153 -----------------------------------------
 4 files changed, 298 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 1e365c6bc2a1..6bb9a3c31f1b 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -6,7 +6,6 @@ ibumad
 lathist
 lwt_len_hist
 map_perf_test
-offwaketime
 per_socket_stats_example
 sock_example
 sockex1
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index f36ceac1c019..540085e16cc9 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -13,7 +13,6 @@ tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
 tprogs-y += lathist
-tprogs-y += offwaketime
 tprogs-y += spintest
 tprogs-y += map_perf_test
 tprogs-y += xdp_router_ipv4
@@ -46,7 +45,6 @@ sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
 lathist-objs := lathist_user.o
-offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
 map_perf_test-objs := map_perf_test_user.o
 tc_l2_redirect-objs := tc_l2_redirect_user.o
@@ -72,7 +70,6 @@ always-y += sockex3_kern.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
 always-y += lathist_kern.o
-always-y += offwaketime.bpf.o
 always-y += spintest.bpf.o
 always-y += map_perf_test.bpf.o
 always-y += parse_varlen.o parse_simple.o parse_ldabs.o
diff --git a/samples/bpf/offwaketime.bpf.c b/samples/bpf/offwaketime.bpf.c
deleted file mode 100644
index 4a65ba76c1b1..000000000000
--- a/samples/bpf/offwaketime.bpf.c
+++ /dev/null
@@ -1,141 +0,0 @@
-/* Copyright (c) 2016 Facebook
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include "vmlinux.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-#include <bpf/bpf_core_read.h>
-
-#ifndef PERF_MAX_STACK_DEPTH
-#define PERF_MAX_STACK_DEPTH         127
-#endif
-
-#define MINBLOCK_US	1
-#define MAX_ENTRIES	10000
-
-struct key_t {
-	char waker[TASK_COMM_LEN];
-	char target[TASK_COMM_LEN];
-	u32 wret;
-	u32 tret;
-};
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, struct key_t);
-	__type(value, u64);
-	__uint(max_entries, MAX_ENTRIES);
-} counts SEC(".maps");
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, u32);
-	__type(value, u64);
-	__uint(max_entries, MAX_ENTRIES);
-} start SEC(".maps");
-
-struct wokeby_t {
-	char name[TASK_COMM_LEN];
-	u32 ret;
-};
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, u32);
-	__type(value, struct wokeby_t);
-	__uint(max_entries, MAX_ENTRIES);
-} wokeby SEC(".maps");
-
-struct {
-	__uint(type, BPF_MAP_TYPE_STACK_TRACE);
-	__uint(key_size, sizeof(u32));
-	__uint(value_size, PERF_MAX_STACK_DEPTH * sizeof(u64));
-	__uint(max_entries, MAX_ENTRIES);
-} stackmap SEC(".maps");
-
-#define STACKID_FLAGS (0 | BPF_F_FAST_STACK_CMP)
-
-SEC("kprobe/try_to_wake_up")
-int waker(struct pt_regs *ctx)
-{
-	struct task_struct *p = (void *)PT_REGS_PARM1_CORE(ctx);
-	u32 pid = BPF_CORE_READ(p, pid);
-	struct wokeby_t woke;
-
-	bpf_get_current_comm(&woke.name, sizeof(woke.name));
-	woke.ret = bpf_get_stackid(ctx, &stackmap, STACKID_FLAGS);
-
-	bpf_map_update_elem(&wokeby, &pid, &woke, BPF_ANY);
-	return 0;
-}
-
-static inline int update_counts(void *ctx, u32 pid, u64 delta)
-{
-	struct wokeby_t *woke;
-	u64 zero = 0, *val;
-	struct key_t key;
-
-	__builtin_memset(&key.waker, 0, sizeof(key.waker));
-	bpf_get_current_comm(&key.target, sizeof(key.target));
-	key.tret = bpf_get_stackid(ctx, &stackmap, STACKID_FLAGS);
-	key.wret = 0;
-
-	woke = bpf_map_lookup_elem(&wokeby, &pid);
-	if (woke) {
-		key.wret = woke->ret;
-		__builtin_memcpy(&key.waker, woke->name, sizeof(key.waker));
-		bpf_map_delete_elem(&wokeby, &pid);
-	}
-
-	val = bpf_map_lookup_elem(&counts, &key);
-	if (!val) {
-		bpf_map_update_elem(&counts, &key, &zero, BPF_NOEXIST);
-		val = bpf_map_lookup_elem(&counts, &key);
-		if (!val)
-			return 0;
-	}
-	(*val) += delta;
-	return 0;
-}
-
-#if 1
-/* taken from /sys/kernel/tracing/events/sched/sched_switch/format */
-SEC("tracepoint/sched/sched_switch")
-int oncpu(struct trace_event_raw_sched_switch *ctx)
-{
-	/* record previous thread sleep time */
-	u32 pid = ctx->prev_pid;
-#else
-SEC("kprobe.multi/finish_task_switch*")
-int oncpu(struct pt_regs *ctx)
-{
-	struct task_struct *p = (void *)PT_REGS_PARM1_CORE(ctx);
-	/* record previous thread sleep time */
-	u32 pid = BPF_CORE_READ(p, pid);
-#endif
-	u64 delta, ts, *tsp;
-
-	ts = bpf_ktime_get_ns();
-	bpf_map_update_elem(&start, &pid, &ts, BPF_ANY);
-
-	/* calculate current thread's delta time */
-	pid = bpf_get_current_pid_tgid();
-	tsp = bpf_map_lookup_elem(&start, &pid);
-	if (!tsp)
-		/* missed start or filtered */
-		return 0;
-
-	delta = bpf_ktime_get_ns() - *tsp;
-	bpf_map_delete_elem(&start, &pid);
-	delta = delta / 1000;
-	if (delta < MINBLOCK_US)
-		return 0;
-
-	return update_counts(ctx, pid, delta);
-}
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/offwaketime_user.c b/samples/bpf/offwaketime_user.c
deleted file mode 100644
index 5557b5393642..000000000000
--- a/samples/bpf/offwaketime_user.c
+++ /dev/null
@@ -1,153 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/* Copyright (c) 2016 Facebook
- */
-#include <stdio.h>
-#include <unistd.h>
-#include <stdlib.h>
-#include <signal.h>
-#include <linux/perf_event.h>
-#include <errno.h>
-#include <stdbool.h>
-#include <bpf/libbpf.h>
-#include <bpf/bpf.h>
-#include "trace_helpers.h"
-
-#define PRINT_RAW_ADDR 0
-
-/* counts, stackmap */
-static int map_fd[2];
-
-static void print_ksym(__u64 addr)
-{
-	struct ksym *sym;
-
-	if (!addr)
-		return;
-	sym = ksym_search(addr);
-	if (!sym) {
-		printf("ksym not found. Is kallsyms loaded?\n");
-		return;
-	}
-
-	if (PRINT_RAW_ADDR)
-		printf("%s/%llx;", sym->name, addr);
-	else
-		printf("%s;", sym->name);
-}
-
-#define TASK_COMM_LEN 16
-
-struct key_t {
-	char waker[TASK_COMM_LEN];
-	char target[TASK_COMM_LEN];
-	__u32 wret;
-	__u32 tret;
-};
-
-static void print_stack(struct key_t *key, __u64 count)
-{
-	__u64 ip[PERF_MAX_STACK_DEPTH] = {};
-	static bool warned;
-	int i;
-
-	printf("%s;", key->target);
-	if (bpf_map_lookup_elem(map_fd[1], &key->tret, ip) != 0) {
-		printf("---;");
-	} else {
-		for (i = PERF_MAX_STACK_DEPTH - 1; i >= 0; i--)
-			print_ksym(ip[i]);
-	}
-	printf("-;");
-	if (bpf_map_lookup_elem(map_fd[1], &key->wret, ip) != 0) {
-		printf("---;");
-	} else {
-		for (i = 0; i < PERF_MAX_STACK_DEPTH; i++)
-			print_ksym(ip[i]);
-	}
-	printf(";%s %lld\n", key->waker, count);
-
-	if ((key->tret == -EEXIST || key->wret == -EEXIST) && !warned) {
-		printf("stackmap collisions seen. Consider increasing size\n");
-		warned = true;
-	} else if (((int)(key->tret) < 0 || (int)(key->wret) < 0)) {
-		printf("err stackid %d %d\n", key->tret, key->wret);
-	}
-}
-
-static void print_stacks(int fd)
-{
-	struct key_t key = {}, next_key;
-	__u64 value;
-
-	while (bpf_map_get_next_key(fd, &key, &next_key) == 0) {
-		bpf_map_lookup_elem(fd, &next_key, &value);
-		print_stack(&next_key, value);
-		key = next_key;
-	}
-}
-
-static void int_exit(int sig)
-{
-	print_stacks(map_fd[0]);
-	exit(0);
-}
-
-int main(int argc, char **argv)
-{
-	struct bpf_object *obj = NULL;
-	struct bpf_link *links[2];
-	struct bpf_program *prog;
-	int delay = 1, i = 0;
-	char filename[256];
-
-	if (load_kallsyms()) {
-		printf("failed to process /proc/kallsyms\n");
-		return 2;
-	}
-
-	snprintf(filename, sizeof(filename), "%s.bpf.o", argv[0]);
-	obj = bpf_object__open_file(filename, NULL);
-	if (libbpf_get_error(obj)) {
-		fprintf(stderr, "ERROR: opening BPF object file failed\n");
-		obj = NULL;
-		goto cleanup;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		fprintf(stderr, "ERROR: loading BPF object file failed\n");
-		goto cleanup;
-	}
-
-	map_fd[0] = bpf_object__find_map_fd_by_name(obj, "counts");
-	map_fd[1] = bpf_object__find_map_fd_by_name(obj, "stackmap");
-	if (map_fd[0] < 0 || map_fd[1] < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	signal(SIGINT, int_exit);
-	signal(SIGTERM, int_exit);
-
-	bpf_object__for_each_program(prog, obj) {
-		links[i] = bpf_program__attach(prog);
-		if (libbpf_get_error(links[i])) {
-			fprintf(stderr, "ERROR: bpf_program__attach failed\n");
-			links[i] = NULL;
-			goto cleanup;
-		}
-		i++;
-	}
-
-	if (argc > 1)
-		delay = atoi(argv[1]);
-	sleep(delay);
-	print_stacks(map_fd[0]);
-
-cleanup:
-	for (i--; i >= 0; i--)
-		bpf_link__destroy(links[i]);
-
-	bpf_object__close(obj);
-	return 0;
-}

-- 
2.56.1

