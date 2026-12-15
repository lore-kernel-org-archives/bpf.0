Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343101;
	b=vWkfZfCk+7jwtH1ZmKz1G/I932J2Am9CWpY332rpD6+dp0ukpbNP25Ukr3sii6IR+OYw
	 U7F4n9iAvQXEhAbtICNfRMJJe9HhV/FiisBQPxuxUFocJKmGepXnmXwEiGCN3zvD+ZhBI
	 52GhU+te32z3iwHmcobFdn/IV9h2umi33K+sHau5Bn23bOihCNvkdWaDw+nd45f4cVnt+
	 /M0hqkFQUSwmRo3R2tIOmduUxjYlPmD+XRUk+IRsuP+ycD09TsPdrPdFJVBgc6DnFBP87
	 emyhqs5OoxttrGso6CzckU+BgTVnImf4F/SvaCRT14lQMHVzEqEW84CR8CrgoKT4x3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343101;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=n2yVed7fMW8VmI6MNLnrEb6A7PXFyy4i8+9TGoMbcSs=;
	b=jlDla6E3YSZkLeu378lZulosLgayGaxbPTOBq0bISvn7O0rgm3FbU0FyU03pH3gmkpfY
	 aAgQH7SVt4EynifKjgw4DfdWfNH/AaK0hrJpCrARzKAmljGR/NEHV6Ll//yA+oAY9jSUI
	 OiRLL5eyd9cr8NrfVlX3k+hnrN9fVnfrnkKgAFi1St4NIyX6HHOSxG5+6O/laX0OLTUA3
	 t2Rd8OuoO/8jABVAZDgq+2ZSzJhqmttV2Lj/Sui3Hm/zfZNv7bwN0TJ1lTV503D213pl1
	 ZLstyRirYOXy5zcCeq6+fCZemv6doHRHC0nvT75L0tflQ9Zwlp+R16D+LFJOMqIVCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ddVuiNTv;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A91E606A326
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A91E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ddVuiNTv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7E3C0C08CBD;
	Tue, 15 Dec 2026 13:58:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE3B860080;
	Tue, 15 Dec 2026 13:58:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 34482103C1B8D;
	Tue, 15 Dec 2026 14:58:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343098; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=n2yVed7fMW8VmI6MNLnrEb6A7PXFyy4i8+9TGoMbcSs=;
	b=ddVuiNTvSlV+VxbsjIgJUzp1AW+WTDsuvSg9E6VKoT1QoldiYdRLGQfVlbjjo6bd8XyROO
	SmP1aYENAQbgmVn+48kXGuEzl1K3KIxKlM0tGE8zGiANnbGr0VcrntK0ZGCSFNprAYVRgL
	DEZcCcUOST6IOhWjsrwJy+mzn9gvVdRNWYpbEkwKN4mAh8VSizMUqaTPl8MtKSzTUqwMw+
	MG/I8vELEudxM2bZJ7R2T1bLJ+/49ZDHeFIkZ0zRPyeH4SkcWWvdV7CKpI9QfdWVAVWfn9
	nW1AX9C8pOi2UIrXrJ8LFhCDO17g0DhsonIAkvLTmidwLJbTeIYJbSmBlZzeIA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:56 +0100
Subject: [PATCH bpf-next 4/6] samples/bpf: drop the trace_event sample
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
Message-Id: <20261215-clean_bpf_samples-v1-4-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The trace_event sample attaches a perf_event program on various perf
events:
- HW CPU cycles
- SW CPU clock
- HW cache L1D
- HW cache branch misses
- retired instructions
- intel lock loads

The BPF part then retrieves some info about the execution context, like
task name, user and kernel stacks and perf event value. Those info are
passed to userspace through some maps (hash map and stack map).

The bpf features exercized by this sample are already covered in
selftests:
- the selftests contain many perf event programs attached on a variety
  of perf events
- bpf_get_current_comm is used in various selftests, iters.c checks that
  we are reading the beginning of "test_progs" in the returned comm name
- bpf_get_stackid are exercized in various selftests, like
  perf_event_stackmap
