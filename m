Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343105;
	b=yg28vIXMp0SS7Zdn14P+bpiZnHMypoCOVx/PkvNy/MpSuLT6wl19v3e6nSFYbHgoHygE
	 4qZmItry8LT9M65buxE7M4JK9ocF2ZczMC2zp8hVYJWLZh3wKpTv63xb30y64DNeWOelm
	 z7whCNzvWQolhBodJOQi7H6FDf+4GmxYrhhlij1iXqxJXDPM/Ae8gfWqGHB7YvPUSRJpo
	 C/lcHc4GICKZpaK3/X28mHTp/vhRApF3CXasXDM46OjN15TMfM4aojbpJSfrhYh2h0uoA
	 nJ33Wq4aTWsLso7ILzl4/5A82Cve0vzl3ugUd70FIPMAMy0YCLEYfmguS5BkTphc4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343105;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=aZP0zUHS5KlBmJX0Nfc47SaJwetU+g9FswB0e7lACtM=;
	b=VPxGC8mIFezHMWSgvg6sK7W2jCAY0Uots3JFqM8kSd9Up27LZ6zqTxWW0tMjvQVXPC7U
	 Vm5DXldCvBW6QHSJW2EWItbx247mzZbG73+KybD6FgVYKr6/44GDTeNXwrTGiK7S4ciqK
	 2XgklvCQccu1tUS2jnF4sPdSWkVPQ/9ULEl0c2aNcryu4lz5NVanY6Z0nsYcYEkGhwABr
	 DiaEm5mswGybxl3N12i/kcoYFLa154tqL4nqxJvRxfRw90qC9FOjuvcjoVKEdHKLphoFy
	 ONj8XY76H+TK8Zd9u8wnYFJI2KL7sAM4hsoqc83rfXCO8g6aLpi3YIgHvSzU+mXFEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OWHPiMNL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595A7606A32C;
	Tue, 15 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OWHPiMNL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1DDA54E419C9;
	Tue, 15 Dec 2026 13:58:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3E0060080;
	Tue, 15 Dec 2026 13:58:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FFA7103C105F;
	Tue, 15 Dec 2026 14:58:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343101; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aZP0zUHS5KlBmJX0Nfc47SaJwetU+g9FswB0e7lACtM=;
	b=OWHPiMNLIngKPNULpvSxkq4eF4kJ02wvlcQ2IQZ8PcHVnwlQnhlTb4CEP1ZfamJkGWK+o3
	aeLz4ouMZcNi+zoUVd6cbT+8aEpgW+BIyujPIFjXLFd1U74unLk5w3656n4i9bMCb5rEKo
	XKkpascXqUHirFRJxa8CmFp0K61cepWkNYEqWjUdS+jRjkGJCv/G+YWuxvGMjKOLY1lBwE
	d4lo+Co6nhB3tsgIFHFBB7wGowvcCZ3kokwKzWmIJK8SdzLBdsYEafET4XTnkvn4Dgw63Z
	hAdF5wZNBHuydZisu4sdGfRbDewsqw5Txwa2blVVUP6iyPXzx3JONxMQDcyTSA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:57 +0100
Subject: [PATCH bpf-next 5/6] samples/bpf: drop the tracex6 sample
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
Message-Id: <20261215-clean_bpf_samples-v1-5-2095cdeda6a4@bootlin.com>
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

The tracex6 sample attaches 2 kprobe programs and collects perf
counters through bpf_perf_event_read. The userspace part configures
through the dedicated map various types of events to collects.

bpf_perf_event_read now has some basic coverage in
test_perf_event_helpers.c (even though we only run the program through
BPF_PROG_TEST_RUN, and without counting multiple event types)

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |   1 -
 samples/bpf/Makefile       |   3 -
 samples/bpf/tracex6.bpf.c  |  81 -----------------
 samples/bpf/tracex6_user.c | 222 ---------------------------------------------
 4 files changed, 307 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index a9e918b3bbd3..aff7715a981f 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -33,7 +33,6 @@ tracex2
 tracex3
 tracex4
 tracex5
-tracex6
 tracex7
 xdp_adjust_tail
 xdp_fwd
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index c01c5eb6e66a..0111b98080e7 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -16,7 +16,6 @@ tprogs-y += tracex1
 tprogs-y += tracex3
 tprogs-y += tracex4
 tprogs-y += tracex5
-tprogs-y += tracex6
 tprogs-y += trace_output
 tprogs-y += lathist
 tprogs-y += offwaketime
@@ -56,7 +55,6 @@ tracex1-objs := tracex1_user.o $(TRACE_HELPERS)
 tracex3-objs := tracex3_user.o
 tracex4-objs := tracex4_user.o
 tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
-tracex6-objs := tracex6_user.o
 trace_output-objs := trace_output_user.o
 lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
@@ -87,7 +85,6 @@ always-y += tracex1.bpf.o
 always-y += tracex3.bpf.o
 always-y += tracex4.bpf.o
 always-y += tracex5.bpf.o
-always-y += tracex6.bpf.o
 always-y += trace_output.bpf.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
