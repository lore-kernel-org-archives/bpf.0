Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423701;
	b=gEhwy81i7/LzsqDCF7I/DnBzaNXI94kJI5sQEYBKyHKMZjE2N+AvNClPOgjOODmzJlU/
	 BgzScXsE2dGbCvtK0EGddoqf3gUboHBHeH76ClcOoWCNLjGng5mWvurPbeAIMHFcHi9Ew
	 WD+pQxNUsjqwtcTXk8ZInWcZY8sCJ/LRhZCHcsq8p60xEqcM25Untvs7hNwoBlZmorf5m
	 EOUhH5UdXqHrC3fzOZp3b7o8SK5AmqlC7Ps+OfApoIH99EJPZw38MaemfboLOwOTBaYxj
	 Pg9yupQT+vJ8lFFNLTXrmqcD2eifwNdKVvoj4nY8lN9jYkoADdcXtUUsFVGEOhn3SNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=npRmcSWULoxu1+3i82QLXfjIon6bNIOh90wypFgmxc4=;
	b=UFhOUt1r6KsLZrFBViWqB0Zp5kgIvC73cq/xWFdK7nEC4O0oo1u8a1ZPUgo5VLknL9fv
	 0g+fypRUimShdVmsrv+odrJjNYgTYW9UNFuamJonVWWOAJzzOHk+Z49k5QpqLhDfmrUMh
	 sHVLMLGorxZZc3VWVUL1jAA3Bzw9/mIP9UHpDHs2BuDaqETyCEEUaAztb/qD8cV/VJoO1
	 O9W6AX0sW03LaM1VoJyTf0Sb26A8oGop84V0HvVLb5hkylYx8sWLq1bamyDiIK+VcAnV9
	 SuQ3pkvq1mp0IOy5tgzQdaTzyHe/LvcGeEowoMMVKx9zQPeXM8x7oxCibYIA05fQ8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAOxjksd;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82C7606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82C7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAOxjksd
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94caa6bc4d1so255854785a.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423700; x=1798028500; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npRmcSWULoxu1+3i82QLXfjIon6bNIOh90wypFgmxc4=;
        b=oAOxjksdJ2oyTvZvA+16IjfCuyyce5dLvjvpGhMmghyYc9usYMTV2K3d9G8qwr1GYA
         7govpGjidIP8Azlcv3Yw7WKBvg0egh4cgWek/ZQrZ+MhP1VgulHuxeBraQ4tWEhG+whp
         GT0ObZOR113pxr66yYWgkFpfJU68z5jcBSGN8GODsVnZcdg/VwnkzD6xq/qQ7ADGS20B
         UqeUo8uQgLnxGPqZBtahuySTt1aeWlYC5soxRtgosZSY4veRoLaRF6q4ly/0rV/8uwDd
         LhflOs8LAPsc7vQNHvLzvY2KLFUI4yqi/wxzRTvG/y6RLytn9OC4a8hGgbtVLCS0eI5x
         fIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423700; x=1798028500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=npRmcSWULoxu1+3i82QLXfjIon6bNIOh90wypFgmxc4=;
        b=xBs5rvcLPXGM8Wz2LGwo49PzFWmVy+XiNvLhLixnUMBKHaLVuLBIZr0EyL7m9Wso1S
         UnEjRifb3AusvhKGg561kFBX2V7blkK4InrRszgeGliLwDhhjbSPVuoqgbPMMgSIke6u
         Pbw/CtbSt6cvlO4hTrCCr+9Hwn8t0HWZr9lFhBdGdWwpQ11QYYynxLmEV3kSBOiXLtxy
         mPL5YxSe3L2bpqQXNSAoGYPpsPMA5KBJg3F+4CLwyZ7GA2RS6Qh9/S3kSnXrcvdQ5Ktt
         pexYAGNGxphdFuuYNwfpL6EU4Ypb+ad02q40IKA9AA6ivbTusFg3C9lUtaA7kAKZ1ryU
         1d8Q==
X-Gm-Message-State: AB4q+uFzK6Aj+bYRJeNUPreHXJYqAH/ckLVeEznDgDL2TMXEKozPliBN
	zvvF4qDFtxLIZ0F98hbivQamTErOfm8Is6y0DXwZ9ecO1CPTQvseD4wJfFeyD5CIygs=
