Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352959;
	b=q1MAPilvdjVo4rw/8AOsJ9eyOJLKlXrf0h+4YZUXEby46rkbdG2GRYDADzlINbZNiQEs
	 a/idiBqzS0PvNAG/9QjE3ZxJ3FFVhyTR3tJ9Eb+dsUJhplPiBZb4q8MOvVHggosa+fqIo
	 CneWyy6BTGevUkG7zo8M16Zx2qCSs9rvS4zDd5CCjBEBPFCYJjjr9xa0v9a1atPu9CVhw
	 JQ0hvEqw13qPiSZzzuwPV5eg/CJ1pjlrXw8OS4RqXL3w1Bv3v2k6ptcjCI6iKNpE8ZfQ0
	 M5NxgPWLwBUHCRazV3SO3B44R/QTKbeZVAI0cACmP2FL7/h3Pz3cjHPjSF4LZwMbB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=u5lbn2FyF3CPt7Z+KME6BgGKNqUBzMwKaL76SVGBWpg=;
	b=i+x75HAMeqkjnya1sUd8POXztGy952FB0vq5PGynDcXV/sXQfAZl2fUVXXx/ugq7N786
	 FSTg10mhYA5DYYX2gjVNn8VdtN7CqhXaP+TODKijlf5j8/FxZDqoFHgafcxKxRSQIEWJm
	 SmvobKaujmFpGt3FGKoJuC/PQh8inF97CUPXwoVh52IfmPr6eg8ssBx6BZGdb5EmP5MpA
	 3Z1VcZ/Cbmq3lgy4z6S2Xj5oAM8mXxlOkYcRNDNRFEvcM1l9zE+GXuFUeapyXTXd26Wxn
	 nyHXOCle+tRLZthXtgXQpvDD8DGszXi2i+5xAzkv791LvpJzZTu4RPKzUDEAzD5GD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTkonM4C;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC09606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTkonM4C
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91e7af9a67fso5612566d6.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352958; x=1797957758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5lbn2FyF3CPt7Z+KME6BgGKNqUBzMwKaL76SVGBWpg=;
        b=QTkonM4CV7XZWGGcExeoPF7IDDK8u5AAki02W+sZTUqG0LWodS6eMLig815TTLL4U8
         w9pDkBwJXJAVCucgZQXbSv9LRmu27FaV14Z0/9gLDyStrdQmdCC7DTBlLKMnXok57rOG
         GkqhlKZNUz4JVc+hm24A0bTfaNi9MaFjwSa8akoGxvTBkjT+Ps0I7Ns4OB1WTft9iwh1
         sPZvCV+hhwkMtYhqIZNG5ELclMs4irLdSjOXZPcdLzNiEQEpVbDtKY0HAsbsSyeCj5+P
         o53MNpVhdrmPtFdBum75HyzeM81uRoAdbUcBGcL00fgsknD5+69k2h+E7xesIx8RjPHs
         xlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352958; x=1797957758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5lbn2FyF3CPt7Z+KME6BgGKNqUBzMwKaL76SVGBWpg=;
        b=f56Mw33N+MZw76+pN/tIRinYpLc26oDaPg3luODb9xMNHBX3HmkkbrD+EHyBigUeYj
         9u7xqn4r1qD2TfRdyLE3VJ7hK13S5/lH/m3yyc/WgJJUckcQlrCqbgasb8R7kMJbaaJt
         SsLFTlM1TW7dDyXrV0hpwzNBYmj6AwD/R5gyj3WZ9lij1DV8R3tKJnO2Kge27ZqV/xZ4
         Ww5oyr9R48RNYI/PAXwYnf47RJVR7MxiVgdd4L6qf6Se62whp0jq/FirlgGvQQXFoU4v
         OXGIY8WcpY6GrCuoPHcnICkfU3V8VaGIqtEOI4XynP2aTVFiWXgI9EiLJweYd6hrfXDJ
         bhbA==
X-Gm-Message-State: AB4q+uG2v37xdy90ItNhB+yne+UJ9s+oioxO7+R6PNBlI7kD2uZxYbgr
	gg5gE6Z2XCllnwvyXQhOczwDKhIJBBfghPWqdpZWQJnVCyTO5ECDAHRQ
