Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441288;
	b=W6U4rs2D2e0XUwbpcylX3Wz2g+L9VgwfztNVi56L69h1ef5G2QpS0RMnTFZUP5B5y7dk
	 BsgHpvkQdQNRGym8QQSYKLpscrOQ7g5PcJcOWGLyUd6tI5CFfKQcAaNqy7ZagjdDTGoUg
	 DCdkO5jp6WJCJOmjxtJ1eCAEgjBN/2dr9YsOg4xHrdGp4KjZhzHxLegNnG/bySBAvIfVN
	 xFtRHrGYQMFEBZxrJg2b1jQ1PFlyF8vPJ6JAnivPsY6aoEvTG9GVGZ7hZ0iE66LsfebQ8
	 fwrbKnY7WBCbWkAxOPo49RZ0ZLuSaEkoLN5NM+NfWi2qAYaUUzGOYz3WndRcrCeVI+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RIH5BhhA4PPdX5AEsaEhGwtTZmAhvtIN52GLIydTgiM=;
	b=KdicxiiAJ7pZxD0pGLKzSXKFDxeKK2dBPFadlHTP58Fn99uTqP42HKhdOyAabILNDGWE
	 rc2k0X13YJNYMZoSpkgWb8DYvBIGwiEZvxA/OZMOMV6A7Xh2smg2577DswJeQEzcBnfNy
	 WMq4RjiRD8xofmz4DeYeRXny/b2/E2zFnMtkw5BcyNYP53BHtfzJvn9t9lEp6BYblnlFH
	 oXNOiwiceLisik9h7/TWMFl+KUv6MBm0ICuc7mrOfsC1vgQtbr+87/X/0POP0KFBAgBEf
	 VwCm/VVRWnKYwmw8MgG7i8knh9yfhR5t4fungIcYYzRtDlp6T+Xt+3ZuQJnsIUQlUYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xorDI6sQ;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5837606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5837606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xorDI6sQ
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f039516555so679260e0c.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 09:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441287; x=1798046087; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RIH5BhhA4PPdX5AEsaEhGwtTZmAhvtIN52GLIydTgiM=;
        b=xorDI6sQ3wAdpzRJA8O3+LC5tpNYWoSembcEAd9SWgftInmT/rGZlZ5waBKFRTmGhf
         6ru9MWO9cwjE29af7ezdJLBRmRLrd8LnfFIBY02/TZNJ6DDKHilTrjSR72e+x4nCqtPh
         r+OxaUdMboFuH9Oc6ZUG84pG+Dyp3+WTr8rNcYbA1VkNTzDVFmlPqXS+Mofe+4P5hzRZ
         WFzVkUEOGji6M5C25V3wAqReYovep+GCzYG80fOnGI1GE11NkyQMAyNUCu+EtqYQBBNH
         LQyq8jN7hiheL1DvRJBCUhlqAKFcPPyJ4drvqTTMt7PUjj1BcxKgplPly0hwG1dLoTNP
         kpsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441287; x=1798046087;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIH5BhhA4PPdX5AEsaEhGwtTZmAhvtIN52GLIydTgiM=;
        b=lJqxITO2X+qc55xcN70f84Z5rr+wGGCYl6VGtcDrygIEIiu7Wsdbqczf/8V6qmoZVm
         uqMYfz2M1nRejOosuUhOfEgMubztwFvhVTvFdrmko6qITFc6m+At510u9fX8pjztP+FY
         dbpvHZJP2ptnP4/GUsKffCDeX/wb/+r1Pyz2FYrREQsfT9PfZyWhC2rSMTS1T3yGUxNi
         o7087poJqgF+imNhqy8ayE8koLili2I9oHy2nkfhPa3mdYwXx2cxp8sHFqU1fJcAS9df
         3S8DPj0HoEqGc1Zc6lWbq84cak0jsClshFzgwse1KGRp7AFTUySDYmnXfYq33nK+J6co
         0FtA==
X-Gm-Message-State: AB4q+uHRRPZyIxdOh7b0x861XtAUGL4i52hjEiIzOnSBBCBgsyTRUk+U
	FXRXb93dR2MbSLbyzMWnycH49gubd287yzubDQMvC2yCZlHe1y5GxZGK4+uGPg==
X-Gm-Gg: AZFdTZfMRblJhhFWsJud5inrdQSUMk62xv7tX+HrT64oY63PPCrQhHf1+X1/6ZUGFmH
	pXIXaIy4dndogRcfF4NDsIc8o3AMNci6eGYI5maqR0auu/wYFSMErR7GQExvCVUeHFHCIY09tL2
	tkRkG5XXwmOIeJggIX2CD0OAefrgUhXr8CUP6wGL5TMGFnfXd/V06vfoX+2A4G2WRYfYSKGcDeb
	zUPI9BzeOMq595IkEC5FcVfZQPdz5XXuWS8c1TQY7e1oZbEB1/WiqANu0sIM5J+pT9KQnz2KOw0
	g5qcfCi31ObZbsRM1HUfqEAw6q8h28ZN3znaoct4gwMAb6TXss7+4Q+jGy+m3cZ/g7WhJdOITKL
	TF2g7JcuMh9Yp2OejqtQx2ud9DvN8w2JnJrugGufpfwMK+Ja/7Ah4MhimXzC0NznxnSDTh0pIqH
	X4BaePNS3xHif0Sayzx+3OdnH6Fz9VmnO6qps9ZpuCtSaAFYwHps0pDAB7KSp2JeCY9EYWNfruM
	1+A/W7WjO7jMFmhMxVgfZc8VpOIUyJWuJqjxqXjDxpo8RTCMtPoFgt68OhQS1wHZwCd1tfG767Y
	cqHwpJiaqXI++eC+DH1qL/mI6C/Vl62RYcLOlswBS1xAC1fghnG4YdQnQqIofUUOdc3/gtklesU
	WxVElzz9RGCIYg3xeyukS7xOVXaUoUbg6AWcfcGmmbI7owl6DZiohQhI=
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr1233252e0c.22.1797441286476;
        Wed, 16 Dec 2026 09:14:46 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm1549941e0c.17.2026.12.16.09.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:14:46 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:14:44 -0800
