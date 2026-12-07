Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659839;
	b=lQusir1DrmQh+LViV4qWLRnC835VRPeFtF+9EXLUWzeqhJquHpNqADNqPE0a23isK513
	 jjHHXW2L+itrL5TLS0PqKk8oHFyamsfYH7IVSrLfbCLWnYs2Mljn31vaG+aVJFmsiQDeV
	 8fTYqVzHKmdEbLEq3JsknaOXP5SyRBxdWgtgKczhaEPUpC5yB12QoCiCZzYkhjAAB4OpM
	 9qe5DL8b4XeHR6cIbMJymFEaLGcfkxr8B/HGBkdSoO/pL0JDF2HUoGE3Gv3hysOCrx3ah
	 f+/AQVLUgVNJwdN/EBFyQnlkboY0x7yufNrehG7Ovxm+XVxx+p3a4QwCj9XBxBl+bIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yzryBmtKf1Dj8cK3WfjCdJWCeJfprRp+VJanroOlukY=;
	b=d/rhAU7GCT6jdetGEsFlFaPP1437k26rr3ed1ySlqTafb/4m4iErOT/XhqoV8McFZSb4
	 dAe76/4H0M51rEHicoZagy29uAfHrUWQD/qb2KKjm5640ytN1ePa4K0Xq7jbNuXj4fCoL
	 e7A2LbGzYpI737LMg6dxWcH3FS9YxMRszZ8VKk8etw3qZc+4GtHNbQhBZ+nS9kDQvlAtu
	 1tiRByBRgR7+iKMSTVGqbN0pHoDbwS0zHgn6mE5c5zhu2lr1cmm539wXxQyUCrxiABxfd
	 9g6OxgOBDuUuqFT4lKJUOjANlupfD6AGYUXIVYgeLPN0YLTYfzu1G+faoGabTAYlBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BC5qIn6b;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC50606A322
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BC5qIn6b
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2345555f8f.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659837; x=1797264637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzryBmtKf1Dj8cK3WfjCdJWCeJfprRp+VJanroOlukY=;
        b=BC5qIn6b1KUK4ijoeCQmQpG0JQaKo+6j4g2FXkcrrfaVTaylYHLS+cp6qCZLfwFIKb
         KSfiDaYzuSN2w0NX5eJQLqJO8dae1SnP7E4X8Uq4KQSfr33ST0l9Zd4JdJnflEi0QUNX
         cn/oP2UeMEoli++1Lp4HuWum1QbXbYwU4om48EjsHmg+jKYSLPCboeGFa+wPSkY6gjKo
         SswerTHDt8FRcEEvhEKRQjJK9zEfHx4Cki84SX9kWb7dBS7XAEL40nJtN4IlQm1Ed5f7
         iYUWXA/pjhBo92ogrNenutZ3O++XtKTVlA8WN+eqbPrAcD+Pzx82VJrxq8JD1PcbAd5s
         6mtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659837; x=1797264637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzryBmtKf1Dj8cK3WfjCdJWCeJfprRp+VJanroOlukY=;
        b=Cz1wf9IV4ZAA/SI+1KUGj6/zdhIN2RNrJ/NLfsakZie/KXcxjAg5gAtgi9Y3NA+WoH
         rhxOKjZHtWb3fbCl9HaABnhXd/UbDNJKxUFQsoJx2aDclNWZBdx9CDrUXgSC17MoB1uK
         oDuXHJ1WmAQZS9xyRAaIdDKf4D4MfdpBbTNrP2mwfzKmyP9INtkyppHl/jZtzlRCZp/1
         Ff0voXgViEHXO/xBcrB84ArNXljhwlmOulvRWYYA3fR6BHnpyEJVBhfLiGOv7bCJwffg
         UPBSXAXvmElH5GsVNax0l6+tCVZQwh9X+4+OL7IwC+++46TZ4Jij/oSur6XVOuoKKblw
         0DsQ==
X-Gm-Message-State: AB4q+uHaQWIcHxbFSK/ZfgT1aO32tyX5cKFwLhoHwN5pTm5FQJeX1WLE
	xtg8FW1OtkvReD/lZzcEvTi0zTqVYedR5869K69O2ml8q3xh02rwsvLFXBViPuT7
X-Gm-Gg: AZFdTZdxUl2hZoQ1OhFGxplldKGfc3AXhV+iwUUcqFmukBGDU8EPL+wXyulRJPjig5y
	ySnp/6e/MFtdxSCCcgKViEC5QgvNOMyD39MDeyXFJuJnDYJkwTh8FR5RmEzG/6g4pu8c4bJa9SF
	iSQ84CICm3uadMTYZVOuXmkOhslyEIlGgWuKd0ys7PwoBuuKoy+qTkR5UKyo96y0Pl+pYYFc9/+
	NK4R5CY8euQwlj9adRbV3mkgb3GkFdy3j/y2lzv2zySApuBYdL2AnCqp/x+v70ry0LidHDB68xo
	BIi7Auh9tAcAHDPC/bB3eePe5V32Es1WMEYHXrJ26mZ/JMw710k9ZxnCRonWJjcmRIZXQTT/r8N
	DduKH1FJobvumKlpeiovlMX1lHu2GG+uLeKDfWfemQY4jxNGIj087E9j7m44I10dbexaQzW3MuA
	lptAkPCjXuh6L/tO/2rq9EN0gTSS6JxMTc0DlFVX45fm77NP0yQQ44oFFuvHq8rpSKnhOy7Ntl8
	/+BBVzK6KxA8/7TMotme9l1v7RD+7CjCqNKbDRgejMW4MmHZiRPykhG3rK2LXyYqEvZGIY5iv/e
	Qn6Ede7duTbUZIqGIob8Cb4gLahpQB41Y5GWfwR+EGZpdDk=
X-Received: by 2002:a05:6000:290a:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4d1dd3af57fmr23628924f8f.0.1796659837192;
        Mon, 07 Dec 2026 08:10:37 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:36 -0800 (PST)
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
Subject: [PATCH v3 bpf-next 5/5] selftests/bpf: Test a vmlinux function ID with the BTF of a module
Date: Mon,  7 Dec 2026 16:22:23 +0000
Message-ID: <20261207162225.83915-6-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162225.83915-1-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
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
module for "bpf_testmod:bpf_fexit_test_ret_ppfile", for both fentry
and fentry.multi, and that the glob "bpf_testmod:bpf_fentry_*"
attaches, though it matches functions of vmlinux which bpf_testmod
doesn't have. Only x86_64 has tracing multi, so the multi parts are
skipped elsewhere. Split module_fentry_shadow into the subtests
shadow and multi for that.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../selftests/bpf/prog_tests/module_attach.c  |  20 +++
 .../bpf/prog_tests/module_fentry_shadow.c     | 119 ++++++++++++++++--
 .../selftests/bpf/progs/test_module_attach.c  |  26 ++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  10 ++
 4 files changed, 168 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/module_attach.c b/tools/testing/selftests/bpf/prog_tests/module_attach.c
index 92c336333fcb..9cbb2d0314a4 100644
--- a/tools/testing/selftests/bpf/prog_tests/module_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/module_attach.c
@@ -179,6 +179,26 @@ void test_module_attach(void)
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
index 5609e388fb58..cd832333c225 100644
--- a/tools/testing/selftests/bpf/progs/test_module_attach.c
+++ b/tools/testing/selftests/bpf/progs/test_module_attach.c
@@ -56,6 +56,32 @@ int BPF_PROG(handle_fentry,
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

