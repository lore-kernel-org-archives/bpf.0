Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426295;
	b=5S13DaeSah1AEg1rSxUdRd9+vuGUiZueecxeJ64kEdg5WbEr0JceXdLCI+gddylI5e76
	 9aI4n+8mpfyrD27IsC1yO078SgHrvpdifUNYio4vnktxOAsZxPmCrkkIRakWzci66TCNn
	 LaUfDFhrK2cddSKx2XYxiPE0+y9vtlX43/UfRPMixfaXV3N4w6ujdbfGl0hJ4wOotW2Xg
	 fg1RCEEY3hyDPiglJBprXP5wwmDxJ/wQwtXaitkEDZjMtMyARsdODs//Mwr9poiretqZP
	 LsduTa3KgxVUaHQgggwwOtuL2p+EBSSUBksx62ieV//fgQ93yUBzK/HX0Nhn1zThdZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HBKDIMGX1OHsfZRnMXdwxwMZUeNOqldhYG5Htvm4QYY=;
	b=bFBRmMZUAIT68EzDFqEBgyoypuF/GTMGwiIB4Nph6CMCDI2htWTL2neJlS51797Zyos7
	 Q87W3Kjnc8g/cxhabWOhjIc95DRAO2UlW3MtruvkeT5VutxPjPsuQg0hyox8VA6j+gzd6
	 xjjn5sFCjz3vT6oD3W7OHdVKEExW5Kvhpym6u845n1wLewMuv4ABo5uZKJhrHIayrGQRZ
	 4EYwzMxCpRlRG5h6/gbwdr+qMWfRZg9uF0paz+D5RZF3tztgXXtv3aXELIbgjhvWK2Bol
	 Ho7JcO4g7EOBCByb/5S/XT6jR/5Au1Xb71UOUZDfTjdGslntWGd075Xlu/1BMnPObSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfZJzTsu;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26898606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26898606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfZJzTsu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so14042305e9.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426293; x=1798031093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBKDIMGX1OHsfZRnMXdwxwMZUeNOqldhYG5Htvm4QYY=;
        b=mfZJzTsu/kz8fDbWeh31eIZEm3XijWwCZpXp9q5dww9Nr5qc1oyIL1A8650cSsJ/9x
         GUZaXjlehK2iu1gkyk3InsrQJG/1hsL+02qi8j2C8AAUe36d1b9mtrswtg/fsgTcL5xu
         xf6dl8gz2WhWHUULO3Aknfx+v56UJ91iBbscRFmN8iJNdfdS+h2y1Qg9U+3KLfabVvDj
         pBxnRLCG2lEdVh9+wIa8iR8QnxZ1A2i1dwJpJQb45+9FdjIg16bFzCaVHYsHvQcXVCAF
         OXkLfSx+uf86h58bfEBY2vqJdXToGDaCHae0UwyT/8tTUjete7Z0kNlFQSOkggERSIAz
         C2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426293; x=1798031093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBKDIMGX1OHsfZRnMXdwxwMZUeNOqldhYG5Htvm4QYY=;
        b=fT1LvkWR5W22XdmpaQTP2GavMwXg0dJQ7pHssxZZID5BaWb5merCb/IaQROoDn1KXO
         2yutIDeJHKxREB4CctQDd9KbJ2bUQA5vXMMZ+gVh/Z3vnSIPGV6mt+O3h5zlIk9WRMHH
         1vzrwc6+7rs5qHfnbqhXM4jhpNeLtL7S1dRzxN7+VCciaMJ4KYh2H05GuSw3J9rmU8oH
         FeZS2UMAqYmTmdED3WhQbqMEivGpFSR+5iv8EZB0TJHamUsJ9SAUp5S5jfzbGakpGa8W
         Z8XbcNc9FG+wOQbHZWapunWm3ohJd4DcAEdPpxOiZJi+0Y67uOYr5+8u4QOt16XqL6D/
         IIsw==
X-Gm-Message-State: AB4q+uFkDejXrZ39DeVOwmZh6l2bc6qiYBb7wwWe706yH9rMMPlwtTXY
	M4jNyr0VN/29fDQjcN7VzRsSNhO+xXawxRk2b8kP3cyr42GxeSKxOCtSt4k2Pg7d
X-Gm-Gg: AZFdTZfI5lRDEd4DGc+1DGfupXKMt++iWq6XmvNq9pNLbfBc1gHhgpUUQVfCb+PGncu
	u2NCtmH8KRx18dinMG1w6kmbF6BGUA1rhO0ekPhWqYw3ZcYo1bFrdM+wZ3/pzprt5YjPnlqEfHM
	NIjsZZCArg1i5Cxv86Hmu20v/H7KxOVeD/rPV8CnjEgOUA6a4esUVTRSQGlka06035VPe7hb1hS
	5goyE31h6Ez3u1P2CyOSIk2t6vQQx/PxIw5+DQv592uCg1/uMsbWbyEVelPsOcJpovBTTcPVCUo
	LG7LxdnKv43lmOQ5fGcBaGgqIuHUe3FFvciBY6kN2f/gDwJRs6OWbOi9GVwaKrADIa0aydwAeuZ
	K9BE8E4vdv9yKtzc3qfkTtBGCjElcpCgzVSFcsAmGUJgoERjwLuVMP2BHLI0mI6QeZLhads7bUh
	q1lbbHc/xReNv6v9cGbjpEJqfxOIitEvbfgM7X+XasBtoqLkhItVYnBvHqi1Y6Ypa97mcF95S+E
	KURoeDZfmIeqX46TNTt0gON/eN4TccZkB0NiGwM2cYuytYPPwST2R3/jHO77/j12tDFDhlmokYA
	ZCQhxFVwitf3oiSspk+32QekfLy7DnXLial9MG9GOziUSpRjL5J6XlGVtb1XHbxm3m+M
X-Received: by 2002:a05:600c:8b09:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bd92d41131mr49554365e9.15.1797426292816;
        Wed, 16 Dec 2026 05:04:52 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:52 -0800 (PST)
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
Subject: [PATCH bpf-next v5 5/5] selftests/bpf: Test a vmlinux function ID with the BTF of a module
Date: Wed, 16 Dec 2026 13:16:40 +0000
Message-ID: <20261216131642.27619-6-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216131642.27619-1-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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
index 7815dcc22576..7cf968ddb02f 100644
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