- bpf_perf_prog_read_value has a basic test in perf_event_helpers.c
- hashmap manipulations are the base of many selftests

Drop the overlapping sample.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore         |   1 -
 samples/bpf/Makefile           |   3 -
 samples/bpf/trace_event_kern.c |  79 ---------
 samples/bpf/trace_event_user.c | 352 -----------------------------------------
 4 files changed, 435 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 1f79ab39ced2..a9e918b3bbd3 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -27,7 +27,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-trace_event
 trace_output
 tracex1
 tracex2
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 702d4850b063..c01c5eb6e66a 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -23,7 +23,6 @@ tprogs-y += offwaketime
 tprogs-y += spintest
 tprogs-y += map_perf_test
 tprogs-y += xdp_router_ipv4
-tprogs-y += trace_event
 tprogs-y += sampleip
 tprogs-y += tc_l2_redirect
 tprogs-y += lwt_len_hist
@@ -63,7 +62,6 @@ lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
 map_perf_test-objs := map_perf_test_user.o
-trace_event-objs := trace_event_user.o $(TRACE_HELPERS)
 sampleip-objs := sampleip_user.o $(TRACE_HELPERS)
 tc_l2_redirect-objs := tc_l2_redirect_user.o
 lwt_len_hist-objs := lwt_len_hist_user.o
@@ -98,7 +96,6 @@ always-y += offwaketime.bpf.o
 always-y += spintest.bpf.o
 always-y += map_perf_test.bpf.o
 always-y += parse_varlen.o parse_simple.o parse_ldabs.o
-always-y += trace_event_kern.o
 always-y += sampleip_kern.o
 always-y += lwt_len_hist.bpf.o
 always-y += xdp_tx_iptunnel_kern.o
