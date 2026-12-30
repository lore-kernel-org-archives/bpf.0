Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644789;
	b=XLKLtMrIglBT28tUxr+85K9wQTbbwg9lK9vrC7EQz6t0+fLgkvKCFRSQqo+ieDqxJUWv
	 Cmc2i1BOPhGo1Z9RmMx+k6vs+2wQULAWZ+r2RS36dpORHtynsx7KNDnFoqjjGCzoiX2dx
	 R5S4EQUXh5KKxlyYrzn0XGglJqUeH5+k+jz9jQ8t/wqC9CZSTXd3j7lNAy8BlrlGOCo5Z
	 9a2Shm+g40gmSUlh24Y1xMN8wgHiUQLNmxuK5oKIZ1lXQy8ESpN6f7HgWSeFeScfq/VFM
	 88CGo64D5ht1WWyQhNffNMPdXKqW6aEEMfUUieOJMCzx59rMfNEEOq3J2k7rLPE/Gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ThkP14KC8fOjMxTVvpcsmEcxdhrvBzk31+BMSR+O4Hg=;
	b=p4DV0AjvcxrMt9cosWZFMot7PLGunyqxdybms81UPwue3jkYEQibTzM3Xo/jEmyo2mRv
	 4Yw4VOa2DeWdWWVUDGPFufmeypklpo3RJVcVqmC8gNf7V21aP40d73Y/C+n5IhpcvHHZu
	 s56J8kQJbv3T5Zi63tQWUSfhC0rQinatjnrS8jZUNtuMYdnxWMHpBuV1D3oIAF3Qw22Ra
	 Y+fS93zFCrpAcSJEdequcqTQ9Sq5iSJgiMTeME/Up5hkouNo9WvvE/caVkgQSUw1YoNwo
	 Jt30k+GHAs63hyFjl2AyNo3Wjy5O+W5/yTuzy1rin7n/9GwNs8hZDqxhYKBgC9yFTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psiMrdnS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD988606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD988606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psiMrdnS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so52281555e9.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644787; x=1799249587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThkP14KC8fOjMxTVvpcsmEcxdhrvBzk31+BMSR+O4Hg=;
        b=psiMrdnSCkCfx/tPdUgxi9gg5kI0t2kg1fmLW9c01+f8NIgCcPRDXsql9fGLMr3UzM
         N/V1cYH7m4UsCIbK6Q4gCyjMS7xyooCC1XFtNTkdOqn2IEnDj8bPQ9G/uLu+GRa7eBLj
         7AOrnrBY1/SHxCpZXS9Yp7PyF7tvYn+W8eVH7rwdhw+U/R5m2bbB8X9kbYqSF028GUON
         Lie5R/lqtmQipELzcjWTsq1YZ4mX5a/oTeSC6IAChJVl5WLvRb+HrJ8zaArcCfCk0d1Y
         jkhUieuw6DvrMRKWzXiZA0JdXzAOVAIAwzO32ZYdWwXgtiMFJp8xGhjfrMM7xEoEsnIC
         /TfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644787; x=1799249587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThkP14KC8fOjMxTVvpcsmEcxdhrvBzk31+BMSR+O4Hg=;
        b=sVwEQ1X6SZ2U1lz9FFu+oHG0sDlTh7l8kPzZ3HbDvfgRnC46ghblTMmW4pcgzyM6SG
         SB2r26DUoiGX/zQcN0EskOzpjn/Y55aClaC3jddLNJqtv7c86jLtQy6ZOrM+YoK6i82d
         izuficNjq/tyG0oU8K9F/3MTjp+GBBFUVlOeuMP8H2AkrrXCVEiurWxOb186uNsCZ7jY
         RA/qviwdmJU2jLdqEikMAIIvO+VZQVcVWzEtejVyMc/zO8jkwrSfRRmDtbVNqhY7K8TW
         /iHfQVSoSLeZb0mj+Ik4PWZdt/dGo8jcIYL+2nNL4wWotLrT8dKIKxWbOYNQrMGpujiB
         XPsw==
X-Gm-Message-State: AB4q+uGYXvXAD4TDzXFyCOWbYXQapgYQs+chjhNR6ir4oTHSnmQ1Z7Lm
	4e5tJ7zvQYrqBxyTcKEWIOfxXHWwbfYQCRQZa0qXQH2nKe7J066HeJ9tm2g1Jg==
