Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100186;
	b=Tp1vyqSTxuu3tVtA1l20B4du5n3Zi2p9QNIWx5Bs9MnNBNo4ePLhJTdnVdj/eJVjvemm
	 4T/AsVxa6ysY6FBSXNwdld2jwRRI3xSBRSYO9wlCN4fR69aEpgOtQwmW8L3LogQska+4C
	 80b+SPBn1y1hBg5lPpF2jXSLKDIrV5V9V5ofCf2umOXHb6IlKMjCtiFIDA+tNJTJQ1age
	 sX4u8NYrhEf8aHXUeIgD+vqh1O2ZWi0HRn7WiElXgDiXnCbfJpAXiKH0hSOJtYSZDmrxw
	 E5OxONjMxEKSKiE1KT82qHwUp/71tfhnh/DTLXmSz6M40qwYpopCGu99mMFk2GgZHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=TZ27v/iMSCPTGL97nflpeqfl+1CngZEUx3+Kt8XsWKU=;
	b=fobAVxZh9l/VHesewccyxXulh8/u63ruF7PNhvLn3DJBrRHkpsEtGDcX/zO7Sy6MVP1F
	 IjfbiZX+DAoHBlOKrX+TQdJT6ETRph8osbQ+BcvmkmJeMxFaXhGTE7IuBdajqPU+chh9m
	 bIY6pLiKn69B8yc+79HU7SK0F827s+/VO1oJXt3XjBC/Z4TcPVuVbIZlftwApbtDwrvsb
	 MvDr2HSm36TEqRsAyeP3DOTaOLRKVT7BRyPkDMK5kX0d5lXlBH5VYVfYlY8v8L8OxYfPN
	 Yc26E9ci1aKhNmAA6tqWwh8SXOSbttjs7XbjjN6zhwqD17hWcpOevblDLCvPb6veWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZeEsTbA;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BC606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZeEsTbA
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a05abb95so1725014a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100185; x=1796704985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZ27v/iMSCPTGL97nflpeqfl+1CngZEUx3+Kt8XsWKU=;
        b=XZeEsTbAp9/f1QAgb0FU0mZ7pWlP1kpDLYFl99/xH/XBgyaeYtRqFjsk/ES0E8vvsE
         04qOKnNREB7CrI1eRwPTk4PZsPibZ60cUpuN4w42bxP/0LBLreHD05B9McgIle0xWJbI
         A2WyEb3pmj8SH78Ut2sPD0MFbNRFADMHIgNegMh4ox/1HoW8tJ6xSWSDetY1w5GkKFQr
         s+tLKvtdsItg9ikFjokdaIS8vTe3Yn9HuKVFD0CH1y+HVg/WB8Pwl/WFOlKRV2ef4jtH
         YyU9t5Fs9lrPnm2XLAr/RWOLFs9Mr55R5B5T0EUyXloDktv10JeuYFqkzhDhkp9UMVwH
         CkgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100185; x=1796704985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZ27v/iMSCPTGL97nflpeqfl+1CngZEUx3+Kt8XsWKU=;
        b=MkROXsU/Em8vzYZ51XKbQjKU9A9C4tpAvEOS3PMJRcmZJDDzaM9sdl7GfVYkLvoND6
         PV9yFVDLKFkyncfOOk9lOE3g+6kZVUs1Y2y0sOjD3Ge3fcA7s7fsdQH3cAPbPGZoLbu7
         mg9jEbzpona+3W0mT02tUiRUVCs8DzHqx4jI5ZpkVx2eNOsBddvMuQB7hM7w/cFS+zKa
         A1K+HtfaC63HtTVObB4wv78yn9yWJddYf015qRgOZj3IBgO7kujwutjIU3wnbiPnulwH
         qgcAfKqq/GVvJBlVCLT1XV+vjDJ0TsXtFJ1RXMMHcq/+Wrph8IjlAkRNeFj+Fell6M/r
         pHfg==
X-Gm-Message-State: APuU4Z8erN69wT088t0OIRMp1sPQpQU1xafuBzzXYzk5knWlx/vYJSR1
	jOS1mvYNpDzMxz0sNVL3X1ZjmJdXJGo+kiCN8x0dDj1+enR9DBYzvcIprOvWYTk+z8k=
