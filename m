Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100000;
	b=J+q0Kolv+GybLKeFFxWK1ye4Dpy8gNlJZupwSQ+hwc/Wfv+7GzmNpQICZc8JfFA6hDXn
	 wxobOzWoCdpbRsE2gQuJ2TpI1+k86CGfP9zYIRaK0T1XDMcTcL2X9CAJnARs9rPnlVQrh
	 oJB29/YWDOUA+mkPPq1OUO3Xa9HlZg7dPvSUwDYx5zWsJhMtE5ANkL2e4n7V21ZPFF+fP
	 jhO2xksLRoBYXSqBgOtl04N5tChPRTOOs7NT41sFu10VEqRDWVpUe8yDxTQVO4YJn2FZi
	 9F4lj1ztrJpEX5b0WgmB/G1QsxndLXDrG02X/KWWmMjLWwvE5XMS1ia5tpZenIQvy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jypckw6jXM7XDoCmamIl/+6AeipLNBH/5Ah8ioaunTI=;
	b=Ii3voTClS6bmUhWEs98Ntgwiq+G58FUgjF/GI5eGL3cicYcqrxX5pSZJqK7G1q+BSzFB
	 TwRQIYb5oluIzNP2DifNJJl62h4MpBQiP94tWbTPZOM4xob8fXfeKsITXrXSaKWKSWnex
	 C/BCmguAv6JXUK7wJYTgkQ30tsrsq/tpdi1pNhr5o4KXJKwP4tp+O0acnLdeDAr0ZINKB
	 4bAFFS8flgys5YJ10ToVgHz2BLwWVzvlHkj6sa4npANgtDlL7wDLlKuEPDlq1JrlGYdcZ
	 8Y4f2tN+cmsCg+XMU08XbRmwjvIUkmu8SPWe6qfKaI22srLr1fPYmuJs+Yc2S8D/OiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngH8KCcr;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D20606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D20606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngH8KCcr
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so2091566a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099999; x=1796704799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jypckw6jXM7XDoCmamIl/+6AeipLNBH/5Ah8ioaunTI=;
        b=ngH8KCcrwkHCbrEGKpiqJpsxHdelVS8jmZvE4aHRyuXmFx3NLTGbrwTmkivjn/bvjQ
         R1KY4UOaPvCieaQ38IWS7S8bfJG2WLC9BPcVBb1Ds55CHH42YhrRAxZUOQZZcbjbm/ua
         juGKRK9reewnC0fkmgzrBkiRVFcI9sGHuPVM8R0jYq5Jwn3UZK2119x0BqttDIAWyRw7
         ZxPUPC1+JFG0P7v4OCIQVpErjB/EcjJSGP81slg23TPBW5l4nLi2UqxV7b8TJEb206p8
         KYNqOMBoc5ENfjJu/9Uv3OgjsFaSJJUptuVD5XwipqpQNU+XPT9zE7mJ3NSetT/qgT8M
         ExzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099999; x=1796704799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jypckw6jXM7XDoCmamIl/+6AeipLNBH/5Ah8ioaunTI=;
        b=SKhGbztHb550ZeZhB0o/FIIQQyHV60oPQVif3nsC4imZd7vEyC4KW11BitqqIv0jR7
         /yHlLz5J9ROOfPy3F4UYRns3sLBYSJBPgk/FmSW0qZRUvejui3C6cRtA3pb9zQJMHXMv
         4AjpI7EZPtudghvYjE9dLVbuz15gl3z1IPEtSbOkfSC2/EByn7PcTvWN3oDid62Vv7qi
         q3qbe69Fzo9IBJ7L1uilyFWLsBhLwHZ3S/InTGDeG776DX6+1lgJfsCq88SfFyJf8qys
         4m3dAIrYrnZCPP82tnVHB8G2S+QrRoLv8qjERd4SsUDU5I7qHOrHZ9v2AO0T+sixAH/o
         n+Nw==
X-Gm-Message-State: APuU4Z+mgE9tyjLNJD1Onc1xC6mXC7WZyQ2/M43mxkzj7g+SPfBRvl9w
	gBQkid+0KE4t18r5Cd59ZjzPNR8SjLjGydHk+dHrB3B3RUCfaakJ/cy00RqwWP0fw5Q=