X-Gm-Gg: AZFdTZdozXhB3qHUkIs6uwraM1QG1whnEQZuP5vL4PGgjoJ7vRmnUhte/dR91Y3QZoT
	XcSRuX/mKbhC/KrP85O+IWPPd0dXN6Zy5LuyQi03oxnG7NaOgQ0RzM2yPLbBJxO6qY/7Kj+coX0
	ghW/cOjc1cwl473AG75BpOp9HvPpRNk7+FcwQZcvoghCxgsiN1XUhio6sWfzdaqeZDDSI8d9GQ8
	BH33nF/+9ZFwzv4UBLgkevftGt9fw7kPzyVH4h8rl6jtPofI4X1wSb9Bjra2Xa1Hze34jWrvsX3
	Qmw1EllBJ+lsegebZB1wKgQ1fJHdw0J50weYdeTywOUEQT2fhEqqaYrlU9do3lm6HZ07ACcl/7w
	Ys+Rkp6XjViVuN63Lv3iaQmBQDTh0NrYbSnKGLMFkCND7iBCyUVqabhxdL7fkYxynDm1IbISvY1
	IVtBS1/u++Cy8d+qdR8D8EU86vsrA/gsvKA7py96Jm+K7gf6PLtM3HjRUEetdiI8LU5akGXrM7Q
	7IRbYXOxSbFsFob67Qn6KJC5u6zl/xv6VsHGCQt/NY0fLMyq5ELqT9ef1IoHVdb/+BzyM/LaWki
	F7X6JRI++BeYGAVYGuO6hbnZFaF4Hoxdz4Tj03hC0fauvvQhWDY8Bg6z5idf5bJSnOb6bumA3R0
	JdBcpbSNtTtjY9Q==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr422430195e9.23.1798644786987;
        Wed, 30 Dec 2026 07:33:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm51949782f8f.7.2026.12.30.07.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:33:06 -0800 (PST)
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
	Shuah Khan <shuah@kernel.org>,
	Swarn Priya <priya13swarn@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next] selftests/bpf: Skip bpf_gotox if the kernel has no indirect jumps
Date: Wed, 30 Dec 2026 15:45:13 +0000
Message-ID: <20261230154516.153997-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The bpf_gotox test is skipped if the compiler doesn't support
indirect jumps. This is the case for clang 21, which the BPF CI uses
now. But clang 22 and later with -mcpu=v4 emits indirect jumps for
any arch, while only the x86, arm64, powerpc64 and riscv64 JITs
support them, and the interpreter doesn't. So, with a newer clang, on
s390x or with the JIT disabled, the skeleton will fail to load with
-ENOTSUPP, and the test will fail instead of being skipped.

Add a helper, is_gotox_supported(), which checks the arch and that
the JIT is enabled, and skip the test if it returns false. The helper
is in testing_helpers.c, so that other tests which use indirect jumps
can use it too.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../testing/selftests/bpf/prog_tests/bpf_gotox.c  |  6 ++++++
 tools/testing/selftests/bpf/testing_helpers.c     | 15 +++++++++++++++
 tools/testing/selftests/bpf/testing_helpers.h     |  1 +
 3 files changed, 22 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_gotox.c b/tools/testing/selftests/bpf/prog_tests/bpf_gotox.c
index 73dc63882b7d..5f8d1ebaca77 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_gotox.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_gotox.c
@@ -489,6 +489,12 @@ void test_bpf_gotox(void)
 	struct bpf_gotox *skel;
 	int ret;
 
+	if (!is_gotox_supported()) {
+		printf("%s:SKIP:the kernel doesn't support indirect jumps\n", __func__);
+		test__skip();
+		return;
+	}
+
 	skel = bpf_gotox__open();
 	if (!ASSERT_NEQ(skel, NULL, "bpf_gotox__open"))
 		return;
diff --git a/tools/testing/selftests/bpf/testing_helpers.c b/tools/testing/selftests/bpf/testing_helpers.c
index 1e3e31ac36eb..baf4ff393d35 100644
--- a/tools/testing/selftests/bpf/testing_helpers.c
+++ b/tools/testing/selftests/bpf/testing_helpers.c
@@ -546,6 +546,21 @@ bool is_jit_enabled(void)
 	return enabled;
 }
 
+/*
+ * With clang >= 22 and -mcpu=v4, the compiler emits indirect jumps for any
+ * architecture, but not every kernel setup supports them. Tests which use
+ * indirect jumps should be skipped if this function returns false.
+ */
+bool is_gotox_supported(void)
+{
+#if defined(__x86_64__) || defined(__aarch64__) || defined(__powerpc64__) || \
+	(defined(__riscv) && __riscv_xlen == 64)
+	return is_jit_enabled();
+#else
+	return false;
+#endif
+}
+
 /*
  * Whether the kernel accepts a program using more than 512 bytes of stack,
  * which depends on the JIT in use. Probed once with a program that stores
diff --git a/tools/testing/selftests/bpf/testing_helpers.h b/tools/testing/selftests/bpf/testing_helpers.h
index 36a75158495b..f02b57d39960 100644
--- a/tools/testing/selftests/bpf/testing_helpers.h
+++ b/tools/testing/selftests/bpf/testing_helpers.h
@@ -61,6 +61,7 @@ struct bpf_insn;
 int get_xlated_program(int fd_prog, struct bpf_insn **buf, __u32 *cnt);
 int testing_prog_flags(void);
 bool is_jit_enabled(void);
+bool is_gotox_supported(void);
 bool is_large_stack_supported(void);
 int stack_mprotect(void);
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
