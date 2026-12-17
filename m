Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520674;
	b=Co3sn5nUNk1BWPvRZIgokwc0NK9Q6/ILIcQnGLM7K9vBmDz/XrUpuif1y4o5DxVYL7pg
	 ZU3qKK9egJTTzTH2wOLNNqfNgGmLw2kz3aZIQGkF2i/IDlTKQCJOQNsj1e76mCwGPjTFs
	 Ixzxs0UpnU9klkf05dND5MxBJ9PPDZvmFcBCRAUgnyJ3pW/12lwYamS4ayVhsjvflaoYO
	 b5v0xIvL5e35TKgGRe04WUpMxANK4Jj65zdjCTDsJ0+GM7iljAbKL48VT3al/V7GMX919
	 HKoINOdZJC57D4rozxa6zIBCM4SutA1nVru9msaRv/TvOSruYbaJ5in6coe2oPP9/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520674;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=h7fca5iXT7a//Tf3nOalA/uV+np7SVyqXnhlVmjzRjU=;
	b=Q1JnyHuLSW9LR4f1i4boUmKmY+40xpKbpkbuzAdQe4TYiDoK4ngz3t8YZqUNWaYtBrVp
	 Z3FG1I3FO4DH6Jcld+13lL8T8h9QbNXvVI+b+uihTCMTohlmbIn4PBGCfw09J4t4fP0pP
	 7x78AukhJlNq3pViTXH5xLo/ITBuRIIW8BOjBHMa0M0nHazLP+GJ9t4gogapsDxnpVaT4
	 YWaYA7DFDP9Ss8gw5liH05mwvtEL1ikbkmI6viiI6L9qI8M3746ytHfuXtgOGifp9cyST
	 2Ey7yL24dGxBA7zqQwNxBe5/IONlHJWujWVVcfD/OQ1dABjHCUWetsPlLfv/2EyTOGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WsTpEtT2;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F66606A32E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F66606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WsTpEtT2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C1D134E419FF;
	Thu, 17 Dec 2026 15:17:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95BCE604ED;
	Thu, 17 Dec 2026 15:17:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D40DF103C1F49;
	Thu, 17 Dec 2026 16:17:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520671; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=h7fca5iXT7a//Tf3nOalA/uV+np7SVyqXnhlVmjzRjU=;
	b=WsTpEtT2j8c0AkDq1tiC6qn3Khad9v2u6w4f0ZZXcqlVneedePaBZvtfJqaNWyuPNccRPi
	SKH5rsrAk0EkFTli27MlsVybaY/p8ig4zU2s+2vtdb8vswIkoxsRV+JeEN04xXFfFK8f4G
	hm/PTdBabHGE/UD/E9wR1PjoEYcTE58ubPCSNdfPfxqMWsaZfrhe6DsV2Es8kxBaV3dunn
	ZyJ/Z44GyixwVAFWWI02xVyLwwOfpIPZJrfwIK9pMfHTmXXosp0Ics8uhlxWESfhtNEhE2
	56lTVV3z0A50BHaB4a5RuAM3aYW74Des4zW2fufMkN98gS+eDUCDwCZL4llL7w==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:26 +0100
Subject: [PATCH bpf-next 4/8] samples/bpf: drop the tracex3 sample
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
Message-Id: <20261217-drop_kprobe_samples-v1-4-561ac9b1a3b9@bootlin.com>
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

The tracex3 sample attaches tracepoint programs in the block subsystem
and stores in a hashmap keyed by the device/sector couple the
transaction start time and end time. It aggregates all the computed
durations in a histogram stored and passed to userspace through a
per-cpu map. All those features are already covered in bpf selftests:

- tracepoint attachment is covered in test_tracepoint
- hashmap and per-cpu array maps are used in plenty of tests
- the programs just manipulate the tracepoint data and save it into maps

Drop the sample.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |   1 -
 samples/bpf/Makefile       |   3 -
 samples/bpf/tracex3.bpf.c  | 100 -------------------------
 samples/bpf/tracex3_user.c | 183 ---------------------------------------------
 4 files changed, 287 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 48dbb3fe2e6e..7eed1d6c3590 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -26,7 +26,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-tracex3
 tracex4
 tracex5
 xdp_adjust_tail
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 72e0897e211b..492fd2054865 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -12,7 +12,6 @@ tprogs-y += fds_example
 tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