X-Gm-Gg: AZFdTZdhjO6I7Pr4ngYN0/dmd9533+CQDV9N19wesWhrnwTcmVQ1BWlSGPEX46e8hjV
	sfL6C0T21DuE8ysldOhJToLotR7JqptpCChCaZIXGysf58MxlK4HkQA8bSWlGyPptbc4ZxX21Ce
	wNhwxRgLoquZT8kYiP2NOsp+19VqhAMyLnj5k7p5G8K4flkbdbr3uqdExWLrwMEWYE8YkHqbJUP
	hN4tKYx1WRvbaQnZYJrVIW8glJNbXKaeQp/UItzm6fZUGY6K908lEnMcCx/Goe83XRGbIWOrT1U
	T6YpHG2vQnmLd3DCgeW+ZUWvO16zTNRY85uMmYEidGDHLSZ24vy4YCg+/1+ZwC1wRpN6cweFJmj
	H+dqa3LlxqvdtEPw6dlU837IIdh6jpWptX4BSkz3ZnKozntRwmbEkCsr00ilKaOCBNgLukAoxV/
	EUASJtyzTllpOk/eavzSqrWJAQVGs9E0yWVYkL1Pr3Z229vLfXHhJdQhFlK1Zy+bJx6Mw2/p6iS
	U3CojTdZctkH0lunHNEJSFeWUA9rjGA95rdHSYUlCy97qsbWp/zUJjd6zInV4OgqwVJcYFv0/2j
	b6Zydg6cHgRBC4h9ez8Ol8FJp6LcJAxGPrxqUUY/u0lxa9t9MtU3iNYUojDk0v5gN1/UFCg5+z8
	PWgYaC0dAohsKxJmOQ8+nvM6TM33vFGSLPLYqR/hD/YbMmf5mGaoOQ/PVuA==
X-Received: by 2002:a05:6820:1ca1:b0:71b:7a7e:3651 with SMTP id 006d021491bc7-71b7a7e425bmr13354586eaf.5.1796100185121;
        Mon, 30 Nov 2026 20:43:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b865900ccsm12665400eaf.6.2026.11.30.20.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:03 -0800 (PST)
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
Subject: [PATCH bpf-next v1 59/73] bpf: Find the landing pads of a program that can only clean up
Date: Tue,  1 Dec 2026 05:39:26 +0100
Message-ID: <a3b68558d9d7ecb9df6a8ddc6be93977ae0baec4.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10169; h=from:subject:message-id; bh=mn9iXJU07HMBAVCc1PlKhdLLUvUXU8Q0kWZ/cmof76Q=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb9EDvjsG14KSjl6NScrVMVBL6z7wuO/KdpnH8UXZ5949 y+vsKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwERuRzL8FWwVbWH/F9jt2SGneu7er1 DuOxX25ouuPRDTSxG9+t6xiuF/rftyp/xbn8OVP276viRcjl8oaX3zctHjfGv9q81jm7XYAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A cancelled frame leaves with cancel_exit and returns to the cancel_goto
after its call, never to an unwind_goto. So a cancellation enters no
landing pad of the program, not even one that could not catch it. Most
landing pads that a C++ or Rust compiler emits are of that kind: they
run destructors or drop glue and then unwind further with unwind_exit.
When the kernel cancels the program in a callee, the destructor does not
run, and what it does for the program is lost: a lock word in arena
stays taken, memory in arena is not freed.

Call a landing pad of the program a cleanup pad if it can only clean up
and continue unwinding. From its first insn,

 - no path in the function reaches an insn that returns to the caller,
   which is exit, a tail call, LD_ABS or LD_IND, and
 - some path reaches unwind_exit.

The goal is that a cancellation runs the cleanup pads of the frames that
it leaves. A landing pad of the program that can continue running, such
as a catch clause, is still never entered.

The same pad code then serves the program's own unwinding and a
cancellation, so the frame has to remember which of the two is under
way. It does so in a hidden word, the "cancelled" word of the frame:

  what the program has      what the verifier makes of it

    call foo                  call foo
    unwind_goto pad           unwind_goto stub
    ...                       cancel_goto entry
    pad: call dtor            ...
         unwind_exit          pad:   call dtor
                                     gotol rest
                              stub:  cancelled = 0    <- own unwinding
                                     gotol pad
                              entry: cancelled = 1    <- cancellation
                                     r0 = 0
                                     gotol pad
                              rest:  if cancelled == 0 goto +N
                                     release what the frame still holds
                                     cancel_exit
                                     unwind_exit

