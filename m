Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520679;
	b=Aid7b/oeenpt1SkXr0jzl+g6fVXS4SFJ8unEwGTU8QSQlUgcSHFv6LJJrNB+KOYkMHPb
	 mkLtXy3fsQiGPVPu6MNNlT3AR5NBNGYBsCb1D9D3yLhvPegNfMYNTXGlYS2M8fY3Pvrs/
	 rnQfIVSVXnLg052omzDBRcZhquvhG93DU3ccBELE6lIvbSZt4scyxYx2ia6ShOwuck8iN
	 nG5GyrD38SMWHOjMzub1zqB6YL/5i/hhHPuW0djrZw3r3Om35qsWgdN5N+FkvnIRswrqW
	 b+H7ZmauDr0mpLDiMXiQxNEX9Q/KsbiJO8gkVHSOR6/h+o1tRtP2nKw7VdHZqJvdp/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520679;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ND4dSgJbRQcyfV19iXUNO4zjos5os6i/XktNe4BRvyI=;
	b=Jw5NyubKMjW7Pq7K6LMu9hm7sA77t8JVl5in8lPaY5OjJ8SxB5nGQeyUP+RJs3qkrEG/
	 NgxsMPyA4gMMEZapGe6vzJPAVbMThI7vpdtBk7wbvkJ2ZJ73xwwYfh3A4+sia3/wgTHEY
	 UviwbtxglalwUKTX6KyvGOpd20bdos+8DCsRJqY87X3Zsx0iuxoE6kTW/R+OtazUWFi8e
	 G3PFefn63Esi9OxEDYKwE8C7NpYtwkDBqh/wCQNpiiTqOj42/XMe6cp38dCvLrrOvMUlk
	 Ly1IE4ORNXFKdv5rNE08mzeoby+R1StHehRBQF5YiRonNIMPu3SLREEJjKE0Lk/r4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ti4rW6WB;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017D2606A681
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017D2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ti4rW6WB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A2D4A1A1AFB;
	Thu, 17 Dec 2026 15:17:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FB6D604ED;
	Thu, 17 Dec 2026 15:17:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6184B103C1DBC;
	Thu, 17 Dec 2026 16:17:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520676; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ND4dSgJbRQcyfV19iXUNO4zjos5os6i/XktNe4BRvyI=;
	b=Ti4rW6WBF89+ctODLKG918Glo3H8tSak5WNXe/p+RSY7rYcBQdEfygLZMUINzWdQ7ksfXf
	Nty5xJRx7l9UGF1n0YpLLxPmcFQ3L7YFtG86mMIhINo1B7g9u9dCSFHtk2XuZWuYrWjt/G
	M7gwnoWl6rvvyQQcIA341OhEFpqI4T5BLTaueS2uB0QFbIHjlge0u84lDHDPb8lW3L0NQI
	XdAj7SbG79rrLp1OKJBMPWcWBC95Kaa9AU80o9TAIF8y3OkJgjkcOKjh5sF4pIwtb9Ew3K
	h0JGJcGBAoR/tyJhusYC4DApmMvsI9vwKXxWdCRCOfyV1cHxSn0DMn4KTef6sA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:28 +0100
Subject: [PATCH bpf-next 6/8] samples/bpf: drop the tracex5 sample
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
Message-Id: <20261217-drop_kprobe_samples-v1-6-561ac9b1a3b9@bootlin.com>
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

The tracex5 sample showcases how to use bpf tail calls to better split a
bpf feature into multiple programs. It attaches a program on a kprobe on
the __seccomp_filter function, this program just generates logs in
ftrace buffer based on the arguments passed to __seccomp_filter. The
dispatch is configured by userspace through an array map

The bpf_tail_call helper is extensively tested in the tailcalls.c test
in bpf selftests, so drop the sample. Also drop syscall_nrs.c as it was
only used by tracex5.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |  2 -
 samples/bpf/Makefile       | 10 -----
 samples/bpf/syscall_nrs.c  | 24 ------------
 samples/bpf/tracex5.bpf.c  | 93 -------------------------------------------
 samples/bpf/tracex5_user.c | 98 ----------------------------------------------
 5 files changed, 227 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 45b89b690323..1e365c6bc2a1 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -13,7 +13,6 @@ sockex1
 sockex2
 sockex3
 spintest
-syscall_nrs.h
 syscall_tp
 task_fd_query
 tc_l2_redirect