-tprogs-y += tracex3
 tprogs-y += tracex4
 tprogs-y += tracex5
 tprogs-y += lathist
@@ -48,7 +47,6 @@ fds_example-objs := fds_example.o
 sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
-tracex3-objs := tracex3_user.o
 tracex4-objs := tracex4_user.o
 tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
 lathist-objs := lathist_user.o
@@ -75,7 +73,6 @@ always-y := $(tprogs-y)
 always-y += sockex1_kern.o
 always-y += sockex2_kern.o
 always-y += sockex3_kern.o
-always-y += tracex3.bpf.o
 always-y += tracex4.bpf.o
 always-y += tracex5.bpf.o
 always-y += tcbpf1_kern.o
diff --git a/samples/bpf/tracex3.bpf.c b/samples/bpf/tracex3.bpf.c
deleted file mode 100644
index 41f37966f5f5..000000000000
--- a/samples/bpf/tracex3.bpf.c
+++ /dev/null
@@ -1,100 +0,0 @@
-/* Copyright (c) 2013-2015 PLUMgrid, http://plumgrid.com
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include "vmlinux.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-
-struct start_key {
-	dev_t dev;
-	u32 _pad;
-	sector_t sector;
-};
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, long);
-	__type(value, u64);
-	__uint(max_entries, 4096);
-} my_map SEC(".maps");
-
-/* from /sys/kernel/tracing/events/block/block_io_start/format */
-SEC("tracepoint/block/block_io_start")
-int bpf_prog1(struct trace_event_raw_block_rq *ctx)
-{
-	u64 val = bpf_ktime_get_ns();
-	struct start_key key = {
-		.dev = ctx->dev,
-		.sector = ctx->sector
-	};
-
-	bpf_map_update_elem(&my_map, &key, &val, BPF_ANY);
-	return 0;
-}
-
-static unsigned int log2l(unsigned long long n)
-{
-#define S(k) if (n >= (1ull << k)) { i += k; n >>= k; }
-	int i = -(n == 0);
-	S(32); S(16); S(8); S(4); S(2); S(1);
-	return i;
-#undef S
-}
-
-#define SLOTS 100
-
-struct {
-	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
-	__uint(key_size, sizeof(u32));
-	__uint(value_size, sizeof(u64));
-	__uint(max_entries, SLOTS);
-} lat_map SEC(".maps");
-
-/* from /sys/kernel/tracing/events/block/block_io_done/format */
-SEC("tracepoint/block/block_io_done")
-int bpf_prog2(struct trace_event_raw_block_rq *ctx)
-{
-	struct start_key key = {
-		.dev = ctx->dev,
-		.sector = ctx->sector
-	};
-
-	u64 *value, l, base;
-	u32 index;
-
-	value = bpf_map_lookup_elem(&my_map, &key);
-	if (!value)
-		return 0;
-
-	u64 cur_time = bpf_ktime_get_ns();
-	u64 delta = cur_time - *value;
-
-	bpf_map_delete_elem(&my_map, &key);
-
-	/* the lines below are computing index = log10(delta)*10
-	 * using integer arithmetic
-	 * index = 29 ~ 1 usec
-	 * index = 59 ~ 1 msec
-	 * index = 89 ~ 1 sec
-	 * index = 99 ~ 10sec or more
-	 * log10(x)*10 = log2(x)*10/log2(10) = log2(x)*3
-	 */
-	l = log2l(delta);
-	base = 1ll << l;
-	index = (l * 64 + (delta - base) * 64 / base) * 3 / 64;
-
-	if (index >= SLOTS)
-		index = SLOTS - 1;
-
-	value = bpf_map_lookup_elem(&lat_map, &index);
-	if (value)
-		*value += 1;
-
-	return 0;
-}
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/tracex3_user.c b/samples/bpf/tracex3_user.c
deleted file mode 100644
index 1002eb0323b4..000000000000
--- a/samples/bpf/tracex3_user.c
+++ /dev/null
@@ -1,183 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/* Copyright (c) 2013-2015 PLUMgrid, http://plumgrid.com
- */
-#include <stdio.h>
-#include <stdlib.h>
-#include <signal.h>
-#include <unistd.h>
-#include <stdbool.h>
-#include <string.h>
-
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-#include "bpf_util.h"
-
-#define SLOTS 100
-
-static void clear_stats(int fd)
-{
-	unsigned int nr_cpus = bpf_num_possible_cpus();
-	__u64 values[nr_cpus];
-	__u32 key;
-
-	memset(values, 0, sizeof(values));
-	for (key = 0; key < SLOTS; key++)
-		bpf_map_update_elem(fd, &key, values, BPF_ANY);
-}
-
-const char *color[] = {
-	"\033[48;5;255m",
-	"\033[48;5;252m",
-	"\033[48;5;250m",
-	"\033[48;5;248m",
-	"\033[48;5;246m",
-	"\033[48;5;244m",
-	"\033[48;5;242m",
-	"\033[48;5;240m",
-	"\033[48;5;238m",
-	"\033[48;5;236m",
-	"\033[48;5;234m",
-	"\033[48;5;232m",
-};
-const int num_colors = ARRAY_SIZE(color);
-
-const char nocolor[] = "\033[00m";
-
-const char *sym[] = {
-	" ",
-	" ",
-	".",
-	".",
-	"*",
-	"*",
-	"o",
-	"o",
-	"O",
-	"O",
-	"#",
-	"#",
-};
-
-bool full_range = false;
-bool text_only = false;
-
-static void print_banner(void)
-{
-	if (full_range)
-		printf("|1ns     |10ns     |100ns    |1us      |10us     |100us"
-		       "    |1ms      |10ms     |100ms    |1s       |10s\n");
-	else
-		printf("|1us      |10us     |100us    |1ms      |10ms     "
-		       "|100ms    |1s       |10s\n");
-}
-
-static void print_hist(int fd)
-{
-	unsigned int nr_cpus = bpf_num_possible_cpus();
-	__u64 total_events = 0;
-	long values[nr_cpus];
-	__u64 max_cnt = 0;
-	__u64 cnt[SLOTS];
-	__u64 value;
-	__u32 key;
-	int i;
-
-	for (key = 0; key < SLOTS; key++) {
-		bpf_map_lookup_elem(fd, &key, values);
-		value = 0;
-		for (i = 0; i < nr_cpus; i++)
-			value += values[i];
-		cnt[key] = value;
-		total_events += value;
-		if (value > max_cnt)
-			max_cnt = value;
-	}
-	clear_stats(fd);
-	for (key = full_range ? 0 : 29; key < SLOTS; key++) {
-		int c = num_colors * cnt[key] / (max_cnt + 1);
-
-		if (text_only)
-			printf("%s", sym[c]);
-		else
-			printf("%s %s", color[c], nocolor);
-	}
-	printf(" # %lld\n", total_events);
-}
-
-int main(int ac, char **argv)
-{
-	struct bpf_link *links[2];
-	struct bpf_program *prog;
-	struct bpf_object *obj;
-	char filename[256];
-	int map_fd, i, j = 0;
-
-	for (i = 1; i < ac; i++) {
-		if (strcmp(argv[i], "-a") == 0) {
-			full_range = true;
-		} else if (strcmp(argv[i], "-t") == 0) {
-			text_only = true;
-		} else if (strcmp(argv[i], "-h") == 0) {
-			printf("Usage:\n"
-			       "  -a display wider latency range\n"
-			       "  -t text only\n");
-			return 1;
-		}
-	}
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
-	map_fd = bpf_object__find_map_fd_by_name(obj, "lat_map");
-	if (map_fd < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	bpf_object__for_each_program(prog, obj) {
-		links[j] = bpf_program__attach(prog);
-		if (libbpf_get_error(links[j])) {
-			fprintf(stderr, "ERROR: bpf_program__attach failed\n");
-			links[j] = NULL;
-			goto cleanup;
-		}
-		j++;
-	}
-
-	printf("  heatmap of IO latency\n");
-	if (text_only)
-		printf("  %s", sym[num_colors - 1]);
-	else
-		printf("  %s %s", color[num_colors - 1], nocolor);
-	printf(" - many events with this latency\n");
-
-	if (text_only)
-		printf("  %s", sym[0]);
-	else
-		printf("  %s %s", color[0], nocolor);
-	printf(" - few events\n");
-
-	for (i = 0; ; i++) {
-		if (i % 20 == 0)
-			print_banner();
-		print_hist(map_fd);
-		sleep(2);
-	}
-
-cleanup:
-	for (j--; j >= 0; j--)
-		bpf_link__destroy(links[j]);
-
-	bpf_object__close(obj);
-	return 0;
-}

-- 
2.56.1

