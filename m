Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520672;
	b=wiYqkCt9iyVqCRizghdwlc66xiaAruPsJN9TBDJWPfKX9elMpbEpG9wfNO3sWhHU3h7M
	 mPoeVjzn0E20iPj39ZKn871EKdEuAvEbrIFyWqHccdo+9pZyOjCeojmqpgbc+DblUD8zv
	 rZu7Cg4htlA2wX91nlHBj3Oa9YdBQr6PDbqUtmt0nvFuY1a6J/NeDPDfFQ3/RmTC+OyhN
	 jck5GLVt5lkITqi9jBgan0Q5zoTFp3A8atRDFsNGkaHOyHUh4jtbYK7Cyf2K9tbSjgHYu
	 YPsJpuv/N+zhCEKJxFILEKZQ0CufIPfl1o3K4l4Bb7YW6f4jFi6Hi9AtaGozxKXkC7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520672;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=hffbGXOcvjrrXdlBZUj46kYoCxMIDKkbhgB41sxh4BU=;
	b=seoUfNLI08yUf+XpS65N4cOKlbSu3eQ/zWsxY94kXbSzle75FcEbgFBo/3gtQsXLtZWw
	 om/L72x5NU2lwyAh3OafCpBsPIHgkcubVIc+ggrokAboyQeq4vwM+O7ZZV2rW8mG1GpkU
	 QZXCVVSrSq7TQU4qrA8hnZjvBDnx+EKsXy3W2xSCeEu0ux5rhRzV5rTcqxhmooSbYO15N
	 eaSKqGQ1CRVZgJeTbYuSrQ6O7/gmSL/+9mOv6V4UUqWVfG4v+EoCMDaqxgIV7WBpX4vzQ
	 kqnRcZ5Hl5n/lSrBcgXFSpaTxQbu8oSmlvOFIHjfNcnpmotIRMJma7j+CPMB03OxDmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FFxgclxj;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B4B606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FFxgclxj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 792B8C072A4;
	Thu, 17 Dec 2026 15:18:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE11A604ED;
	Thu, 17 Dec 2026 15:17:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 84303103C110D;
	Thu, 17 Dec 2026 16:17:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520667; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hffbGXOcvjrrXdlBZUj46kYoCxMIDKkbhgB41sxh4BU=;
	b=FFxgclxj6Wr64qpWL/iwv9+/E8BCe1BO7Wkq4ScneqpVg4SRs2nNKHipTi7lhnvlCUpyTG
	guzaevg35E4ptCkT92jxzd5bqHjY8mnDqfuPufyM0YA9W3/ZM5pLCBLzcGuP4NGl/qNtvh
	u6xjpkC2LWwJ3pH4X30lL+AkaugyzFJ5GlWmu6p/Wb3xL70xsdzmO69rwvY0aDqyO2nptH
	8JbIGn1jhuC75pTwEggePkQwyM9zCsnyRm0ZJRutQtPrrSwky3sMUXFQho/gqkfj3NaS8G
	FKzZvdi3wo2/kmIuQCBf7c9xCtT2vAlKGdYI1AMX2V1T4+vrA+E3b+HkpCgT+Q==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:25 +0100
Subject: [PATCH bpf-next 3/8] samples/bpf: drop the tracex1 sample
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
Message-Id: <20261217-drop_kprobe_samples-v1-3-561ac9b1a3b9@bootlin.com>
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

The tracex1 sample showcases how to attach a kprobe program that
generate logs in ftrace buffer only when the input data matches some
specific criteria. BPF selftests already cover extensively the
kprobe.multi attachment, the CORE APIs, bpf_trace_printk, etc

Drop the sample, as it overlaps with bpf selftests.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore     |  1 -
 samples/bpf/Makefile       |  3 ---
 samples/bpf/tracex1.bpf.c  | 47 -------------------------------------------
 samples/bpf/tracex1_user.c | 50 ----------------------------------------------
 4 files changed, 101 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 18bc7fc01de9..48dbb3fe2e6e 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -26,7 +26,6 @@ test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
 test_probe_write_user