X-Gm-Gg: AZFdTZcMCWny8RbsbAwseSWgNivxO2/rk0x/2EIlOtdS7EFZrO4U10m5jzQzfB2x9DZ
	xS7G6bYGqPDpzahEIg6WygG9Gq7x1MG/LbniDk8diSszepYDeYP9wChvYPioqQwpY6pIwauJR8r
	AYT/mu0p6FIY+Vpyh5ThA9I+6o6LaRrZbMlkR/pGXziKy/s/oQNaQIgtzr5uziSRfE2DKeQo3Jd
	ch/GGwnxKV47QaXtnBBi7U5JBT/1IEe06InAeX7QbhHfCkgdw9jwwuEEW/pZ8VgRjI8g2qA84pJ
	ee8b/w2AiQN3N/pjiQXvD/X8+Pz+9CeMHqV8kSH0syMkuWFP+NnZj5fqazNAMMbeuvRFjMqZQQx
	JB9gd6ZxZrmaEWk84DaEoRMCAJ2s0eDcoxPZv9+7CDgaO3J5cOZ1ejJ7e2oJUEA0ILm10i/NBfJ
	gDilWsx/gt7A+3Lo63KUeMPX7AP3qW6zdoQvnLt38CPJgRx4ao4EfdYdTeXB55m006+8YVqoMAu
	u4t5UpY5jaSeuQ6lO3flTWI3rpt4muAx4iUH210/XHK8zv2VwIQ2rdwCnYfbQ898Qq18CqGLizW
	AgIbiAho9ANAqIw9hgVSdaxRx22+K98IPpZXyQ==
X-Received: by 2002:a05:620a:4725:b0:946:44bf:9181 with SMTP id af79cd13be357-94d7fc5ef5fmr369324685a.21.1797423699552;
        Wed, 16 Dec 2026 04:21:39 -0800 (PST)
