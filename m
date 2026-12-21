Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859743;
	b=IMRv5SkC96woCnXafykVKCwvXH26ZcbuVLp+bKWtusOiDiHybQ7xkRXgF9+eLY1+dKO+
	 1N6EqxzquM1BqKeK2bHi7iXJiEtmdKYIYN0SFCiPHZvt1ZHH16Y88nKdexb1egpFjIdVN
	 tB818L+xub/fjAmVPcmAR2ZMy8bTosH9bO3UxaX6mL+nRjnagJexLB6ePfT7aP31b8l28
	 Lflz1ectFPeXIh7csDKWu7woF5UEe9NLv84ebfOrYbLeVFgclS99M9rmA6Tf3ngpx7EnL
	 E6Ta5eaQieAIziIdZG8j98jBe+QZPNhLMxIiAZrhtTmBgO8pjU3+vr+bhX4uFN/2YyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XtUh2NDMKV789/H00Q62W+k4ubSY+7bOC1Rz/JJxdX8=;
	b=RSPd/RDMQoJPGpc0Hk+p3BAZq1n6UrgB1nwQudaa/Dj/xWRRP9kUmeaytYbi4KfZCs+C
	 6Arpxr20ld2kAFF4k406Q3OwHbvBXuKJU27I+3UL2Efv7OQC1HLlkOSutoIE+Db315EZR
	 tQjN684IV1kPwMIe1/i9uY+1MmHGM5lwogIgIEIuxFU6vjerKDUZY13q/UG6mPRv0DBVF
	 y6NYzYP/zNOvt9a7xt12fcM2MVi6whI9iUKdLbxxAC2+U+kcdDC3I41lN9xY4cF7ZHOkf
	 yzsOkyQkTEPd2TUYVmHs2aaof7KiczR3gp4JHS5wnBKO+aKG/OdxPaE9lsnB4Q1aIbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTedaOKe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B5606A33B;
	Mon, 21 Dec 2026 13:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTedaOKe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859743;
	b=OHs1OfT9ejGgSHrHwqOSs1ql0SCtk2Y+xK2GJaXB/+8gb1Jjk5+gmZYHBJluYeVXyRcm
	 44m+ce5B+VicZ186sDYnEZdu7RKTjsKF8ctzb3OseX0mAkVPB8r3L7NVWsHeW2zRjZ+Dx
	 +5QGl1BtzERjSzMflX/YS8+9cmO5cFlCbi2s+ov/E2frBpTRf9osJwrqaW/GwJq4PmY+X
	 zAYwEQ4Gy1TdZcl+uo3+aeyaRDYbxLffEfFl9DENXuLMpsZzsRyLP6WE4+LmCuRFty2Aw
	 O9fom8yxRmpSF8U5XYtnlt9MULppX9fJf9DFNf5gYQbyVKXW5aItTDxbqa4eefbcoRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XtUh2NDMKV789/H00Q62W+k4ubSY+7bOC1Rz/JJxdX8=;
	b=j6Bb3jQpSAJqVZXabmuHg9QKsXxMlRVBGzFv2oNO/Hvd7ulWrqQeyF/BmtXUVL/WTMTi
	 ABPUubmcxAgJn0GtzD/3eM0dXdMOHOHIyRIS+qW4OpDpwbDBn4cbU14Ixm0gJmkudh7ls
	 VEUPMH70NrQ230vqdwUvD9h1+cUgsPedOKajDfR2aSvZBOn4+ZtV/m93XhxhG5iZQi1Bd
	 hiGLGlJ2+JpHXs3YCVwAMkYCk0FRhJYNwdLXaldmHEc+rWldi5R3A9VuQmkZkXfya9kFZ
	 Mvtk/X+YS3Hi6+OKb2Vp6RJClKqMemTE59MkklqhRVUiDMA1WSCG7PPhTRTHGAtscgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67F721F000DB;
	Mon, 21 Dec 2026 13:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859742;
	bh=XtUh2NDMKV789/H00Q62W+k4ubSY+7bOC1Rz/JJxdX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fTedaOKeghhaab5cIvsJLZH6ZzaO6YFbYwcJvMub1gccBWX4sUj7HvSbbRRNx9UC+
	 v7wWX1BsA0L5OTpWOyq2KEsHQyWjTtT0av3aPM0COHq4k4BVWvnyBIE97z+BTaA/vr
	 6FTSpdtrL9YXJ6ALWRGimPww2jifd9Ngcy4MTjZ1SqLXNxhXHwA+gGnZKz29uIIhsM
	 1tOn48nZfplbLiAKM/6pw5N8QJ+lbS7kAuzFxCzLIh/Z4BD/mPh55pKIJtEufSWCdA
	 O6ZR/NkGYcfHnHdFogdZjzCExHgNg46+coG0DqmvAzQ9/+6fiZQksqv3wSa0GdXlkq
	 HJcCGJj8sYnSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECF15562BB;
	Mon, 21 Dec 2026 13:29:01 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Mon, 21 Dec 2026 10:29:02 -0300
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test a weak typed ksym that
 only kallsyms has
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
Message-Id: <20261221-libbpf-typed-ksyms-kallsyms-v1-2-4bbeb7f63aa4@condado.dev>
References: <20261221-libbpf-typed-ksyms-kallsyms-v1-0-4bbeb7f63aa4@condado.dev>
In-Reply-To: <20261221-libbpf-typed-ksyms-kallsyms-v1-0-4bbeb7f63aa4@condado.dev>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, tweek@google.com, Hao Luo <haoluo@google.com>, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859740; l=3035;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=MM6JnOG3bu234tEmMHA+AXgr/hVwZfeVdnXoVGMQjO4=;
 b=w5xfJNHRYQWEojv4d+DB21AH/v7RAEcbAqsXCact1oh27MTgka9VOY5+Yc7L5fnEvRJy0R/39
 curm5c5QWvnCjWTKdDhLIREBM1sBwPWT+fGQ3v+Zlqg86Fy+L4YgQ8t
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