The stub runs when the callee left with unwind_exit, the entry when the
callee was cancelled. The entry puts 0 into R0, where the program's own
unwinding has the object that it threw. The code at rest, the remainder
of the pad, replaces its unwind_exit. A frame that the program unwinds
still leaves with unwind_exit. A cancelled frame leaves with cancel_exit
and the value of the cancellation, which is the kernel's value or the
cookie of bpf_throw(), so no landing pad of the program in a caller can
catch it.

As the first step, find the cleanup pads. bpf_find_cleanup_pads() applies
the two rules to the control flow graph and marks the unwind_goto of each
cleanup pad ('cleanup_pad' in its aux data). The answer depends on the
insns alone, so it is the same in every pass.

Some landing pads of the program need care:

 - A tail call that is taken and an LD_ABS that fails leave the frame
   without an exit insn. The graph gives these insns an exit insn of the
   function as a successor, which can be an unwind_exit. So the first
   rule names the insns themselves, and that edge is not followed.
 - The landing pad of a noexcept function calls std::terminate() and
   never reaches unwind_exit. The second rule leaves it out.
 - Landing pads that share their last insns are judged one by one, each
   from its first insn. The landing pad of a try block can reach a
   handler, so it is no cleanup pad, even if it ends in the same
   unwind_exit as the landing pad of a destructor.

At log level 2 the verifier says for each landing pad of the program
whether it "only resumes", which is a cleanup pad, "returns" or "has no
unwind_exit". Nothing calls bpf_find_cleanup_pads() yet.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |   3 +
 kernel/bpf/pads.c            | 114 +++++++++++++++++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 6efe11f458b7..66771c403f95 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1373,6 +1373,8 @@ struct bpf_insn_aux_data {
 	u32 calls_callback:1;
 	/* true if some jump or call instruction targets this instruction */
 	u32 jump_target:1;
+	/* an unwind_goto of the program that leads to a cleanup pad, see bpf_find_cleanup_pads() */
+	u32 cleanup_pad:1;
 	/* it can read or write the frame of a caller, in a call with a known callee */
 	u32 reads_outer:1;
 	u32 writes_outer:1;
@@ -2500,6 +2502,7 @@ int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pa
 int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
 			int nr, const struct bpf_pad_note *note, struct bpf_insn *buf);
 void bpf_pads_log(struct bpf_verifier_env *env);
+int bpf_find_cleanup_pads(struct bpf_verifier_env *env);
 
 int bpf_copy_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_state *dst_state,
 			    const struct bpf_verifier_state *src);
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 4ab3df74b97a..e4a9f9600822 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -110,6 +110,9 @@
  * Where a callee leaves with unwind_exit and the call has no unwind_goto (BPF_SITE_CALL), the
  * verifier adds one, with a pad that leaves with unwind_exit in turn.
  *
+ * A landing pad of the program is a CLEANUP PAD if it can only clean up and continue unwinding,
+ * like a C++ destructor or Rust drop glue, see bpf_find_cleanup_pads().
+ *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
  * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
  * Here grow() is called with preemption disabled, and its load from arena can fault. The fault
@@ -3754,3 +3757,114 @@ void bpf_pads_log(struct bpf_verifier_env *env)
 		verbose(env, "\n");
 	}
 }