diff --git a/samples/bpf/trace_event_kern.c b/samples/bpf/trace_event_kern.c
deleted file mode 100644
index 0bba5fcd7d24..000000000000
--- a/samples/bpf/trace_event_kern.c
+++ /dev/null
@@ -1,79 +0,0 @@
-/* Copyright (c) 2016 Facebook
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include <linux/ptrace.h>
-#include <uapi/linux/bpf.h>
-#include <uapi/linux/bpf_perf_event.h>
-#include <uapi/linux/perf_event.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-
-struct key_t {
-	char comm[TASK_COMM_LEN];
-	u32 kernstack;
-	u32 userstack;
-};
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, struct key_t);
-	__type(value, u64);
-	__uint(max_entries, 10000);
-} counts SEC(".maps");
-
-struct {
-	__uint(type, BPF_MAP_TYPE_STACK_TRACE);
-	__uint(key_size, sizeof(u32));
-	__uint(value_size, PERF_MAX_STACK_DEPTH * sizeof(u64));
-	__uint(max_entries, 10000);
-} stackmap SEC(".maps");
-
-#define KERN_STACKID_FLAGS (0 | BPF_F_FAST_STACK_CMP)
-#define USER_STACKID_FLAGS (0 | BPF_F_FAST_STACK_CMP | BPF_F_USER_STACK)
-
-SEC("perf_event")
-int bpf_prog1(struct bpf_perf_event_data *ctx)
-{
-	char time_fmt1[] = "Time Enabled: %llu, Time Running: %llu";
-	char time_fmt2[] = "Get Time Failed, ErrCode: %d";
-	char addr_fmt[] = "Address recorded on event: %llx";
-	char fmt[] = "CPU-%d period %lld ip %llx";
-	u32 cpu = bpf_get_smp_processor_id();
-	struct bpf_perf_event_value value_buf;
-	struct key_t key;
-	u64 *val, one = 1;
-	int ret;
-
-	if (ctx->sample_period < 10000)
-		/* ignore warmup */
-		return 0;
-	bpf_get_current_comm(&key.comm, sizeof(key.comm));
-	key.kernstack = bpf_get_stackid(ctx, &stackmap, KERN_STACKID_FLAGS);
-	key.userstack = bpf_get_stackid(ctx, &stackmap, USER_STACKID_FLAGS);
-	if ((int)key.kernstack < 0 && (int)key.userstack < 0) {
-		bpf_trace_printk(fmt, sizeof(fmt), cpu, ctx->sample_period,
-				 PT_REGS_IP(&ctx->regs));
-		return 0;
-	}
-
-	ret = bpf_perf_prog_read_value(ctx, (void *)&value_buf, sizeof(struct bpf_perf_event_value));
-	if (!ret)
-	  bpf_trace_printk(time_fmt1, sizeof(time_fmt1), value_buf.enabled, value_buf.running);
-	else
-	  bpf_trace_printk(time_fmt2, sizeof(time_fmt2), ret);
-
-	if (ctx->addr != 0)
-	  bpf_trace_printk(addr_fmt, sizeof(addr_fmt), ctx->addr);
-
-	val = bpf_map_lookup_elem(&counts, &key);
-	if (val)
-		(*val)++;
-	else
-		bpf_map_update_elem(&counts, &key, &one, BPF_NOEXIST);
-	return 0;
-}
-
-char _license[] SEC("license") = "GPL";
diff --git a/samples/bpf/trace_event_user.c b/samples/bpf/trace_event_user.c
deleted file mode 100644
index 9664749bf618..000000000000
--- a/samples/bpf/trace_event_user.c
+++ /dev/null
@@ -1,352 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/* Copyright (c) 2016 Facebook
- */
-#include <stdio.h>
-#include <unistd.h>
-#include <stdlib.h>
-#include <stdbool.h>
-#include <string.h>
-#include <linux/perf_event.h>
-#include <linux/bpf.h>
-#include <signal.h>
-#include <errno.h>
-#include <sys/resource.h>
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-#include "perf-sys.h"
-#include "trace_helpers.h"
-
-#define SAMPLE_FREQ 50
-
-static int pid;
-/* counts, stackmap */
-static int map_fd[2];
-struct bpf_program *prog;
-static bool sys_read_seen, sys_write_seen;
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
-	printf("%s;", sym->name);
-	if (!strstr(sym->name, "sys_read"))
-		sys_read_seen = true;
-	else if (!strstr(sym->name, "sys_write"))
-		sys_write_seen = true;
-}
-
-static void print_addr(__u64 addr)
-{
-	if (!addr)
-		return;
-	printf("%llx;", addr);
-}
-
-#define TASK_COMM_LEN 16
-
-struct key_t {
-	char comm[TASK_COMM_LEN];
-	__u32 kernstack;
-	__u32 userstack;
-};
-
-static void print_stack(struct key_t *key, __u64 count)
-{
-	__u64 ip[PERF_MAX_STACK_DEPTH] = {};
-	static bool warned;
-	int i;
-
-	printf("%3lld %s;", count, key->comm);
-	if (bpf_map_lookup_elem(map_fd[1], &key->kernstack, ip) != 0) {
-		printf("---;");
-	} else {
-		for (i = PERF_MAX_STACK_DEPTH - 1; i >= 0; i--)
-			print_ksym(ip[i]);
-	}
-	printf("-;");
-	if (bpf_map_lookup_elem(map_fd[1], &key->userstack, ip) != 0) {
-		printf("---;");
-	} else {
-		for (i = PERF_MAX_STACK_DEPTH - 1; i >= 0; i--)
-			print_addr(ip[i]);
-	}
-	if (count < 6)
-		printf("\r");
-	else
-		printf("\n");
-
-	if (key->kernstack == -EEXIST && !warned) {
-		printf("stackmap collisions seen. Consider increasing size\n");
-		warned = true;
-	} else if ((int)key->kernstack < 0 && (int)key->userstack < 0) {
-		printf("err stackid %d %d\n", key->kernstack, key->userstack);
-	}
-}
-
-static void err_exit(int err)
-{
-	kill(pid, SIGKILL);
-	exit(err);
-}
-
-static void print_stacks(void)
-{
-	struct key_t key = {}, next_key;
-	__u64 value;
-	__u32 stackid = 0, next_id;
-	int error = 1, fd = map_fd[0], stack_map = map_fd[1];
-
-	sys_read_seen = sys_write_seen = false;
-	while (bpf_map_get_next_key(fd, &key, &next_key) == 0) {
-		bpf_map_lookup_elem(fd, &next_key, &value);
-		print_stack(&next_key, value);
-		bpf_map_delete_elem(fd, &next_key);
-		key = next_key;
-	}
-	printf("\n");
-	if (!sys_read_seen || !sys_write_seen) {
-		printf("BUG kernel stack doesn't contain sys_read() and sys_write()\n");
-		err_exit(error);
-	}
-
-	/* clear stack map */
-	while (bpf_map_get_next_key(stack_map, &stackid, &next_id) == 0) {
-		bpf_map_delete_elem(stack_map, &next_id);
-		stackid = next_id;
-	}
-}
-
-static inline int generate_load(void)
-{
-	if (system("dd if=/dev/zero of=/dev/null count=5000k status=none") < 0) {
-		printf("failed to generate some load with dd: %s\n", strerror(errno));
-		return -1;
-	}
-
-	return 0;
-}
-
-static void test_perf_event_all_cpu(struct perf_event_attr *attr)
-{
-	int nr_cpus = sysconf(_SC_NPROCESSORS_ONLN);
-	struct bpf_link **links = calloc(nr_cpus, sizeof(struct bpf_link *));
-	int i, pmu_fd, error = 1;
-
-	if (!links) {
-		printf("malloc of links failed\n");
-		goto err;
-	}
-
-	/* system wide perf event, no need to inherit */
-	attr->inherit = 0;
-
-	/* open perf_event on all cpus */
-	for (i = 0; i < nr_cpus; i++) {
-		pmu_fd = sys_perf_event_open(attr, -1, i, -1, 0);
-		if (pmu_fd < 0) {
-			printf("sys_perf_event_open failed\n");
-			goto all_cpu_err;
-		}
-		links[i] = bpf_program__attach_perf_event(prog, pmu_fd);
-		if (libbpf_get_error(links[i])) {
-			printf("bpf_program__attach_perf_event failed\n");
-			links[i] = NULL;
-			close(pmu_fd);
-			goto all_cpu_err;
-		}
-	}
-
-	if (generate_load() < 0)
-		goto all_cpu_err;
-
-	print_stacks();
-	error = 0;
-all_cpu_err:
-	for (i--; i >= 0; i--)
-		bpf_link__destroy(links[i]);
-err:
-	free(links);
-	if (error)
-		err_exit(error);
-}
-
-static void test_perf_event_task(struct perf_event_attr *attr)
-{
-	struct bpf_link *link = NULL;
-	int pmu_fd, error = 1;
-
-	/* per task perf event, enable inherit so the "dd ..." command can be traced properly.
-	 * Enabling inherit will cause bpf_perf_prog_read_time helper failure.
-	 */
-	attr->inherit = 1;
-
-	/* open task bound event */
-	pmu_fd = sys_perf_event_open(attr, 0, -1, -1, 0);
-	if (pmu_fd < 0) {
-		printf("sys_perf_event_open failed\n");
-		goto err;
-	}
-	link = bpf_program__attach_perf_event(prog, pmu_fd);
-	if (libbpf_get_error(link)) {
-		printf("bpf_program__attach_perf_event failed\n");
-		link = NULL;
-		close(pmu_fd);
-		goto err;
-	}
-
-	if (generate_load() < 0)
-		goto err;
-
-	print_stacks();
-	error = 0;
-err:
-	bpf_link__destroy(link);
-	if (error)
-		err_exit(error);
-}
-
-static void test_bpf_perf_event(void)
-{
-	struct perf_event_attr attr_type_hw = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_HARDWARE,
-		.config = PERF_COUNT_HW_CPU_CYCLES,
-	};
-	struct perf_event_attr attr_type_sw = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_SOFTWARE,
-		.config = PERF_COUNT_SW_CPU_CLOCK,
-	};
-	struct perf_event_attr attr_hw_cache_l1d = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_HW_CACHE,
-		.config =
-			PERF_COUNT_HW_CACHE_L1D |
-			(PERF_COUNT_HW_CACHE_OP_READ << 8) |
-			(PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16),
-	};
-	struct perf_event_attr attr_hw_cache_branch_miss = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_HW_CACHE,
-		.config =
-			PERF_COUNT_HW_CACHE_BPU |
-			(PERF_COUNT_HW_CACHE_OP_READ << 8) |
-			(PERF_COUNT_HW_CACHE_RESULT_MISS << 16),
-	};
-	struct perf_event_attr attr_type_raw = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_RAW,
-		/* Intel Instruction Retired */
-		.config = 0xc0,
-	};
-	struct perf_event_attr attr_type_raw_lock_load = {
-		.sample_freq = SAMPLE_FREQ,
-		.freq = 1,
-		.type = PERF_TYPE_RAW,
-		/* Intel MEM_UOPS_RETIRED.LOCK_LOADS */
-		.config = 0x21d0,
-		/* Request to record lock address from PEBS */
-		.sample_type = PERF_SAMPLE_ADDR,
-		/* Record address value requires precise event */
-		.precise_ip = 2,
-	};
-
-	printf("Test HW_CPU_CYCLES\n");
-	test_perf_event_all_cpu(&attr_type_hw);
-	test_perf_event_task(&attr_type_hw);
-
-	printf("Test SW_CPU_CLOCK\n");
-	test_perf_event_all_cpu(&attr_type_sw);
-	test_perf_event_task(&attr_type_sw);
-
-	printf("Test HW_CACHE_L1D\n");
-	test_perf_event_all_cpu(&attr_hw_cache_l1d);
-	test_perf_event_task(&attr_hw_cache_l1d);
-
-	printf("Test HW_CACHE_BPU\n");
-	test_perf_event_all_cpu(&attr_hw_cache_branch_miss);
-	test_perf_event_task(&attr_hw_cache_branch_miss);
-
-	printf("Test Instruction Retired\n");
-	test_perf_event_all_cpu(&attr_type_raw);
-	test_perf_event_task(&attr_type_raw);
-
-	printf("Test Lock Load\n");
-	test_perf_event_all_cpu(&attr_type_raw_lock_load);
-	test_perf_event_task(&attr_type_raw_lock_load);
-
-	printf("*** PASS ***\n");
-}
-
-
-int main(int argc, char **argv)
-{
-	struct bpf_object *obj = NULL;
-	char filename[256];
-	int error = 1;
-
-	snprintf(filename, sizeof(filename), "%s_kern.o", argv[0]);
-
-	signal(SIGINT, err_exit);
-	signal(SIGTERM, err_exit);
-
-	if (load_kallsyms()) {
-		printf("failed to process /proc/kallsyms\n");
-		goto cleanup;
-	}
-
-	obj = bpf_object__open_file(filename, NULL);
-	if (libbpf_get_error(obj)) {
-		printf("opening BPF object file failed\n");
-		obj = NULL;
-		goto cleanup;
-	}
-
-	prog = bpf_object__find_program_by_name(obj, "bpf_prog1");
-	if (!prog) {
-		printf("finding a prog in obj file failed\n");
-		goto cleanup;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		printf("loading BPF object file failed\n");
-		goto cleanup;
-	}
-
-	map_fd[0] = bpf_object__find_map_fd_by_name(obj, "counts");
-	map_fd[1] = bpf_object__find_map_fd_by_name(obj, "stackmap");
-	if (map_fd[0] < 0 || map_fd[1] < 0) {
-		printf("finding a counts/stackmap map in obj file failed\n");
-		goto cleanup;
-	}
-
-	pid = fork();
-	if (pid == 0) {
-		read_trace_pipe();
-		return 0;
-	} else if (pid == -1) {
-		printf("couldn't spawn process\n");
-		goto cleanup;
-	}
-
-	test_bpf_perf_event();
-	error = 0;
-
-cleanup:
-	bpf_object__close(obj);
-	err_exit(error);
-}

-- 
2.56.1

