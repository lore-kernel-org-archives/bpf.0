Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441926;
	b=1OIpujVAqG+P+3b/zLWf0U/oMGi4tbCwOkJk9Au8qJ1qMC/Q3Ms1IBUkBeE7f+43or2M
	 pLTWzN8Kxi7kN8TIhoWHaq+TvQfxB+TeI/sG7+HCaJFMQnc00nTDCm2YzGaWvVzXvKYJh
	 i5SkRGVk02uSFu/uiwTUlvES4cV3o9GFWk7k5cifGgEVzxFRXN3Nv6nKFOOmPNBpYGfwu
	 Y1UjwlQwLla0QcOl6ozjYB5/HFeO/3nF+TZ07yTIKDDYBHyOY73xWP5YoYgIqIzu5UeR9
	 zUF+OKtMj6gswbPBZfH4aU173x6QKB9n57Yhm0uRAb4Qr088THN0fuJ1lerHLMTlgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+MIlQVvs7D/rYvzgYzed0gNCwo8c0YjA0eJ8fkhcg1E=;
	b=QCilR5vspwwQltHgUQCdwRNbgDPVW3PdZYbxjF8dCm9ifHInSE5XBmpUPfC7LeaBXMZM
	 G32N8SV0xGFIBSe1XAaDwA+qRXnigFxyHldLdrDysZR2UcFsYSwJ0TNvAJes6t1SstMUy
	 0sUnARVaFcN+2fiIRP9lRI1MdUS4ZQksx7CW3jaqNYxTaSZVJs/gTNftiG0NmkN84drwN
	 Fq2hFmUPoCMQeUBOHY4LfS2wy6wuUPOKELGKHKobqx32jTpNhkGfmybsEy8olFYdUAuQX
	 54fbk7+jMd0FoYUInWqTx8ZHspWIljBINEzWBmhOJ2ARBAeIvfZ0z6a18qkHEl5OFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpJUdbuZ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B8D606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpJUdbuZ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1073022a91.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441925; x=1797046725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MIlQVvs7D/rYvzgYzed0gNCwo8c0YjA0eJ8fkhcg1E=;
        b=mpJUdbuZvI5keGqOYQ7V62ajnetMCdY0Qn3jaUVb2ILsRLtMgxUBuNdUf0y4zW5HHf
         hGweLjD2SbS2KM0ez7ZZ46SaguImTZ6om/Kc4T52WAFsAg7sphQq049HYp4ufDq1/mvB
         yqZ5I84j2iS7mss4ndksn55Nb4dF4209MAAeguqFOqgBqw9+C/sOsEsZ9q7B8zuPQanu
         6AT244Hiemi4wUdgDD7JDpUc2/fD7klIuy+v81n92bIf9oMWr13p99zB8w4cwGxzvYI7
         qCVkVFq+VSdwlZhkgVOBPX19Xu3q6u19e3NhWoeHaUvkEeFKesUtF1GoGMsCPHoq824e
         ewRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441925; x=1797046725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MIlQVvs7D/rYvzgYzed0gNCwo8c0YjA0eJ8fkhcg1E=;
        b=mUdQ8WWJOCbrAwNW6xoZjSc3U//au3REvdm2K5lrVvkb6LCft137bR1cuElp1frtS7
         rWt+k+wFyjOVD+m1ticCPDKLOJ0UzWKU4mVHET8gam5a8n/V5jFFf3aw1GqJNe33J5Vi
         EOuVYlla3rOi0o69mYzcMo/Plf8EZJtFzq9fQu8IDdo1M5fc4CKhwG1jskQIO+ZueP1M
         ac9r7h5NT2qYgNKcX8j0pDyzWKJ87hsM7xKWCQU1EMegGkM8ncCwiGdD+CKpqVrIvi1G
         VMR0nEmmGCNOLtsi3yZ6ZEfTuHDwPoGlELBftLgdJlrEfnGklVklxWRlhoxzyRMQgfqE
         SJHA==
X-Gm-Message-State: AB4q+uHT8Z6R8sHMNuCk3ri/uIvagNLeQ/NLROFckR5ujfzSvRKMotwq
	fRRt+uJ1OhAfWrFYckvMNJpSvSIAQ0kSlvZeBrWl0GPU60W9XTGqGrJg44K9lQ==
