Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721625;
	b=5Pl0iEy/NfWobL4AldBMFzxcW88OYMepEEVsP9xRgrFzH6gxEgwDmDH5suUuIBF7TJsQ
	 GFy5eEqlH8p/Xyap7wlWBorKLCQUjgqTO45sMlg737IiBNxRJx5a1XoGM3ZSt2z8EAviQ
	 eqBLvBPatKXAqn1e2y3bYiKC4j7VYmQcXlKx8gjrLeNrylUAQt8ftW1awhv6kqZ4rfJj7
	 NwlPYoZ5KyMxVHTExBhCM2S3OVTyhz9GLa6Wo079pzlQ0xkUVTDeScW/6zqY0DJHHOGP8
	 XgwnlVGDHZQgNxdEB5Epno4fpWn21B8KRwiz85OpsAIsHXT54800SaHeu+qOfLNiktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=klPb7CwjUeERZeANLtBWGDwCAVbAWVRFP8w1/TIi/Vo=;
	b=NdlEU+ZaUpVk+SyRAW/KcRtnoGNuu157/3rxiuuKEXqVY7INBw8bnMMBKKueDuvmyCgm
	 O/GvvjflyKt+WQsa4rCI31YU+UcKvvYJihhqbQt3fE2KyQpaP1WpftFmAy2ewIyeW3C1U
	 ImqFzyCRfyOmlVCodRBfY9l28CdbVbKg41QzV1m2WcUsweeZ1wfRDMJKo2p+b7TStJmGF
	 AhDdYLH/im9hqXDpGg8NjyHxQcWWmJ0vtgek8nlmI86zjlJUsv4mwGeav3pUAfPBfwDvZ
	 JBxy2/iS2bsU9XitzsQD/37qUgp+/0xlUX3cnPXNVqpkw9u81WXtQVaaU4cfNl6Ujmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKFeia81;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679FF606A335
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKFeia81
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so2568455f8f.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721624; x=1797326424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klPb7CwjUeERZeANLtBWGDwCAVbAWVRFP8w1/TIi/Vo=;
        b=hKFeia81k1ObBSLhmidzp0U6RZ4bEul5rz99urhcnm8paKDzyJ1bF5yPn8KFxBleYg
         K5QyeEecf9nBUDbV9tTgykcZEaVOkVSfmAQCZxUV8/qCSE75gzibX4PIHvAtr55IMX6/
         pPcOrrun8XZzL1YLz2vAwZmi40Gw8/1zQ46/NjM7DfuqDd4wmrniWXT3iIFini1zpRKx
         46xBFW4OdHneEZSijx6aDJER8Yb5ATwTqDr3BtT1QOA1n9rIP2kFVev1Woe7Wwqp0xdH
         h2848k1WS0sua3S0QqKMxJH/LU3wffCKXQYNPaaCkTiAFGxnV+GEklgCtB8tgaYjx9sT
         lrtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721624; x=1797326424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=klPb7CwjUeERZeANLtBWGDwCAVbAWVRFP8w1/TIi/Vo=;
        b=otCViehrz5L9KPt7FBOc6cdL0p/F8hH8E5z7ZRmawwCDheVmq46v8P8dTW2yD7n0t8
         HJODgkY0lY7eS2jS96A57YmdUv6tm9XSlUKyDmtN7Dx0xp32IPMvk3m9iftQs2ZKvTEs
         ziQTW77QVDuZ0HlhIehwZsVaG9hW5bjlX9a+0Wbi0tznJ9JvdTRFj4kPp+AGwwMWwwjL
         if3LvuJGbQKH0n8+rmO40D2baG0yQYsr9EgSOZi/EDNFseno0wZfCR7TsqJDnwembwL7
         6DmgZXRkOFQEKjEzNoK+fmhlw3/sMdkFHA9AytA5UmHj9Crr75zOQT/RYfOIDKwOdUc/
         lKBg==
X-Gm-Message-State: AB4q+uEuGoTGPhdnfh0RkS2Z+ykCrkcSJT6Okpnts2HcVVFntN7uETS1
	ORZno0p/4s49Sk9YmSHS/OuaZYUdtS/9OAm9ReE5OQcfH5t9fox99s2ysN8csgRU
