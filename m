Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100020;
	b=gKsWrFNERrPeJBA/usEjfsW42tsDuwKTvJUZNuTdcGlXSojt86t2epVTK+TVcLjFL1oe
	 Q1r7SkPs7LK1DZGcNSFgEGDd7iA3bnJTprdivvD3gUUy3DKRWWzg/PlyxmfX/lHxnf3uh
	 eTECWknP4M7FSMootjpj8h8KVcQsD9fXE0pxt4YBvmGUpxyRpcb0kKlo/w2RFLXckeepO
	 ycMBAmLorF/0+ByhUykfw4nzYaP+zyBk/9ZXV8xakgHHl4HYvJ7+YJMGNEa7mCiLELfpj
	 vWFWHIY2UeaKzQcdC6kH9oKLBf1tre/LgnVPjq4h01RccZI4xwgR0MqZq0EXCGkmZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=EUXeHtGPF21YAS+Y8Xw/X23N5HUVSAHd/HB7MPdiP6Q=;
	b=5IekKGxNFmyakWIXRhqIPovCNLyqQjDJE6TTmdC8PqG7Jev8tzXUEoFNkgbqiUqjIgH+
	 2zUPkeWaq977sZObC2MyTkNuIkshgSsYHB2dDvoIzknK4vYSCN4Hugpz3iHAc2nd8DFFb
	 M1PmKHnU7Ey2UWcfA+yZv/p09xeUSrZN7w3SpatyGs6tKCid3smBtGQ8UV1XyI1B/qQyL
	 ur+pkn6rnlSMFN7kUTBOvD+HULbSdCuFCAzJpjeyZdXXTUWAqDnmBL+isQFBMuRRaVxy1
	 l5U/BGEUzuNfXFHtIf/EJoB++4e9MwKbzvJwgcTLUvH4Q104GbTl21tpC4a4CYaw7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfWUJYht;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F37B606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F37B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfWUJYht
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8537363fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100019; x=1796704819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUXeHtGPF21YAS+Y8Xw/X23N5HUVSAHd/HB7MPdiP6Q=;
        b=vfWUJYht8pfkA+DTfI6z5zACfI8GFw2+tkwo41tV8Wl95O/zlTqkQqtYGMuRiiiDO6
         Q02tKJl1UrkgucgJ2zdg2/Ow1p5N0J11P7CHuVXJMHqKzJnnBs08gR3CPSgq1dfs2tBj
         PLthahB9CZNLux/DM58M8ljX4NBosVyndT7IASi0L8nkDEzWKhDNSqrrUi35xEYZUxQm
         cUFcVVz1qcHfnC2VbViSx6caKc+lfCFT7CsogUX/1ceH/tQT7t7DWz6a4ODab05kmhiz
         jHxYiLkuaK/hXjjtvWgTtXIaCXrJBiH9BawzoO7UqeuaoasmcT1mIdjLUqooTLEGEwZ0
         EKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100019; x=1796704819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EUXeHtGPF21YAS+Y8Xw/X23N5HUVSAHd/HB7MPdiP6Q=;
        b=d+dgU94DyfzFyTxO2N8pgvthl9QNWnu0V/NVp+q2W72LLVD+EYZIhqh5Y8k9ENxFnf
         cvgh5dMQ+aT5PNBoiXyYQC03Nq1XXzysGnVfhZTpl9WKd8xs0VOMD9xTsDtX7sub7exl
         6F3TsygnQOEcwj8aCvqTNFjlWerFarkbewtpNtR0T7LF+FQchoS+JzJdQvFXFjiKJjWZ
         9ndXkiut5wc88w55u6lkyA3ptZiaz7WQsC8nzRz7TgBr4HgMZDCKHs675AbQPja34Luk
         713llyexjwU85Cu/vKR1NDVR+okPdAIvHZ+AwdGgbycF/8+hHMOmqDGeX522bhzwQj9m
         09Gw==
X-Gm-Message-State: APuU4Z9LCa/ck86yKAr7OATy5UBpTw0rnllfWRVuN6cL3id1TGODfLx0
	AqF0TApfK0qHO1AWPFH2OKqAq7Y4rW0rVoQiBYu7QighKu3cfm3FsrhOsKVoyUMbUEo=
