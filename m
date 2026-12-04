Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398534;
	b=fLtvYP5wLxYXHQj7G53hzfC0GEVQSWcqk1RltU0eP06ZtRNdk4E2/hqUFoEqtnvDAsHv
	 dBn/asmgNKX2VUXqxGgKdGhMzWTqTRse718DwIUJSdTDpjkHT+1fcRQ3Xaz+pjSDHLr30
	 Uku0UAYTK0dUS/Pg+HBkU0Q7zCh6oEX8hbYSrEfTODQJ3+rVJ39K3p1hJd1DEmZoqlgwp
	 RKJda7htKKyEtz0Cw5UaxUcOa8wMp0gh2rwSHxDkNhrFglwvFtZj6qNg16BBnBmBNUw7E
	 dme/hppSWGo5vINK7WFhaMnUGTrRcF6ujqggFZq7oFBC7w0Z284q8QsD03MKc0Nrp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WDei4hwiHpXOoybGtafWNOOiYZhSuNryGyOzyc2UiJc=;
	b=txcqUJVxUgO/7Qd39/mkF00I6dPmehham/2wVTOoflHhrn4v/NxMHMX0p7CTpEcnJ8xp
	 /sowEINXmjIfNxzMETx9+rQFRsyB1MnN3CmR45Vmjsr0dqBGvCMb0sZlMScjMMcDNIBCO
	 4EXSMKtqJmpMXxUWvoZiedM70yF7bOhxAfyGnfOpebd3Y++lJB5zBrodvcAdqIw9IpMME
	 77YHYB6EKXdNdYAx8TcseIFsWf0mDU2ymJR5JWkr89bNp2AlXXKCUm81TBt0ludX14mn4
	 Pbb2e2X7MK2X135DIr+YwOuVFyB7XJc22Inv4PJ44UDb8/UIpajHjLyWX9Mq40ve9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS39uhX1;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653D5606A332
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653D5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS39uhX1
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so700791f8f.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398533; x=1797003333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDei4hwiHpXOoybGtafWNOOiYZhSuNryGyOzyc2UiJc=;
        b=aS39uhX1iiZ9FLgI/3+hhDCGEdxWkH7g2zWI8mblkEyJVBFHDbPh6TYFg8NOj6vCJU
         mo7YueZwUaVD6Z4v67upu6J0v+lj+o07vyta06h319hY0ni+d8wah0FFsxRrRRX/d35A
         d5nkc7igcI43FHITEFb0r0JnrpJTa9cLq0DEekKAy/zKjOsaXjR6X6NHbWHDXcCq2nKH
         LDPOajviI1nQ+XBTbQfLv/ydbcLSedMJT8oGTuNYGUM3SlqZRMxbsZy/md0bMDOvzOnn
         r+ur3gToNoXkbEh03aPur7n3FyYYewyTZXWOvamOm3bODPgzpDcuS7RBODWU9p6v2JSb
         M2cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398533; x=1797003333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WDei4hwiHpXOoybGtafWNOOiYZhSuNryGyOzyc2UiJc=;
        b=lthZxC7rIm4rnt4KbX3HT6l6ae30NEvs5ZJplerNWFWgWst6lAtyznyUQD11RnlUrX
         xpKC3yfmRpe20lz5Q/xxYL7OLpy3T301cuWbkRGlUQN7nb4c/wBHYsbHRKPiwSVfseh1
         gdBfDLeGGe5t9e6t7H+1kXJyFG1yP1K8gD+TVwdNLZxL5c4C1axZyjG8b6TadfdHwm3d
         NrCsuUz0Z1mhAD/Mhn4yN5ArhOnVMhvjp0KllTB+BI+g/3RGjUI2OoCaQwQNhB6VRKBD
         GHy51+IWoiJFCkObOAoXVZOm8WEMgnTb/xx+bCPOnDdo6YwUqpKYsyDaEPcvk3HS4npK
         BgKQ==
X-Gm-Message-State: AB4q+uFqSn+8IhBteUjXRGU14ZFvB1rKx8FCL2Fzy8FsrXVA7uurrxQG
	pfVF9EFY7q9V4eGLBvCUOV7neZBTc5qVIJGJk3N7f07miYUcnvgkhJ6u1GLlHCcn
X-Gm-Gg: AZFdTZfBaBKcyKoSFDjRd34e2/hvGqdXthikU97fvT8447SaYKY9cKRAXSvEEfnVp4X
	v/FKd13kYiGTQhMWAQqXaO2IuixJAkT8fP0t618Xy7gSXYVQsAux2Yh1EjHfqDVGxAcvGwbI9r5
	DdDqhpcx3kobv0LyNL7L0aAwiRljLskDppFEUI21gN3TVhO+VJeoMDxdMJyyyS3WUoXAgQWaQEe
	BcD+QE2HLR1etS5SCOYKZfe/Xc7PFTutn+dUKimOz/45xPw+E/8fjDvbvXHL7EdshuHisJawczo
	HxvWiwMe4NQm0B7KX8DQIYY0hE0IaRmAJrfK+Rd6Ijwcl1vwGXjH733UnqoIkJ7HzbEnUcH7445
	PSuMxS+XtY6BrejDNs/DatZHDAOfayZie5ojpNnQfy+LNwTTbJ/QErnfGsWtFQnjU/KSdJYlh7k
	1AAmR36tBDgGTeyJJwnLbz3smUMNYgkoznK6d+cdxcIojhOFVvk584blaArkbweK3Ryb3Xz9REj
	Tukfo7UkNlyYPT67jPq72nfWG2FIYcqykc8f0dJXchTrQT21/m/mSjzIXJd5un0jHg3m+zimBKC
	Hewnop7yxjFPMsf1RhOL1J+jQljnxpaG7XOIGrnauDw4Yn8=