test_ksyms_weak has a typeless ksym, so libbpf reads /proc/kallsyms
for it. Add a weak typed ksym of init_task, which kallsyms lists but
kernel BTF does not: BTF describes only per-CPU variables. It must
read as absent in both the skeleton and the light skeleton.

Without the previous patch the skeleton fails to load:

  pseudo btf_id 0 in ldimm64 isn't KIND_VAR or KIND_FUNC

Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/testing/selftests/bpf/prog_tests/ksyms_btf.c  |  2 ++
 tools/testing/selftests/bpf/progs/test_ksyms_weak.c | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
index 1bc3089f10fc..66680e751f62 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms_btf.c
@@ -107,6 +107,7 @@ static void test_weak_syms(void)
 	ASSERT_NEQ(data->out__existing_typeless, -1, "existing typeless ksym");
 	ASSERT_EQ(data->out__non_existent_typeless, 0, "nonexistent typeless ksym");
 	ASSERT_EQ(data->out__non_existent_typed, 0, "nonexistent typed ksym");
+	ASSERT_EQ(data->out__kallsyms_typed, 0, "kallsyms-only typed ksym");
 
 cleanup:
 	test_ksyms_weak__destroy(skel);
@@ -134,6 +135,7 @@ static void test_weak_syms_lskel(void)
 	ASSERT_NEQ(data->out__existing_typeless, -1, "existing typeless ksym");
 	ASSERT_EQ(data->out__non_existent_typeless, 0, "nonexistent typeless ksym");
 	ASSERT_EQ(data->out__non_existent_typed, 0, "nonexistent typed ksym");
+	ASSERT_EQ(data->out__kallsyms_typed, 0, "kallsyms-only typed ksym");
 
 cleanup:
 	test_ksyms_weak_lskel__destroy(skel);
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms_weak.c b/tools/testing/selftests/bpf/progs/test_ksyms_weak.c
index d00268c91e19..026d7964d230 100644
--- a/tools/testing/selftests/bpf/progs/test_ksyms_weak.c
+++ b/tools/testing/selftests/bpf/progs/test_ksyms_weak.c
@@ -14,6 +14,7 @@ __u64 out__existing_typeless = -1;
 
 __u64 out__non_existent_typeless = -1;
 __u64 out__non_existent_typed = -1;
+int out__kallsyms_typed = -1;
 
 /* existing weak symbols */
 
@@ -33,6 +34,12 @@ extern const void bpf_link_fops1 __ksym __weak;
 extern const int bpf_link_fops2 __ksym __weak;
 void invalid_kfunc(void) __ksym __weak;
 
+/*
+ * typed symbol that kallsyms has but kernel BTF does not, as BTF describes
+ * only per-CPU variables: defaults to zero.
+ */
+extern const struct task_struct init_task __ksym __weak;
+
 SEC("raw_tp/sys_enter")
 int pass_handler(const void *ctx)
 {
@@ -53,6 +60,9 @@ int pass_handler(const void *ctx)
 	if (&bpf_link_fops2) /* can't happen */
 		out__non_existent_typed = (__u64)bpf_per_cpu_ptr(&bpf_link_fops2, 0);
 
+	/* tests a typed symbol that only kallsyms has. */
+	out__kallsyms_typed = bpf_ksym_exists(&init_task);
+
 	if (!bpf_ksym_exists(bpf_task_acquire))
 		/* dead code won't be seen by the verifier */
 		bpf_task_acquire(0);

-- 
2.56.1