X-Gm-Gg: AZFdTZeXx7VtfdCTnZ83uk6vs5pr/Ar2n9K4COprJya1q6LxQVhJ+OYf0kJdvVHlHNQ
	OkPeNZ/qQDgjktlSVYkz6GSKTCptCrvK+uKbyw2M+qoo3CyPp2WeuThDCIjbn+Mq80I9ZlmyPiL
	UVzzbzFKZoHogDgtnoocBJNAplsbq5RpGnyNCfLjYlEFo52TXxxjcs8HRuWIa2xLlMY0V5095Ua
	MKnaHoEwZjKnxCn7M1DFVH6vLKpYfQA+b0Ys/OU4GOwJQ6DbcKdh+icva6S/sSM86XlZSQ70tlA
	jA2E+LuOaqX3g5lX4JcielyuMU0Qa7xjOVnP9gE1kYCkaBP9tsyNGoFuoQAX6Z9AfpePuUB4fzN
	SyAGQMSYLLlOfkpWhuQ8cbgzFXheCtdkZ/bmXvXw683WY1JEsEnCSmt8tUFKiNYjpr5b9oUsb8t
	LXfotJgAzxDxmuvooWs2l6z2cbIELBqma5oltOVH4f522xfolye6HZYdKj7tU7wx1tBF4ikuqTi
	iQZnkdjM1NQ7lGQSovn7R0rX5SH4LZvM83zM2bkeuhvLGEYJNGy2DJjYO56qK9ixdpxxQ/zyn6M
	/EaMAytlDaAhORML/HGf21cct7lnsVM9ZLFCzdvCcKUdBNfUQhZeBnANfXPZGmbRStjRzXJcWWJ
	hBCrUWVMpzaLZqIRGAtCw2g3k2qIXdiO4GCQ=
X-Received: by 2002:a05:6871:e7c5:b0:448:a3d6:c2d2 with SMTP id 586e51a60fabf-4bc802e97admr33829696fac.10.1796100019291;
        Mon, 30 Nov 2026 20:40:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:9::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm30293226fac.1.2026.11.30.20.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:17 -0800 (PST)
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
Subject: [PATCH bpf-next v1 08/73] bpf: Let the inlined bpf_loop pass on a callback that unwinds
Date: Tue,  1 Dec 2026 05:38:35 +0100
Message-ID: <ab468505701536dc3f87a9211e88b3961b9b4d0c.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10414; h=from:subject:message-id; bh=3DNpX6URaFG4cgficNefKPg1PD3G6ti9A2QHo+cc+G4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb3addf/CvT2/s/SC/y0RFtm845x+fuPCxnUHAme08nzK k5TtKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEReP2VkuGc/Y6fCooO5Pge2/o0Uft GbXskiMj/v4wYuEeu2zsJDRowMexj1XjxmvODQlzJJ3cPgX84D1hscn96wTlB4deHcriezeAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The verifier inlines bpf_loop() when the flags are zero and the callback
is the same at every visit of the call. The inlined loop is BPF insns, so
there is no helper and no unwind label. unwind_exit of the callback would
find no unwind_goto after its call and return to the loop like exit, and
the loop would continue.

Give the inlined loop insns that pass an unwinding callback on. An
unwind_goto follows the call of the callback. Its target is four insns
that restore R6-R8, which the loop uses for its own variables, and jump
to the target of the unwind_goto after the call of bpf_loop(), with R0 as
the callback left it. That is the path that the verifier checked. The new
insns are marked with +:

  before                       after
    if r1 <= MAX goto +2         if r1 <= MAX goto +6
    r0 = -E2BIG                  r0 = -E2BIG
    goto end                     goto end
    spill r6 - r8              + pad: fill r6 - r8
    loop:                      +      gotol <target of the caller>
      call cb                    spill r6 - r8
      ...                        loop:
    fill r6 - r8                   call cb
    end:                       +   unwind_goto pad
                                   ...
                                 fill r6 - r8
                                 end:

The unwind_goto that followed the call of bpf_loop() follows no call
after the inlining and becomes a jump to the next insn. The patch that
inlines the loop now has two insns whose target is outside the patch, the
call of the callback and the jump to the target of the caller, so struct
bpf_insn_patch gets room for a second one (jmp2, jmp2_to).

An inlined loop gets the new insns only when all of this holds:

- The callback can unwind. bpf_subprog_unwinds() is asked, because a
  recursive callback gets its check of the stack after the inlining.
- An unwind_goto follows the call of bpf_loop(). The verifier requires
  none when it never saw the loop run its callback.