X-Gm-Gg: AZFdTZfVQ6LRUobvy8ABeuzdp2slflYG0VFRN5wzUvdYTphGtECCoJfXkSPN/+0QmXR
	OBANk3vraSq+0UoUPpV0tg1Y4IXdiPF7s1vJlG+UiJ2MvoZnjMsxHUCE46VUjcDaWF8sRM0erPY
	Yw21n75OjLrCZYOsucjAIl7/nrhQAQwJ3+Jpv6JF1YFsOHqpvQGXQ4GUSyODGmri3y4CLnMRvHK
	/050+hd0ckxS+63APZ3tDm0Cg9HFtY2ZCDv4kBB158PMhbSaz0IFS2Em46c4yJOl+WEerP/2JAA
	JAQQZYY0CujdTHz+7tiPvFmmzb2CMVwkt9Ys3AvziiVoKqwFWeKpxGbJSdi9sgtpYleY7ECAauh
	s/pDkaUg0WQVHPSMEemZw1Etq2zAEF5b5Z8kSU0pxHYPwqKb9AYehWf2/7qtaIm4vax8as3qDHu
	n40d0U0kPJNTI38EA0Zbrd+HuXAiOZG3ErNMdhkdVNJxxzYpXSVzHjrB5q4lnklYNEcmrU15SFC
	LTmFcz6uDoy4iVyTCDVJ3CCYRQ+7WMLE4xQyw/kFK1dKyxGBn3hQc5ZE/1yld9WuFzAKiGWrn/j
	URyopB4Y+x7FGYEfGKWD+eVPh00DMV6EXX4PGWwzo9v/a/0=
X-Received: by 2002:a05:6000:4b15:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4d1e79993f6mr25746962f8f.18.1796721623634;
        Tue, 08 Dec 2026 01:20:23 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:23 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v4 bpf-next 5/5] selftests/bpf: Test a vmlinux function ID with the BTF of a module
Date: Tue,  8 Dec 2026 09:32:08 +0000
Message-ID: <20261208093209.291091-6-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208093209.291091-1-a.s.protopopov@gmail.com>
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a bpf_fexit_test_ret_ppfile() to bpf_testmod which takes an
argument. The vmlinux function of the same name takes none, so the
module has a FUNC of its own for it. Check in module_fentry_shadow
that the ID of the vmlinux function with the BTF of the module gets
the prototype of the module function: a program which reads the
argument loads, and a tracing multi link attaches to the FUNC of the
module. Check in module_attach that libbpf takes the function of the
module for fentry.multi/bpf_testmod:bpf_fexit_test_ret_ppfile, as the
kernel refuses a link with both IDs. A single fentry can't show the
choice of libbpf, as the kernel takes the FUNC of the module for the
vmlinux ID. Check also that the glob "bpf_testmod:bpf_fentry_*"
attaches, though it matches functions of vmlinux which bpf_testmod
doesn't have. Only x86_64 has tracing multi, so the multi parts are
skipped elsewhere. Split module_fentry_shadow into the subtests
shadow and multi for that.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../selftests/bpf/prog_tests/module_attach.c  |  22 ++++
 .../bpf/prog_tests/module_fentry_shadow.c     | 119 ++++++++++++++++--
 .../selftests/bpf/progs/test_module_attach.c  |  20 +++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  10 ++
 4 files changed, 164 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/module_attach.c b/tools/testing/selftests/bpf/prog_tests/module_attach.c
index 92c336333fcb..16580dd7040a 100644
--- a/tools/testing/selftests/bpf/prog_tests/module_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/module_attach.c
@@ -179,6 +179,28 @@ void test_module_attach(void)
 					READ_SZ,
 					"bpf_testmod:bpf_testmod_test_read", 0);
 	}
+	/*
+	 * libbpf must pick the function of the module. Only a multi link shows
+	 * it: the kernel takes the FUNC of the module for the vmlinux ID, and
+	 * refuses a link with both IDs.
+	 */
+	if (test__start_subtest("handle_fentry_multi_own_func")) {
+#ifdef __x86_64__
+		test_module_attach_prog("handle_fentry_multi_own_func", 0, NULL, 0);
+#else
+		printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__);
+		test__skip();
+#endif
+	}
+	/* libbpf must skip the functions of vmlinux which the module doesn't have */
+	if (test__start_subtest("handle_fentry_multi_glob")) {
+#ifdef __x86_64__
+		test_module_attach_prog("handle_fentry_multi_glob", 0, NULL, 0);
+#else
+		printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__);
+		test__skip();
+#endif
+	}
 	if (test__start_subtest("handle_fexit"))
 		test_module_attach_prog("handle_fexit", READ_SZ, NULL, -EIO);
 	if (test__start_subtest("handle_fexit_ret"))
