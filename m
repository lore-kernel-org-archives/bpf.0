Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520684;
	b=NiSNqR/3tm2A71rI0ZI1y3d0uGlcW4i6Bl3rmil2bDQxlRvm38Ei/USdKv3OmlYow/c2
	 CNC54ItS/LUN++YCWJv2CFokEU/AgfZm67trM5qS+0HGd32if29HJfmWROsQpuh0eNCyT
	 rV2grIeSb8wB+N0wPSZZgvNhHW4G9nheVnMPCvPQzkKupklqsB6zam8Eyuvg9xyzFt5zz
	 NJdFDas6rLga1cXniwKaq/0xlPPLtE40ToE8/PFUrlpOMo6qXHcnzdhOz+WhmcFnbmXeG
	 Wpcxfnf0YJPtITalNy/01egsPSHxDhgtQBxLOmFpk6cxML+kR7mcy5OUW+UKPfZpKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520684;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=wrBQmMI+WbBRvNmtoMWE/Fmf3wx+cpGyDVNUA3bnoBo=;
	b=TCnK4XMc8NuO26TKNE1zMXcR9zSCnUpxUDY/Z2M6Y6RE/V/e7QWAqeetLhh8QHZWcBev
	 Jf5zFERi1NiqmDMpE1ue1x8KJ0F2CFQVW7LL++SlTTGUN053AoZtoLkjlcomtJX5TZDVJ
	 Q63emSXXRK/+3aGp0hTIcgX4awq8ZCDMOwxAuJ0sWt0rWBkpDYTnZ709mRQgzL8aljHwa
	 ax12fZY4cGnoo7y1Hkg/7998aAxmqpqrF3vIVtsn39xDyVrglZtbaS0TWwWHjhoFyZeUL
	 +EOF69nENAq4SkJvrzUjkWy2qun8siw7Pb97J81bCrb+RH5KcL4wK+o082Mcz7ss+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lDgRGStg;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B03606A69D;
	Thu, 17 Dec 2026 15:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B03606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lDgRGStg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 82190C072A4;
	Thu, 17 Dec 2026 15:18:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E609D604ED;
	Thu, 17 Dec 2026 15:18:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18A62103C1249;
	Thu, 17 Dec 2026 16:17:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520681; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wrBQmMI+WbBRvNmtoMWE/Fmf3wx+cpGyDVNUA3bnoBo=;
	b=lDgRGStgVVrxHfuEeI/mee+2gqNb4XU61GLGugnuMrZXdSLD7VhygYKRan/X8EuP+wsuU5
	XHRwu+x4o2aNDFVJB5Uez+hLjDfkc9iSY8utcrKYe71SudWsAqCHlO5p4EPO9Reyt5zFBN
	M79D0HWy6xQ0AlqXRt9jAO4IP7aSUfdtrh1j600w5ocf/3zVhmK9aknGQtYDjZzoMWuLVT
	sXxUzAppvFeSlVsN0pwj6sdphCjrcoyQmLdxDaefWXE3jpBe/aHP+0C9NEJ+TFgoAnFjro
	SvYXCOjOoAMERQE2wS0/oTQ9GNnna3PyEbUac+1i7ld4Cn2+d8Vc67I6ngC7Qw==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:30 +0100
Subject: [PATCH bpf-next 8/8] samples/bpf: drop the lathist sample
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
Message-Id: <20261217-drop_kprobe_samples-v1-8-561ac9b1a3b9@bootlin.com>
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

The lathist sample showcases how to measure scheduling latency due to
preemption being disabled. It attaches kprobe programs on
trace_preempt_on/trace_preempt_off and record off/on duration in an
array map, allowing userspace to reconstruct the corresponding data as
histograms.

The bpf features exposed in this sample are already covered in bpf
selftests:
- kprobe/kretprobe programs are used as a base for plenty of selftests,
  either for kprobes testing or for other features