- The verifier visited the target of that unwind_goto. Otherwise the
  target is dead code, which is removed after the inlining, and a jump
  into it would end up at whatever follows.

The verifier still rejects a callback of bpf_loop() that unwinds, so
nothing takes the new jump yet.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  2 ++
 kernel/bpf/core.c            | 20 ++++++++++--
 kernel/bpf/fixups.c          | 59 +++++++++++++++++++++++++++++++-----
 3 files changed, 71 insertions(+), 10 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 117c3a3f7cbb..3f6de7caa0ad 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1321,6 +1321,8 @@ struct bpf_insn_patch {
 	u32 jmp;		/* 1 + insn of the patch that goes to insn 'jmp_to', 0 if none */
 	u32 jmp_to;
 	u32 jmp_back;		/* or to that many insns in front of the patch of it */
+	u32 jmp2;		/* 1 + one more insn of the patch, which goes to 'jmp2_to' */
+	u32 jmp2_to;
 	struct bpf_insn orig;	/* the replaced insn when the patch was queued */
 };
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 2b1d655aa070..87262e4d4c0c 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -435,6 +435,8 @@ static int patch_insn_target(const struct bpf_patch_image *img, const struct bpf
 
 	if (idx + 1 == p->jmp) {
 		tgt = p->jmp_to;
+	} else if (idx + 1 == p->jmp2) {
+		tgt = p->jmp2_to;
 	} else if (idx == p->self) {
 		tgt = p->off + rel + 1;
 	} else {
@@ -558,6 +560,7 @@ int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *pr
 		p->target += cnt;
 		p->self += cnt;
 		p->jmp += p->jmp ? cnt : 0;
+		p->jmp2 += p->jmp2 ? cnt : 0;
 	}
 	memcpy(insn, insns, cnt * sizeof(*insns));
 	p->len += cnt;
@@ -568,14 +571,25 @@ int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *pr
 /*
  * 'insn' of the last patch goes to insn 'to' of the old image, however far that is.
  * With 'back' it goes to the last insns of the patch of insn 'to - 1'.
- * A patch has one such jump.
+ * A patch has two such jumps at most, and the second one has no 'back'.
  */
 void bpf_patch_list_jump(struct bpf_patch_list *pl, const struct bpf_insn *insn, u32 to, u32 back)
 {
 	struct bpf_insn_patch *p = &pl->patches[pl->cnt - 1];
+	u32 jmp = insn - &pl->insns[p->start] + 1;
 
-	WARN_ON_ONCE(p->jmp);
-	p->jmp = insn - &pl->insns[p->start] + 1;
+	if (p->jmp) {
+		/*
+		 * There is no room for a third one, nor for 'back' of the second one. Such a jump
+		 * goes out of the program: bpf_patch_list_build() fails for it.
+		 */
+		if (WARN_ON_ONCE(p->jmp2 || back))
+			to = U32_MAX;
+		p->jmp2 = jmp;
+		p->jmp2_to = to;
+		return;
+	}
+	p->jmp = jmp;
 	p->jmp_to = to;
 	p->jmp_back = back;
 }
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index ad0ea7803332..f3faa7c300ec 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -3199,6 +3199,21 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	return 0;
 }
 
