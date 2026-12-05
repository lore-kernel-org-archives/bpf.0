Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505593;
	b=cGXKyo0C63LQ6CM8WY1HtytSscoCyWeTYxYBe8NOMHS/c7qzkSOWGwKhag1oV0keh/E1
	 Ww/H1i0QkEzPcTyiUkKTFEfSLYXy1uRXVao+s26+vsJj5DUPPqV1FWi2DF0LkrB//Ef/o
	 xYyFWdlVD+D1mHEDZ3edCS+Z4PqAaqtAB8rzsutd6dxRpXKarK069nJMZETrZFJJX2x1L
	 Ek4cdsmCIlubmy26f81uNszeV/FtUiB8td9kyTwg8+XtROIbhqlUvZ59jG4VX3qjNt2nM
	 eJ5orvd6+n9OJcC1GSA/lR8W4dEitK0ZaTsSl4PyFTWfcGWIZJas1K23slyo1veDRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
	b=Z7l/kKDAnZc9lO8NwYQdVBklXN3ypUWpxWrB2EejegMI14jXy0VpmZK+ztk9BsK+bzvD
	 nMNAMPR9o/seb4S6WgNqn8KmyR88H4mK0nrG4f9oFlhbRDLHk3EnZ/ZyC+OD+v1vmP5t9
	 jwwtfshBkvp8CTxNqOHoDu0Xcd+Ptqn1rCxTyqQ8mdmdf3wmoO+nO5v5BgoH2TU0oLJDD
	 3t5sKT4rAURKQsMiwDvZIQaejXpluIWzOkVrrLrss9Ga+Bhzj97O1a+p1Ln5sNq+TiISF
	 6wu99aKEmu6hrtzaxcfw3Hel4VWp5if7iqbKWmmXd/65wH47kMnN9lekdA4GkUiMwdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R54aLmyl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB78606A333
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB78606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R54aLmyl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1802556f8f.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 13:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505591; x=1797110391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
        b=R54aLmyl2yIcRduEgN6MWO0mxeK4ruNw0DoqJks1UpiN8BHmENW9hOf3eXcVDecVFC
         PXvquQ23jbxXRN91N7QbBGjZ3swHYoytFBu2M5dFaf4LYRfhreW/CS6m4x2/tU8FUP9Y
         x0P2IJ53l0ma5sIDEaMGKNYQEGhlhUMa5tJHY44QYtC6YtVmiHchoDn5+sIUZ5vl1nQc
         L2F6sMkqOvEff8kSwS1eWR3mvAd8z1nFc5FWSkDGLTYJ69R6VNYHLUFX8lU0gvOWDggr
         gsnEFzjEnBAX2cwcG/3ji7hUypO/8bAxOME5pNl/CRBPs8IRCrJLC6cbng/Zr9CIZd/H
         8l5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505591; x=1797110391;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eM96gF+NC7bBf1Cet0P9KkaL0/SW8L8kvxTZr0Tosjg=;
        b=DGW9LSlzyu8nKfMJCexRAcHe377or5VyUZSffZzNXJV5CbCOSZBeu9nQ0JJxzjXAYg
         Xp6u2ZVvVgXf6v5gNw/ZC8eb8MJT0y0keWMCipoX/7qcPc/JD+Jsl8drGfRNNY1ZPy3e
         c69ZRGHHFHhBtpuwLf+zR/jgBTQ37MQj/JwCxWmRQa8kbntdWOhDoISuHiD2f9SH7j1V
         cW44vT1VztMpqcJ9ydPFT9ZbhJtXlv0j8+msjqWvHdf7ZYnIErNbthumUnwcZhCH3QMn
         RL5sVBreLzw+zXxAW6nL4OoeCXbwb7v7cSMmJLsjE1tJ9DoiNg1HDK7SG4ZqkAgQX8hN
         6lpQ==
X-Gm-Message-State: AB4q+uF9iEg3/pFZ6NXtwRWfr0uebLedZbJ0IDcU1bwxeS3a/BH6Tl1s
	I3JYfShjM0BwbO/jdVrhsEdKdGPth46zz9PvIMhqOARvUY+eSRnq8jyUB2sADDTcp8T6if/2
X-Gm-Gg: AZFdTZdZYlr0wZJ63pdr5mRNm+HjneEkzrz+rFh6f75C4BmlNSfhdnxz8wvvssdto5M
	U+65i3X5lkdQBewXd8FcXN2RbIjpIhAp+SH6iWXITqsOBgkgablRdWEb3g0regw2HuIEvbjhmHX
	tFB4qCbC2r+YA0Zsr4dGyfEc8l4lDrBHmLaXH/aXWL4nPjg5PHIGxW5b1TYIQzi/J9yLsDv23mZ
	ViD6eom4QrWtMn7+wYgZvG4LFXMnNu+TvMMyESwhIuoU5qBV3E77w2zeJUcZvgv5tFWVqJXPBTg
	a6EG+87Taj3jWTcAPGP0IpGMW0b/2RfxMH00tI40vEYf2CrVhnHOke+QGfhWO8VxGKv69118X78
	/LT8ZizQNicbItM1/kvlavCIr7TNlr1eHmyN1ev7K5GhNStCjYXkVHn1DhX8twlABtrhyYZXpCc
	gKBWQncQ2T4PIzNnK+5PuN0z2LuLGjQSeE1hi+uVqGWUZcMGki+qQOQVD/2bmDNy0S7X1ELjh/p
	lcSfEACGHZpAX7RHlow6DM39x4hqsHYIlSdytU36ZQTFPH7IDkUWbnznmuWKXUjvS+8y/OZtEML
	pL4C3eaCFYe3YLY1p/Z7W6hy+Xv9wjXR9+QdCT3wKgb5KO5j0FuyTruVCMXK68+au0e61g==