@@ -26,7 +25,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-tracex5
 xdp_adjust_tail
 xdp_fwd
 xdp_router_ipv4
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 216ebcafefd4..f36ceac1c019 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -12,7 +12,6 @@ tprogs-y += fds_example
 tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
-tprogs-y += tracex5
 tprogs-y += lathist
 tprogs-y += offwaketime
 tprogs-y += spintest
@@ -46,7 +45,6 @@ fds_example-objs := fds_example.o
 sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
-tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
 lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
@@ -71,7 +69,6 @@ always-y := $(tprogs-y)
 always-y += sockex1_kern.o
 always-y += sockex2_kern.o
 always-y += sockex3_kern.o
-always-y += tracex5.bpf.o
 always-y += tcbpf1_kern.o
 always-y += tc_l2_redirect_kern.o
 always-y += lathist_kern.o
@@ -223,12 +220,6 @@ $(LIBBPF_OUTPUT) $(BPFTOOL_OUTPUT):
 	$(call msg,MKDIR,$@)
 	$(Q)mkdir -p $@
 
-$(obj)/syscall_nrs.h:	$(obj)/syscall_nrs.s FORCE
-	$(call filechk,offsets,__SYSCALL_NRS_H__)
-
-targets += syscall_nrs.s
-clean-files += syscall_nrs.h
-
 FORCE:
 
 
@@ -260,7 +251,6 @@ $(obj)/$(TRACE_HELPERS) $(obj)/$(CGROUP_HELPERS) $(obj)/$(XDP_SAMPLE): | libbpf_
 
 $(obj)/xdp_router_ipv4_user.o: $(obj)/xdp_router_ipv4.skel.h
 
-$(obj)/tracex5.bpf.o: $(obj)/syscall_nrs.h
 $(obj)/hbm_out_kern.o: $(src)/hbm.h $(src)/hbm_kern.h
 $(obj)/hbm.o: $(src)/hbm.h
 $(obj)/hbm_edt_kern.o: $(src)/hbm.h $(src)/hbm_kern.h
