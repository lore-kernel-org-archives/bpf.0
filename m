Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785568;
	b=vUhfJb89fNSruNM7D+xM6vTJ00d3jIFO0h794hZNFHy8hxLD57AXq07JiW6ZgmExm1Mi
	 FttLuhtXMLw6ZXDjTFXb8++yvlycOhI4nIUP4ci3hWDanwGcQ/IgQiKY9N79xCtg5+fcn
	 xsNC6Ltzt9WhUageZ2rt4uuAYzf3zFKSdEgcro8DMI/hGHP/KJEBPY+U7x0dQLGs9le8b
	 PU6/bQKIHanl3U+rVYGeQ+sGrsTU0AbI7LV+YwP5126+/3iKMzuvGD0lTOAzRj/zsqIR4
	 X90IVKngO4H6s+Y8WoZ1u6ezPS8eD6OQkZS3NUbFVg5fq2ETgyl5jwko3+gACcXJTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
	b=C6nhdSnHIuREZX8NoSDypHC7+Rku8UcznIFWNT9xbGHAshe094nmdlEWJhBRNegNZhAa
	 WnAVxUsFK1tgekOGAN4eke8ql7zH5lE4vkdReRECM6+4dy+vuIJfp9X5oTphv1aFU5bi8
	 eCf/fCc2vMjNsuvGGvM9BtVaj2kyEfJNGfO0Huqan+ijblT2KLpC+gZsfizmz1fziZrO3
	 +7Y7USBCjG9mxrX0NmiMhwWXY2wTPoSeDrMRHJ7wgz0C1XSqCxLT89YXupqraS8StTmf3
	 7LYzj9hLJG6t48F+vu7jExIXLWZh6vlNIJ2kOIj+TqxDkZ0UO4kF2O8GtjLjNFU9ebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeGmBWQK;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB07B606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 06:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB07B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeGmBWQK
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bc20fdd96dso1652369a91.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 22:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785567; x=1799390367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
        b=GeGmBWQKV7WKZsppC9zWpOYv2KynVqvdR5bwzRi1gMBOmW179ayfIev5/LcoKHwcdF
         3K0bfoRQZZRmXtUxvHsn5PB644S6sq8Iik1tWo8UUEAx6FbPsirU1bORjYMnyO+VUZ/g
         syAvyY5cwt4kK5LHQ4Kv0wMUf0rvZRDbkPOLIOqTWlWexY7h4wX5Bd+yVygQaMyGAIuO
         Ffv0JBgn0tP1eU3PVYuD6rFv7Xqr76l7LolUl0gPI1JieJNP3nlroueE0naDLP0QKvKo
         DnS3Klo072l07YnJEuFUMGoAW7lqHaImEG/RNZnBAjHKfIyFP9STV8vTxVoJTyvu8+Nt
         OyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785567; x=1799390367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
        b=jyfrasjBHyLNxvGlZNv1hZRc8C/yxQ9VCL0vl03AKBKr77L4CXe0o5gP8WNpgydTFP
         Vp6nqKBdoMdYvtycyufRr9iZ+mqC/fKkzJjROv8hsk7iILl3xnoxyC6PqqX7/8x203gN
         M0V1hpwt3VVHCyUimzsjShamxEu3c/uBTz4et8BBQhduNqO1vzz9BAuJoDgyKdqH6uJD
         IXb8wqNC6PKKy+wxXvSDTsB0990fEG8RoK5AiCbTtYTmywPpAKrR1Vx/krtIBjnNgUc5
         Ze172qZ95zA7xhXaPJIDL9Wyeq+wymRiEJZFU0zbXA2pEc844Jf0hpXqNX3TDnKdSLj/
         K4/w==
X-Gm-Message-State: AB4q+uF18MAEzYpOgqLyOqyQC6YUX2sDFt2scXWgHhZSE+Hv9SEeUiSr
	cVz9OIyNGl2TRLWMiWGhOSGtluFFzyAqQnzwtWFEFoD8iKJ2IbHnywazd/EV/cVs9wOjpA==