X-Received: by 2002:a05:6000:4619:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4d1dd3af246mr5819679f8f.0.1796398532686;
        Fri, 04 Dec 2026 07:35:32 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm5922841f8f.58.2026.12.04.07.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:32 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 4/4] selftests/bpf: Test a vmlinux function ID with the BTF of a module
Date: Fri,  4 Dec 2026 15:47:03 +0000
Message-ID: <20261204154705.1411391-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204154705.1411391-1-a.s.protopopov@gmail.com>
References: <20261204154705.1411391-1-a.s.protopopov@gmail.com>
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
that the ID of the vmlinux function is refused with the BTF of the
module, both at load and at the creation of a tracing multi link.
Check in module_attach that libbpf takes the function of the module
for "bpf_testmod:bpf_fexit_test_ret_ppfile", for both fentry and
fentry.multi. Only x86_64 has tracing multi, so the multi parts
are skipped elsewhere. Split module_fentry_shadow into the subtests
shadow and multi for that.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../selftests/bpf/prog_tests/module_attach.c  | 11 +++
 .../bpf/prog_tests/module_fentry_shadow.c     | 96 +++++++++++++++++--
 .../selftests/bpf/progs/test_module_attach.c  | 16 ++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    | 10 ++
 4 files changed, 126 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/module_attach.c b/tools/testing/selftests/bpf/prog_tests/module_attach.c
index 92c336333fcb..c63d7f282fd8 100644
--- a/tools/testing/selftests/bpf/prog_tests/module_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/module_attach.c
@@ -179,6 +179,17 @@ void test_module_attach(void)
 					READ_SZ,
 					"bpf_testmod:bpf_testmod_test_read", 0);
 	}
+	/* libbpf must pick the function of the module, not the one of vmlinux */
+	if (test__start_subtest("handle_fentry_own_func"))
+		test_module_attach_prog("handle_fentry_own_func", 0, NULL, 0);
+	if (test__start_subtest("handle_fentry_multi_own_func")) {
+#ifdef __x86_64__
+		test_module_attach_prog("handle_fentry_multi_own_func", 0, NULL, 0);
+#else
+		printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__);
+		test__skip();
+#endif
+	}
 	if (test__start_subtest("handle_fexit"))
 		test_module_attach_prog("handle_fexit", READ_SZ, NULL, -EIO);
 	if (test__start_subtest("handle_fexit_ret"))
diff --git a/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c b/tools/testing/selftests/bpf/prog_tests/module_fentry_shadow.c
index bea05f78de5f..0d44a6a0ace6 100644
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
@@ -120,6 +117,25 @@ void test_module_fentry_shadow(void)
 	err = bpf_prog_test_run_opts(prog_fd[0], NULL);
 	ASSERT_OK(err, "running test");
 
+	/*
+	 * The bpf_fexit_test_ret_ppfile() of bpf_testmod has a prototype other
+	 * than the one of vmlinux, so the vmlinux one is refused with the BTF
+	 * of the module
+	 */
+	id = btf__find_by_name_kind_own(mod_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(id, 0, "module func"))
+		goto out;
+	id = btf__find_by_name_kind(vmlinux_btf, other_name, BTF_KIND_FUNC);
+	if (!ASSERT_GT(id, 0, "vmlinux func"))
+		goto out;
+	load_opts.attach_btf_id = id;
+	load_opts.attach_btf_obj_fd = btf_fd[1];
+	fd = bpf_prog_load(BPF_PROG_TYPE_TRACING, NULL, "GPL", trace_program,
+			   ARRAY_SIZE(trace_program), &load_opts);
+	ASSERT_EQ(fd, -EINVAL, "vmlinux func with module btf");
+	if (fd >= 0)
+		close(fd);
+
 out:
 	btf__free(vmlinux_btf);
 	btf__free(mod_btf);
@@ -132,3 +148,69 @@ void test_module_fentry_shadow(void)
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
+	struct btf *vmlinux_btf;
+	int btf_fd, fd, link_fd;
+	__u32 ids[1];
+	__s32 id;
+
+#ifndef __x86_64__
+	printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__);
+	test__skip();
+	return;
+#endif
+
+	vmlinux_btf = btf__load_vmlinux_btf();
+	if (!ASSERT_OK_PTR(vmlinux_btf, "load_vmlinux_btf"))
+		return;
+	id = btf__find_by_name_kind(vmlinux_btf, other_name, BTF_KIND_FUNC);
+	btf__free(vmlinux_btf);
+	if (!ASSERT_GT(id, 0, "vmlinux func"))
+		return;
+
+	btf_fd = get_bpf_testmod_btf_fd();
+	if (!ASSERT_GE(btf_fd, 0, "get_bpf_testmod_btf_fd"))
+		return;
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
+	ASSERT_EQ(link_fd, -EINVAL, "vmlinux func with module btf, multi");
+	if (link_fd >= 0)
+		close(link_fd);
+	close(fd);
+out:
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
index 5609e388fb58..3f98562443ac 100644
--- a/tools/testing/selftests/bpf/progs/test_module_attach.c
+++ b/tools/testing/selftests/bpf/progs/test_module_attach.c
@@ -56,6 +56,22 @@ int BPF_PROG(handle_fentry,
 	return 0;
 }
 
+/*
+ * bpf_testmod has a function of its own with the name of a vmlinux function
+ * of another prototype
+ */
+SEC("?fentry/bpf_testmod:bpf_fexit_test_ret_ppfile")
+int BPF_PROG(handle_fentry_own_func, int a)
+{
+	return 0;
+}
+
+SEC("?fentry.multi/bpf_testmod:bpf_fexit_test_ret_ppfile")
+int BPF_PROG(handle_fentry_multi_own_func)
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