+/*
+ * When the callback can unwind and unwind_goto follows the call of bpf_loop,
+ * unwind_goto follows the call of the callback, and the pad restores r6-r8 and
+ * jumps to the pad after the call of bpf_loop with the r0 of the callback, which
+ * the verifier has checked with the state of that r0. The callback may have no
+ * unwind_exit yet: bpf_insert_recursion_checks() adds the one of the check of a
+ * recursive callback when the loop is inlined already. That pad has to be one the
+ * verifier saw: a loop of no rounds never runs its callback, and an unwind_exit
+ * may sit on a path never taken, so the pad can be dead, and dead code is
+ * removed after the inlining, which sends a jump into it to whatever follows.
+ * The unwind_goto that followed the call of bpf_loop doesn't follow a call
+ * anymore and becomes a no-op jump either way. A loop of no rounds may have no
+ * unwind_goto at all, since the verifier asked for none, and then the insn after
+ * the call is some other insn.
+ */
 static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 			   s32 stack_base, u32 callback_subprogno)
 {
@@ -3208,10 +3223,15 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	int reg_loop_max = BPF_REG_6;
 	int reg_loop_cnt = BPF_REG_7;
 	int reg_loop_ctx = BPF_REG_8;
+	struct bpf_insn *unwind_goto = &env->prog->insnsi[position + 1];
+	bool has_unwind_goto = bpf_is_unwind_goto(unwind_goto);
+	bool pad = has_unwind_goto &&
+		   bpf_subprog_unwinds(&env->subprog_info[callback_subprogno]) &&
+		   env->insn_aux_data[position + 2 + unwind_goto->off].seen;
 
 	struct bpf_insn *insn_buf = env->insn_buf;
 	struct bpf_insn *last;
-	u32 cnt = 0;
+	u32 cnt = 0, call;
 
 	/* This represents an inlined version of bpf_iter.c:bpf_loop,
 	 * be careful to modify this code in sync.
@@ -3220,9 +3240,20 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	/* Return error and jump to the end of the patch if
 	 * expected number of iterations is too big.
 	 */
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JLE, BPF_REG_1, BPF_MAX_LOOPS, 2);
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JLE, BPF_REG_1, BPF_MAX_LOOPS, pad ? 6 : 2);
 	insn_buf[cnt++] = BPF_MOV64_IMM(BPF_REG_0, -E2BIG);
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JA, 0, 0, 16);
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JA, 0, 0, pad ? 21 : 16);
+	if (pad) {
+		/*
+		 * The pad: r0 is what the callback unwound with. Nothing falls through to this
+		 * place, so no jump around the pad is needed.
+		 */
+		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_6, BPF_REG_10, r6_offset);
+		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_7, BPF_REG_10, r7_offset);
+		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_8, BPF_REG_10, r8_offset);
+		/* to the pad of the caller, the target is set below */
+		insn_buf[cnt++] = BPF_JMP32_A(0);
+	}
 	/* spill R6, R7, R8 to use these as loop vars */
 	insn_buf[cnt++] = BPF_STX_MEM(BPF_DW, BPF_REG_10, BPF_REG_6, r6_offset);
 	insn_buf[cnt++] = BPF_STX_MEM(BPF_DW, BPF_REG_10, BPF_REG_7, r7_offset);
@@ -3234,15 +3265,19 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	/* loop header,
 	 * if reg_loop_cnt >= reg_loop_max skip the loop body
 	 */
-	insn_buf[cnt++] = BPF_JMP_REG(BPF_JGE, reg_loop_cnt, reg_loop_max, 5);
+	insn_buf[cnt++] = BPF_JMP_REG(BPF_JGE, reg_loop_cnt, reg_loop_max, pad ? 6 : 5);
 	/* callback call, the offset is set below */
 	insn_buf[cnt++] = BPF_MOV64_REG(BPF_REG_1, reg_loop_cnt);
 	insn_buf[cnt++] = BPF_MOV64_REG(BPF_REG_2, reg_loop_ctx);
+	call = cnt;
 	insn_buf[cnt++] = BPF_CALL_REL(0);
+	if (pad)
+		/* to the pad above when the callback left with unwind_exit */
+		insn_buf[cnt++] = BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, -15, 0);
 	/* increment loop counter */
 	insn_buf[cnt++] = BPF_ALU64_IMM(BPF_ADD, reg_loop_cnt, 1);
 	/* jump to loop header if callback returned 0 */
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, BPF_REG_0, 0, -6);
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, BPF_REG_0, 0, pad ? -7 : -6);
 	/* return value of bpf_loop,
 	 * set R0 to the number of iterations
 	 */
@@ -3255,9 +3290,19 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	last = bpf_patch_list_add(env, position, insn_buf, cnt);
 	if (IS_ERR(last))
 		return PTR_ERR(last);
-	/* insn_buf[12] is the BPF_CALL_REL instruction */
-	bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - 12),
+	/* the BPF_CALL_REL instruction */
+	bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - call),
 			    env->subprog_info[callback_subprogno].start, 0);
+	/*
+	 * insn_buf[6] goes where the unwind_goto after the call of bpf_loop goes, whichever side
+	 * of the call that is. A long jump, since an unwind_goto may jump as far as a jump can.
+	 */
+	if (pad)
+		bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - 6),
+				    position + 2 + unwind_goto->off, 0);
+	/* The unwind_goto after the call of bpf_loop follows no call anymore. */
+	if (has_unwind_goto)
+		*unwind_goto = BPF_JMP_A(0);
 	return 0;
 }
 
-- 
2.53.1-Meta

