Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100062;
	b=1KeFJKi39t+leJ82aqbf4cMcHoYCYpxJESxE5hbMlCzlQQSb3b9isdD/xjD7xg5TgP1q
	 MtP2erO28EMq4YGSnonuQQyQLp0BFvMqG92TijT6KCt5TQajaN2RrVYa/VdzFeMzqIgOi
	 jdAOTjA1H7OmQcWpMWG2Ww3QNfTNKhZkqw1FBkP+hFeRa5qWml8whMjDsVGs7KFsb9DYp
	 FWYTXwxOiuPoulILOltpZpgNKD0JBOLkn+NPnPL87ci9/HMnkkf874vJP72KtC9YeIlOH
	 pXUV7X3NCE3ap5uVgeEHAgh5K0GHru5qWPDyRWL1PSLMYt6QsG5/diny/9F1BMW1u/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=bzQYHqnF4Pi1OIswNt9cx+zCDB6WMU5Mbl97H85iIco=;
	b=nOXM2DVlYOt+t1tgdOaYpA4LmEhLlf8Yfu2Mbm5wIU79ImfSNNTVUgKb+YOVB4N+ths+
	 7p3B5jR7yOOoIq/0WfYqZQD1Hlb81Wcsc0L8hzxgP4CuX5SVpCdFhk377O/oKzzBomsxm
	 WBDfFtEb9Z/pi4hxoRSi+nqCuj7Vw+3CjagiF2B/HIpHBJomorL4qUBdWYEYEXN6hV/0q
	 Z6XR9Ux4OzYRjV61cuagXh9tFh2GXAeDle+EdvfC1XeR0tz6AD8vYvDQlKs0UR3DAyYzi
	 rdSwieW0Mw6DlSzuTI4V32NUTATMMdUkY8Va1OdeTEqB02TrmOFqX+/Q8cowsibVZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqgHsziF;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9B5606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqgHsziF
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so3426364a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100060; x=1796704860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzQYHqnF4Pi1OIswNt9cx+zCDB6WMU5Mbl97H85iIco=;
        b=AqgHsziFHe9wQ4M0/yCXDM4EJdD+cnRxTO3B5hGl2FRET2rdRQjNkyfbZSwsFNLyGP
         t2OrGKxjjex689DQrdpr9qC1oW3nmZoE/+vW8TEJ/EINJDNBhOql61xRcCiTGgkJRood
         4KBISL8GzK8facOeOtkh4P9ojatwyTBt7qzTWcUWnkZm2gkNT3uRSfZ+V7N9DLeN7bTZ
         InW7STMKI8jdtFJg/ket32FwNGx/wRxSwc7c9GLrf1nP1vU5A5w37gADiOPaeIU/+2O6
         NWjA1cXWtuscRpleZsY3Pde+LY7Sl5G1CoImuMPE1Lj9Wsng/tiTYknvPBKIOCzb7G6v
         Cd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100060; x=1796704860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzQYHqnF4Pi1OIswNt9cx+zCDB6WMU5Mbl97H85iIco=;
        b=A/e65FC6PWSMKlJZ5TtD+KBOMsPH6LHijnkSTdj6BYx0IFAh5bB8JAaFpSqVw7UK0U
         FldJjGxSSOCEaGo1mY4FcldgpY1w8PNUXHHhNAt/5W7r+/raN+v3SALDFoq2JzPJ4zuC
         g1J+7mjyzNRNkdjvn+1VMCAl76QkcMQh12l97MObLI9y5/PEqk5y9jT14e1zXP9f0Gb1
         hEGrh0T/HcJ+atIWegja5ick1i8/odnit2CQEdxoGTSPdIrr6iv2ujYiv3VYR4oO4M3a
         yvf6ftTmhrGWLaeUsVFv9i0PmwcrxRy+xWBdXu0B/BqHZ659ct+tvUR7SSGJc3Ap4US+
         UZKA==
X-Gm-Message-State: APuU4Z/D7rukeUsV0+mOavMNIML81eXL4rQH/vDbFi0XJ/a8fKtrOVJm
	QaB/QOoameXXXDDaALOGz0XN4sNO4Mn3PgAPGUzoNlGcYNDQXQItmQtGntlpATlsapc=
X-Gm-Gg: AZFdTZdlsqCxfDD8ohtEsUSG50IvOGsXzvqad+RuVnjIgWVLQo/AA4L9+qRc4evmtQ4
	2/vDKOfprOmd6+6/3C2LyHI1N2NK8sV9cRjYu80FoUDSTaXksZWK+Lt3xJ6mR0gQ6pp0z7TV6lg
	9hrYWcel3ZZsRHBtfdErXrHzqP7ERwQBHpRX79XDRwmZbh98zWhkE+V1FebqYbQUpzm8WNTtI0J
	OsfR7u2nSO9f+lWUbZfXLYr+4slEolbenNKZBEVAQvDI+1ZPF+lnovXacQ7qoPdrpr5MHGCWrkv
	XtK81/tMYSL3suWejlRzG2JVNcvkc9/RcbRGUyGE3H+UFxbqg9pG6/EokfpWwoECyzng2HRwu0I
	w4F23XQI5cQig0XNnDXdJSSSv5g3tuyuRwrij10NE5EiklT/WOT051faXyqfQGy+d4oKD4EGvkm
	6pWry16Va42IvcdSfDhYb7w+CwhGx16Qihs7ziWNFmBYMZID81CnJfRlNkYc8yhibm/XqqecRh0
	+UonhbW23tTDgGo4uF7UgPovebHPTkAh7Dt8Bx0jHQfe0594hqu2jWsBE8WLLcD0oLJ71qJszsS
	FraIgGO7OPH8QF2W8dq1y5pujxxhHfyGzYLT2bNjNAmL2lUrn04Q7epIUOnUuDf8iaEcTh+YE2N
	GVBb9b2BovE6MbEMhns0b+ZU+mlekKbQ0/vk=