X-Gm-Gg: AZFdTZdOvdXZlmSYnIxK5iv8Jx9tFHnKgsOFbzZQcHuL6bdkMMULug+7mqfdOHrZYqi
	228mT3Nx1oazmnFig5MJf7WsrXiNn5H6Cd0TNG2QM4vt9QVTuUco146/h/uS4GFMROyicxdHj7/
	/OCFM3rRyHWPJiqDSO/BJ3labAcCnsXBp+NZl+cKSggYyiu7ACHVHfS+DpurxFfvTny8TxJ/LDe
	L3zvsUzsI6IuVg3lEIeX+5vKRs9eVYApwFiNz42LoZaNcGmXI7enFEwtSYWkVcXR4TMqiWZz2Ka
	sTOK0PJk7d9jVNwesT07xYgkmAdK+rZocMqiBQByRa6Vy0GQMsT9kq/SJcXSKLJmSfwuLtqrQxd
	vhock3X4NQdTIslQsDmjBtaIxHlthUzTMAyuMhhvOxooRo8+dzsvEUFTdBtnd18Apae5uFzzGMZ
	/9YmHxD7Y/ZUfkV2JNxrRM8YZCTU97qsUBHHXT9GEkcEOtifnWrVUcKl4Uo/wCbnRa2VQ6SwkwY
	l3C9IbKxDj/mY7RrBezX0pmEuG/5qrHi4NH9lSBHcXi1yQFHLvgP9+7uGjWz9k2Lc9xs5JApoj0
	+j4KLWy2AJcpRING4tf9oFxrIni5exIAR03K2pMl10y454qZfplXS+yxpbPt4oltYIEGH9ApPy1
	LAtrexsG3AX78am5r+gINZ6fgBGVGDs5ONowz+XBNMA0W4kOJkCPqKiswtFzCnkRciZAtavfg4A
	==
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr3585558a91.59.1796441924555;
        Fri, 04 Dec 2026 19:38:44 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm6641325a91.5.2026.12.04.19.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:38:44 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 7/7] selftests/bpf: Test may_goto state across calls and clobbers of %r11
Date: Sat,  5 Dec 2026 03:38:01 +0000
Message-ID: <20261205033801.1046411-8-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Check that a loop is cancelled in time when it calls helpers with
callbacks, calls functions that are traced, runs insns that clobber %r11,
or runs the same prog again. Check that freplace is refused.

The refusal comes before the check for a function that can unwind. Drop
the test of the latter here, unwind_attach has it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/timed_may_goto.c | 69 +++++++++++++---
 .../selftests/bpf/progs/timed_may_goto.c      | 82 +++++++++++++++++++
 .../selftests/bpf/progs/timed_may_goto_ext.c  | 18 ++++
 .../selftests/bpf/progs/timed_may_goto_user.c | 53 ++++++++----
 4 files changed, 195 insertions(+), 27 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c b/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
index 82f5874ea4b6..79a39ec7d0e4 100644
--- a/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
+++ b/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
@@ -77,22 +77,25 @@ static void test_timer_on_top(struct timed_may_goto_user *skel)
 	ASSERT_LT(ticks, 100, "ticks");
 }
 
-static void test_freplace(struct timed_may_goto_user *skel)
+static void test_nested(struct timed_may_goto_user *skel)
 {
-	struct timed_may_goto_ext *ext;
-
-	/* replaced_global() is unwound, and the prog with it */
-	ASSERT_EQ(run_tc(skel->progs.freplace_target), 2, "not replaced");
+	struct netns_obj *ns = netns_new("timed_may_goto", true);
+	struct bpf_link *link;
 
-	/* so it cannot be replaced */
-	ext = timed_may_goto_ext__open();
-	if (!ASSERT_OK_PTR(ext, "ext_open"))
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
 		return;
-	bpf_program__set_attach_target(ext->progs.replacement,
-				       bpf_program__fd(skel->progs.freplace_target),
-				       "replaced_global");
-	ASSERT_ERR(timed_may_goto_ext__load(ext), "ext_load of what can unwind");
-	timed_may_goto_ext__destroy(ext);
+	link = bpf_program__attach_tcx(skel->progs.nests, 1, NULL);
+	if (ASSERT_OK_PTR(link, "attach_tcx")) {
+		ASSERT_EQ(run_tc(skel->progs.nests), 2, "nests");
+		ASSERT_EQ(skel->bss->nested_cnt, 1000, "nested_cnt");
+	}
+	bpf_link__destroy(link);
+	netns_free(ns);
+}
+
+static void test_freplace(struct timed_may_goto_user *skel)
+{
+	struct timed_may_goto_ext *ext;
 
 	ASSERT_EQ(run_tc(skel->progs.freplace_plain_target), 10, "not replaced");
 	ext = timed_may_goto_ext__open();
@@ -114,6 +117,38 @@ static void test_freplace(struct timed_may_goto_user *skel)
 	ASSERT_EQ(run_tc(skel->progs.freplace_plain_target), 10, "not replaced");
 }
 
