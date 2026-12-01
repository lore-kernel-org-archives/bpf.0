Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100193;
	b=bbOAZ2ReRGP1c4CN0kBiznDTfc0jH2ma3tGW2dQwWaVE6022lMZgTD4IKhRoar5y8oja
	 8hoV2pwCrVzq/uUjt5AiTYc0tDaBEdqHMindShGCoy7YDIKoHnpUiEgfwv66rdYvang8Z
	 UuMQCCm/t/MKc1kvYC/O7qvR0mn+q/FzsNa1/WVhjOuyRrf0Q0m37uViV0PHz99LfhvXh
	 OsN+1REYCMt6BdqvbRgdcpYGfpgKHNbhMd/O8k8lNfA7eP2Hsb5cM5R+MWZ7wplhnwuWZ
	 H8WQ600nZSaGzZ4RN3tPKyCdQY/TXV3Dk69fK7TpHLT/JphctOGJIr/cn6iVI277pSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=bnNSNkieN6eTbS1RpaFRvdhp5vZx22NO+QmllY9KcoY=;
	b=nLTCw+Fw/ZOHmUSLJX5RYqQfHwBPVMc+5cayifILxQ9LWx01anUL/4SghpqVrak+14Qn
	 KwN/G+1qSmtermvmMkTOpE9RyAQoUkHeFEXuX1KmeRdZ11Paijc+uVTHbdV71pZvOx0E9
	 8KAT34vaurj4oPxv21Fwq2DcUmzoTKxEozcOnwblFcy/tGiuyxYKT2/u38q2PStWSiY6h
	 fqpsUTPCR/3PeGgFIFSZP8B3VYvOwn8epZMQaQ/P1R2Nady+5rUK6AaxgmJ11qtB2U1wh
	 kezoahPECXeeB436OqjAgNMlsUPRi88bVbdquQtsSslM1UegmKSVwrbkXqvFerVwcvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odlvB0ZL;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6208E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6208E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odlvB0ZL
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8629eb92bebso3904020a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100192; x=1796704992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnNSNkieN6eTbS1RpaFRvdhp5vZx22NO+QmllY9KcoY=;
        b=odlvB0ZLMbjcQYq7yxZOwb4uN6/2R+PWnkDPPG0t7ST9I8VTTQWDm5Po5cCE/xVAOp
         BzfzBnoFDudbkQ+X5eIRl5fssll/IzHli5oLvPGwMew45TqQdhuETXZawrSDw4k48lBi
         7BCNnfdnAhof5eaqfcPVi+2ztzfQPGGzfgIrFcMEqLn+wWYNBZmFXKcExCg3HIY1k77B
         oSeMjJq1PJJl6VCn07gnTc01shOZcBSyfaQRIG8rM7YlBwN1r5/MIYVZZOSJJEt07NUk
         OF0Ojb/7FwCgmk8PaqUgeJXd1IzAzOSk2D+ChXXGSPiUjDpvQwVyoFm/8W5RW5FC90p7
         EOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100192; x=1796704992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bnNSNkieN6eTbS1RpaFRvdhp5vZx22NO+QmllY9KcoY=;
        b=wGJzJiYn7HhKSVvKEc1Whez9uWLNXOKWZ4odzFHJwen7UvMYKgF3+CSTJ/vbpsLLV0
         hNR4CFRYTHqeGfadoeOG7iIjPeYc6qPX1XcM5zL769bsakGjNN3z1EwtzADJMQMRL1Zl
         uhsYPIWeGTR7topufp32b8rBipcuk4FlW2vgrH/pmxmKk4GB/NK2BKNqwJk1W2fWX0V6
         WDqIkQZFO6fzxiqXlEpMXhjWMc5zHREeiC4P4JDv2Kaey45JaLLyIwo738dC0vrBeyOB
         fYhL9cm4tDcPl/sOdgOFRv6MKetaGxtZowdGx59qLx45/YR2fGpLezKMor9Ta7OeYayc
         EvyQ==
X-Gm-Message-State: APuU4Z/evH3AJlyRLlH9kRm+Gz3iJ6/v3ofrXEjTlDAF74i7yvlj/4Dg
	2r09jjkJjEgb2Ft8zo1jXjteDSn0LFbkf8+HE1qNGfMwchH7Wk6aw75i7jRNyz8ix7g=
