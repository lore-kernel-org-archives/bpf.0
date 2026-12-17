Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527217;
	b=JW0mfNK1pQa0+ceLLYSmLWP3oTGplcs6mdbFciGd2GEbRUEu2fUlaxcvbMhgg/XQDxka
	 Fg+vGdbGTw4Wg8CKkE/FgHkFvbK0LwmOVxKaw5DhKfjnH+eO+xCtnfoHaxBrneU/KH2R7
	 Biq2Zz+HWfHtjnjl9aV7f0s+DLPDkMzn68aPqTIekJtr7igw1TxR+fV3KMfYJdAznmrm5
	 jB20kw528sEmbSfl7xxdyoDEWC2mKsm/s1nzWV8bndRfgG/5Y76p63M0NAEItf6r14Xbj
	 y2QSTOW/mqi9Bh5Ek3koOVDspUwp+biUeK6Vo2X7CzGi0lmackEn+6MRS4ClGrNQktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=h6W22/3eGKbyWyeTkFUJDVulS1CemgGNulctCcwwKzc=;
	b=TCNLOMDIbTGMtr8L6DRLSV/vswLeWgJzPQnpSnUP5H7Lx5jO7Ht6sXjgFIO72xHSkpp3
	 ZaiDqnhvo/8+IhU/mNUpMI7THM9h21hOCmp9J92aujqoCP7h6PAtJdT/VHvxKWrGMLKq/
	 spMZAZGZpNDH9kFdxXNc4Ex3E/KVqcdBavHhUEd28P/zP9jife0M1lOCwQjeBLkd549q1
	 dvgJkcyy2JImHZvj5XjiU6iFSeeWy7Nk3YZ+7wwFwxQ2H4V6KalOQ4yVq+qCrLwZ8cMdA
	 GzipcPzhugV1cJ7xv6/UzM83P1G1MWXWXuGOMSWaZCobP0+DMFDXKuPHsYjJIVAVbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSId36UY;
	arc=none smtp.remote-ip=74.125.230.199
