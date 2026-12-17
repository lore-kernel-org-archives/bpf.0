Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520668;
	b=P14EkqUn2D9pIWPrFnuhKYURadlstF4L058d0sDi+HfmC99JagQZj3Ni6A/fyCIUKPSw
	 Zmjuh0HpeLZ76qz1AW/JuKHNrkKM1BzUjg+GOWxpKlbFN/j1jKG74qOKmb1H1NlaSJv4N
	 Vh58QmW0Jxca+1HH3OI6Q/Ui03yu1wNoBQB/CeS8qnodH4jICYfiaB1uafQqKoWR561ch
	 tau56Qy2LnFR4uGZjyeuLhWO0gbS23LyObgQxs3CLCXcAksIVmq5BeJMg6+RB/1YWDcEW
	 fgluDfKFnrWsyoUB678aI0R9mE6jfg8wzZW75kJrMRVO991M28fyo1wgvPIgTdYsaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520668;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=L1D13qVMjh1VtArE3MWTTDKxuKVw0HEy+bjxZkyDjXo=;
	b=mFZHcQxy1QZKjAW7r4NKgEax3NjnXY0o6W79KFysItK+W1o0lWpYMxjJ4JxFYE1dXhQ8
	 Tsy5NRh3Flo5TWc0lGfJjEyy1PuxzkJRjlIDem2gHiK2VnwuLBsXuBvlmvDrgvqGXVPJ3
	 as3Jsh0fqaHk3GpG3Tkj9cMB1pDmFaBtDym5GKa1rq6fWHbB6x7U02bigsX14h+s7iicb
	 s3vUWp2s6lPboLFB2MxKLAVj/9XcjIahjIS88Dm7leVLPU7YrJ+/6ozRhXI046Vz3XR6o
	 WRPYzd+gMpL3AnXpwskM6ZFWLNBMuQAxD4P3670vxvRsFBxjCXPoaDSYN7Jm+iCm62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yf83dJWt;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE20606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yf83dJWt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EB205C072A5;
	Thu, 17 Dec 2026 15:18:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5656A604ED;
	Thu, 17 Dec 2026 15:17:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBF8D103C1DBC;
	Thu, 17 Dec 2026 16:17:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520665; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=L1D13qVMjh1VtArE3MWTTDKxuKVw0HEy+bjxZkyDjXo=;
	b=Yf83dJWt/y0ZioKAcRp27hIoVZwDkwtdSqk328y9IQNNxCRgIP5bEwWU4GwL/uojBSI1Ry
	ka4yYC152WAf/eijcAL6pmsrBiWiDzRFYMjGrx9anhf21UgOaua7J40jsjZEWyYNaGJtFo
	oKqu0J4keb6yGW0nh69h6PP7GSpuBtuNhwcgJCVxZmJ49fI7RDEshB4ELQyXwZ/jg7y2Ft
	pPvgW8HOsGhz4xbqcSmgvv3X0Lp7maO9kDOsQ3U6Hm83RATrzXq+iWec4gbbTVf96M6CEj
	kp2IBCq/GRuFI6ryt6tl18WtpkTCkNpRF1bcj2jI0OqA1tZ7PNbevf3REH3/yQ==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:24 +0100
Subject: [PATCH bpf-next 2/8] samples/bpf: drop the trace_output sample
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
Message-Id: <20261217-drop_kprobe_samples-v1-2-561ac9b1a3b9@bootlin.com>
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

The trace_output sample showcases how to attach a kprobe program to a
system calls (through a kprobe) to monitor on which CPU a specific PID
emits system calls. The selftests already cover all those aspects:
- syscalls attachment is covered in test_attach_probe or
  bpf_syscall_macro
- processor id and comm retrieval are used in a lot of selftests
- data passing through a perf event array map is covered in
  test_perf_buffer

Drop the overlapping sample.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore          |   1 -
 samples/bpf/Makefile            |   4 --
 samples/bpf/trace_output.bpf.c  |  29 -----------
 samples/bpf/trace_output_user.c | 105 ----------------------------------------
 4 files changed, 139 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index b5b2ba63bea6..18bc7fc01de9 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -26,7 +26,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-trace_output
 tracex1
 tracex3
 tracex4
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 314026493e8c..758981d73b6c 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -16,7 +16,6 @@ tprogs-y += tracex1
 tprogs-y += tracex3
 tprogs-y += tracex4
 tprogs-y += tracex5
-tprogs-y += trace_output
 tprogs-y += lathist
 tprogs-y += offwaketime
 tprogs-y += spintest
@@ -54,7 +53,6 @@ tracex1-objs := tracex1_user.o $(TRACE_HELPERS)
 tracex3-objs := tracex3_user.o
 tracex4-objs := tracex4_user.o
 tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