X-Gm-Gg: AZFdTZe0Y6LaDI+hXBKewhApUs80nrvos1BGDeqrnOSDL7sh6lOhjnkIa8I66DnjYBg
	kBWKZ7KdzwpFIiZYYnuSuvLBvjraVj1qvdm8PsnjF8jhctQak06O3VTY67RJJQHuXHDULJ8/0I1
	4SY85qu+OB8/X/jI9GrK5saDI8m4vARKoIsQ3vcKhbcEvNg3jkOAWiEgxU7sSi7wBqZuSo3sJsz
	kReAaIx/RAot3597h9ev16F00t63V7JGH9rHYW9kdPraolkJ0QNDL+fE7KGczkFVvIW1CICsL0M
	mvN6vnKdk17fExHThB/meq7Az1D2fXlmgwsON0uV+BHYFpu6zJHEy+eonkj9CyXTc/rqt4VYBGl
	y3CzMUP1k3+KRcYaVg3poyu+VLd5PXk5602vtwrTNRSxdnhslL2tf6XNQKpHo+DSvHBXCzSHpx/
	bV84gIhulovEcqJrkEmkVyjmzAh/R2Sc1pSczLJDyG4ASuOW9Xwi7EDQBImgpbdsB74gLHiFy9d
	N7JMhKQ5EnmfOPD6ybUzPuEsb1+R7zhSzA8pMoBXxJeZNvCVVodTgF9/X++ldUaRaKkbZu6fyyx
	jZ6wYcfm6INvHa1kXy5JHUihJPPUJJ8V4+SVHS1XeFkqcn7OaX5zEHaGGFLxS3ukJw4Ei83eawB
	dKWTQP4SB+42KvLWwOUwF6zLav6YXUNY74f0=
X-Received: by 2002:a05:6808:4f06:b0:53a:9d3c:caad with SMTP id 5614622812f47-57a0a4079a5mr39191191b6e.25.1796100192337;
        Mon, 30 Nov 2026 20:43:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485e3ecsm25323391b6e.9.2026.11.30.20.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:10 -0800 (PST)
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
Subject: [PATCH bpf-next v1 61/73] bpf: Add a landing pad per site for frames that are cancelled already
Date: Tue,  1 Dec 2026 05:39:28 +0100
Message-ID: <7adbbae50be39a7b77951714321113cc930dd9fc.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16987; h=from:subject:message-id; bh=gq5ojCgwZF1OcG1KcXNvn6aJ5zcN+jDpalY2l4j9wpU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb3FhwS0b0fTGfVw+Og8b+dlDn7K3vb14Ic/swd+597Pq Oe06SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBHPNIa/wj+M1GZ137Oe81VmfmSlTI uqiXFh/Kt1fEd/WBS8lZQ+z/Df5/5JGfXtZidSz155mfz8ltZf5nddz9qWHftyuphH78VFRgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At each site the verifier records what the frame holds (struct
bpf_pad_plan) and generates one landing pad from the record.

Once a cancellation runs cleanup pads, a frame can reach a site while it
is cancelled already: a destructor that the cleanup pad calls faults in
arena, loops until its time is up, or calls a function that is cancelled
in turn. Give the states of such a frame a record and a landing pad of
their own at the site, selected by the new flag BPF_SITE_CANCELLED on the
kind of the site. A cancelled frame differs in three ways:

 - It leaves with cancel_exit at every kind of site, or with exit in a
   function that only the kernel calls. At a call that the program's
   own unwinding returns to, it passes nothing on in R0.
 - It leaves with the value of the cancellation that is under way. In a
   program with bpf_throw() its landing pad loads that value from the
   value word and stores nothing there.
 - It does not hold what a frame holds that reaches the same insn
   without being cancelled.

Also let struct pad_buf record where each landing pad ends, and find a
landing pad with the same insns by a hash. The code that is going to
stand around a cleanup pad does not end in a single exit insn, which is
how collect_pads() finds the end of a landing pad so far.