+static void test_freplace_refused(struct timed_may_goto_user *skel)
+{
+	struct timed_may_goto_ext *ext = timed_may_goto_ext__open();
+
+	if (!ASSERT_OK_PTR(ext, "ext_open"))
+		return;
+	bpf_program__set_attach_target(ext->progs.replacement,
+				       bpf_program__fd(skel->progs.calls_in_loop), "traced_global");
+	ASSERT_EQ(timed_may_goto_ext__load(ext), -EOPNOTSUPP, "ext_load");
+	timed_may_goto_ext__destroy(ext);
+}
+
+static void test_tracer(struct timed_may_goto_user *skel, int target_fd, const char *func)
+{
+	struct timed_may_goto_ext *ext = timed_may_goto_ext__open();
+
+	if (!ASSERT_OK_PTR(ext, "ext_open"))
+		return;
+	bpf_program__set_autoload(ext->progs.replacement, false);
+	bpf_program__set_autoload(ext->progs.tracer, true);
+	bpf_program__set_attach_target(ext->progs.tracer, target_fd, func);
+	if (!ASSERT_OK(timed_may_goto_ext__load(ext), "ext_load") ||
+	    !ASSERT_OK(timed_may_goto_ext__attach(ext), "ext_attach"))
+		goto out;
+	skel->bss->trips = 100000;
+	ASSERT_EQ(run_tc(skel->progs.calls_in_loop), 10, "short loop");
+	skel->bss->trips = 1 << 27;
+	ASSERT_EQ(run_tc(skel->progs.calls_in_loop), 2, "long loop");
+out:
+	timed_may_goto_ext__destroy(ext);
+}
+
 /* What a prog leaves behind when its time is up doesn't matter for the next one on the cpu. */
 static void test_tail_call_and_throw(struct timed_may_goto_user *skel)
 {
@@ -237,8 +272,16 @@ void serial_test_timed_may_goto(void)
 		test_async(skel);
 	if (test__start_subtest("timer_on_top"))
 		test_timer_on_top(skel);
+	if (test__start_subtest("nested"))
+		test_nested(skel);
 	if (test__start_subtest("freplace"))
 		test_freplace(skel);
+	if (test__start_subtest("freplace_refused"))
+		test_freplace_refused(skel);
+	if (test__start_subtest("fentry_helper"))
+		test_tracer(skel, 0, "bpf_user_rnd_u32");
+	if (test__start_subtest("fentry_subprog"))
+		test_tracer(skel, bpf_program__fd(skel->progs.calls_in_loop), "traced_global");
 	if (test__start_subtest("tail_call_and_throw"))
 		test_tail_call_and_throw(skel);
 	if (test__start_subtest("user_ringbuf"))
diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto.c b/tools/testing/selftests/bpf/progs/timed_may_goto.c
index 250ea6ca4d9e..037ddb81d38f 100644
--- a/tools/testing/selftests/bpf/progs/timed_may_goto.c
+++ b/tools/testing/selftests/bpf/progs/timed_may_goto.c
@@ -256,6 +256,88 @@ int loop_not_inlined(void *ctx)
 	return spun;
 }
 