diff --git a/samples/bpf/syscall_nrs.c b/samples/bpf/syscall_nrs.c
deleted file mode 100644
index a6e600f3d477..000000000000
--- a/samples/bpf/syscall_nrs.c
+++ /dev/null
@@ -1,24 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <uapi/linux/unistd.h>
-#include <linux/kbuild.h>
-
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wmissing-prototypes"
-
-#define SYSNR(_NR) DEFINE(SYS ## _NR, _NR)
-
-void syscall_defines(void)
-{
-	COMMENT("Linux system call numbers.");
-	SYSNR(__NR_write);
-	SYSNR(__NR_read);
-#ifdef __NR_mmap2
-	SYSNR(__NR_mmap2);
-#endif
-#ifdef __NR_mmap
-	SYSNR(__NR_mmap);
-#endif
-
-}
-
-#pragma GCC diagnostic pop
diff --git a/samples/bpf/tracex5.bpf.c b/samples/bpf/tracex5.bpf.c
deleted file mode 100644
index 4d3d6c9b25fa..000000000000
--- a/samples/bpf/tracex5.bpf.c
+++ /dev/null
@@ -1,93 +0,0 @@
-/* Copyright (c) 2015 PLUMgrid, http://plumgrid.com
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include "vmlinux.h"
-#include "syscall_nrs.h"
-#include <linux/version.h>
-#include <uapi/linux/unistd.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-#include <bpf/bpf_core_read.h>
-
-#define __stringify(x) #x
-#define PROG(F) SEC("kprobe/"__stringify(F)) int bpf_func_##F
-
-struct {
-	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
-	__uint(key_size, sizeof(u32));
-	__uint(value_size, sizeof(u32));
-#ifdef __mips__
-	__uint(max_entries, 6000); /* MIPS n64 syscalls start at 5000 */
-#else
-	__uint(max_entries, 1024);
-#endif
-} progs SEC(".maps");
-
-SEC("kprobe/__seccomp_filter")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	int sc_nr = (int)PT_REGS_PARM1(ctx);
-
-	/* dispatch into next BPF program depending on syscall number */
-	bpf_tail_call(ctx, &progs, sc_nr);
-
-	/* fall through -> unknown syscall */
-	if (sc_nr >= __NR_getuid && sc_nr <= __NR_getsid) {
-		char fmt[] = "syscall=%d (one of get/set uid/pid/gid)\n";
-		bpf_trace_printk(fmt, sizeof(fmt), sc_nr);
-	}
-	return 0;
-}
-
-/* we jump here when syscall number == __NR_write */
-PROG(SYS__NR_write)(struct pt_regs *ctx)
-{
-	struct seccomp_data sd;
-
-	bpf_core_read(&sd, sizeof(sd), (void *)PT_REGS_PARM2(ctx));
-	if (sd.args[2] == 512) {
-		char fmt[] = "write(fd=%d, buf=%p, size=%d)\n";
-		bpf_trace_printk(fmt, sizeof(fmt),
-				 sd.args[0], sd.args[1], sd.args[2]);
-	}
-	return 0;
-}
-
-PROG(SYS__NR_read)(struct pt_regs *ctx)
-{
-	struct seccomp_data sd;
-
-	bpf_core_read(&sd, sizeof(sd), (void *)PT_REGS_PARM2(ctx));
-	if (sd.args[2] > 128 && sd.args[2] <= 1024) {
-		char fmt[] = "read(fd=%d, buf=%p, size=%d)\n";
-		bpf_trace_printk(fmt, sizeof(fmt),
-				 sd.args[0], sd.args[1], sd.args[2]);
-	}
-	return 0;
-}
-
-#ifdef __NR_mmap2
-PROG(SYS__NR_mmap2)(struct pt_regs *ctx)
-{
-	char fmt[] = "mmap2\n";
-
-	bpf_trace_printk(fmt, sizeof(fmt));
-	return 0;
-}
-#endif
-
-#ifdef __NR_mmap
-PROG(SYS__NR_mmap)(struct pt_regs *ctx)
-{
-	char fmt[] = "mmap\n";
-
-	bpf_trace_printk(fmt, sizeof(fmt));
-	return 0;
-}
-#endif
-
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/tracex5_user.c b/samples/bpf/tracex5_user.c
deleted file mode 100644
index 7e2d8397fb98..000000000000
--- a/samples/bpf/tracex5_user.c
+++ /dev/null
@@ -1,98 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <stdio.h>
-#include <stdlib.h>
-#include <unistd.h>
-#include <linux/filter.h>
-#include <linux/seccomp.h>
-#include <sys/prctl.h>
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-#include "trace_helpers.h"
-#include "bpf_util.h"
-
-#ifdef __mips__
-#define	MAX_ENTRIES  6000 /* MIPS n64 syscalls start at 5000 */
-#else
-#define	MAX_ENTRIES  1024
-#endif
-
-/* install fake seccomp program to enable seccomp code path inside the kernel,
- * so that our kprobe attached to seccomp_phase1() can be triggered
- */
-static void install_accept_all_seccomp(void)
-{
-	struct sock_filter filter[] = {
-		BPF_STMT(BPF_RET+BPF_K, SECCOMP_RET_ALLOW),
-	};
-	struct sock_fprog prog = {
-		.len = (unsigned short)ARRAY_SIZE(filter),
-		.filter = filter,
-	};
-	if (prctl(PR_SET_SECCOMP, 2, &prog))
-		perror("prctl");
-}
-
-int main(int ac, char **argv)
-{
-	struct bpf_link *link = NULL;
-	struct bpf_program *prog;
-	struct bpf_object *obj;
-	int key, fd, progs_fd;
-	const char *section;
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
-	prog = bpf_object__find_program_by_name(obj, "bpf_prog1");
-	if (!prog) {
-		printf("finding a prog in obj file failed\n");
-		goto cleanup;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		fprintf(stderr, "ERROR: loading BPF object file failed\n");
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
-	progs_fd = bpf_object__find_map_fd_by_name(obj, "progs");
-	if (progs_fd < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	bpf_object__for_each_program(prog, obj) {
-		section = bpf_program__section_name(prog);
-		/* register only syscalls to PROG_ARRAY */
-		if (sscanf(section, "kprobe/%d", &key) != 1)
-			continue;
-
-		fd = bpf_program__fd(prog);
-		bpf_map_update_elem(progs_fd, &key, &fd, BPF_ANY);
-	}
-
-	install_accept_all_seccomp();
-
-	f = popen("dd if=/dev/zero of=/dev/null count=5", "r");
-	(void) f;
-
-	read_trace_pipe();
-
-cleanup:
-	bpf_link__destroy(link);
-	bpf_object__close(obj);
-	return 0;
-}

-- 
2.56.1