No state leaves a cancelled frame at a site yet. No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  25 ++++++-
 kernel/bpf/fixups.c          | 122 +++++++++++++++++++++++++++--------
 kernel/bpf/pads.c            |  36 +++++++----
 kernel/bpf/verifier.c        |   3 +
 4 files changed, 143 insertions(+), 43 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index e578977518fb..9dd68c7a29fd 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -469,15 +469,33 @@ enum bpf_site_kind {
 	BPF_SITE_MAY_GOTO,	/* a may_goto of the program, see check_may_goto_site() */
 	/* a call whose callee was cancelled, with or without an unwind_goto of the program */
 	BPF_SITE_CANCEL_CALL,
+	/*
+	 * A flag on top of a kind: the frame that reaches the site is cancelled already. Such
+	 * frames have a plan and a landing pad of their own at the site.
+	 */
+	BPF_SITE_CANCELLED = 0x10,
 };
 
+static inline enum bpf_site_kind bpf_site_base(enum bpf_site_kind kind)
+{
+	return kind & ~BPF_SITE_CANCELLED;
+}
+
+static inline bool bpf_site_is_cancelled(enum bpf_site_kind kind)
+{
+	return kind & BPF_SITE_CANCELLED;
+}
+
 /* The site is a call whose callee did not return: it left with unwind_exit or was cancelled */
 static inline bool bpf_site_is_call(enum bpf_site_kind kind)
 {
-	return kind == BPF_SITE_CALL || kind == BPF_SITE_CANCEL_CALL;
+	return bpf_site_base(kind) == BPF_SITE_CALL || bpf_site_base(kind) == BPF_SITE_CANCEL_CALL;
 }
 