X-Received: by 2002:a05:6000:1864:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4d62a4e17c0mr3133486f8f.40.1796505591171;
        Sat, 05 Dec 2026 13:19:51 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:50 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test elf_resolve_syms_offsets() without .symtab
Date: Sun,  6 Dec 2026 00:19:39 +0300
Message-ID: <20261205211943.859833-3-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205211943.859833-1-mehmetozkal12@gmail.com>
References: <20261205211943.859833-1-mehmetozkal12@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build liburandom_read_stripped.so, a copy of liburandom_read.so without
.symtab, and add a uprobe_multi_test subtest that resolves two of its
functions with elf_resolve_syms_offsets(). Without the previous patch the
call fails with -ENOENT.

Written with the help of Claude Code, an AI coding assistant, and
reviewed by the author.

Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/testing/selftests/bpf/Makefile          | 12 +++++++--
 .../bpf/prog_tests/uprobe_multi_test.c        | 25 +++++++++++++++++++
 2 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index c99e0f623..9188065af 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -61,7 +61,8 @@ TEST_GEN_PROGS_EXTENDED = \
 	xdp_synproxy \
 	xskxceiver
 
-TEST_GEN_FILES += $(TEST_KMODS) liburandom_read.so urandom_read sign-file uprobe_multi
+TEST_GEN_FILES += $(TEST_KMODS) liburandom_read.so liburandom_read_stripped.so \
+		  urandom_read sign-file uprobe_multi
 
 ifneq ($(V),1)
 submake_extras := feature_display=0
@@ -194,6 +195,11 @@ $(OUTPUT)/liburandom_read.so: urandom_read_lib1.c urandom_read_lib2.c liburandom
 		     -Wl,--version-script=liburandom_read.map \
 		     -fPIC -shared -o $@
 
+# The same library without .symtab, only .dynsym, as distributions ship them.
+$(OUTPUT)/liburandom_read_stripped.so: $(OUTPUT)/liburandom_read.so
+	$(call msg,STRIP,,$@)
+	$(Q)$(LLVM_STRIP) --strip-all -o $@ $<
+
 $(OUTPUT)/urandom_read: urandom_read.c urandom_read_aux.c $(OUTPUT)/liburandom_read.so
 	$(call msg,BINARY,,$@)
 	$(Q)$(CLANG) $(CLANG_TARGET_ARCH) \
@@ -463,6 +469,7 @@ RUNNER_PREREQS := $(INCLUDE_DIR)/vmlinux.h $(BPFOBJ) $(BPFTOOL)		\
 # Runtime fixtures for each test_progs flavor.
 RUNNER_EXTRA_FILES := $(OUTPUT)/urandom_read				\
 		      $(OUTPUT)/liburandom_read.so			\
+		      $(OUTPUT)/liburandom_read_stripped.so		\
 		      $(OUTPUT)/xdp_synproxy				\
 		      $(OUTPUT)/sign-file				\
 		      $(OUTPUT)/uprobe_multi				\
@@ -662,7 +669,8 @@ EXTRA_CLEAN := $(SCRATCH_DIR) $(HOST_SCRATCH_DIR)			\
 	$(addprefix $(OUTPUT)/,*.o *.d *.skel.h *.lskel.h *.subskel.h	\
 			       *.BTF *.BTF_ids *.BTF.base		\
 			       no_alu32 cpuv4 bpf_gcc			\
-			       liburandom_read.so)			\
+			       liburandom_read.so			\
+			       liburandom_read_stripped.so)		\
 	$(OUTPUT)/FEATURE-DUMP.selftests
 
 .PHONY: docs docs-clean
diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3..59f804d17 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -374,6 +374,29 @@ static void test_attach_api_syms(void)
 	test_attach_api("/proc/self/exe", NULL, &opts);
 }
 
+/*
+ * A stripped shared library has .dynsym but no .symtab: every symbol is
+ * found in .dynsym, the missing .symtab must not turn that into -ENOENT.
+ */
+static void test_resolve_syms_no_symtab(void)
+{
+	const char *path = "./liburandom_read_stripped.so";
+	const char *syms[2] = {
+		"urandlib_read_without_sema",
+		"urandlib_read_with_sema",
+	};
+	unsigned long *offsets = NULL;
+	int err;
+
+	err = elf_resolve_syms_offsets(path, ARRAY_SIZE(syms), syms, &offsets,
+				       STT_FUNC);
+	if (!ASSERT_OK(err, "elf_resolve_syms_offsets"))
+		return;
+	ASSERT_GT(offsets[0], 0, "offset_without_sema");
+	ASSERT_GT(offsets[1], 0, "offset_with_sema");
+	free(offsets);
+}
+
 static void test_attach_api_fails(void)
 {
 	LIBBPF_OPTS(bpf_link_create_opts, opts);
@@ -1442,6 +1465,8 @@ void test_uprobe_multi_test(void)
 		test_attach_api_pattern();
 	if (test__start_subtest("attach_api_syms"))
 		test_attach_api_syms();
+	if (test__start_subtest("resolve_syms_no_symtab"))
+		test_resolve_syms_no_symtab();
 	if (test__start_subtest("link_api"))
 		test_link_api();
 	if (test__start_subtest("link_api_path_fd"))
-- 
2.43.0