X-Gm-Gg: AZFdTZcV1WutqTBRpuVRvKBknOJBK5rIZ545Vny+ALjX0JSyzzDHrUJqqFpU/Yxc3jH
	An6HM11YaxDWOQz1S0o0Vpmru6RosIOaS1o86IM3RGgWVX3Bpj4tJlbDiYM//fUzWno4G+cTghP
	bvP7XBdFO0NTeF/Ku/mnGR8ECR9i8LP2m76YUDibNPBhWtgKzDZJAvqZgpLJWJhqsjH07ZAdp12
	WZwGG5uuTtc+MGzdWxFuM22Iw4XpIFtStjc2GBnqM8MbKFCwilOnrAD3GhkX3lEh4C1lGl1u/UB
	jjxKSVTNkfBmTbbUuQBVRUCQlbR/see3knuBj5+uTbaYNobzOQ824McYMMW3X778BrwU+tsesdA
	kGd7EboXP2C1PfnZLC7MCv55Crt6SrGzXnZrnhcwadaiQSD0ImHXPqaVL6GfIwzpjWze8ZUzeFE
	zK7Q4WZBMrcIpChAnbXUwABeXwP/XT7NAlDLaTkv+ENKl5y8YLQHi10QEg2SNYKsuGKNIv0aMJw
	QckjGFSI1M3RZzDxyfuVY5iubKTs6cFToMzAb4oDG8FePqFeqJK2TaozF+FuS+bwITMZH8HqIfb
	QaVZN33P5KEJf8+VXBAI3qOpiiO5tCLaKHTQ5BaSCF2Y6Lt0Fvk5T6GLq+isCiDGuCIhXV3sgfh
	fuhXVtPOVMU7K0XVop17v4KphXqzAK7ANJhfbDdizh/1ZzG6NF+dGAzezzu0=
X-Received: by 2002:a05:6871:4713:b0:48f:e0f6:c45c with SMTP id 586e51a60fabf-4d1fe089c6fmr12912129fac.42.1796099999212;
        Mon, 30 Nov 2026 20:39:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bcf0794755sm30198523fac.10.2026.11.30.20.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:39:57 -0800 (PST)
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
Subject: [PATCH bpf-next v1 02/73] bpf: Require CAP_PERFMON for unwind_exit and unwind_goto
Date: Tue,  1 Dec 2026 05:38:29 +0100
Message-ID: <734a4b633e84835af238cb69140e099b2c9e7be4.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5624; h=from:subject:message-id; bh=02uWa7jsm22Kz5q2a7gaUtKWanw+0gfZTxw6fC7opns=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/YM5yuF3yaunb8gZq7ZtcfyTXWnsxcVN/V9ZrRZ0mN8 59X/jlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEyEYQojw5oZmY1Kn1/+n1ax622Bv3 uUupqt+zTz54/OL9/7lLG9LpqR4U4D361ZSSe/PT87yc7uwXNFx9alZ9++FX//SJBLQvx/ED8A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a program that has unwind_exit or unwind_goto loads without
CAP_PERFMON. unwind_exit changes its return address, so the cpu
mispredicts the return and runs the code after unwind_goto with the R0 of
unwind_exit. For such a loader the verifier checks that path as a
speculative state.

Later patches make the verifier generate the code that releases what a
frame holds when the frame is unwound. That code tests whether a call has
to be made and passes kernel pointers as arguments, and the verifier
checks no speculative state in it. Instead of hardening it for a loader
without CAP_PERFMON, keep such a loader away from it.

Require CAP_PERFMON for a program that unwinds, as for a program that
uses an arena, and remove the speculative path after unwind_goto. The
test is bpf_may_unwind(). It needs allow_ptr_leaks, bypass_spec_v1 and
bypass_spec_v4 all set, because each comes from its own query of the
capability.

A program that has unwind_exit or unwind_goto and loads today without
CAP_PERFMON is now rejected with "CAP_PERFMON is required to unwind".

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                  | 10 +++++++++
 kernel/bpf/verifier.c                         | 21 +++++--------------
 .../selftests/bpf/progs/verifier_unwind.c     | 12 ++++-------
 3 files changed, 19 insertions(+), 24 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 50b3f8ab9720..c48584a960e9 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1571,6 +1571,16 @@ static inline bool bpf_ret_reg_pair(struct bpf_verifier_env *env, int subprog)
 	return subprog_info(env, subprog)->ret_reg_pair;
 }
 