-/* The kernel cancels the frame at a site of @kind */
+/*
+ * The kernel cancels the frame at a site of @kind. That includes a call in a frame that is
+ * cancelled already whose callee left with unwind_exit.
+ */
 static inline bool bpf_site_is_cancel(enum bpf_site_kind kind)
 {
 	return kind != BPF_SITE_CALL;
@@ -2460,7 +2478,8 @@ static inline bool bpf_pad_passes_on(const struct bpf_verifier_env *env, int sub
 static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, int subprog,
 				      enum bpf_site_kind kind)
 {
-	if (bpf_pad_rethrows(env, subprog, kind))
+	/* a frame that is cancelled already has the value in its value word */
+	if (bpf_site_is_cancelled(kind) || bpf_pad_rethrows(env, subprog, kind))
 		return false;
 	return env->has_throw && (bpf_site_is_call(kind) || kind == BPF_SITE_THROW);
 }
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 7a913f5b5df6..e3f7e5b37bc5 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -659,7 +659,7 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 {
 	int s;
 
-	switch (plan->kind) {
+	switch (bpf_site_base(plan->kind)) {
 	case BPF_SITE_GUARD:
 		return env->insn_aux_data[i].loop_guard;
 	case BPF_SITE_RECURSION:
@@ -684,8 +684,9 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 		return !env->insn_aux_data[i].fault_skips;
 	case BPF_SITE_MAY_GOTO:
 		return plan->visited && !bpf_find_containing_subprog(env, i)->stuck;
+	default:
+		return false;
 	}
-	return false;
 }
 
 /*
@@ -743,7 +744,7 @@ int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 static bool plan_has_pad(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
 	/* bpf_insert_recursion_checks() emits the pad of the check */
-	return plan->kind != BPF_SITE_RECURSION && bpf_site_is_used(env, i, plan);
+	return bpf_site_base(plan->kind) != BPF_SITE_RECURSION && bpf_site_is_used(env, i, plan);
 }
 
 /* The record of the site of @kind at insn @i. An empty one is made if no state reached the site. */
@@ -760,19 +761,93 @@ static struct bpf_pad_plan *unvisited_plan(struct bpf_verifier_env *env, int i,
 	return plan;
 }
 
+/* The landing pads that go after a subprog: their insns, and where each pad ends */
+struct pad_buf {
+	struct bpf_insn *insns;
+	int *ends;
+	/* maps the hash of the insns of a pad to the pad, so that add_pad() can share it */
+	struct bpf_index index;
+	u64 seed;
+	int max_nr;	/* the room of 'ends' */
+	int max_cnt;	/* the room of 'insns' */
+	int nr;		/* pads */
+	int cnt;	/* insns */
+};
+
+/* Make room in @pads for @n more insns. The buffer is kept from one subprog to the next. */
+static int reserve_pad_insns(struct pad_buf *pads, int n)
+{
+	int max = max3(2 * pads->max_cnt, pads->cnt + n, 64);
+	void *mem;
+
+	if (pads->cnt + n <= pads->max_cnt)
+		return 0;
+	mem = kvrealloc(pads->insns, array_size(max, sizeof(*pads->insns)), BPF_VERIFIER_GFP);
+	if (!mem)
+		return -ENOMEM;
+	pads->insns = mem;
+	pads->max_cnt = max;
+	return 0;
+}
+
+/*
+ * Add the pad @new of @n insns to @pads. With @share, reuse a pad of the subprog that has the same
+ * insns. It is found by a hash of the insns, with a random seed so that a program cannot make pads
+ * collide. Returns where the pad starts in @pads, or a negative error.
+ */
+static int add_pad(struct pad_buf *pads, const struct bpf_insn *new, int n, bool share)
+{
+	int k, start = 0;
+	void *mem;
+	u64 key = 0;
+
+	if (bpf_must_abort())
+		return -EINTR;
+	/* the first pad of a subprog: drop the index of the subprog before it */
+	if (!pads->nr) {
+		kvfree(pads->index.slots);
+		pads->index = (struct bpf_index){};
+		pads->seed = get_random_u64();
+	}
+	if (share)
+		key = bpf_hash64(new, n * sizeof(*new), pads->seed);
+	/* pads with the same hash have consecutive keys */
+	for (; share && (k = bpf_index_find(&pads->index, key)) >= 0; key++) {
+		const struct bpf_insn *pad = &pads->insns[k ? pads->ends[k - 1] : start];
+
+		if (&pads->insns[pads->ends[k]] - pad == n && !memcmp(pad, new, n * sizeof(*new)))
+			return pad - pads->insns;
+	}
+	if (pads->nr == pads->max_nr) {
+		k = max(2 * pads->max_nr, 16);
+		mem = kvrealloc(pads->ends, array_size(k, sizeof(*pads->ends)), BPF_VERIFIER_GFP);
+		if (!mem)
+			return -ENOMEM;
+		pads->ends = mem;
+		pads->max_nr = k;
+	}
+	if (reserve_pad_insns(pads, n) || (share && bpf_index_add(&pads->index, key, pads->nr)))
+		return -ENOMEM;
+	memcpy(&pads->insns[pads->cnt], new, n * sizeof(*new));
+	start = pads->cnt;
+	pads->cnt += n;
+	pads->ends[pads->nr++] = pads->cnt;
+	return start;
+}
+
 /*
  * The landing pads of the sites of subprog @s go after its last insn. Sites whose pads have the
- * same insns share one. @new and @new_aux have room for a pad. Returns the insns in @pads and
- * their number.
+ * same insns share one. @new and @new_aux have room for a pad. Returns the pads in @pads, which
+ * has the memory of the subprog before, and the number of their insns.
  */
 static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *new,
-			struct bpf_insn_aux_data *new_aux, struct bpf_insn **pads)
+			struct bpf_insn_aux_data *new_aux, struct pad_buf *pads)
 {
-	int last = env->subprog_info[s + 1].start - 1, cnt = 0, i, n, pad, len;
+	int last = env->subprog_info[s + 1].start - 1, i, n, pad;
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	struct bpf_insn *buf = *pads, *insn;
 	struct bpf_pad_plan *plan, *shared = NULL;
 
+	pads->nr = pads->cnt = 0;
 	for (i = env->subprog_info[s].start; i <= last; i++) {
 		if (aux[i].loop_guard && !unvisited_plan(env, i, BPF_SITE_GUARD))
 			return -ENOMEM;
@@ -795,25 +870,13 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 					    "the landing pad of insn %d was not settled", i))
 				return -EFAULT;
 			n = emit_pad(env, s, plan, new, new_aux);
-			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
-				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
-				     len++)
-					;
-				if (len == n && !memcmp(&buf[pad], new, n * sizeof(*buf)))
-					break;
-			}
+			pad = add_pad(pads, new, n, bpf_pad_can_be_shared(plan));
+			if (pad < 0)
+				return pad;
 			plan->pad = pad;