- basic helpers (map lookup/update on a simple array map,
  get_smp_processor_id, ktime_get_ns) are also used in many selftests.
  That's also true for the atomic increment used in the second program

Drop this sample, as it overlaps with existing selftests.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |   1 -
 samples/bpf/Makefile       |   3 --
 samples/bpf/lathist_kern.c |  99 ----------------------------------
 samples/bpf/lathist_user.c | 130 ---------------------------------------------
 4 files changed, 233 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 6bb9a3c31f1b..fd6ae73b19f6 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -3,7 +3,6 @@ cpustat
 fds_example
 hbm
 ibumad
-lathist
 lwt_len_hist
 map_perf_test
 per_socket_stats_example
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 540085e16cc9..58c4a413a89a 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -12,7 +12,6 @@ tprogs-y += fds_example
 tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
-tprogs-y += lathist
 tprogs-y += spintest
 tprogs-y += map_perf_test
 tprogs-y += xdp_router_ipv4
@@ -44,7 +43,6 @@ fds_example-objs := fds_example.o
 sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
-lathist-objs := lathist_user.o
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
 map_perf_test-objs := map_perf_test_user.o
 tc_l2_redirect-objs := tc_l2_redirect_user.o
@@ -69,7 +67,6 @@ always-y += sockex2_kern.o
 always-y += sockex3_kern.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
-always-y += lathist_kern.o
 always-y += spintest.bpf.o
 always-y += map_perf_test.bpf.o
 always-y += parse_varlen.o parse_simple.o parse_ldabs.o
