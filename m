Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398510;
	b=jEz8pZg7YLYwNJsE/60oTSH7eNRgstYz0TCR9eWwdEAuhKaKov2JEGDbYLTHtX0wSHh3
	 HJICz7tjUsjPmKWcOqQ5NxuxwZ0jXLxGzZdm5tSvhVVBz2Hz3/kSFI9vwUN2UmitXvO51
	 C+clyQCdrUT/SibPswrsgEyy77xypQemNQXG/jA0sU/6KH2oS62+v1/KDhKvcyrn9n78j
	 n/5yPL0stcfoSYL82fH5QaUggBK6nfdNXj3+YS0B5t3LmlklUSSUCPdXlTjiBTU+6Lkkw
	 wN7x3PUMEt7QZb5nsKL9Jp0MLdv3M9IBnLTddMDuHyYGu2tJz6pt9AhORXAJRlyuRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
	b=PPAJgO1OCJmz1C6yNM71KBGWApshUGQdFvzBIl60o25RXZqc6D6YfPZQ44+u/110US2B
	 EfxIDtqHwIPCbTrvE/C3SNG1N2jnTd3YtD3XYCxWpdRkAcyIonABYYHWPlqNc8gzAoO29
	 2TujaVOoLdwLVIXDHhh72WF+C9e1o91Zs8fIpm71oxh1h2GGB/kCeDh0oXKU9P5Yj26iI
	 +blcGr96LzzwF8DpeMT4jOGsfObllF1Ztrtjs/fvRR8tkLhp5vX11InyQO/NIME/YWK90
	 OWoWwCEECrdOKTpkr4s8s6sRKeBWIiuIvVfF0QycJVZrYltrG2iCisz18R+u1sYPnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxzbjP2Y;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B05606A683
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxzbjP2Y
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso624281f8f.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398509; x=1797003309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
        b=bxzbjP2Y+WL+Gn5OJKAfrQoCNRIdNnz/zDV+dW3obdXHJPIauqWianULobY1vWXowl
         Rb06MQQPfl2KOUv78WzHNZ6VQj/azpmk0l2FpnVxGQvFEs5tdQ3l4C5wSwzSwBszRw/n
         CBQ/v8FyyDesq49dZ0FDRlYRBrT59L+hUnOyOXN5VBIf+L8ncndAzfEtQxVwPA8F2w9Z
         bqV4xHbBM0eMf2DFZbBO+pqYxnsxaPT2iJL7DD031NcqkT78lU8D9EtFywaIr8jA4S2w
         9wMdu52mR3TtSObsyBOW18dK1TOOYp9g51JhgFB2onaPTxTbl0y1UKExFc9m7Qyp2LWz
         hvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398509; x=1797003309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HZFXI8a304vaceQaP3vGMjldknBRpzuJt3TtcBV3YwM=;
        b=Avy6Kbc2gRaiH/6r45T6CRTnVjzkWL3bzlyQ3V7Eg3yxkxfg2jY646GzhPw1cfs/jK
         4QV9nw/MbVDTO6tlm+y6cKebBfGm1B1nKO1XfzZ+8Nc1eIAKCVwbT1AgCtCFi+Xv8wR0
         76O+U7dg0jq83N5ol5L94zNURfMU1o8aPLYWCrlpl/ebNdN8JMmXDUCZc2maF2zjDa1q
         tV1ka0aj3OS73Jd8YZ47q/4nSghu07NyiSWNnCzQxEtkgwu6IScAiqIBg6Q01pAToKt0
         W+YUsT1Q4be/LJ1bC2Lk1oi3oZKjliUNJXipQVb56pybpEB5icJyjYxVeIfEsK3a0tdL
         q/NQ==
X-Forwarded-Encrypted: i=1; AL+hErGPUkpcvY+MrZhL4vFvdlmdqD/v9hzMqLGFASwW/G6wjvjWKm2TzAtdY+MUbcaFaweckGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLMwNWpOmencHHCwS+EZkmqlQy3HnUf3q0GqEfLNswQg6W2Se5
	kletZW78W5ET28WVp8AXmTRt8k9qoQCU9T7Rs4mD0XkR4jUFMEOi6Upq
X-Gm-Gg: AZFdTZc0QWOCufcCjgVFBdejqXhwp5BZ5/5LHcmgOVAs1suWFKYGrP+eKvyTs7jq0gE
	DGQFaeKDtpN3fYi1yDVTHmNdW8QvynqhXJMoWiaGoNWCEt/FLd31eJVQ26prFKC6Gih0CuoHPwf
	uiOv/FDi667IspCUZR/bwC1oYYFTVqtjCtb17imkhKdS79/9tmcahqTeLm8n8kExPWfAR+JxeOP
	vN9zMcguLb0PYtBmyceRjwVOM9kxU7NnlOY5r/HBbAd4OR9Y9ioIRJoa1nZ6W8LyogmqZ0KDlT5
	Ni0dDxjj8WtP4lPgBPhp1HGimezdghsLHYnt9wXFN1C47jDPjHrVqUNMLXuUoox2F5jtGS9GG3I
	Rh71CL9dbnV5inCXzBli2UElTnqVOMXIQsA6o/uYg46eAcYVZ2gYFz+9VdoGRHV7Z1Wcgw/AvmC
	yetrx5CFAW3zI9ZM70wiE+BeT64rGTb/51wZ8xO3fNFtOYR9+Y8VRFBqMqkB6vOIrBlaC9nnrAg
	92pc/driomdesJ36yl2ouLqQpHsrxkyUliT2yYHLmVu7hw5wJQqbR29YO9id//zc/NrOSNFscbb
	vah/NoqOrQs8zqdTFDPBjbfEogSwg/YAuSoxcla25Tq2mW8Ue6YnUREA66N6sDiwNmC/9AnVlj9
	u