X-Received: by 2002:a05:6830:438d:b0:84e:4a6e:5ced with SMTP id 46e09a7af769-863159f0374mr38773693a34.19.1796100060577;
        Mon, 30 Nov 2026 20:41:00 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168c1bc5sm24175953a34.6.2026.11.30.20.40.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:59 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 20/73] bpf: Let the kernel cancel a frame that holds references
Date: Tue,  1 Dec 2026 05:38:47 +0100
Message-ID: <3807a9e9427b69174b6357180ffadb7c8ae117f9.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8317; i=memxor@gmail.com; h=from:subject:message-id; bh=Wf7zz6tjMNv2N8ztZLkoIvFKNhE1rvzb1LNd/PbwRRI=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb+6L3eZKC11DLXWuB35NCqlh//PxU9kBlZKfK3Yd8t03 2+1CRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACYSZM3wm13+otkftucXBI5IFaSsnn ZLol5Gf5+URNIOuf76hf3BDAz/6wyXTm3K0JQU/j114fRL/5umvPFZGbdYRfaSsFXacrsKRgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a frame that holds a reference, an iterator or a dynptr gets no
landing pad, although pads release all of them by now and test a pointer
for NULL. frame_can_unwind() refuses a frame that acquired one
(REF_TYPE_PTR), and a may_goto of the verifier leaves its loop.

Remove the refusal, for all three at once. With pads for plain references
only, a loop that holds an iterator or a dynptr would have been rejected
in between, and without the test for NULL a frame that holds a pointer on
some paths only. '+' marks what the verifier adds:

         call bpf_task_from_pid
         r6 = r0
         ...
      1: ...
         call bpf_map_lookup_elem
  +      may_goto pad
         if r0 == 0 goto 1b
         ...
  + pad: r1 = r6
  +      call bpf_task_release
  +      r0 = 0; exit

What changes for programs that load today:

- In a frame that holds a reference, an iterator or a dynptr, the
  may_goto of the verifier left the loop and the program continued. Now
  the pad releases what the frame holds, and the program ends.
- Such a program is rejected when the verifier cannot generate the pad,
  for example when no register or stack slot holds the pointer on all
  paths. A later patch lifts that case.
- A caller that holds one of them at the call of a subprog in which the
  program can be cancelled gets a pad for the call. Until now it was
  rejected with "conflict: the frame cannot unwind".

added_edge of verifier_trip_count.c is removed: it held a reference so
that may_goto took an edge out of the outer loop, and the frame is
cancelled instead now.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c                            |  6 ------
 .../bpf/progs/plain_c_rbtree_search_kptr.c       |  6 ------
 .../selftests/bpf/progs/verifier_budget.c        |  4 ++--
 .../selftests/bpf/progs/verifier_passes.c        | 10 ++++++++--
 .../selftests/bpf/progs/verifier_trip_count.c    | 16 ----------------
 5 files changed, 10 insertions(+), 32 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7549ddd3968c..fc5934aa9d1d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -21682,8 +21682,6 @@ static bool frame_holds_resources(const struct bpf_verifier_state *st)
  * the callers hold, or the program is rejected. Where a caller has none the verifier emits it.
  *
  * False when it cannot:
- * - This frame acquired something itself, and there is no landing pad for that: the verifier
- *   emits none for references.
  * - The subprog cannot leave with unwind_exit, see bail_unwinds.
  * - A helper that calls a callback doesn't expect it to unwind.
  * Then the program goes on along a path that it has, like after may_goto of
@@ -21697,7 +21695,6 @@ static bool frame_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 	const struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
-	int i;
 
 	/* unwind_frame() needs an insn at which the state leaves the function. */
 	if (sub->exit_idx == U32_MAX)