X-Gm-Gg: AZFdTZd9mOPpB79JDd9RWgyxRaMzYjDaE3P9g+h1dOzQYqZn4qBvnhso8t0oVdX77F5
	AZWJOnNH1yDag1D4kB3iCHciI2UlAL9mhQN1JjDIS31c09y8wxBmlfymP8A/jkLBGgbvyfhxNoT
	xI+Yw/MOpJnR7n/rdgTvBP1rFjTlqNDRpTcxYI8d96E38bb8rC3wyYwPz2OrkfzHdLuMSbE7G25
	i4km1O/tJ5/ZKVADJL+WBV4Yry9cwKEqfWW5zPjfJhekOxBW2l4sopos5PQhlfcBLQGZDlkXfBP
	h/3hZzpB5a2gFUIvbIl3rW1U0uD9LRjRVNDegZVnMPxzrNMJOPCIJJREI3oaaM0iajakaeyIWdg
	L3scPQxBCMnTG3RBR6I6RRk/hiQUi7PnIUUQUPCRo2fphswsrFnv8WIWsWVENr+GeKTzZ9phAS3
	YUPXkS5Hcr4d+VPoEcDF2POODwb+S+fZXypwKwOtMJpuQdAkBWLQy1CIgJjPYTo4ptoMkZM+gpv
	4ndR02BvM05D2zJHyDUS65+fTonaXmLob1USIycs8L1UeU7t4I4WGVhM23jipMpFozycsJhr2G+
	EbjulJh4RvW4Yq3WMKsWXIqozuPC/SH/HOw/Vase+AphlQR5Q0zbQW28Fk69yE42v+tiNIO/dGS
	L+pUy
X-Received: by 2002:a17:90b:3149:b0:3bb:fd09:9f13 with SMTP id 98e67ed59e1d1-3bbfd09a348mr20562185a91.11.1798785566900;
        Thu, 31 Dec 2026 22:39:26 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm37585983a91.0.2026.12.31.22.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:39:25 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf: Accept bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 14:39:14 +0800
Message-ID: <20270101063916.3698679-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

check_unwound_value() doesn't check the thrown value in an async
callback. It looks at frame[0]->in_async_callback_fn for that.

A static subprog that is verified on its own doesn't have the frames of
its caller, so the flag is not seen. If a bpf_timer callback of a
cgroup_skb/egress program calls a subprog that throws 99, a valid
program is rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

The same bpf_throw() in the callback itself is accepted.

Pass the context on in call_func_on_its_own(), like it is done for
in_rcu_callback_fn. The new flag is in the join key, so a subprog that
the main program calls too is verified separately for it, and a value
that is thrown there is still checked.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: af5311c370d8 ("bpf: Make bpf_throw() cancel the program through landing pads")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
v1 -> v2, all from the review of sashiko-bot, which was right:
- v1 verified the subprog in the frames of its caller. I could reproduce
  the cost: a timer callback that reaches a throwing subprog through five
  levels of six calls each is rejected after 221195 insns. Pass the async
  callback context on instead, as suggested. The program is now accepted
  after 382 insns.
- This covers recursive subprogs too, v1 still rejected them.
- The Fixes tag should be af5311c370d8, which allowed bpf_throw() in
  callbacks.
- Add selftests for recursion and for a subprog that the main program
  calls too.

v1: https://lore.kernel.org/bpf/20270101055858.3684963-1-ewilde1311@gmail.com/

 include/linux/bpf_verifier.h |  2 ++
 kernel/bpf/verifier.c        | 11 ++++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e..365bc9c49 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -789,6 +789,8 @@ struct bpf_func_state {
 	 * callback and its callees run in an RCU read-side critical section.
 	 */
 	bool in_rcu_callback_fn;
+	/* the subprog is verified on its own, in the context of an async callback */
+	bool from_async_callback;
 	/* parent_id of the args that are gone when this frame returns */
 	u32 frame_id;
 	/*
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7..98e1347bc 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12250,6 +12250,14 @@ static int enter_recursion(struct bpf_verifier_env *env, struct bpf_func_state *
 static int check_held_in_leftover(struct bpf_verifier_env *env,
 				  const struct loop_stack_entry *entry);
 
+/* A subprog that is verified on its own doesn't have the frame of the async callback. */
+static bool in_async_callback(struct bpf_verifier_env *env)
+{
+	const struct bpf_func_state *frame = env->cur_state->frame[0];
+
+	return frame->in_async_callback_fn || frame->from_async_callback;
+}
+
 static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int insn_idx)
 {
 	u16 live = env->insn_aux_data[env->subprog_info[subprog].start].live_regs_before;
@@ -12269,6 +12277,7 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 	init_func_state(env, callee, BPF_MAIN_FUNC, 0, subprog);
 	/* the frame that says so is not there when the function is verified */
 	callee->in_rcu_callback_fn = in_rcu_callback(env);
+	callee->from_async_callback = in_async_callback(env);
 	for (i = BPF_REG_1; i <= BPF_REG_5; i++)
 		if (live & BIT(i))
 			callee->regs[i] = caller->regs[i];
@@ -21389,7 +21398,7 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
  */
 static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name)
 {
-	if (env->cur_state->frame[0]->in_async_callback_fn)
+	if (in_async_callback(env))
 		return 0;
 	if (env->exception_callback_subprog &&
 	    !env->subprog_info[cur_func(env)->subprogno].in_exception_cb)
-- 
2.53.0