Message-Id: <DNMBRAHVHPBD.2TG3FG9MZEUFR@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf-next v5 0/3] bpf: Fix stack overruns by tail call
 targets
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <langston@galois.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261214224538.483666-1-langston@galois.com>
References: <20261214224538.483666-1-langston@galois.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 02:45 PM Langston Barrett <langston@galois.com> wrote:
> A tail call reuses the caller's stack space. The verifier initially
> reserves MAX_BPF_STACK for a tail caller, but this value is later

The verifier is the wrong place to size this frame. It does

  if (!(prog->jit_requested && bpf_jit_supports_subprog_tailcalls()))
          prog->aux->stack_depth = MAX_BPF_STACK;

before it knows whether the JIT or the interpreter runs the prog.

Size the frame in __bpf_prog_select_runtime() instead.
It picks the interpreter first and calls the JIT after that.
So each of them can get its own size.

The frame of a caller with no stack, in bytes:

  who runs the caller            target needs  today  series  diff below
  -----------------------------  ------------  -----  ------  ----------
  interpreter, JIT is off        512           32     512     512
  x86-32 or arm32 JIT            512 + 8       0      512     544

Then no need for max_t(), patch 2 and patch 3. No prog stops loading.

> none of the patches change their behavior. I can add them if wanted.

No need for selftests.

> The bpf-ci review of v3 also points out a case where a tail caller
> falls back to the interpreter after the JIT fails. That predates
> 011832b97b31, and I'll address it separately.

Fix it in the same patch. It's the same overrun:

  bpf_do_misc_fixups()           jit_requested, stack_depth stays 0
  bpf_prog_select_interpreter()  bpf_func = __bpf_prog_run32
  bpf_int_jit_compile()          fails, the prog still loads
  __bpf_prog_run32()             u64 stack[4]
    tail call                    r10 doesn't change
    *(u64 *)(r10 - 512) = r0     480 bytes below stack[]

Pls run your i386 reproducers on the diff and send it as v6.

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 4bf1f7e..7a59e73 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -2616,8 +2616,8 @@ static inline int bpf_get_spi(s32 off)
  * frame may reach that deep. Only a JIT that lays out such frames may go
  * beyond MAX_BPF_STACK, the interpreter's frame size, and only one whose
  * tail calls let the target set up its own frame: without subprogram
- * tail calls, do_misc_fixups() gives every program with tail calls a
- * MAX_BPF_STACK frame, which a deeper frame would overrun.
+ * tail calls, bpf_prog_jit_compile() gives every program with tail calls a
+ * frame of fixed size, which a deeper frame would overrun.
  */
 static inline u32 bpf_prog_stack_limit(const struct bpf_prog *prog)
 {
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index dc000a6..e3e91be 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3106,7 +3106,9 @@ static bool bpf_prog_select_interpreter(struct bpf_prog *fp)
 {
 	bool select_interpreter = false;
 #ifndef CONFIG_BPF_JIT_ALWAYS_ON
-	u32 stack_depth = max_t(u32, fp->aux->stack_depth, 1);
+	/* The target of a tail call runs in the frame of the caller */
+	u32 min_depth = fp->aux->tail_call_reachable ? MAX_BPF_STACK : 1;
+	u32 stack_depth = max(fp->aux->stack_depth, min_depth);
 	u32 idx = (round_up(stack_depth, 32) / 32) - 1;
 
 	/* may_goto may cause stack size > 512, leading to idx out-of-bounds.
@@ -3185,6 +3187,14 @@ static struct bpf_prog *bpf_prog_jit_compile(struct bpf_verifier_env *env, struc
 #ifdef CONFIG_BPF_JIT
 	struct bpf_prog *orig_prog;
 
+	/*
+	 * A JIT without subprog tail calls can run the target in the frame of
+	 * the caller. On top of MAX_BPF_STACK the target needs 8 bytes for
+	 * may_goto and 24 bytes for inlined bpf_loop().
+	 */
+	if (prog->aux->tail_call_reachable && !bpf_jit_supports_subprog_tailcalls())
+		prog->aux->stack_depth = MAX_BPF_STACK + 32;
+
 	prog->aux->uses_arena_insns = bpf_prog_has_arena_insns(prog);
 	if (!bpf_prog_need_blind(prog))
 		return bpf_int_jit_compile(env, prog);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index bbc09ee..e8bfd89 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -3569,8 +3569,6 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			if (prog_type == BPF_PROG_TYPE_TRACING &&
 			    (eatype == BPF_TRACE_FSESSION || eatype == BPF_TRACE_FSESSION_MULTI))
 				prog->call_session_cookie = 1;
-			if (!bpf_allow_tail_call_in_subprogs(env))
-				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
 
 			/* mark bpf_tail_call as different opcode to avoid

pw-bot: cr