@@ -21705,9 +21702,6 @@ static bool frame_can_unwind(struct bpf_verifier_env *env, const struct bpf_veri
 	/* A landing pad has no nospec barrier, so only a loader with CAP_PERFMON gets one. */
 	if (!bpf_may_unwind(env))
 		return false;
-	for (i = frame->entry_refs; i < st->acquired_refs; i++)
-		if (st->refs[i].type == REF_TYPE_PTR)
-			return false;
 	if (frame->in_callback_fn)
 		return false;
 	return frame_is_top(st) || sub->bail_unwinds || or_exit;
diff --git a/tools/testing/selftests/bpf/progs/plain_c_rbtree_search_kptr.c b/tools/testing/selftests/bpf/progs/plain_c_rbtree_search_kptr.c
index 5808d873fedd..3f63979cf71b 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_rbtree_search_kptr.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_rbtree_search_kptr.c
@@ -46,9 +46,6 @@ static bool less(struct bpf_rb_node *a, const struct bpf_rb_node *b)
 
 SEC("syscall")
 __success __retval(0)
-#ifndef __clang__
-__skip("GCC's layout: the may_goto that the verifier adds leaves the loop with a reference")
-#endif
 long rbtree_search_kptr(void *ctx)
 {
 	struct tree_node *tnode;
@@ -156,9 +153,6 @@ static bool less_r(struct bpf_rb_node *a, const struct bpf_rb_node *b)
 
 SEC("syscall")
 __success __retval(0)
-#ifndef __clang__
-__skip("GCC's layout: the may_goto that the verifier adds leaves the loop with a reference")
-#endif
 long rbtree_search_kptr_ref(void *ctx)
 {
 	struct tree_node_ref *tnode_r, *tnode_m;
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index d741cf8dbffa..a6e1cd22f35b 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -809,13 +809,13 @@ __naked void loop_with_two_entries(void)
 
 /*
  * bpf_iter_num_next() stops the loop that the program leaves when there is nothing left.
- * This one goes on. The iterator is held, so the loop is left when it is out of budget.
+ * This one goes on. When it is out of budget the landing pad destroys the iterator.
  */
 SEC("socket")
 __description("budget: a loop that goes on when its iterator is drained")
 __arch_x86_64
 __arch_arm64
-__success __retval(1)
+__success __retval(0)
 __naked void loop_after_iter_is_drained(void)
 {
 	asm volatile (
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index cc95688120e5..523931868e65 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1083,7 +1083,11 @@ int calls_hold_other_things(struct __sk_buff *skb)
 	return val;
 }
 
-/* a recursive function is verified on its own, also with an argument that can be NULL */
+/*
+ * a recursive function is verified on its own, also with an argument that can be NULL. When its
+ * check of the stack fails it is unwound, and the landing pad of the caller drops the object: it
+ * returns only with a pointer that it has tested.
+ */
 static __noinline struct pair *throw_if_null(struct pair *p, long depth)
 {
 	if (!p)
@@ -1097,7 +1101,9 @@ static __noinline struct pair *throw_if_null(struct pair *p, long depth)
 SEC("tc")
 __description("calls: the function tests a reference of the caller for NULL")
 __arch_x86_64
-__failure __msg("conflict: the frame cannot unwind") __not_msg("verifier bug")
+__load_if_JITed()
+__success __log_level(2) __not_msg("verifier bug")
+__msg("landing pad of call at {{[0-9]+}}: ref@{{[0-9]+}}({{[^)]+}}) if not 0 rcu=0 preempt=0")
 int callee_tests_null(struct __sk_buff *skb)
 {
 	struct pair *n = bpf_obj_new(typeof(*n)), *copy;
diff --git a/tools/testing/selftests/bpf/progs/verifier_trip_count.c b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
index 70a2a549f115..23253770be58 100644
--- a/tools/testing/selftests/bpf/progs/verifier_trip_count.c
+++ b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
@@ -3685,22 +3685,6 @@ LINKED(natural_loop_is_secondary_entry, MAP_OOB,
 	LOOP_HEADER("r3 = r8; r2 = r8; r2 += 1; r2 += 1;", "r2 += 1; r3 += 1;")
 	"if r7 < 10 goto o_%=;")
 
-/*
- * No exit of the inner loop dominates its backedges: may_goto is added before its header. The prog
- * holds a reference, so may_goto goes to the exit of the outer loop: an edge that the verifier
- * adds. Every iteration of the outer loop restores r3. At the header of the inner one it is r7.
- */
-LINKED(added_edge, OUTSIDE,
-	"r1 = %[ringbuf] ll; r2 = 8; r3 = 0; call %[bpf_ringbuf_reserve]; if r0 == 0 goto out_%=;"
-	"*(u64 *)(r10 - 16) = r0; r3 = r8;"
-	"o_%=: r2 = r3; r3 = r7;"
-	"i_%=: r1 = *(u8 *)(r6 + 0); if r1 == 1 goto a_%=; if r1 == 2 goto b_%=; goto i_%=;"
-	"a_%=: goto i_%=;"
-	"b_%=: r3 = r2; r1 = *(u8 *)(r6 + 1); if r1 == 3 goto o_%=;"
-	"r4 = r6; if r8 > 63 goto r_%=; r4 += r3;"
-	"r_%=: *(u64 *)(r10 - 24) = r4; r1 = *(u64 *)(r10 - 16); r2 = 0;"
-	"call %[bpf_ringbuf_discard]; r1 = *(u64 *)(r10 - 24);")
-
 /*
  * r7 = ctx->data;
  * r8 = r7
-- 
2.53.1-Meta