diff --git a/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c b/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c
index bea05f78de5f..9a06e03fffa1 100644
--- a/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c
+++ b/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c
@@ -8,6 +8,7 @@
 
 static const char *module_name = "bpf_testmod";
 static const char *symbol_name = "bpf_fentry_shadow_test";
+static const char *other_name = "bpf_fexit_test_ret_ppfile";
 
 static int get_bpf_testmod_btf_fd(void)
 {
@@ -53,20 +54,16 @@ static int get_bpf_testmod_btf_fd(void)
 	return -ENOENT;
 }
 
-void test_module_fentry_shadow(void)
+static void test_shadow(void)
 {
 	struct btf *vmlinux_btf = NULL, *mod_btf = NULL;
-	int err, i;
+	int err, i, fd;
+	__s32 id;
 	int btf_fd[2] = {};
 	int prog_fd[2] = {};
 	int link_fd[2] = {};
 	__s32 btf_id[2] = {};
 
-	if (!env.has_testmod) {
-		test__skip();
-		return;
-	}
-
 	LIBBPF_OPTS(bpf_prog_load_opts, load_opts,
 		.expected_attach_type = BPF_TRACE_FENTRY,
 	);
@@ -75,6 +72,12 @@ void test_module_fentry_shadow(void)
 		BPF_MOV64_IMM(BPF_REG_0, 0),
 		BPF_EXIT_INSN(),
 	};
+	/* Reads the first argument */
+	const struct bpf_insn arg_program[] = {
+		BPF_LDX_MEM(BPF_DW, BPF_REG_2, BPF_REG_1, 0),
+		BPF_MOV64_IMM(BPF_REG_0, 0),
+		BPF_EXIT_INSN(),
+	};
 
 	vmlinux_btf = btf__load_vmlinux_btf();
 	if (!ASSERT_OK_PTR(vmlinux_btf, "load_vmlinux_btf"))
@@ -120,6 +123,26 @@ void test_module_fentry_shadow(void)
 	err = bpf_prog_test_run_opts(prog_fd[0], NULL);
 	ASSERT_OK(err, "running test");
 
+	/*
+	 * The bpf_fexit_test_ret_ppfile() of vmlinux takes no arguments and the
+	 * one of bpf_testmod takes one. A program which reads the argument
+	 * loads with the vmlinux ID and the BTF of the module only if the
+	 * kernel takes the prototype of the module function.
+	 */
+	id = btf__find_by_name_kind_own(mod_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(id, 0, "module func"))
+		goto out;
+	id = btf__find_by_name_kind(vmlinux_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(id, 0, "vmlinux func"))
+		goto out;
+	load_opts.attach_btf_id = id;
+	load_opts.attach_btf_obj_fd = btf_fd[1];
+	fd = bpf_prog_load(BPF_PROG_TYPE_TRACING, NULL, "GPL", arg_program,
+			   ARRAY_SIZE(arg_program), &load_opts);
+	ASSERT_GE(fd, 0, "vmlinux func with module btf");
+	if (fd >= 0)
+		close(fd);
+
 out:
 	btf__free(vmlinux_btf);
 	btf__free(mod_btf);
@@ -132,3 +155,85 @@ void test_module_fentry_shadow(void)
 			close(link_fd[i]);
 	}
 }