Received: from mail-qk2-f7.google.com (mail-qk2-f7.google.com [74.125.230.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0FB606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSId36UY
Received: by mail-qk2-f7.google.com with SMTP id af79cd13be357-945f95a738bso54344485a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527216; x=1798132016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6W22/3eGKbyWyeTkFUJDVulS1CemgGNulctCcwwKzc=;
        b=FSId36UYUQ+C+ZH+FbaVtoeuChnC6x7i9bJi3hDQC/6wyZsXB9KLW/h0CZ2BZv02I4
         pad7Ooe7XCoxEWhd/v4Nb+lLrbkaV59ZeIjFXqZbMEo5hVUanyx9sW0KKZWx7oPtJX35
         9wyRO2g4ng6zzsBEn2rDa619czblqbdnKiw7dFCy/qIX+fzt/R1eWWuMnDkXWX18nrWw
         1DGMmwXAYVnwzg58w7uzY+ntKk/RW5XICpoFvgYdJ6fhUS5MysYRWWdRlfTCF7ta3sXn
         6U9PEh+yIX+fmcIxg3QJVzTUOMdO2E/TatSmLPWz/8WNqVGuOc6A6bRhVMFrLwg0HI0L
         5L7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527216; x=1798132016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6W22/3eGKbyWyeTkFUJDVulS1CemgGNulctCcwwKzc=;
        b=p1MPa/kKgi9KVxwZmlDyuDJcIs6WlZtbKnX+jtZnP8XLOdOdew7C4+O44PEkv5s9JY
         p9o+tgwj9fo0jlpKos40qM5JnbPkgbWe9tadZ6d7swS5djQDYnUZEGAYvQ09NQSfm0bx
         PZYg0STFA1dNXZTWkSRHFyzOzyzDhqA8KyW3z4Unz2XyPEe2BoNeqCwG3iwuEE2xzbvm
         rduzBZjusLxodeHCNWQe2RX50VDTNKcN7po5GitRIaGgE8JWRqxuGJ+NYjoRYypThOKE
         hX2jS+2S/59AQcYsAwwSZW1+VuC7sDFYcjDleyyNGfqKzNC5LDGUvuMn3v3fsi8sM7GT
         /yUg==
X-Gm-Message-State: AB4q+uH/vYluQ0jA1bS6UGiomjuW+Ka5xC9NDtlKpZOgJM2ZwgB+nJsS
	48gmhJTYKUL2LbG0Ws5iesoRht1xZCsHbzGMRRIH//+jKgIwAesskEMTtBx8qgmOCFY=
X-Gm-Gg: AZFdTZeCHwsV0Q79p9mfFrsJrXdI9OKcwGzXddh598oiSVJSuSM8VIWl5J5LmZ2Asb7
	boEY7k1ZU3BheirMpYDRUEpkHRAcRiZhU7YpU0mznLWrLFmTMfvgui5EIM/vzvrvZSAYIMr9uHw
	jStojf3VC/2Ug5Kax2rYlxyW5JvhuVdlcHKMRZx9EHPbqY/9I4T2H6V5Rm02zmiXZaXt2XNoeWv
	owhxxUT4Nfl1mxapHuL2TG8ileQiSDqArgF1Bd21PoanEH7TQO2u9Vpd36QHTjySqSbPYllX9tG
	NE5w8885/gmFyakIAAfLXCCo9IKtYDoE4M090VdbUzVByCTDLSiuCQKu+7MQSDoHVwTGtvkyFc1
	ycQFdMYv5cQc7kYwdam2UK6pzOZYh3WBLZ09o5FxLIBpPaLNnFQtAEnMnhsQhSDgnTbj9hDZltz
	zMlW9YY23hGHyT/J6opvxfSh4ve4F4Gw3uDjK3tM1Km58+kLspgH56CX4HnY4HEKEEkPV1uGKmH
	iC17hnPweT2sIMSGywL0bjpjNV6zU1su7H1FRFRbH7lK26P+7w+F4UCyaof6uI39jOgx6Wi17wY
	mXQiNJLoiFRRPdE4Vr7n8ii9l2bw30/2vcc2tbK6kk8qImKS81QQvl6FWlCIbBY5joLwkbYCTIA
	poY7XcwCuxyl73kzkUxy9jOtkqf3ebyRbcSBhWrkZKgrJT6cvkqED0Uf5h/c=
X-Received: by 2002:a05:620a:6310:20b0:93f:3e45:a419 with SMTP id af79cd13be357-94f123df8eamr319676285a.38.1797527215534;
        Thu, 17 Dec 2026 09:06:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f459sm454776985a.26.2026.12.17.09.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:55 -0800 (PST)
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
Subject: [PATCH bpf-next v1 06/36] arm64: stacktrace: Find the BPF frame of a kfunc in arch_bpf_stack_walk()
Date: Thu, 17 Dec 2026 18:06:08 +0100
Message-ID: <53e7e8a5f8fed82a60434dde699c70465b91e476.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7053; h=from:subject:message-id; bh=YClqmJsueGuO/tPaYDbaPakLqKOfgPo5KV0pGEpxEEA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTHWi217On+16pX+P6Ps2H08Ild39XO+1rgNTYJsB4+kv thodpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmIhEHiNDH/Pzi5Ztq5yUptszn7nm+e megJ1E4reNP+7w13XV/cnLZ2T4uqYzq0Pb9NDqs6cCwwvTv+eGlu3iql1iND3TrunfHGZeAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When a kfunc that a BPF program called faults in the program's arena,
the arena page fault handler looks for the program with
arch_bpf_stack_walk() and asks the JIT to make the call return to its
landing pad. On arm64 the walk can miss the frame of the program, and
it does not tell its callback where it read each return address from,
which the JIT needs in order to change it. Only arch_bpf_stack_walk(),
which only BPF uses, changes its output; other users of the unwinder
see no difference.

A function keeps its return address in x30 until its prologue saves it
in a frame record, and a leaf function may never save it. When a leaf
kfunc faults, the unwinder goes from the pc of the fault to the frame
record in x29, which belongs to the program, and continues at the
caller of the program. The frame of the program is never reported.
Report it at an exception boundary whose pc is not in BPF code. If x30
in the saved registers points into BPF code once its pointer
authentication code is stripped, report a frame with that address and
x29 of the saved registers. Skip that frame if the next frame record
holds the same address, because the function has saved x30 already.
x30 holds a BPF address only if BPF code called the interrupted
function and the function has not made a call since.

The function graph tracer, which fprobes use, and kretprobes replace
the return address with their trampoline when the traced function is
entered. kunwind_recover_return_address() asks each of them once, so
the pc of the frame of the program is still a trampoline when a
kretprobe hooked the kfunc after the function graph tracer, or when
tracers of a kfunc and of a function that it branches to hooked the
same return address. Recover the pc of each frame record, and x30, with
bpf_ret_addr_recover().

Pass the callback, in the sp argument that arm64 left at 0, the address
of the word that each pc was read from: the return address in the frame
record, or x30 in the saved registers. Where an exception came in, pass
the address of the saved pc, with bit 0 set to mark the exception
boundary. The callers in kernel/bpf do not look at sp, except that the
arena page fault handler passes it on to bpf_arch_cancel_caller().

To read the saved registers, keep them in state->regs while the source
of the unwind state is KUNWIND_SOURCE_REGS_PC, and clear the field when
the unwinder moves on to a frame record. kunwind_next_regs_pc() sets
the field and clears it on the next line, and nothing reads it.

The users of arch_bpf_stack_walk() see the extra frame only when the
walk crosses such an exception boundary, and a different pc only where
tracers replaced it. The arena page fault handler then finds the
program behind a leaf kfunc or a chain of tracers, and
bpf_stream_dump_stack() shows its frame.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/kernel/stacktrace.c | 57 ++++++++++++++++++++++++++++++++--
 1 file changed, 54 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kernel/stacktrace.c b/arch/arm64/kernel/stacktrace.c
index 3ebcf8c53fb0..95daaf521f0a 100644
--- a/arch/arm64/kernel/stacktrace.c
+++ b/arch/arm64/kernel/stacktrace.c
@@ -45,6 +45,8 @@ union unwind_flags {
  * @kr_cur:      When KRETPROBES is selected, holds the kretprobe instance
  *               associated with the most recently encountered replacement lr
  *               value.
+ * @regs:        The registers saved at an exception boundary, when @source is
+ *               KUNWIND_SOURCE_REGS_PC.
  */
 struct kunwind_state {
 	struct unwind_state common;
@@ -181,7 +183,6 @@ int kunwind_next_regs_pc(struct kunwind_state *state)
 	state->regs = regs;
 	state->common.pc = regs->pc;
 	state->common.fp = regs->regs[29];
-	state->regs = NULL;
 	state->source = KUNWIND_SOURCE_REGS_PC;
 	return 0;
 }
@@ -239,6 +240,7 @@ kunwind_next_frame_record(struct kunwind_state *state)
 
 	state->common.fp = new_fp;
 	state->common.pc = new_pc;
+	state->regs = NULL;
 	state->source = KUNWIND_SOURCE_FRAME;
 
 	return 0;
@@ -420,20 +422,69 @@ noinline noinstr int arch_stack_walk_reliable(stack_trace_consume_fn consume_ent
 				  task, NULL);
 }
 
+/*
+ * The pc of @state. kunwind_recover_return_address() asks each function
+ * return tracer once, so with several tracers on the function the pc of a
+ * frame record can still be a trampoline. Recover it with
+ * bpf_ret_addr_recover().
+ */
+static unsigned long bpf_unwind_pc(const struct kunwind_state *state)
+{
+	if (state->source != KUNWIND_SOURCE_FRAME)
+		return state->common.pc;
+	return bpf_ret_addr_recover(state->common.pc, state->common.fp);
+}
+
 struct bpf_unwind_consume_entry_data {
 	bool (*consume_entry)(void *cookie, u64 ip, u64 sp, u64 fp);
 	void *cookie;
+	u64 fp;			/* frame pointer of the previous state; its record holds the pc */
+	u64 lr, lr_word, lr_fp;	/* a BPF frame that x30 returns to, see below */
 };
 
+/*
+ * A function keeps its return address in x30 until it saves it in its frame
+ * record, and again once its epilogue restores it. A leaf function does not
+ * save it at all. When an exception interrupts such a function and BPF code
+ * called it, the frame records lead from the pc of the exception to the caller
+ * of the BPF code, past the BPF frame. Report that frame from x30 then, unless
+ * the next frame record holds the same address. A tracer of the function may
+ * have put its trampoline in x30.
+ */
 static bool
 arch_bpf_unwind_consume_entry(const struct kunwind_state *state, void *cookie)
 {
 	struct bpf_unwind_consume_entry_data *data = cookie;
+	u64 lr = data->lr, pc = bpf_unwind_pc(state), word = 0;
+
+	data->lr = 0;
+	if (lr && lr != pc && !data->consume_entry(data->cookie, lr, data->lr_word, data->lr_fp))
+		return false;
 
-	return data->consume_entry(data->cookie, state->common.pc, 0,
-				   state->common.fp);
+	if (state->source == KUNWIND_SOURCE_FRAME)
+		word = data->fp + 8;
+	else if (state->source == KUNWIND_SOURCE_REGS_PC)
+		word = (u64)&state->regs->pc | 1;
+	data->fp = state->common.fp;
+
+	if (state->regs && !is_bpf_text_address(pc)) {
+		lr = ptrauth_strip_kernel_insn_pac(state->regs->regs[30]);
+		lr = bpf_ret_addr_recover(lr, state->common.fp);
+		if (is_bpf_text_address(lr)) {
+			data->lr = lr;
+			data->lr_word = (u64)&state->regs->regs[30];
+			data->lr_fp = state->common.fp;
+		}
+	}
+	return data->consume_entry(data->cookie, pc, word, state->common.fp);
 }
 
+/*
+ * @sp is not the stack pointer, but the address of the word that @ip was read
+ * from: the return address in a frame record, or x30 that an exception saved.
+ * Where an exception came in, @ip is the pc that it saved, and @sp is the
+ * address of that pc with bit 0 set. It is 0 where none of these apply.
+ */
 noinline noinstr void arch_bpf_stack_walk(bool (*consume_entry)(void *cookie, u64 ip, u64 sp,
 								u64 fp), void *cookie)
 {
-- 
2.53.1-Meta