-trace_output-objs := trace_output_user.o
 lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
@@ -83,7 +81,6 @@ always-y += tracex1.bpf.o
 always-y += tracex3.bpf.o
 always-y += tracex4.bpf.o
 always-y += tracex5.bpf.o
-always-y += trace_output.bpf.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
 always-y += lathist_kern.o
@@ -160,7 +157,6 @@ endif
 TPROGS_LDLIBS			+= $(LIBBPF) -lelf -lz
 TPROGLDLIBS_xdp_router_ipv4	+= -lm -pthread
 TPROGLDLIBS_tracex4		+= -lrt
-TPROGLDLIBS_trace_output	+= -lrt
 TPROGLDLIBS_map_perf_test	+= -lrt
 
 # Allows pointing LLC/CLANG to a LLVM backend with bpf support, redefine on cmdline:
diff --git a/samples/bpf/trace_output.bpf.c b/samples/bpf/trace_output.bpf.c
deleted file mode 100644
index 565a73b51b04..000000000000
--- a/samples/bpf/trace_output.bpf.c
+++ /dev/null
@@ -1,29 +0,0 @@
-#include "vmlinux.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-
-struct {
-	__uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
-	__uint(key_size, sizeof(int));
-	__uint(value_size, sizeof(u32));
-	__uint(max_entries, 2);
-} my_map SEC(".maps");
-
-SEC("ksyscall/write")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	struct S {
-		u64 pid;
-		u64 cookie;
-	} data;
-
-	data.pid = bpf_get_current_pid_tgid();
-	data.cookie = 0x12345678;
-
-	bpf_perf_event_output(ctx, &my_map, 0, &data, sizeof(data));
-
-	return 0;
-}
-
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/trace_output_user.c b/samples/bpf/trace_output_user.c
deleted file mode 100644
index d316fd2c8e24..000000000000
--- a/samples/bpf/trace_output_user.c
+++ /dev/null
@@ -1,105 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-#include <stdio.h>
-#include <fcntl.h>
-#include <poll.h>
-#include <time.h>
-#include <signal.h>
-#include <bpf/libbpf.h>
-
-static __u64 time_get_ns(void)
-{
-	struct timespec ts;
-
-	clock_gettime(CLOCK_MONOTONIC, &ts);
-	return ts.tv_sec * 1000000000ull + ts.tv_nsec;
-}
-
-static __u64 start_time;
-static __u64 cnt;
-
-#define MAX_CNT 100000ll
-
-static void print_bpf_output(void *ctx, int cpu, void *data, __u32 size)
-{
-	struct {
-		__u64 pid;
-		__u64 cookie;
-	} *e = data;
-
-	if (e->cookie != 0x12345678) {
-		printf("BUG pid %llx cookie %llx sized %d\n",
-		       e->pid, e->cookie, size);
-		return;
-	}
-
-	cnt++;
-
-	if (cnt == MAX_CNT) {
-		printf("recv %lld events per sec\n",
-		       MAX_CNT * 1000000000ll / (time_get_ns() - start_time));
-		return;
-	}
-}
-
-int main(int argc, char **argv)
-{
-	struct bpf_link *link = NULL;
-	struct bpf_program *prog;
-	struct perf_buffer *pb;
-	struct bpf_object *obj;
-	int map_fd, ret = 0;
-	char filename[256];
-	FILE *f;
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
-	map_fd = bpf_object__find_map_fd_by_name(obj, "my_map");
-	if (map_fd < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	prog = bpf_object__find_program_by_name(obj, "bpf_prog1");
-	if (libbpf_get_error(prog)) {
-		fprintf(stderr, "ERROR: finding a prog in obj file failed\n");
-		goto cleanup;
-	}
-
-	link = bpf_program__attach(prog);
-	if (libbpf_get_error(link)) {
-		fprintf(stderr, "ERROR: bpf_program__attach failed\n");
-		link = NULL;
-		goto cleanup;
-	}
-
-	pb = perf_buffer__new(map_fd, 8, print_bpf_output, NULL, NULL, NULL);
-	ret = libbpf_get_error(pb);
-	if (ret) {
-		printf("failed to setup perf_buffer: %d\n", ret);
-		return 1;
-	}
-
-	f = popen("taskset 1 dd if=/dev/zero of=/dev/null", "r");
-	(void) f;
-
-	start_time = time_get_ns();
-	while ((ret = perf_buffer__poll(pb, 1000)) >= 0 && cnt < MAX_CNT) {
-	}
-	kill(0, SIGINT);
-
-cleanup:
-	bpf_link__destroy(link);
-	bpf_object__close(obj);
-	return ret;
-}

-- 
2.56.1