diff --git a/samples/bpf/tracex6.bpf.c b/samples/bpf/tracex6.bpf.c
deleted file mode 100644
index 9b23b4737cfb..000000000000
--- a/samples/bpf/tracex6.bpf.c
+++ /dev/null
@@ -1,81 +0,0 @@
-#include "vmlinux.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-#include <bpf/bpf_core_read.h>
-
-struct {
-	__uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
-	__uint(key_size, sizeof(int));
-	__uint(value_size, sizeof(u32));
-	__uint(max_entries, 64);
-} counters SEC(".maps");
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, int);
-	__type(value, u64);
-	__uint(max_entries, 64);
-} values SEC(".maps");
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, int);
-	__type(value, struct bpf_perf_event_value);
-	__uint(max_entries, 64);
-} values2 SEC(".maps");
-
-SEC("kprobe/htab_map_get_next_key")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	u32 key = bpf_get_smp_processor_id();
-	u64 count, *val;
-	s64 error;
-
-	count = bpf_perf_event_read(&counters, key);
-	error = (s64)count;
-	if (error <= -2 && error >= -22)
-		return 0;
-
-	val = bpf_map_lookup_elem(&values, &key);
-	if (val)
-		*val = count;
-	else
-		bpf_map_update_elem(&values, &key, &count, BPF_NOEXIST);
-
-	return 0;
-}
-
-/*
- * Since *_map_lookup_elem can't be expected to trigger bpf programs
- * due to potential deadlocks (bpf_disable_instrumentation), this bpf
- * program will be attached to bpf_map_copy_value (which is called
- * from map_lookup_elem) and will only filter the hashtable type.
- */
-SEC("kprobe/bpf_map_copy_value")
-int BPF_KPROBE(bpf_prog2, struct bpf_map *map)
-{
-	u32 key = bpf_get_smp_processor_id();
-	struct bpf_perf_event_value *val, buf;
-	enum bpf_map_type type;
-	int error;
-
-	type = BPF_CORE_READ(map, map_type);
-	if (type != BPF_MAP_TYPE_HASH)
-		return 0;
-
-	error = bpf_perf_event_read_value(&counters, key, &buf, sizeof(buf));
-	if (error)
-		return 0;
-
-	val = bpf_map_lookup_elem(&values2, &key);
-	if (val)
-		*val = buf;
-	else
-		bpf_map_update_elem(&values2, &key, &buf, BPF_NOEXIST);
-
-	return 0;
-}
-
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/tracex6_user.c b/samples/bpf/tracex6_user.c
deleted file mode 100644
index ae811ac83bc2..000000000000
--- a/samples/bpf/tracex6_user.c
+++ /dev/null
@@ -1,222 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#define _GNU_SOURCE
-
-#include <assert.h>
-#include <fcntl.h>
-#include <linux/perf_event.h>
-#include <sched.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <sys/ioctl.h>
-#include <sys/time.h>
-#include <sys/types.h>
-#include <sys/wait.h>
-#include <unistd.h>
-
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-#include "perf-sys.h"
-
-#define SAMPLE_PERIOD  0x7fffffffffffffffULL
-
-/* counters, values, values2 */
-static int map_fd[3];
-
-static void check_on_cpu(int cpu, struct perf_event_attr *attr)
-{
-	struct bpf_perf_event_value value2;
-	int pmu_fd, error = 0;
-	cpu_set_t set;
-	__u64 value;
-
-	/* Move to target CPU */
-	CPU_ZERO(&set);
-	CPU_SET(cpu, &set);
-	assert(sched_setaffinity(0, sizeof(set), &set) == 0);
-	/* Open perf event and attach to the perf_event_array */
-	pmu_fd = sys_perf_event_open(attr, -1/*pid*/, cpu/*cpu*/, -1/*group_fd*/, 0);
-	if (pmu_fd < 0) {
-		fprintf(stderr, "sys_perf_event_open failed on CPU %d\n", cpu);
-		error = 1;
-		goto on_exit;
-	}
-	assert(bpf_map_update_elem(map_fd[0], &cpu, &pmu_fd, BPF_ANY) == 0);
-	assert(ioctl(pmu_fd, PERF_EVENT_IOC_ENABLE, 0) == 0);
-	/* Trigger the kprobe */
-	bpf_map_get_next_key(map_fd[1], &cpu, NULL);
-	/* Check the value */
-	if (bpf_map_lookup_elem(map_fd[1], &cpu, &value)) {
-		fprintf(stderr, "Value missing for CPU %d\n", cpu);
-		error = 1;
-		goto on_exit;
-	} else {
-		fprintf(stderr, "CPU %d: %llu\n", cpu, value);
-	}
-	/* The above bpf_map_lookup_elem should trigger the second kprobe */
-	if (bpf_map_lookup_elem(map_fd[2], &cpu, &value2)) {
-		fprintf(stderr, "Value2 missing for CPU %d\n", cpu);
-		error = 1;
-		goto on_exit;
-	} else {
-		fprintf(stderr, "CPU %d: counter: %llu, enabled: %llu, running: %llu\n", cpu,
-			value2.counter, value2.enabled, value2.running);
-	}
-
-on_exit:
-	assert(bpf_map_delete_elem(map_fd[0], &cpu) == 0 || error);
-	assert(ioctl(pmu_fd, PERF_EVENT_IOC_DISABLE, 0) == 0 || error);
-	assert(close(pmu_fd) == 0 || error);
-	assert(bpf_map_delete_elem(map_fd[1], &cpu) == 0 || error);
-	exit(error);
-}
-
-static void test_perf_event_array(struct perf_event_attr *attr,
-				  const char *name)
-{
-	int i, status, nr_cpus = sysconf(_SC_NPROCESSORS_CONF);
-	pid_t pid[nr_cpus];
-	int err = 0;
-
-	printf("Test reading %s counters\n", name);
-
-	for (i = 0; i < nr_cpus; i++) {
-		pid[i] = fork();
-		assert(pid[i] >= 0);
-		if (pid[i] == 0) {
-			check_on_cpu(i, attr);
-			exit(1);
-		}
-	}
-
-	for (i = 0; i < nr_cpus; i++) {
-		assert(waitpid(pid[i], &status, 0) == pid[i]);
-		err |= status;
-	}
-
-	if (err)
-		printf("Test: %s FAILED\n", name);
-}
-
-static void test_bpf_perf_event(void)
-{
-	struct perf_event_attr attr_cycles = {
-		.freq = 0,
-		.sample_period = SAMPLE_PERIOD,
-		.inherit = 0,
-		.type = PERF_TYPE_HARDWARE,
-		.read_format = 0,
-		.sample_type = 0,
-		.config = PERF_COUNT_HW_CPU_CYCLES,
-	};
-	struct perf_event_attr attr_clock = {
-		.freq = 0,
-		.sample_period = SAMPLE_PERIOD,
-		.inherit = 0,
-		.type = PERF_TYPE_SOFTWARE,
-		.read_format = 0,
-		.sample_type = 0,
-		.config = PERF_COUNT_SW_CPU_CLOCK,
-	};
-	struct perf_event_attr attr_raw = {
-		.freq = 0,
-		.sample_period = SAMPLE_PERIOD,
-		.inherit = 0,
-		.type = PERF_TYPE_RAW,
-		.read_format = 0,
-		.sample_type = 0,
-		/* Intel Instruction Retired */
-		.config = 0xc0,
-	};
-	struct perf_event_attr attr_l1d_load = {
-		.freq = 0,
-		.sample_period = SAMPLE_PERIOD,
-		.inherit = 0,
-		.type = PERF_TYPE_HW_CACHE,
-		.read_format = 0,
-		.sample_type = 0,
-		.config =
-			PERF_COUNT_HW_CACHE_L1D |
-			(PERF_COUNT_HW_CACHE_OP_READ << 8) |
-			(PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16),
-	};
-	struct perf_event_attr attr_llc_miss = {
-		.freq = 0,
-		.sample_period = SAMPLE_PERIOD,
-		.inherit = 0,
-		.type = PERF_TYPE_HW_CACHE,
-		.read_format = 0,
-		.sample_type = 0,
-		.config =
-			PERF_COUNT_HW_CACHE_LL |
-			(PERF_COUNT_HW_CACHE_OP_READ << 8) |
-			(PERF_COUNT_HW_CACHE_RESULT_MISS << 16),
-	};
-	struct perf_event_attr attr_msr_tsc = {
-		.freq = 0,
-		.sample_period = 0,
-		.inherit = 0,
-		/* From /sys/bus/event_source/devices/msr/ */
-		.type = 7,
-		.read_format = 0,
-		.sample_type = 0,
-		.config = 0,
-	};
-
-	test_perf_event_array(&attr_cycles, "HARDWARE-cycles");
-	test_perf_event_array(&attr_clock, "SOFTWARE-clock");
-	test_perf_event_array(&attr_raw, "RAW-instruction-retired");
-	test_perf_event_array(&attr_l1d_load, "HW_CACHE-L1D-load");
-
-	/* below tests may fail in qemu */
-	test_perf_event_array(&attr_llc_miss, "HW_CACHE-LLC-miss");
-	test_perf_event_array(&attr_msr_tsc, "Dynamic-msr-tsc");
-}
-
-int main(int argc, char **argv)
-{
-	struct bpf_link *links[2];
-	struct bpf_program *prog;
-	struct bpf_object *obj;
-	char filename[256];
-	int i = 0;
-
-	snprintf(filename, sizeof(filename), "%s.bpf.o", argv[0]);
-	obj = bpf_object__open_file(filename, NULL);
-	if (libbpf_get_error(obj)) {
-		fprintf(stderr, "ERROR: opening BPF object file failed\n");
-		return 0;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		fprintf(stderr, "ERROR: loading BPF object file failed\n");
-		goto cleanup;
-	}
-
-	map_fd[0] = bpf_object__find_map_fd_by_name(obj, "counters");
-	map_fd[1] = bpf_object__find_map_fd_by_name(obj, "values");
-	map_fd[2] = bpf_object__find_map_fd_by_name(obj, "values2");
-	if (map_fd[0] < 0 || map_fd[1] < 0 || map_fd[2] < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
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
-	test_bpf_perf_event();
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