+static int one_trip_cb(__u64 i, void *ctx)
+{
+	return !can_loop;
+}
+
+SEC("tc")
+__description("timed may_goto: the trips of a callback and of its caller add up")
+__success __retval(2)
+int count_over_callback(void *ctx)
+{
+	__u64 i;
+
+	for (i = zero; i < 1 << 29 && can_loop; i++)
+		bpf_loop(1, one_trip_cb, NULL, zero);
+	return 10;
+}
+
+/* x86 divides by R0 with a temporary register. Returns 1. */
+__u64 big = 1ULL << 62;
+
+static __always_inline __u64 divides(void)
+{
+	__u64 a = big;
+
+	asm volatile ("r0 = %[a]; %[a] /= r0" : [a]"+r"(a) :: "r0");
+	return a;
+}
+
+SEC("tc")
+__description("timed may_goto: division in a loop")
+__success __retval(2)
+int div_in_loop(void *ctx)
+{
+	__u64 i;
+
+	for (i = zero; i < 1ULL << 32 && can_loop;)
+		i += divides();
+	return 10;
+}
+
+/* The division by a constant becomes a high multiply, which x86 does with a temporary register */
+SEC("tc")
+__description("timed may_goto: high multiply in a loop")
+__success __retval(2)
+int hmul_in_loop(void *ctx)
+{
+	__u64 i, a;
+
+	for (i = zero; i < 1ULL << 32 && can_loop; i++) {
+		a = big;
+		asm volatile ("%[a] /= 7" : [a]"+r"(a));
+	}
+	return 10;
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 2);
+} arena SEC(".maps");
+
+/* The arena has no pages. The access is skipped and fetches 0. */
+static bool less_faults(struct bpf_rb_node *a, const struct bpf_rb_node *b)
+{
+	__u64 *p = (void *)__PAGE_SIZE, n = zero;
+
+	asm volatile ("r0 = %[arena] ll" :: __imm_addr(arena) : "r0");
+	bpf_addr_space_cast(p, 0, 1);
+	while (n < 1 << 24 && can_loop)
+		n += 1 + __sync_fetch_and_or(p, 1);
+	stuck_ret = n > 100 && n < 1 << 24;
+	return false;
+}
+
+SEC("tc")
+__description("timed may_goto: fault of a fetching atomic in a loop")
+__success __retval(1)
+int fetch_fault_in_loop(void *ctx)
+{
+	return run_stuck(less_faults) ?: stuck_ret;
+}
+
 static int count_cb(__u64 i, int *calls)
 {
 	(*calls)++;
diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto_ext.c b/tools/testing/selftests/bpf/progs/timed_may_goto_ext.c
index d6cd5f370fd8..c1d81a1372cc 100644
--- a/tools/testing/selftests/bpf/progs/timed_may_goto_ext.c
+++ b/tools/testing/selftests/bpf/progs/timed_may_goto_ext.c
@@ -29,6 +29,24 @@ static __noinline int counts_to_1000(void)
 	return cnt;
 }
 
+/* x86 divides by R0 with a temporary register. Returns 1. */
+__u64 big = 1ULL << 62;
+
+static __always_inline __u64 divides(void)
+{
+	__u64 a = big;
+
+	asm volatile ("r0 = %[a]; %[a] /= r0" : [a]"+r"(a) :: "r0");
+	return a;
+}
+
+SEC("?fentry")
+int tracer(void *ctx)
+{
+	divides();
+	return 0;
+}
+
 /* The calls that had the time for a short loop before they used it up */
 int calls, counted_to_1000;
 
diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c b/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
index a1a13c9b8236..709c3a12ea40 100644
--- a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
+++ b/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
@@ -242,25 +242,29 @@ int spin_under_timer(void *ctx)
 	return 102;
 }
 
-/*
- * Extension prog. A function that can unwind cannot be replaced: an extension ends in its main
- * prog. With a loop that may_goto stops that is replaced_global(). plain_global() cannot unwind.
- */
-__noinline int replaced_global(int i)
-{
-	return spin() + i;
-}
+int nested, nested_cnt;
 
-SEC("tc")
-int freplace_target(void *ctx)
+/* The prog runs on top of itself on each trip. That doesn't give it more time. */
+SEC("tcx/egress")
+int nests(struct __sk_buff *skb)
 {
-	int i, n = 10;
+	__u64 t0 = bpf_ktime_get_ns();
 
-	for (i = 0; i < TRIES; i++)
-		n += replaced_global(zero);
-	return n;
+	if (nested) {
+		nested_cnt = counts_to_1000();
+		return 2;
+	}
+	nested = 1;
+	while (can_loop) {
+		bpf_clone_redirect(skb, 1, 0);
+		/* give up, so that the test fails and doesn't lock up */
+		if (bpf_ktime_get_ns() - t0 > 2000 * 1000 * 1000)
+			break;
+	}
+	return 10;
 }
 
+/* Extension prog */
 int plain_global_calls;
 
 /* It counts its calls: the compiler must not make one call of the calls in a loop */
@@ -280,6 +284,27 @@ int freplace_plain_target(void *ctx)
 	return n;
 }
 
+/* Tracing progs run on each trip. Returns 10 when the loop gets to its end. */
+__u64 trips, traced_calls;
+
+__noinline int traced_global(int i)
+{
+	traced_calls++;
+	return i;
+}
+
+SEC("tc")
+int calls_in_loop(void *ctx)
+{
+	__u64 i;
+
+	for (i = zero; i < trips && can_loop; i++) {
+		bpf_get_prandom_u32();
+		traced_global(zero);
+	}
+	return 10;
+}
+
 /*
  * Tail calls
  */
-- 
2.55.0