X-Gm-Gg: AZFdTZfiueX2nJ8KJ7dCX+hYsPNgNiJQcC5a8UMLWL5lb1K8Ki+/WB3jpqhwnkj+QBd
	GR2jvYzFANNNksXOU7n7VSoBm0gLlDYoFJZp7DFA9kk61xD2p8rVtoDebiJVuWx3kBA313qAiik
	i+6baQPdL0kWFywXa1g41b+q/IzFU0R+vfJmMGbYN7mOVtr7mbSMFxgST39Wtsn0NNWLyNQF32z
	5USle4jgM4cDWRvnt9WSk+gzN6MJuQwM45bcxcz/IVxVIxeSYDX/Kf6eGJEraheP+1eoE/e9nPU
	aDDA/C+M/OiRxAddQm9wGiHOoXowyCY08eV/MQjotU8RAcv3W4QbmWy3J5cquau5q3h8vACOGTd
	ZM77LZtjxmmVBKXFObZxQNEtwCS8m0Rg9RVhxpO9By8PVYgn3u/GSFICmBllGuyHczL0p4q8r+Q
	LitOfriU/ZP/g+zJ0gbJZfCT8nSzCSC3aIlEvHTiKnJC28J2hZHuTMbOto/3n81guCz2gEZ4MvD
	5IDRzboMYFB/s/5avx3krcQCCgZwJ0wgbMmKPB05zgGocumLCaN2n3SC0pCI6aDC+ZtKUlC2+Z5
	3x2NTROBVRNKLzhMiXb5
X-Received: by 2002:a05:6214:268b:b0:923:f46e:3b5b with SMTP id 6a1803df08f44-923fc037ce0mr189633146d6.18.1797352957889;
        Tue, 15 Dec 2026 08:42:37 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:46::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64fdsm14334206d6.12.2026.12.15.08.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:42:37 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Tue, 15 Dec 2026 08:41:45 -0800
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test object loads with a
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
Message-Id: <20261215-token_narrow-v1-4-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
In-Reply-To: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352947; l=5335;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=t3xwIGwCIe6sofhhfo68roRDwT8p80hdWAwsfOvPi/4=;
 b=erBzcy9qreY5BJ6RD9BiFAs/Rdgju7hHmcuo6vXoi2+KaJA2Up2KPqrWugIDoOSCEJ/vKM95/
 WhFhsVqIVRuAqU/aw9JZHbLgxdnUljK6tUi39aCRPLA0dz3cwZB35tk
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
 tools/testing/selftests/bpf/prog_tests/token.c   | 80 ++++++++++++++++++++++++
 tools/testing/selftests/bpf/progs/token_narrow.c | 24 +++++++
 2 files changed, 104 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testing/selftests/bpf/prog_tests/token.c
index b16b9b4d3d456..c326ee1040dc2 100644
--- a/tools/testing/selftests/bpf/prog_tests/token.c
+++ b/tools/testing/selftests/bpf/prog_tests/token.c
@@ -19,6 +19,7 @@
 #include "sysctl_helpers.h"
 #include "test_progs.h"
 #include "trace_helpers.h"
+#include "unpriv_helpers.h"
 
 #include "priv_map.skel.h"
 #include "priv_prog.skel.h"
@@ -27,6 +28,7 @@
 #include "token_lsm.skel.h"
 #include "priv_freplace_prog.skel.h"
 #include "priv_module.skel.h"
+#include "token_narrow.skel.h"
 
 static inline int sys_mount(const char *dev_name, const char *dir_name,
 			    const char *type, unsigned long flags,
@@ -1130,6 +1132,80 @@ static int userns_obj_priv_fentry_module(int mnt_fd, struct token_lsm *lsm_skel)
 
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
@@ -1307,4 +1383,8 @@ void serial_test_token(void)
 		if (kptr_restrict_orig[0])
 			sysctl_set_or_fail("/proc/sys/kernel/kptr_restrict", NULL, kptr_restrict_orig);
 	}
+	if (test__start_subtest("obj_narrow_pre_token"))
+		subtest_narrow(userns_obj_narrow_pre_token);
+	if (test__start_subtest("obj_narrow_percpu"))
+		subtest_narrow(userns_obj_narrow_percpu);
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