X-Received: by 2002:adf:e014:0:20b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4d1e8dbcf78mr3675369f8f.20.1796398508661;
        Fri, 04 Dec 2026 07:35:08 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm5874897f8f.39.2026.12.04.07.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:08 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] tracepoint: Drop static call switching for faultable tracepoints
Date: Fri,  4 Dec 2026 16:34:51 +0100
Message-ID: <20261204153452.17096-3-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204153452.17096-1-parri.andrea@gmail.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com>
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

The static call of a faultable tracepoint now always targets
__traceiter_*().  When its number of probes changes between zero, one
and two, tracepoint_update_call() still sets it to the iterator again,
which rewrites the trampoline on architectures with out-of-line static
calls, such as arm64 with CONFIG_CFI.

Before switching a static call to a single probe, tp_rcu_cond_sync()
waits for the RCU and tracepoint_srcu grace periods snapshotted by
tp_rcu_get_state(), under tracepoints_mutex.  Faultable tracepoints no
longer make that switch, so they need neither the snapshots nor the
waits.

Return early from tracepoint_update_call(), tp_rcu_get_state() and
tp_rcu_cond_sync() for faultable tracepoints.  The snapshots are
shared by all tracepoints, but each tracepoint that switches its static
call waits for them itself, so the other tracepoints are still
covered.  They also no longer wait for snapshots taken for sys_enter
or sys_exit.

Readers are unaffected: faultable tracepoints keep calling
__traceiter_*(), and the other tracepoints keep their static call
updates and grace periods.

The patch and the changelog were written with the help of an LLM.

Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
 kernel/tracepoint.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index 11401df67e7b2..ce2d0403b92cf 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -44,20 +44,26 @@ EXPORT_SYMBOL_GPL(tracepoint_srcu);
 /* Protected by tracepoints_mutex */
 static struct tp_transition_snapshot tp_transition_snapshot[_NR_TP_TRANSITION_SYNC];
 
-static void tp_rcu_get_state(enum tp_transition_sync sync)
+static void tp_rcu_get_state(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints never switch their static call. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	/* Keep the latest get_state snapshot. */
 	snapshot->rcu = get_state_synchronize_rcu();
 	snapshot->srcu_gp = start_poll_synchronize_srcu(&tracepoint_srcu);
 	snapshot->ongoing = true;
 }
 
-static void tp_rcu_cond_sync(enum tp_transition_sync sync)
+static void tp_rcu_cond_sync(struct tracepoint *tp, enum tp_transition_sync sync)
 {
 	struct tp_transition_snapshot *snapshot = &tp_transition_snapshot[sync];
 
+	/* Faultable tracepoints never switch their static call. */
+	if (tracepoint_is_faultable(tp))
+		return;
 	if (!snapshot->ongoing)
 		return;
 	cond_synchronize_rcu(snapshot->rcu);
@@ -277,12 +283,13 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
 		return;
 	/*
 	 * Faultable tracepoint readers can be preempted between loading
-	 * funcs[0].data and the static call, and tp_rcu_cond_sync() does not
-	 * wait for them. Keep the iterator, which loads each probe together
-	 * with its data.
+	 * funcs[0].data and the static call, and the grace periods waited for
+	 * by tp_rcu_cond_sync() do not cover them. Their static call stays on
+	 * the iterator, which loads each probe together with its data.
 	 */
-	if (nr_func_state(tp_funcs) == TP_FUNC_1 &&
-	    !tracepoint_is_faultable(tp))
+	if (tracepoint_is_faultable(tp))
+		return;
+	if (nr_func_state(tp_funcs) == TP_FUNC_1)
 		func = tp_funcs[0].func;
 	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
 }
@@ -325,7 +332,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_1_0_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		/* Both iterator and static call handle NULL tp->funcs */
@@ -348,7 +355,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>1) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
@@ -394,7 +401,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * Make sure new static func never uses old data after a
 		 * 1->0->1 transition sequence.
 		 */
-		tp_rcu_get_state(TP_TRANSITION_SYNC_1_0_1);
+		tp_rcu_get_state(tp, TP_TRANSITION_SYNC_1_0_1);
 		break;
 	case TP_FUNC_1:		/* 2->1 */
 		rcu_assign_pointer(tp->funcs, tp_funcs);
@@ -406,8 +413,8 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * from calling the new function.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
-		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
+		tp_rcu_cond_sync(tp, TP_TRANSITION_SYNC_N_2_1);
 		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		break;
@@ -420,7 +427,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		 * N->...->2->1 (N>2) transition sequence.
 		 */
 		if (tp_funcs[0].data != old[0].data)
-			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
+			tp_rcu_get_state(tp, TP_TRANSITION_SYNC_N_2_1);
 		break;
 	default:
 		WARN_ON_ONCE(1);
-- 
2.53.0