-			if (pad < cnt)
-				continue;
-			insn = kvrealloc(buf, (cnt + n) * sizeof(*buf), BPF_VERIFIER_GFP);
-			if (!insn)
-				return -ENOMEM;
-			*pads = buf = insn;
-			memcpy(&buf[cnt], new, n * sizeof(*buf));
-			cnt += n;
 		}
 	}
-	return cnt;
+	return pads->cnt;
 }
 
 /* The plan of the site of @kind at insn @i if it has unwind_goto or cancel_goto after it */
@@ -1023,8 +1086,9 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 {
 	struct bpf_insn patch[2] = { BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, 0, 0, 0) };
 	struct bpf_insn_aux_data *aux = env->insn_aux_data, *pad_aux;
-	struct bpf_insn *pads = NULL, *new, *insn;
+	struct bpf_insn *new, *insn;
 	const struct bpf_pad_plan *plan;
+	struct pad_buf pads = {};
 	struct bpf_subprog_info *sub;
 	int i, s, cnt, err = 0;
 	int *added;
@@ -1073,7 +1137,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 					    cnt - plan->pad);
 		}
 		if (cnt)
-			err = bpf_patch_list_append(env, i - 1, pads, cnt);
+			err = bpf_patch_list_append(env, i - 1, pads.insns, cnt);
 	}
 	err = err ?: bpf_patch_list_commit(env);
 	if (err)
@@ -1091,7 +1155,7 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				if (plan->kind == BPF_SITE_FAULT && aux[i].fault_unwinds)
 					sub->fault_pad = cnt;
 				/* no call is made, see check_kfunc_call() */
-				if (plan->kind == BPF_SITE_THROW)
+				if (bpf_site_base(plan->kind) == BPF_SITE_THROW)
 					env->prog->insnsi[i] = BPF_RAW_INSN(BPF_JMP32 | BPF_JA, 0, 0, 0,
 									    cnt - i - 1);
 			}
@@ -1109,7 +1173,9 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 	kvfree(added);
 	kvfree(new);
 	kvfree(pad_aux);
-	kvfree(pads);
+	kvfree(pads.insns);
+	kvfree(pads.ends);
+	kvfree(pads.index.slots);
 	return err;
 }
 
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index e84867527b71..6969abb66250 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -2350,7 +2350,10 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_enters(plan, class); i++)
 			buf[n++] = enter_call(class);