-tracex1
 tracex3
 tracex4
 tracex5
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 758981d73b6c..72e0897e211b 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -12,7 +12,6 @@ tprogs-y += fds_example
 tprogs-y += sockex1
 tprogs-y += sockex2
 tprogs-y += sockex3
-tprogs-y += tracex1
 tprogs-y += tracex3
 tprogs-y += tracex4
 tprogs-y += tracex5
@@ -49,7 +48,6 @@ fds_example-objs := fds_example.o
 sockex1-objs := sockex1_user.o
 sockex2-objs := sockex2_user.o
 sockex3-objs := sockex3_user.o
-tracex1-objs := tracex1_user.o $(TRACE_HELPERS)
 tracex3-objs := tracex3_user.o
 tracex4-objs := tracex4_user.o
 tracex5-objs := tracex5_user.o $(TRACE_HELPERS)
@@ -77,7 +75,6 @@ always-y := $(tprogs-y)
 always-y += sockex1_kern.o
 always-y += sockex2_kern.o
 always-y += sockex3_kern.o
-always-y += tracex1.bpf.o
 always-y += tracex3.bpf.o
 always-y += tracex4.bpf.o
 always-y += tracex5.bpf.o
diff --git a/samples/bpf/tracex1.bpf.c b/samples/bpf/tracex1.bpf.c
deleted file mode 100644
index ceedf0b1d479..000000000000
--- a/samples/bpf/tracex1.bpf.c
+++ /dev/null
@@ -1,47 +0,0 @@
-/* Copyright (c) 2013-2015 PLUMgrid, http://plumgrid.com
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include "vmlinux.h"
-#include "net_shared.h"
-#include <linux/version.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_core_read.h>
-#include <bpf/bpf_tracing.h>
-
-/* kprobe is NOT a stable ABI
- * kernel functions can be removed, renamed or completely change semantics.
- * Number of arguments and their positions can change, etc.
- * In such case this bpf+kprobe example will no longer be meaningful
- */
-SEC("kprobe.multi/__netif_receive_skb_core*")
-int bpf_prog1(struct pt_regs *ctx)
-{
-	/* attaches to kprobe __netif_receive_skb_core,
-	 * looks for packets on loopback device and prints them
-	 * (wildcard is used for avoiding symbol mismatch due to optimization)
-	 */
-	char devname[IFNAMSIZ];
-	struct net_device *dev;
-	struct sk_buff *skb;
-	int len;
-
-	bpf_core_read(&skb, sizeof(skb), (void *)PT_REGS_PARM1(ctx));
-	dev = BPF_CORE_READ(skb, dev);
-	len = BPF_CORE_READ(skb, len);
-
-	BPF_CORE_READ_STR_INTO(&devname, dev, name);
-
-	if (devname[0] == 'l' && devname[1] == 'o') {
-		char fmt[] = "skb %p len %d\n";
-		/* using bpf_trace_printk() for DEBUG ONLY */
-		bpf_trace_printk(fmt, sizeof(fmt), skb, len);
-	}
-
-	return 0;
-}
-
-char _license[] SEC("license") = "GPL";
-u32 _version SEC("version") = LINUX_VERSION_CODE;
diff --git a/samples/bpf/tracex1_user.c b/samples/bpf/tracex1_user.c
deleted file mode 100644
index 8c3d9043a2b6..000000000000
--- a/samples/bpf/tracex1_user.c
+++ /dev/null
@@ -1,50 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <stdio.h>
-#include <unistd.h>
-#include <bpf/libbpf.h>
-#include "trace_helpers.h"
-
-int main(int ac, char **argv)
-{
-	struct bpf_link *link = NULL;
-	struct bpf_program *prog;
-	struct bpf_object *obj;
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
-		fprintf(stderr, "ERROR: finding a prog in obj file failed\n");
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
-	f = popen("taskset 1 ping -c5 localhost", "r");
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