+
+/* A multi program gets the ID with its link */
+static void test_multi(void)
+{
+	LIBBPF_OPTS(bpf_prog_load_opts, load_opts,
+		.expected_attach_type = BPF_TRACE_FENTRY_MULTI,
+	);
+	LIBBPF_OPTS(bpf_link_create_opts, link_opts,
+		.tracing_multi.cnt = 1,
+	);
+	const struct bpf_insn trace_program[] = {
+		BPF_MOV64_IMM(BPF_REG_0, 0),
+		BPF_EXIT_INSN(),
+	};
+	struct btf *vmlinux_btf = NULL, *mod_btf = NULL;
+	struct bpf_link_info info = {};
+	__u32 len = sizeof(info);
+	int btf_fd, fd, link_fd;
+	__s32 id, own_id;
+	__u32 ids[1];
+
+#ifndef __x86_64__
+	printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__);
+	test__skip();
+	return;
+#endif
+
+	btf_fd = get_bpf_testmod_btf_fd();
+	if (!ASSERT_GE(btf_fd, 0, "get_bpf_testmod_btf_fd"))
+		return;
+
+	vmlinux_btf = btf__load_vmlinux_btf();
+	if (!ASSERT_OK_PTR(vmlinux_btf, "load_vmlinux_btf"))
+		goto out;
+	mod_btf = btf_get_from_fd(btf_fd, vmlinux_btf);
+	if (!ASSERT_OK_PTR(mod_btf, "btf_get_from_fd"))
+		goto out;
+	id = btf__find_by_name_kind(vmlinux_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(id, 0, "vmlinux func"))
+		goto out;
+	own_id = btf__find_by_name_kind_own(mod_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(own_id, 0, "module func"))
+		goto out;
+
+	load_opts.attach_btf_obj_fd = btf_fd;
+	fd = bpf_prog_load(BPF_PROG_TYPE_TRACING, NULL, "GPL", trace_program,
+			   ARRAY_SIZE(trace_program), &load_opts);
+	if (!ASSERT_GE(fd, 0, "load multi"))
+		goto out;
+
+	ids[0] = id;
+	link_opts.tracing_multi.ids = ids;
+	link_fd = bpf_link_create(fd, 0, BPF_TRACE_FENTRY_MULTI, &link_opts);
+	if (!ASSERT_GE(link_fd, 0, "vmlinux func with module btf, multi"))
+		goto close_prog;
+
+	/* The link attaches to the function of the module */
+	info.tracing_multi.ids = ptr_to_u64(ids);
+	info.tracing_multi.count = 1;
+	if (ASSERT_OK(bpf_link_get_info_by_fd(link_fd, &info, &len), "link info"))
+		ASSERT_EQ(ids[0], own_id, "module func id");
+	close(link_fd);
+close_prog:
+	close(fd);
+out:
+	btf__free(mod_btf);
+	btf__free(vmlinux_btf);
+	close(btf_fd);
+}
+
+void test_module_fentry_shadow(void)
+{
+	if (!env.has_testmod) {
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("shadow"))
+		test_shadow();
+	if (test__start_subtest("multi"))
+		test_multi();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_module_attach.c b/tools/testing/selftests/bpf/progs/test_module_attach.c
index 5609e388fb58..6f9f0c05ca4a 100644
--- a/tools/testing/selftests/bpf/progs/test_module_attach.c
+++ b/tools/testing/selftests/bpf/progs/test_module_attach.c
@@ -56,6 +56,26 @@ int BPF_PROG(handle_fentry,
 	return 0;
 }
 
+/*
+ * bpf_testmod has a function of its own with the name of a vmlinux function
+ * of another prototype
+ */
+SEC("?fentry.multi/bpf_testmod:bpf_fexit_test_ret_ppfile")
+int BPF_PROG(handle_fentry_multi_own_func)
+{
+	return 0;
+}
+
+/*
+ * Matches bpf_fentry_shadow_test() of bpf_testmod, which has the FUNC of
+ * vmlinux, and functions of vmlinux which bpf_testmod doesn't have
+ */
+SEC("?fentry.multi/bpf_testmod:bpf_fentry_*")
+int BPF_PROG(handle_fentry_multi_glob)
+{
+	return 0;
+}
+
 SEC("?fentry")
 int BPF_PROG(handle_fentry_manual,
 	     struct file *file, struct kobject *kobj,
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 86d25638a727..2e72b54d2445 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -922,6 +922,16 @@ noinline int bpf_fentry_shadow_test(int a)
 }
 EXPORT_SYMBOL_GPL(bpf_fentry_shadow_test);
 
+/*
+ * Has the name of a vmlinux function, but not its prototype, so it has a
+ * FUNC of its own
+ */
+noinline int bpf_fexit_test_ret_ppfile(int a)
+{
+	return a;
+}
+EXPORT_SYMBOL_GPL(bpf_fexit_test_ret_ppfile);
+
 __bpf_hook_end();
 
 static struct bin_attribute bin_attr_bpf_testmod_file __ro_after_init = {
-- 
2.43.0