-	if (plan_saves_value(env, plan, subprog)) {
+	if (bpf_site_is_cancelled(plan->kind) && env->has_throw) {
+		/* the value of the first cancellation, which the entry of the cleanup pad stored */
+		buf[n++] = BPF_LDX_MEM(BPF_DW, dst, BPF_REG_FP, value_off);
+	} else if (plan_saves_value(env, plan, subprog)) {
 		buf[n++] = BPF_LDX_MEM(BPF_DW, dst, BPF_REG_FP, value_off);
 		if (pair)
 			buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_2, BPF_REG_FP,
@@ -2455,6 +2458,9 @@ bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	const struct bpf_subprog_info *sub;
 	int s;
 
+	/* the frame was being unwound when it got to the site: what began that is asked */
+	if (bpf_site_is_cancelled(plan->kind))
+		return false;
 	if (!bpf_site_is_call(plan->kind))
 		return plan->kind != BPF_SITE_FAULT && plan->kind != BPF_SITE_MAY_GOTO;
 	/* the callees came back cancelled or with unwind_exit, by the kind of the site */
@@ -2525,8 +2531,8 @@ static const char * const site_kind[] = {
  */
 static u16 kinds_of_plan(const struct bpf_pad_plan *plan, u16 kinds)
 {
-	return plan->kind == BPF_SITE_CANCEL_CALL ? kinds & ~LEFT_AT_UNWIND_EXIT
-						  : kinds & LEFT_AT_UNWIND_EXIT;
+	return bpf_site_base(plan->kind) == BPF_SITE_CANCEL_CALL ? kinds & ~LEFT_AT_UNWIND_EXIT
+								 : kinds & LEFT_AT_UNWIND_EXIT;
 }
 
 /*
@@ -2565,7 +2571,7 @@ static int sites_of_subprogs(struct bpf_verifier_env *env)
 					if (!plan->used)
 						continue;
 					if (!bpf_site_is_call(plan->kind)) {
-						kinds |= BIT(plan->kind);
+						kinds |= BIT(bpf_site_base(plan->kind));
 						continue;
 					}
 					bpf_pad_for_each_callee(plan, c)
@@ -2713,7 +2719,7 @@ static int slot_words(const struct bpf_pad_note *note)
 /* Does the pad of @plan run in a frame that has set up its hidden slots? */
 static bool plan_has_slots(const struct bpf_pad_plan *plan)
 {
-	return plan->kind != BPF_SITE_RECURSION && !plan->conflict;
+	return bpf_site_base(plan->kind) != BPF_SITE_RECURSION && !plan->conflict;
 }
 
 /* Does @plan have room for @slots releases instead of those that it has of @group? */
@@ -3247,9 +3253,13 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	};
 	int j;
 
-	/* a call has one for what the kernel unwinds, and one for unwind_exit of the program */
-	verbose(env, "landing pad of %s at %d%s: ", site_kind[plan->kind], i,
-		plan->kind == BPF_SITE_CALL ? " for unwind_exit" : "");
+	/*
+	 * A call can have a pad for a cancellation and one for the program's unwind_exit. Every
+	 * site can have one more for the frames that are cancelled already.
+	 */
+	verbose(env, "landing pad of %s at %d%s%s: ", site_kind[bpf_site_base(plan->kind)], i,
+		bpf_site_base(plan->kind) == BPF_SITE_CALL ? " for unwind_exit" : "",
+		bpf_site_is_cancelled(plan->kind) ? " in a frame that the kernel unwinds" : "");
 	for (j = plan->nr_ents - 1; !plan->conflict && j >= 0; j--)
 		print_ent(env, &plan->ents[j]);
 	if (plan->conflict)
@@ -3300,7 +3310,7 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *sub,
 		       const struct bpf_pad_plan *plan, enum bpf_site_kind kind)
 {
-	sub->left_at |= bpf_site_is_call(kind) ? sites_below(env, plan) : BIT(kind);
+	sub->left_at |= bpf_site_is_call(kind) ? sites_below(env, plan) : BIT(bpf_site_base(kind));
 }
 
 /* Did bpf_pad_skip_faults() walk @sub, and has no call in or below it got a new callee since? */
@@ -3448,7 +3458,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 				continue;
 			err = settle_plan(env, plan);
 			sub = bpf_find_containing_subprog(env, i);
-			if (!err && plan_saves_value(env, plan, sub - env->subprog_info))
+			if (!err && (plan_saves_value(env, plan, sub - env->subprog_info) ||
+				     (bpf_site_is_cancelled(plan->kind) && env->has_throw)))
 				err = take_value_word(env, sub);
 			if (err < 0)
 				return err;
@@ -3575,7 +3586,7 @@ static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct
 		bpf_pad_for_each_callee(plan, s)
 			sub[s].asks_args |= sub[s].releases_args;
 	}
-	if (plan->kind != BPF_SITE_CANCEL_CALL)
+	if (bpf_site_base(plan->kind) != BPF_SITE_CANCEL_CALL)
 		return;
 	bpf_pad_for_each_callee(plan, s)
 		sub[s].below_conflict = true;
@@ -3621,7 +3632,8 @@ static void note_causes_below(struct bpf_verifier_env *env)
 			break;
 		for (i = sub[s].start; i < sub[s + 1].start; i++) {
 			for (below = aux[i].pad_plans; below; below = below->next) {
-				if (below->kind != BPF_SITE_CANCEL_CALL || !below->visited)
+				if (bpf_site_base(below->kind) != BPF_SITE_CANCEL_CALL ||
+				    !below->visited)
 					continue;
 				/*
 				 * The frame is left at this call, whatever what it calls
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 99c7c1370211..5b0700660bcf 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -22444,6 +22444,9 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
 {
 	int s;
 
+	/* A cancelled frame came through an entry, which the program may not keep. */
+	if (bpf_site_is_cancelled(plan->kind))
+		return false;
 	switch (plan->kind) {
 	case BPF_SITE_GUARD:
 		return !bpf_flow_guard_is_guess(env, insn_idx);
-- 
2.53.1-Meta