diff --git a/samples/bpf/lathist_kern.c b/samples/bpf/lathist_kern.c
deleted file mode 100644
index 4adfcbbe6ef4..000000000000
--- a/samples/bpf/lathist_kern.c
+++ /dev/null
@@ -1,99 +0,0 @@
-/* Copyright (c) 2013-2015 PLUMgrid, http://plumgrid.com
- * Copyright (c) 2015 BMW Car IT GmbH
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include <linux/version.h>
-#include <linux/ptrace.h>
-#include <uapi/linux/bpf.h>
-#include <bpf/bpf_helpers.h>
-
-#define MAX_ENTRIES	20
-#define MAX_CPU		4
-
-/* We need to stick to static allocated memory (an array instead of
- * hash table) because managing dynamic memory from the
- * trace_preempt_[on|off] tracepoints hooks is not supported.
- */
-
-struct {
-	__uint(type, BPF_MAP_TYPE_ARRAY);
-	__type(key, int);
-	__type(value, u64);
-	__uint(max_entries, MAX_CPU);
-} my_map SEC(".maps");
-
-SEC("kprobe/trace_preempt_off")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	int cpu = bpf_get_smp_processor_id();
-	u64 *ts = bpf_map_lookup_elem(&my_map, &cpu);
-
-	if (ts)
-		*ts = bpf_ktime_get_ns();
-
-	return 0;
-}
-
-static unsigned int log2(unsigned int v)
-{
-	unsigned int r;
-	unsigned int shift;
-
-	r = (v > 0xFFFF) << 4; v >>= r;
-	shift = (v > 0xFF) << 3; v >>= shift; r |= shift;
-	shift = (v > 0xF) << 2; v >>= shift; r |= shift;
-	shift = (v > 0x3) << 1; v >>= shift; r |= shift;
-	r |= (v >> 1);
-
-	return r;
-}
-
-static unsigned int log2l(unsigned long v)
-{
-	unsigned int hi = v >> 32;
-
-	if (hi)
-		return log2(hi) + 32;
-	else
-		return log2(v);
-}
-
-struct {
-	__uint(type, BPF_MAP_TYPE_ARRAY);
-	__type(key, int);
-	__type(value, long);
-	__uint(max_entries, MAX_CPU * MAX_ENTRIES);
-} my_lat SEC(".maps");
-
-SEC("kprobe/trace_preempt_on")
-int bpf_prog2(struct pt_regs *ctx)
-{
-	u64 *ts, cur_ts, delta;
-	int key, cpu;
-	long *val;
-
-	cpu = bpf_get_smp_processor_id();
-	ts = bpf_map_lookup_elem(&my_map, &cpu);
-	if (!ts)
-		return 0;
-
-	cur_ts = bpf_ktime_get_ns();
-	delta = log2l(cur_ts - *ts);
-
-	if (delta > MAX_ENTRIES - 1)
-		delta = MAX_ENTRIES - 1;
-
-	key = cpu * MAX_ENTRIES + delta;
-	val = bpf_map_lookup_elem(&my_lat, &key);
-	if (val)
-		__sync_fetch_and_add((long *)val, 1);
-
-	return 0;
-
-}
-
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/lathist_user.c b/samples/bpf/lathist_user.c
deleted file mode 100644
index 7d8ff2418303..000000000000
--- a/samples/bpf/lathist_user.c
+++ /dev/null
@@ -1,130 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/* Copyright (c) 2013-2015 PLUMgrid, http://plumgrid.com
- * Copyright (c) 2015 BMW Car IT GmbH
- */
-#include <stdio.h>
-#include <unistd.h>
-#include <stdlib.h>
-#include <signal.h>
-#include <bpf/libbpf.h>
-#include <bpf/bpf.h>
-
-#define MAX_ENTRIES	20
-#define MAX_CPU		4
-#define MAX_STARS	40
-
-struct cpu_hist {
-	long data[MAX_ENTRIES];
-	long max;
-};
-
-static struct cpu_hist cpu_hist[MAX_CPU];
-
-static void stars(char *str, long val, long max, int width)
-{
-	int i;
-
-	for (i = 0; i < (width * val / max) - 1 && i < width - 1; i++)
-		str[i] = '*';
-	if (val > max)
-		str[i - 1] = '+';
-	str[i] = '\0';
-}
-
-static void print_hist(void)
-{
-	char starstr[MAX_STARS];
-	struct cpu_hist *hist;
-	int i, j;
-
-	/* clear screen */
-	printf("\033[2J");
-
-	for (j = 0; j < MAX_CPU; j++) {
-		hist = &cpu_hist[j];
-
-		/* ignore CPUs without data (maybe offline?) */
-		if (hist->max == 0)
-			continue;
-
-		printf("CPU %d\n", j);
-		printf("      latency        : count     distribution\n");
-		for (i = 1; i <= MAX_ENTRIES; i++) {
-			stars(starstr, hist->data[i - 1], hist->max, MAX_STARS);
-			printf("%8ld -> %-8ld : %-8ld |%-*s|\n",
-				(1l << i) >> 1, (1l << i) - 1,
-				hist->data[i - 1], MAX_STARS, starstr);
-		}
-	}
-}
-
-static void get_data(int fd)
-{
-	long key, value;
-	int c, i;
-
-	for (i = 0; i < MAX_CPU; i++)
-		cpu_hist[i].max = 0;
-
-	for (c = 0; c < MAX_CPU; c++) {
-		for (i = 0; i < MAX_ENTRIES; i++) {
-			key = c * MAX_ENTRIES + i;
-			bpf_map_lookup_elem(fd, &key, &value);
-
-			cpu_hist[c].data[i] = value;
-			if (value > cpu_hist[c].max)
-				cpu_hist[c].max = value;
-		}
-	}
-}
-
-int main(int argc, char **argv)
-{
-	struct bpf_link *links[2];
-	struct bpf_program *prog;
-	struct bpf_object *obj;
-	char filename[256];
-	int map_fd, i = 0;
-
-	snprintf(filename, sizeof(filename), "%s_kern.o", argv[0]);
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
-	map_fd = bpf_object__find_map_fd_by_name(obj, "my_lat");
-	if (map_fd < 0) {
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
-	while (1) {
-		get_data(map_fd);
-		print_hist();
-		sleep(5);
-	}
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

