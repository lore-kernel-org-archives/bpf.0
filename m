Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504857;
	b=YAL3rSIV/E7a2HAhMOBzYWBIRNV6mZiP4SjS6Vi+6qf4bVP5BxDDPTg1R5Wfi6vLtBGj
	 VRgjuyxnXWtRyEDJLr4mCy+MCCvW+Huj9spukfkYY1csJRUdIGzstzLKz+heUn+jptWHG
	 cgPpJAAJDLgkqegrc6gXbscx7K3e4ZLIj2GRlxSIFJxVoKzPnyoVHwQRvmWQ/NJQxrN7J
	 o1aB5M6kFbpUgJR0no1hkHrZO08u+ocB84ImOMQoA/jSkzfySpq6VMs00nfDQFKrYa+pq
	 qQbEoleYn6egfMGb8Iag7zm49IogvSthmlanZ5M3VKRwooPwy2X9c9LSnR6QdEjtScg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0QNEzaJyIJNvTMOA57FYTmppU8+eMBW3P7G4K70TDrU=;
	b=OW9frrZgyVVj44W/6O74GzX+QU9I0++H+fqWlx1QFnuZp6ETeB6MmfIQWut4vhoZd7YN
	 KKpHMzYYHK72adbX/WO511LJsO7wNFDWbIBGHTAKGUZEZMFtPGvXBnNNFnnlAjVSLaDWm
	 KNtmvvfG6OQxTMaN81Vttd8PBUrUUO30vWal+6CVKfUZc2cGIrQ567QZySYlurV7fd8j6
	 2ZexjrEwABb0SlUBrn9yHqqrR+DLkd9u0ecWoWVNEHDoOmuwsniimDE4aItP5wTNJcYsE
	 jOqHTakq9Hm/U+ShqxWT1XZ8FiBIpUb2p/kf8QfTW8VnUOSJjp8gsBAS+A9YfGsvXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukv3W3R7;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDCD606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukv3W3R7
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94de109e147so75462385a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504856; x=1798109656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QNEzaJyIJNvTMOA57FYTmppU8+eMBW3P7G4K70TDrU=;
        b=ukv3W3R7No+xIm7NbfUk9em90NvuNVIIbwhQfkV0lZduqfjg3+GNaOaC2Esld9r0hf
         I9ZYaUeQ1lkkTpwgbdsLrsyNls4J28ot77dqbxp7mAqczXUhc6x1y22T2Cgw3QfmnRkc
         Y9zON2vQ9PHv/RGXOHe66PYXNjrypFuXXd1kwGWrxJIe5kCB6JlP7Mg0hoWy4Qa1sVH7
         aZsH6MESgRmMQT5QE3WuZKT7o+fYBn5xGG3VgoyMRX9wfwexwPTb3uO0ZEm6i5UzDNCt
         CW3D4E8wy7Rbgh4zNYW2EvP6In12Rw8vn3vqrvXSwOCFooOMokG9LIDc+DgUfw/G8+wK
         /j/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504856; x=1798109656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0QNEzaJyIJNvTMOA57FYTmppU8+eMBW3P7G4K70TDrU=;
        b=d7Pctg3CltQkhhKbJVDQHnMx8kIjRJRLn9spbSq9PIVL2yMfegpnR1vpY4i5NM8tIe
         FfxzBONb8GFMY1J1oqT8qN25LbfpCRLSQuroXNYLn+dnlSc8ldetwLQe6OSrjGX8Yar3
         zG+5XssrQWX3S52DkBdr89/R4YPH/AXYl2y3ifYpn5GnRA9EbtjfVie+T93uZhHEFARl
         0B7z9H0b1uvnVVJnLiLvWqp7/2WiUGwB0IMz1NIDACxeWQRag/uO4OBlHUHl5BIKZHuS
         tbdlgfdfYx6oEDjlj7wND0920ipB8HRRJ5euBQuAZkK5g9DHa5O6Uv+7KmFvqJI7t7N5
         VDBQ==
X-Gm-Message-State: AB4q+uGNqQvaG5sWxwqoxZg92qHie6RCRzyfv4Si0tTKsj4zVtQMVEOa
	Oc3JNgOCGdWf94Xh4gHutWMnTVj+ue2N6g5SWk4h928qpr6JtZUp7ODk
X-Gm-Gg: AZFdTZfdX37abifVNDViDmJwj/JRmpKFyX793JmtV4ckRMOfOI234DOGIwpuygC366U
	4cVJw665dWYuD89pilfUpHlplMf2O/ZPNyLplKWmBS8FckUKORO4dU5TtVRYLaBtBreTGRLguxN
	zcOvYSfE0MSuWKsXa9vENYnzml8aVMAqzqVC+B1KkeEPhJ4ekOJyYwO0J4JC76vKCxC+4a5qTpK
	oJtlK8rFf7VqCmZlG6z2zzKifkOor8wwp2aEc8ZkVhDvmd5eRc2HQZJzsBKelS4N/uWWb1Tet72
	bj4k6VNjp7Dbw/NAWYuE/689usQE1OWV4dLoq/4XhtubtlnaZGjOmTz8iAJFO0W2Kpi8tv5Bi1p
	4AnpagQk9fIaVz3WcAExY18avqoHtaYos0BLXT/mr2TIdkuk6zaHE4tPsA9tlJrqWIdQeEGgp+q
	DRjTherh83ZLrYAJN9dxe1qBkAr60S/jTU0qpqA4UidOToywPDINTtvrfEwPdQGIYtZb7iAYWgF
	3NwgEXHGSXEdvYAJ0A/vqI4nPJHllePMUFgq47vHbJHJK7oyeXEL5jayUUVYeu71A8Lzjscdk3V
	EP71ntLauOBnHEIQitaeg/+qL3uT7nWjgHX2vcm3/w==
X-Received: by 2002:a05:620a:4709:b0:94a:7cbc:1fbe with SMTP id af79cd13be357-94f11b0079amr204481585a.8.1797504855619;
        Thu, 17 Dec 2026 02:54:15 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:49::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa8016fsm390139385a.5.2026.12.17.02.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:54:15 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 02:54:02 -0800
Subject: [PATCH bpf-next v3 3/3] selftests/bpf: Test object loads with a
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
Message-Id: <20261217-token_narrow-v3-3-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
In-Reply-To: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504847; l=5685;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=OEohWGuERRU6xpYa7LUKv3V4OSuyksG4k84NYoigTho=;
 b=o7z4tSAI6wPZV4CV2lkD/c8zOZSc0BVAoreJ5LPGdAmHvkGESCVoTlLca/1kory6wzmNdD0Fu
 5IJs1fYo2z2D+5HpASOCU3NX8iDFjUgk1FRQj0wjQZI6hkoFD3vW5hV
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

The token allows only CGROUP_SKB egress programs, and the subtests
disable unprivileged BPF, so the probes that the token does not allow
fail. obj_narrow_pre_token needs the expected attach type, the program
name and global data. obj_narrow_percpu needs per-CPU data, which
libbpf must find with a map probe. Without the libbpf changes, both
subtests fail.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 tools/testing/selftests/bpf/prog_tests/token.c   | 87 +++++++++++++++++++++++-
 tools/testing/selftests/bpf/progs/token_narrow.c | 24 +++++++
 2 files changed, 110 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index b16b9b4d3d456..bf3c578836043 100644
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
+ * The token does not allow the per-CPU data probe program, so libbpf must find
+ * the feature with a map probe.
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