+/*
+ * No speculative state is verified on the way to a landing pad or in one, so a program may unwind
+ * only if it is loaded with CAP_PERFMON and neither mitigation applies to it. The three flags come
+ * from three queries of the capability, which need not give the same answer.
+ */
+static inline bool bpf_may_unwind(const struct bpf_verifier_env *env)
+{
+	return env->allow_ptr_leaks && env->bypass_spec_v1 && env->bypass_spec_v4;
+}
+
 struct bpf_call_summary {
 	u8 arg_slot_cnt;
 	/* the last of them are filled in by the verifier, the prog doesn't pass them */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 18c59ae784eb..c725fd09490c 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3396,6 +3396,10 @@ static int check_unwind_insns(struct bpf_verifier_env *env)
 	}
 	if (!seen)
 		return 0;
+	if (!bpf_may_unwind(env)) {
+		verbose(env, "CAP_PERFMON is required to unwind\n");
+		return -EPERM;
+	}
 	if (!bpf_jit_supports_unwind() || bpf_prog_is_offloaded(env->prog->aux)) {
 		verbose(env, "JIT does not support unwinding\n");
 		return -ENOTSUPP;
@@ -16609,13 +16613,7 @@ static void sanitize_mark_insn_seen(struct bpf_verifier_env *env)
 static void need_nospec(struct bpf_verifier_env *env, u32 idx)
 {
 	struct bpf_insn_aux_data *aux = &env->insn_aux_data[idx];
-	struct bpf_insn *insn = &env->prog->insnsi[idx];
 
-	/* nothing fits between it and the call */
-	if (bpf_is_unwind_goto(insn)) {
-		need_nospec(env, idx + 1);
-		return need_nospec(env, idx + insn->off + 1);
-	}
 	note_pessimized_insn(env, idx);
 	aux->nospec = true;
 	aux->alu_state = 0;
@@ -19333,15 +19331,6 @@ static int check_cond_jmp_op(struct bpf_verifier_env *env,
 		if (!env->cur_state->unwound)
 			return 0;
 		env->cur_state->unwound = false;
-		/*
-		 * unwind_exit changed its return address, so the return is
-		 * mispredicted and what follows unwind_goto runs speculatively.
-		 */
-		if (!env->bypass_spec_v1) {
-			err = sanitize_speculative_path(env, NULL, *insn_idx + 1, *insn_idx);
-			if (err)
-				return err;
-		}
 		*insn_idx += insn->off;
 		return 0;
 	}
@@ -21507,7 +21496,7 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 	return err;
 }
 
-/* The states that the insn pushed go where they were pushed to. */
+/* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
 static int flow_drain(struct bpf_verifier_env *env)
 {
 	struct bpf_verifier_stack_elem *elem;
diff --git a/tools/testing/selftests/bpf/progs/verifier_unwind.c b/tools/testing/selftests/bpf/progs/verifier_unwind.c
index 596e5e0301e5..be3992ed8eed 100644
--- a/tools/testing/selftests/bpf/progs/verifier_unwind.c
+++ b/tools/testing/selftests/bpf/progs/verifier_unwind.c
@@ -527,21 +527,17 @@ static unsigned long ctx_or_unwind(void)
 
 /*
  * unwind_exit changes its return address, so the cpu mispredicts the return and
- * runs what follows unwind_goto with r0 of unwind_exit.
+ * runs what follows unwind_goto with r0 of unwind_exit. No speculative state is
+ * verified there: the insns need CAP_PERFMON.
  */
 SEC("socket")
-__description("unwind: what follows unwind_goto runs speculatively")
+__description("unwind: unwind_exit and unwind_goto need CAP_PERFMON")
 __arch_x86_64
 __arch_arm64
 __load_if_JITed()
 __success __retval(50) /* 64 without the ethernet header */
-__success_unpriv __retval_unpriv(50)
+__failure_unpriv __msg_unpriv("CAP_PERFMON is required to unwind")
 __caps_unpriv(CAP_BPF)
-#ifdef SPEC_V1
-__xlated_unpriv("unwind_goto pc+{{.*}}")
-__xlated_unpriv("nospec") /* inserted to prevent `R0 invalid mem access 'scalar'` */
-__xlated_unpriv("r0 = *(u32 *)(r0 +{{.*}})")
-#endif
 __naked int speculative_fall_through(void)
 {
 	asm volatile (
-- 
2.53.1-Meta