+
+/*
+ * Does @insn return to the caller? exit does, and so do a tail call that is taken and an LD_ABS or
+ * LD_IND that fails. unwind_exit does not: the caller is unwound in turn.
+ */
+static bool insn_returns(const struct bpf_insn *insn)
+{
+	if (insn->code == (BPF_JMP | BPF_EXIT))
+		return !bpf_is_unwind_exit(insn);
+	if (bpf_helper_call(insn) && insn->imm == BPF_FUNC_tail_call)
+		return true;
+	return BPF_CLASS(insn->code) == BPF_LD &&
+	       (BPF_MODE(insn->code) == BPF_ABS || BPF_MODE(insn->code) == BPF_IND);
+}
+
+/*
+ * Find the cleanup pads of the program on the control flow graph, before the main pass. The landing
+ * pad of an unwind_goto is a cleanup pad ('cleanup_pad' in the aux data of the unwind_goto) if,
+ * from its first insn, no path in the function reaches an insn that returns to the caller, see
+ * insn_returns(), and some path reaches unwind_exit:
+ *
+ *	   ~Guard()		   try { } catch (...)	   noexcept
+ *
+ *	   call foo		   call foo		   call foo
+ *	   unwind_goto pad	   unwind_goto pad	   unwind_goto pad
+ *	   ...			   ...			   ...
+ *    pad: r6 = r0		   call begin_catch	   call terminate
+ *	   call dtor		   ...			   goto -1
+ *	   r0 = r6		   r0 = 0
+ *	   unwind_exit		   exit
+ *
+ *	   a cleanup pad	   returns		   no unwind_exit
+ *
+ *	only resumes		returns			no unwind_exit
+ *
+ * A typed catch gets to its handler by a branch on what the personality routine of the program
+ * says, which is a value like any other: the pad returns. Pads that share their last insns, as the
+ * pads of one function of C++ do, are judged one by one, each from its first insn.
+ *
+ * The answer is a property of the insns, the same in every pass: 'cleanup_pad' of unwind_goto.
+ * Dead branches are gone from the graph, see bpf_prune_dead_branches().
+ */
+int bpf_find_cleanup_pads(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn *insns = env->prog->insnsi, *insn;
+	int i, p, t, pad, cnt, len = env->prog->len, err = 0;
+	unsigned long *returns, *resumes;
+	struct bpf_iarray *succ;
+	bool changed, ret, res;
+
+	for (i = 0; i < len && !bpf_is_unwind_goto(&insns[i]); i++)
+		;
+	if (i == len)
+		return 0;
+	returns = bitmap_zalloc(len, BPF_VERIFIER_GFP);
+	resumes = bitmap_zalloc(len, BPF_VERIFIER_GFP);
+	if (!returns || !resumes) {
+		err = -ENOMEM;
+		goto out;
+	}
+	for (i = 0; i < len; i++) {
+		if (insn_returns(&insns[i]))
+			__set_bit(i, returns);
+		if (bpf_is_unwind_exit(&insns[i]))
+			__set_bit(i, resumes);
+	}
+	/* an insn reaches what its successors reach, and those come first in the postorder */
+	do {
+		changed = false;
+		err = bpf_add_cost_and_check(env, env->cfg.cur_postorder, BPF_COST_SCAN);
+		if (err)
+			goto out;
+		for (p = 0; p < env->cfg.cur_postorder; p++) {
+			i = env->cfg.insn_postorder[p];
+			insn = &insns[i];
+			ret = test_bit(i, returns);
+			res = test_bit(i, resumes);
+			succ = bpf_insn_successors(env, i);
+			/*
+			 * The edge of a tail call or LD_ABS to the exit insn that stands for its
+			 * return is not followed: the insn returns, whatever that exit is.
+			 */
+			cnt = insn_returns(insn) ? min(succ->cnt, 1) : succ->cnt;
+			for (t = 0; t < cnt; t++) {
+				ret |= test_bit(succ->items[t], returns);
+				res |= test_bit(succ->items[t], resumes);
+			}
+			if (ret && !__test_and_set_bit(i, returns))
+				changed = true;
+			if (res && !__test_and_set_bit(i, resumes))
+				changed = true;
+		}
+	} while (changed);
+	for (i = 0; i < len; i++) {
+		insn = &insns[i];
+		if (!bpf_is_unwind_goto(insn))
+			continue;
+		pad = i + 1 + bpf_jmp_offset(insn);
+		ret = test_bit(pad, returns);
+		res = test_bit(pad, resumes);
+		env->insn_aux_data[i].cleanup_pad = !ret && res;
+		if (!(env->log.level & BPF_LOG_LEVEL2))
+			continue;
+		verbose(env, "landing pad at %d of the call at %d %s\n", pad, i - 1,
+			ret ? "returns" : res ? "only resumes" : "has no unwind_exit");
+	}
+out:
+	bitmap_free(returns);
+	bitmap_free(resumes);
+	return err;
+}
-- 
2.53.1-Meta