Received: from localhost ([2a03:2880:30ff::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63bbasm168384485a.14.2026.12.16.04.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:21:39 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Wed, 16 Dec 2026 04:21:28 -0800
Subject: [PATCH bpf-next v2 4/4] selftests/bpf: Test object loads with a
 narrow BPF token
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-token_narrow-v2-4-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
In-Reply-To: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423688; l=5685;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=0dPUpcWpCQNQKQCuu4T2H5h3ctjuh9RErUnafshMVJk=;
 b=dtY3K8QxKj+tMbtaTPpAJLkB2xdD+k3NXdxa+w6JhMrylh9wvf8FxPuJY87GX/K45fF+KD9Kh
 h8Pt2zRnwCRCf/wtphH7RCT0WEtTeU14ACiV8eDpqGhkAj+J5gEyzFa
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

The token allows only CGROUP_SKB egress programs, and the subtests
disable unprivileged BPF, so the probes that the token does not allow
fail. obj_narrow_pre_token needs the expected attach type, the program
name and global data. obj_narrow_percpu needs per-CPU data, which
libbpf must find in enum bpf_features. Without the libbpf changes, both
subtests fail.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/testing/selftests/bpf/prog_tests/token.c   | 87 +++++++++++++++++++++++-
 tools/testing/selftests/bpf/progs/token_narrow.c | 24 +++++++
 2 files changed, 110 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index b16b9b4d3d456..4b35102c83ef1 100644
--- a/tools/testing/selftests/bpf/prog_tests/token.c
+++ b/tools/testing/selftests/bpf/prog_tests/token.c
@@ -19,6 +19,8 @@
 #include "sysctl_helpers.h"
 #include "test_progs.h"
 #include "trace_helpers.h"
+#include "unpriv_helpers.h"
+#include "bpf/libbpf_internal.h"
 
 #include "priv_map.skel.h"
 #include "priv_prog.skel.h"
@@ -27,6 +29,7 @@
 #include "token_lsm.skel.h"
 #include "priv_freplace_prog.skel.h"
 #include "priv_module.skel.h"
+#include "token_narrow.skel.h"
 
 static inline int sys_mount(const char *dev_name, const char *dir_name,
 			    const char *type, unsigned long flags,
@@ -1130,11 +1133,85 @@ static int userns_obj_priv_fentry_module(int mnt_fd, struct token_lsm *lsm_skel)
 
 #define bit(n) (1ULL << (n))
 
+/*
+ * Load @prog_name of token_narrow with a token from the BPF FS at @mnt_fd. With
+ * a token, libbpf must also give the program its name.
+ */
+static int narrow_token_load(int mnt_fd, const char *prog_name)
+{
+	LIBBPF_OPTS(bpf_object_open_opts, opts);
+	struct bpf_prog_info info = {};
+	__u32 len = sizeof(info);
+	struct token_narrow *skel;
+	struct bpf_program *prog;
+	int err = -EINVAL;
+	char buf[256];
+
+	snprintf(buf, sizeof(buf), "/proc/self/fd/%d", mnt_fd);
+	opts.bpf_token_path = buf;
+	skel = token_narrow__open_opts(&opts);
+	if (!ASSERT_OK_PTR(skel, "narrow_open"))
+		return -EINVAL;
+
+	prog = bpf_object__find_program_by_name(skel->obj, prog_name);
+	if (!ASSERT_OK_PTR(prog, "narrow_find_prog") ||
+	    !ASSERT_OK(bpf_program__set_autoload(prog, true), "narrow_autoload") ||
+	    !ASSERT_OK(token_narrow__load(skel), "narrow_load") ||
+	    !ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(prog), &info, &len), "narrow_info"))
+		goto out;
+	if (ASSERT_STREQ(info.name, prog_name, "narrow_name"))
+		err = 0;
+out:
+	token_narrow__destroy(skel);
+	return err;
+}
+
+/*
+ * The token does not allow the FEAT_EXP_ATTACH_TYPE, FEAT_PROG_NAME and
+ * FEAT_GLOBAL_DATA probes, so libbpf must not run them.
+ */
+static int userns_obj_narrow_pre_token(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	return narrow_token_load(mnt_fd, "skb_pre_token");
+}
+
+/*
+ * The token does not allow the per-CPU data probe, so libbpf must find the
+ * feature in enum bpf_features.
+ */
+static int userns_obj_narrow_percpu(int mnt_fd, struct token_lsm *lsm_skel)
+{
+	return narrow_token_load(mnt_fd, "skb_percpu");
+}
+
+/*
+ * Run a subtest with a token for CGROUP_SKB egress programs and ARRAY and
+ * PERCPU_ARRAY maps. Disable unprivileged BPF, so that probes without the token
+ * fail. Values 1 and 2 already disable it, so change only 0, and restore it.
+ */
+static void subtest_narrow(child_callback_fn cb)
+{
+	struct bpffs_opts opts = {
+		.cmds = bit(BPF_MAP_CREATE) | bit(BPF_BTF_LOAD) | bit(BPF_PROG_LOAD),
+		.maps = bit(BPF_MAP_TYPE_ARRAY) | bit(BPF_MAP_TYPE_PERCPU_ARRAY),
+		.progs = bit(BPF_PROG_TYPE_CGROUP_SKB),
+		.attachs = bit(BPF_CGROUP_INET_EGRESS),
+	};
+	bool changed = false;
+
+	if (!get_unpriv_sysctl_disabled())
+		changed = !sysctl_set_or_fail("/proc/sys/" UNPRIV_SYSCTL, NULL, "2");
+	if (ASSERT_TRUE(get_unpriv_sysctl_disabled(), "unpriv_bpf_disabled"))
+		subtest_userns(&opts, cb);
+	if (changed)
+		sysctl_set_or_fail("/proc/sys/" UNPRIV_SYSCTL, NULL, "0");
+}
+
 static int userns_bpf_token_info(int mnt_fd, struct token_lsm *lsm_skel)
 {
 	int err, token_fd = -1;
 	struct bpf_token_info info;
-	u32 len = sizeof(struct bpf_token_info);
+	__u32 len = sizeof(struct bpf_token_info);
 
 	/* create BPF token from BPF FS mount */
 	token_fd = bpf_token_create(mnt_fd, NULL);
@@ -1307,4 +1384,12 @@ void serial_test_token(void)
 		if (kptr_restrict_orig[0])
 			sysctl_set_or_fail("/proc/sys/kernel/kptr_restrict", NULL, kptr_restrict_orig);
 	}
+	if (test__start_subtest("obj_narrow_pre_token"))
+		subtest_narrow(userns_obj_narrow_pre_token);
+	if (test__start_subtest("obj_narrow_percpu")) {
+		if (feat_supported(NULL, FEAT_PERCPU_DATA))
+			subtest_narrow(userns_obj_narrow_percpu);
+		else
+			test__skip();
+	}
 }
diff --git a/tools/testing/selftests/bpf/progs/token_narrow.c b/tools/testing/selftests/bpf/progs/token_narrow.c
new file mode 100644
index 0000000000000..22b890c1e8468
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/token_narrow.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+char _license[] SEC("license") = "GPL";
+
+int global_cnt;
+int percpu_cnt SEC(".percpu") = 0;
+
+/* Only egress programs can return 3 (pass and set congestion notification) */
+SEC("?cgroup_skb/egress")
+int skb_pre_token(struct __sk_buff *skb)
+{
+	global_cnt++;
+	return 3;
+}
+
+SEC("?cgroup_skb/egress")
+int skb_percpu(struct __sk_buff *skb)
+{
+	percpu_cnt++;
+	return 1;
+}

-- 
2.53.1-Meta

