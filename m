Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527212;
	b=3+cyiWeXCepVUDptW72bsdNC8KCPMC9KjKtgWtJs5R3oRjW1WtgGfwU5FuQCEOvoLKR5
	 DOOrF3LZYg23N1BGZAzFX8CwMhTZtIlQD+Z9tAL7/2E9fgHDdAKDyaz8snONGFZRv+Xww
	 5h3JLKwzEzDeSH/j5LgGGQgbNHGO11fTJyGdPx/PsvzFPgrigpUN5powdIVNvNbOPA7At
	 fcH0bvbnyO510ZMMcZ343YpCGWOI/lmnDo8BX0IpFg1/SCfiNkBo81dpFXu/j03xjfeWX
	 n/OPls69gJv+Uo8nYBJV5NBGMz3M+NmjHpdmttxxpPnZD1X8l+HseyH3cnNx4wqmE9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=7B3v5YUNMvS5B/gFTRQUHVuCe/ZTBMZ4Li+fADJ+goY=;
	b=wZrt7s//YMG2+kc/hs9nKtNx5RB53RTX+oS6a43LjpPc8RgnHbcRGd9bHSjg+RTnUQO3
	 rP608ue0+BKhoJmvN0px29n/gdxfIXao3C5MdZFlSJMhHmkqW9ZBfmhWCe99E7GLxq7Ui
	 MEaZiGENau0lkAbKYcpqv/Ke1NR6j3qvSm2O2DLyT1rNAwKcloVtsWJ/YMKO0QllPfIDx
	 7vGgovhTKWxtUjBMJuPjgkO6uKDjao2iXZ9KfZBKsVS3jodu9KkRxxvo5Mq7Ys8mUiMGf
	 3z8VPUV/P0sRtJCmm+mHrzgDaOT8MjLgnSkZT1Q+F/vCNCwPOJ7TplrafUUMob8JeXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzTmGR+q;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E783D606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E783D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzTmGR+q
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-53503aceef0so5729551cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527211; x=1798132011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7B3v5YUNMvS5B/gFTRQUHVuCe/ZTBMZ4Li+fADJ+goY=;
        b=VzTmGR+q1K6+WGRNE2mbfj2+KQO2xnKHzSuBaTxQdut76s3rWwblcsFEwiF5DK/i/T
         hfKPOskYCwZL6jIbynSfhNyCki4Vh5HuJHpbIDxXQSzr5zJFGIj2SYO7cjuuvTGLWSpb
         DhTIBCniZvuswSF8otbKCIgj3nimuk42MEsJeq1mXVlnbo8Xx76j6Gk344N8RYyztAkC
         quQ57MwueZwUBCkoZtIYyi2SXiI4ifcKmqx7kJhs4EuVXxkMiIS8OKWunR30xNAWFIb9
         JUd+b3RJqtxYDJdh5Cm1oyc6ioCftj+R9lkhTc73za5fIXFfJ0RY1TouOp998A5d5SVY
         s/hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527211; x=1798132011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7B3v5YUNMvS5B/gFTRQUHVuCe/ZTBMZ4Li+fADJ+goY=;
        b=eXRpX2zoTI/Ur92HztHHkbtss56JczaYGa370PJHkVfmHL8S2J3+P+KZ3v763WcCpw
         U5M+IPacsDn7xJmn4d1EgGtV/5Lnh7WeB3WURNgVJmABkb97i9WcHthphqSJj2uHFtLg
         MEzui3TS8/2idfnxkjWBopjtTV8lbKwVC6dZP17ZyfKRO0wiAEh2L3NhGHZs3lGsf4Qh
         sUXa9Ls/FsIHPV2O/OuG+uCSNATzjr2oFjNzfnO9W+k+mwyr/kJDMRBk2iCe+ASCLkFl
         0WGzb3H3eGwOnIU73J1C8RTJ7BoqiVYWepQU/6ATPJolcrnFdpRBIfgGCbcOhANek6fg
         7xvw==
X-Gm-Message-State: AB4q+uFFLYtI8ELWWWdrh4pC5WmUfQUaqdqcGE6fVf7FiOXWAQIchrDQ
	Wu7TOKIbCEkOSuXeulCAXvDgMMEt86T5Bo5bGjIs6MxDLVBbsg9JXh1y60JNNdkiVos=
X-Gm-Gg: AZFdTZc8zeBEqvemL9IReaHnuw0/yzvFBFNRGbo385P87xuVTmJyWWlngrWC6sG5jO8
	/pXOnTtfLq3SScmKC5Wet7qS6SPHWxGoLxzkCdeOu17EXl46Q4ihXnIUAsg5QlchYETwwpsS3Fl
	Q8BjgpDuP7z8zbWm42ShejzquslIpLrj3N7s9lCYyLeucJ1sSt9ZqJR+hsWbRpTC/ZwHKaf1CFZ
	w7iMGAsEiEPPQaH58bVcOMsUzdB2AJjuM9I4FC5Z6QoCcUgu1xqvFYtzuS7DFMSHOrApptzGgS7
	WRZ8IGwybMzSBGyPxYWPUiD2OHs4tLEfFjWLkT1qQZYewAEiJBlKhZ1BggFDD7o55TJBj1y0Wzy
	YP3umSf/UU9uIhl4PzI2P8u2ucM1jNndpS7yX38t6I0L9oK4mRELGv/xv4rq9sbXJQrKZvopYuu
	rjewDePbREKErokUzrsn8OJUiaJAW0Q79y5XIjOIAORxtghk227VoU0y5SPUYuUfHwhJwacXWvh
	Z3VupJoQQzEBgBpTOE7OpN9+O0cW6A5F/4e76sYPicK80SjDNB/DU7lYdXSWsFOAy8MzNN4IWqw
	JFINerboKMwwsh0Y/DhqNBxzY7Ck/mU4bbkjNbLtQQb1nv/olRKg5aEZQYO4BfAlczslNWw7Kwa
	GELbGUlpq6Rxjbm8ka/5Gvecf1ZKbqGsXJpbozkTuZiK3GEBYwwApWvJz
X-Received: by 2002:ac8:5dd1:0:b0:560:1f57:f822 with SMTP id d75a77b69052e-560508e8480mr39973301cf.10.1797527210339;
        Thu, 17 Dec 2026 09:06:50 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5604e39c550sm20170971cf.17.2026.12.17.09.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:49 -0800 (PST)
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
Subject: [PATCH bpf-next v1 03/36] bpf: Cancel the program when kernel code it called faults in arena
Date: Thu, 17 Dec 2026 18:06:05 +0100
Message-ID: <76ed89b91131c0ec82560c519160ebc0d78fd4d3.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=27118; h=from:subject:message-id; bh=j8tZ0+8cORsUIdvZuEh+10ceS7asQbPSbGdclJdS7es=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTMX/4DcuHe7cb/H5Bxo/GcyKPiJkYGu3l1tsUp7yc63X lyd1lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJ/VzMyHD1+R42pkW2r1+oUQxfN3C cFcXtVbJUsnKda7ZyeYDUjmpFhd3W97vdd5ocmVRZGzo86/83iZWt7VMcMNgem03ItedG8AA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A kfunc with an __arena argument can touch a page of the arena that is
not mapped. The arena page fault handler, bpf_arena_handle_page_fault(),
then maps a scratch page there so that the kfunc can finish, and
reports the fault in the stderr stream of the program. The program goes
on with whatever the kfunc read from the scratch page. A load or store
by the program itself to an unmapped page cancels the program instead:
it continues at a landing pad that releases the references, locks and
sections that it holds, and returns.

Cancel the program in the kfunc case too, when the kfunc returns. The
kfunc finishes on the scratch page, and its call returns to a landing
pad instead of the next instruction. Nothing is emitted at the call; it
is only marked in the exception table.

For the verifier, a call that gives a helper or kfunc a pointer into
arena, a call with an arena pointer, is like a call to bpf_throw(),
except that it has two outcomes: the call returns as usual, or the
frame is cancelled with the state that it has after the call. The call
becomes a site of the new kind BPF_SITE_ARENA_CALL, and the verifier
explores the cancelled outcome from the state after the call. The
landing pad releases what the frame holds after the call, including a
pointer that the call returned. As with a load or store, the call is
not a site in a function that cannot be cancelled. A call to a helper
that runs a callback before it returns is not a site either, because
the cancel_goto after that call belongs to the callback.

The cancel_goto after the call has BPF_CANCEL_GOTO_ARENA in its off
field. The x86-64 and arm64 JITs place the exception table entries of
unwind_goto and cancel_goto one and two bytes before the return
address, inside the call instruction, where cancel_exit looks for them.
The entry of this cancel_goto goes three bytes before the return
address, so cancel_exit never finds it, and the arena page fault
handler finds only it.

When kernel code faults in arena, bpf_prog_find_arena_caller() walks
the stack for the innermost program that uses the arena. It skips
programs that use another arena, because kernel code that one of them
called can touch this arena through a pointer that the kernel code
stored earlier. bpf_arch_cancel_caller() then makes the call of that
program return to its landing pad, if the call has the entry, by
replacing its return address. The architectures implement
bpf_arch_cancel_caller(); the default refuses.

The program is not cancelled, and the fault is only reported, if no
program in the stack uses the arena, if the program was interrupted
rather than calling kernel code, if its call is not a site, or if the
architecture does not implement bpf_arch_cancel_caller(). If the
landing pad of the call cannot be built, the program is rejected, as
for a load or store.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/kfuncs.rst   | 10 ++++---
 Documentation/bpf/verifier.rst | 10 ++++++-
 arch/arm64/net/bpf_jit_comp.c  | 10 +++++--
 arch/x86/net/bpf_jit_comp.c    |  8 +++++-
 include/linux/bpf.h            |  1 +
 include/linux/bpf_verifier.h   |  4 +++
 include/linux/filter.h         |  7 +++++
 kernel/bpf/arena.c             | 11 +++++---
 kernel/bpf/core.c              | 48 ++++++++++++++++++++++++++++++++++
 kernel/bpf/fixups.c            | 10 +++++--
 kernel/bpf/pads.c              | 34 ++++++++++++++++++------
 kernel/bpf/verifier.c          | 40 ++++++++++++++++++++++++++--
 12 files changed, 170 insertions(+), 23 deletions(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index ab29552cddd7..7a16c3c58e76 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -624,10 +624,12 @@ being suffixed with ``___init``.
 --------------------------------------------------
 
 A read or write at any address inside an arena does not oops the kernel.
-Unallocated arena pages are lazily backed by a scratch page and the
-access is reported through the program's BPF stream as an error. Only
-the BPF program's correctness is affected; the kernel itself remains
-intact.
+Unallocated arena pages are lazily backed by a scratch page, so that the
+kfunc can finish, and the access is reported through the program's BPF
+stream as an error. When the kfunc returns, the program is cancelled, as
+when it accesses an unallocated page itself. Where the architecture
+cannot cancel the call, the program goes on with whatever the kfunc read
+from the scratch page. The kernel itself remains intact.
 
 The arena is followed by a ``GUARD_SZ / 2`` (32 KiB) guard region that
 is also covered by this recovery. A kfunc handed an arena pointer may
diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index d6af2f6308b3..e0151ef3a212 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -926,7 +926,8 @@ recursive function fails, an access to arena faults, or the program calls
 program returns a value that the kernel chooses.
 
 An insn at which the kernel can cancel the program is a *site*: one of these
-four insns, or a call whose callee can be cancelled. For each site the verifier
+four insns, a call whose callee can be cancelled, or a call that gives a helper
+or kfunc a pointer into arena, see below. For each site the verifier
 generates a landing pad after the last insn of the function. The pad releases
 what the frame holds at the site and leaves the frame::
 
@@ -946,6 +947,13 @@ getting to ``*p``. A ``may_goto`` of the program is a site too, where a JIT
 gives it a time limit: when the time is up, the code at its target does not
 run. Where it counts trips, it stays a plain jump.
 
+A helper or kfunc that the program gives a pointer into arena can touch a page
+that is not mapped. The kernel maps a scratch page there, so that the function
+can finish, and cancels the program when the function returns. The pad of such
+a call releases what the frame holds after the call, including a pointer that
+the call returned. Where the architecture cannot make the call return to the
+pad, the fault is only reported and the program goes on.
+
 The pad of a function that the kernel called ends in ``exit``. The main
 function returns the value that the kernel chooses for the program type, see
 ``bpf_cancelled_retval()``: the one that refuses, drops or changes nothing,
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index ccab2abda0b8..e82b433b8031 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1988,9 +1988,14 @@ static bool goto_has_landing(const struct bpf_prog *prog, const struct bpf_insn
  * cancel_goto is the same for cancel_exit, with the entry at ret_addr - 2,
  * because the unwind_goto of the same call has the one at ret_addr - 1. Both
  * keys are inside the call insn. cancel_goto never follows an access to arena.
+ *
+ * The cancel_goto after a call with an arena pointer, BPF_CANCEL_GOTO_ARENA,
+ * has its entry at ret_addr - 3, so that only bpf_arch_cancel_caller() finds
+ * it.
  */
 #define UNWIND_EXKEY	1
 #define CANCEL_EXKEY	2
+#define ARENA_EXKEY	3
 
 static int add_unwind_exentry(struct jit_ctx *ctx, int ret_addr, int target, int key)
 {
@@ -2030,13 +2035,14 @@ static int add_goto_exentry(struct jit_ctx *ctx, const struct bpf_insn *insn, in
 {
 	int i = insn - ctx->prog->insnsi;
 	int target = ctx->offset[i + 1 + bpf_jmp_offset(insn)];
+	int key = !bpf_is_cancel_goto(insn) ? UNWIND_EXKEY :
+		  insn->off == BPF_CANCEL_GOTO_ARENA ? ARENA_EXKEY : CANCEL_EXKEY;
 
 	if (goto_has_landing(ctx->prog, insn)) {
 		*landing = ctx->exentry_idx;
 		target = ret_addr;
 	}
-	return add_unwind_exentry(ctx, ret_addr, target,
-				  bpf_is_cancel_goto(insn) ? CANCEL_EXKEY : UNWIND_EXKEY);
+	return add_unwind_exentry(ctx, ret_addr, target, key);
 }
 
 /*
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 3469c7d82277..1fd52d4a3372 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2458,9 +2458,14 @@ static void adjust_cmp_imm(u32 *op, s32 *imm)
  * ret_addr - 1. No insn starts there either: a call that cancel_goto follows
  * is at least 3 bytes long, see emit_indirect_call(). cancel_goto never
  * follows an access to arena, whose code can end in an insn of 2 bytes.
+ *
+ * The cancel_goto after a call with an arena pointer, BPF_CANCEL_GOTO_ARENA,
+ * has its entry at ret_addr - 3, so that only bpf_arch_cancel_caller() finds
+ * it. Such a call is a direct call of 5 bytes.
  */
 #define UNWIND_EXKEY	1
 #define CANCEL_EXKEY	2
+#define ARENA_EXKEY	3
 
 /*
  * Add the extable entry of an unwind_goto or a cancel_goto with the key @key.
@@ -4085,7 +4090,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			bool cancel_goto = bpf_is_cancel_goto(insn);
 			/* 'call; unwind_goto; cancel_goto', and this is the second one */
 			bool after_unwind = cancel_goto && i > 1 && bpf_is_unwind_goto(insn - 1);
-			int key = cancel_goto ? CANCEL_EXKEY : UNWIND_EXKEY;
+			int key = !cancel_goto ? UNWIND_EXKEY :
+				  insn->off == BPF_CANCEL_GOTO_ARENA ? ARENA_EXKEY : CANCEL_EXKEY;
 			int to = i + bpf_jmp_offset(insn);
 			int target = addrs[to];
 			/* how many bytes of after_call[] the landing of this insn repeats */
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..6464d9c43e2a 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4624,6 +4624,7 @@ void bpf_get_linfo_source(struct btf *btf, const struct bpf_line_info *linfo,
 int bpf_prog_get_file_line(struct bpf_prog *prog, unsigned long ip, const char **filep,
 			   const char **linep, int *nump);
 struct bpf_prog *bpf_prog_find_from_stack(void);
+struct bpf_prog *bpf_prog_find_arena_caller(struct bpf_arena *arena, bool *cancelled);
 struct bpf_prog *bpf_prog_find_main(const struct bpf_prog *prog);
 
 int bpf_insn_array_init(struct bpf_map *map, const struct bpf_prog *prog);
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 4bf1f7e31dec..4c79d35c8bb0 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -465,6 +465,8 @@ enum bpf_site_kind {
 	/* a call without unwind_goto whose callee left with unwind_exit */
 	BPF_SITE_CALL,
 	BPF_SITE_FAULT,		/* an access to arena that faults */
+	/* a call with an arena pointer, see check_arena_call_site() */
+	BPF_SITE_ARENA_CALL,
 	BPF_SITE_THROW,		/* a call of bpf_throw() */
 	BPF_SITE_MAY_GOTO,	/* a may_goto of the program, see check_may_goto_site() */
 	/* a call whose callee was cancelled, with or without an unwind_goto of the program */
@@ -3031,6 +3033,8 @@ struct bpf_call_arg_meta {
 	struct ref_obj_desc ref_obj;
 	struct ret_mem_desc ret_mem;
 	struct arg_raw_mem_desc arg_raw_mem;
+	/* the helper or kfunc gets a pointer into arena, see check_arena_call_site() */
+	bool arena_arg;
 
 	/* Only set by subprog */
 	bool subprog_may_change_pkt;
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 24400661e1e6..8ab2ee983fcb 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -304,9 +304,15 @@ static inline bool insn_is_mov_percpu_addr(const struct bpf_insn *insn)
  * no landing pad of the program can catch a cancellation.
  * cancel_goto: BPF_JMP32 | BPF_JCOND with BPF_CANCEL_GOTO in src_reg, the offset in imm. It
  * follows a call, or the unwind_goto of a call.
+ *
+ * After a call with an arena pointer, which gives a helper or kfunc a pointer into arena,
+ * cancel_goto has BPF_CANCEL_GOTO_ARENA in off. No cancel_exit returns there. If the helper or
+ * kfunc faults in arena, the arena page fault handler makes the call return to the target, see
+ * bpf_arch_cancel_caller().
  */
 #define BPF_CANCEL_GOTO	2
 #define BPF_CANCEL_EXIT	2
+#define BPF_CANCEL_GOTO_ARENA	1
 
 static_assert(BPF_CANCEL_GOTO > BPF_UNWIND_GOTO);
 static_assert(BPF_CANCEL_EXIT > BPF_UNWIND_EXIT);
@@ -1526,6 +1532,7 @@ bool bpf_jit_supports_kfunc_call(void);
 bool bpf_jit_supports_callx(void);
 bool bpf_jit_supports_kfunc_ret_reg_pair(void);
 bool bpf_jit_supports_unwind(void);
+bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp);
 bool bpf_jit_supports_hmul(void);
 u64 bpf_unwind_target(u64 ret_addr);
 u64 bpf_cancel_target(u64 ret_addr);
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 8d6e067aee89..b9aa9227a46c 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1429,7 +1429,7 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 	struct bpf_prog *prog;
 	unsigned long kbase;
 	unsigned long page_addr = addr & PAGE_MASK;
-	bool handled = false;
+	bool handled = false, unwound;
 
 	/*
 	 * Recovery covers the 4 GiB mappable band plus the upper half-guard.
@@ -1451,9 +1451,14 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 			    apply_range_set_scratch_cb, arena->scratch_page);
 	flush_vmap_cache(page_addr, PAGE_SIZE);
 
-	if (prog && prog->aux->arena == arena)
+	/*
+	 * Kernel code now works on scratch memory. Cancel the program that it
+	 * runs for when the code returns, if the program can be cancelled there.
+	 */
+	prog = bpf_prog_find_arena_caller(arena, &unwound);
+	if (prog)
 		__bpf_prog_report_arena_violation(prog, is_write,
-						  page_addr - kbase, fault_ip, false);
+						  page_addr - kbase, fault_ip, unwound);
 	else if (__ratelimit(&rs))
 		printk_deferred(KERN_ERR "BPF arena %u: %s fault at offset 0x%lx, IP %pS\n",
 				arena->map.id, is_write ? "WRITE" : "READ",
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index dc000a6e137f..fdbff9d04cda 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4186,6 +4186,19 @@ bool __weak bpf_jit_supports_timed_may_goto(void)
 	return false;
 }
 
+/*
+ * Kernel code faulted in arena, and arch_bpf_stack_walk() reported @ret_addr, @sp and @bp for a
+ * frame of a program that uses the arena. If the program made a call with an arena pointer there,
+ * whose cancel_goto has BPF_CANCEL_GOTO_ARENA, make the call return to its landing pad, the target
+ * of the cancel_goto, and return true. Otherwise change nothing and return false, also if the
+ * program was interrupted there instead of making a call. The default refuses, and the fault is
+ * then only reported.
+ */
+bool __weak bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
+{
+	return false;
+}
+
 bool __weak bpf_jit_supports_may_goto_insn(void)
 {
 	return false;
@@ -4511,6 +4524,41 @@ struct bpf_prog *bpf_prog_find_from_stack(void)
 	return find_from_stack(NULL);
 }
 
+struct arena_caller {
+	struct bpf_arena *arena;
+	struct bpf_prog *prog;
+	u64 ip, sp, bp;
+};
+
+static bool arena_caller_cb(void *cookie, u64 ip, u64 sp, u64 bp)
+{
+	struct arena_caller *caller = cookie;
+	struct bpf_prog *prog;
+
+	scoped_guard(rcu)
+		prog = bpf_prog_ksym_find(ip);
+	/* kernel code, a trampoline, or a program that has nothing to do with the arena */
+	if (!prog || prog->aux->arena != caller->arena)
+		return true;
+	*caller = (struct arena_caller){ caller->arena, prog, ip, sp, bp };
+	return false;
+}
+
+/*
+ * Kernel code faulted in @arena. Find the program it runs for: the innermost one in the stack that
+ * uses the arena. There may be none, and other programs may be in the stack, since kernel code also
+ * follows pointers into arena that it has stored. Cancel the program when the kernel code returns
+ * to it, if the call can be cancelled, and set *@cancelled to whether it is.
+ */
+struct bpf_prog *bpf_prog_find_arena_caller(struct bpf_arena *arena, bool *cancelled)
+{
+	struct arena_caller caller = { arena };
+
+	arch_bpf_stack_walk(arena_caller_cb, &caller);
+	*cancelled = caller.prog && bpf_arch_cancel_caller(caller.ip, caller.sp, caller.bp);
+	return caller.prog;
+}
+
 /* The code of @prog runs. For which entry? It's the owner if there is none in the stack */
 struct bpf_prog *bpf_prog_find_main(const struct bpf_prog *prog)
 {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index bbc09ee5b347..937f800992f3 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -683,6 +683,7 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 	case BPF_SITE_FAULT:
 		return !env->insn_aux_data[i].fault_skips;
 	case BPF_SITE_MAY_GOTO:
+	case BPF_SITE_ARENA_CALL:
 		return plan->visited && !bpf_find_containing_subprog(env, i)->stuck;
 	}
 	return false;
@@ -834,7 +835,8 @@ static const struct bpf_pad_plan *goto_plan(struct bpf_verifier_env *env, int i,
  * the number of insns appended to each subprog, @stubbed the number of its unwind_gotos with a
  * stub. An access to arena that is a site gets an unwind_goto, and so does a call without one to
  * which unwind_exit of a callee comes back. A call whose callee can be cancelled gets a
- * cancel_goto, after its unwind_goto:
+ * cancel_goto, after its unwind_goto. So does a call with an arena pointer, see
+ * BPF_CANCEL_GOTO_ARENA:
  *
  *	call foo		call foo		call foo
  *	cancel_goto cancel_pad	unwind_goto pad		unwind_goto P	of the program
@@ -861,9 +863,13 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 		pads = sub[1].start - added[s];
 		for (i = sub->start; added[s] && i < pads; i++) {
 			plan = goto_plan(env, i, BPF_SITE_CALL) ?: goto_plan(env, i, BPF_SITE_FAULT);
-			cancel_plan = goto_plan(env, i, BPF_SITE_CANCEL_CALL);
+			/* never both, see check_arena_call_site() */
+			cancel_plan = goto_plan(env, i, BPF_SITE_CANCEL_CALL) ?:
+				      goto_plan(env, i, BPF_SITE_ARENA_CALL);
 			if (!plan && !cancel_plan)
 				continue;
+			cancel_goto.off = cancel_plan && cancel_plan->kind == BPF_SITE_ARENA_CALL ?
+					  BPF_CANCEL_GOTO_ARENA : 0;
 			if (bpf_must_abort())
 				return -EINTR;
 			insn = &env->prog->insnsi[i + 1];
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index bd5d9e0dfa24..99585d0626b4 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -8,6 +8,8 @@
  *     (BPF_SITE_GUARD, BPF_SITE_MAY_GOTO)
  *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
  *   - an access to arena that faults (BPF_SITE_FAULT)
+ *   - a call with an arena pointer, when the helper or kfunc faults in arena
+ *     (BPF_SITE_ARENA_CALL). The frame is cancelled when the call returns.
  *   - a call of bpf_throw() (BPF_SITE_THROW)
  *   - a call whose callee was cancelled (BPF_SITE_CANCEL_CALL)
  * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
@@ -1293,7 +1295,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	int i, j, arg, pass, pos, err;
 
 	/* the pad of a call runs after it: its locations are what is live at the next insn */
-	insn_idx += bpf_site_is_call(plan->kind);
+	insn_idx += bpf_site_is_call(plan->kind) || plan->kind == BPF_SITE_ARENA_CALL;
 	for (i = 0; i < plan->nr_ents; i++)
 		plan->ents[i].ref = -1;
 	/*
@@ -1444,6 +1446,7 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, int insn_idx,
 				   enum bpf_site_kind kind)
 {
+	const struct bpf_pad_note *note;
 	const struct bpf_pad_ent *ent;
 	struct bpf_pad_plan *plan;
 	int i, class, nr, out, err;
@@ -1454,6 +1457,16 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 		return ERR_PTR(-ENOMEM);
 	/* the frame is cancelled before it returns to the stores after its call */
 	took_locks_no_slots(env, st, st->frame[st->curframe]->took_locks);
+	/*
+	 * After a call that returns a reference, a store keeps the pointer in a hidden slot, see
+	 * bpf_pad_insns_after(). The pad of a call with an arena pointer runs before that store, so
+	 * the function releases references through their registers and stack slots only.
+	 */
+	for (note = env->insn_aux_data[insn_idx].pad_note; kind == BPF_SITE_ARENA_CALL && note;
+	     note = note->next)
+		if (note->acquires && note->ent.class == BPF_PAD_REF)
+			sub_no_slots(&env->subprog_info[st->frame[st->curframe]->subprogno],
+				     BIT(BPF_PAD_GROUP_REFS));
 	if (plan->conflict)
 		return plan;
 	err = visit_refs(env, plan, st, insn_idx);
@@ -2531,9 +2544,10 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
 /*
  * Is the pad the only way to continue at the site of @plan? It is not at an access to arena, which
  * can be skipped when it faults, nor at a may_goto of the program, which can jump where the program
- * says. That is what they do in a function whose frames cannot be cancelled, which is marked
- * 'stuck': for example the callback of a helper that has no unwind label. A call has another way
- * too if its callees were cancelled at such insns only.
+ * says, nor at a call with an arena pointer, which can return as usual. That is what they do in a
+ * function whose frames cannot be cancelled, which is marked 'stuck': for example the callback of a
+ * helper that has no unwind label. A call has another way too if its callees were cancelled at such
+ * insns only.
  */
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
@@ -2541,7 +2555,8 @@ bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	int s;
 
 	if (!bpf_site_is_call(plan->kind))
-		return plan->kind != BPF_SITE_FAULT && plan->kind != BPF_SITE_MAY_GOTO;
+		return plan->kind != BPF_SITE_FAULT && plan->kind != BPF_SITE_MAY_GOTO &&
+		       plan->kind != BPF_SITE_ARENA_CALL;
 	/* the callees came back cancelled or with unwind_exit, by the kind of the site */
 	bpf_pad_for_each_callee(plan, s) {
 		sub = &env->subprog_info[s];
@@ -2598,6 +2613,7 @@ static const char * const site_kind[] = {
 	[BPF_SITE_RECURSION]		= "recursion check",
 	[BPF_SITE_CALL]			= "call",
 	[BPF_SITE_FAULT]		= "arena access",
+	[BPF_SITE_ARENA_CALL]		= "call with an arena pointer",
 	[BPF_SITE_THROW]		= "bpf_throw",
 	[BPF_SITE_MAY_GOTO]		= "may_goto of the program",
 	[BPF_SITE_CANCEL_CALL]		= "call",
@@ -3609,8 +3625,9 @@ static bool jump_leaves_loop(struct bpf_verifier_env *env, int h, int n)
 }
 
 /*
- * Did the pass cancel a frame at the insn of @aux, an access to arena or a may_goto of the program?
- * An access at which no frame holds anything has no record, see check_arena_site().
+ * Did the pass cancel a frame at the insn of @aux, an access to arena, a may_goto of the program or
+ * a call with an arena pointer? An access at which no frame holds anything has no record, see
+ * check_arena_site().
  */
 static bool left_at_insn(const struct bpf_insn_aux_data *aux)
 {
@@ -3622,7 +3639,8 @@ static bool left_at_insn(const struct bpf_insn_aux_data *aux)
 		return true;
 	for (plan = aux->pad_plans; plan; plan = plan->next)
 		if (plan->visited &&
-		    (plan->kind == BPF_SITE_FAULT || plan->kind == BPF_SITE_MAY_GOTO))
+		    (plan->kind == BPF_SITE_FAULT || plan->kind == BPF_SITE_MAY_GOTO ||
+		     plan->kind == BPF_SITE_ARENA_CALL))
 			return true;
 	return false;
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 41734573670c..a0c4b4d108ea 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -227,6 +227,8 @@ static inline bool in_sleepable_context(struct bpf_verifier_env *env);
 static bool in_rcu_callback(struct bpf_verifier_env *env);
 static const char *non_sleepable_context_description(struct bpf_verifier_env *env);
 static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
+static int check_arena_call_site(struct bpf_verifier_env *env, struct bpf_insn *insn,
+				 const struct bpf_call_arg_meta *meta);
 static int check_may_goto_site(struct bpf_verifier_env *env);
 static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog);
 
@@ -10375,6 +10377,10 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 		return 0;
 	}
 
+	/* A helper or kfunc that gets a pointer into arena can fault there. */
+	if ((is_helper(meta) || is_kfunc(meta)) && base_type(arg_type) == ARG_PTR_TO_ARENA)
+		meta->arena_arg = true;
+
 	err = resolve_func_arg_type(env, reg, arg, argno, meta, &arg_type, &arg_size);
 	if (err)
 		return err;
@@ -14429,7 +14435,7 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 
 	if (changes_data)
 		clear_all_pkt_pointers(env);
-	return 0;
+	return check_arena_call_site(env, insn, &meta);
 }
 
 /*
@@ -17320,7 +17326,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	if (meta.func_id == special_kfunc_list[KF_bpf_session_cookie])
 		env->prog->call_session_cookie = true;
 
-	return 0;
+	return check_arena_call_site(env, insn, &meta);
 }
 
 static bool check_reg_sane_offset_scalar(struct bpf_verifier_env *env,
@@ -22703,6 +22709,36 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
 	return push_unwind_edge(env, BPF_SITE_FAULT);
 }
 
+/*
+ * The helper or kfunc of this call gets a pointer into arena, see check_func_arg(). If it touches
+ * a page that is not mapped, the arena page fault handler maps a scratch page there so that the
+ * function can finish, and makes the call return to its landing pad, see
+ * bpf_arena_handle_page_fault(). This is like a call of bpf_throw(), except that the call can also
+ * return normally. So the verifier also explores, from the state after the call, the path on which
+ * the frame is cancelled there.
+ *
+ * As at an access to arena, the call is not a site in a function that cannot be cancelled
+ * ('stuck'): the function works on scratch memory, and the program goes on. It is not a site
+ * either if the helper calls a callback before it returns, because the cancel_goto after such a
+ * call is for the callback.
+ */
+static int check_arena_call_site(struct bpf_verifier_env *env, struct bpf_insn *insn,
+				 const struct bpf_call_arg_meta *meta)
+{
+	struct bpf_subprog_info *sub = &env->subprog_info[cur_func(env)->subprogno];
+
+	if (!meta->arena_arg || !bpf_jit_supports_unwind() ||
+	    bpf_is_sync_callback_calling_insn(insn))
+		return 0;
+	if (sub->stuck || frame_cannot_unwind(env, env->cur_state)) {
+		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
+		bpf_subprog_set_stuck(sub, BPF_STUCK_AT_SITE, env->insn_idx);
+		return 0;
+	}
+	sub->soft_unwinds = true;
+	return push_unwind_edge(env, BPF_SITE_ARENA_CALL);
+}
+
 /*
  * A landing pad releases the irq flags or the iterator with @id. The object can be in the stack of
  * a caller, so invalidate its stack slots in every frame.
-- 
2.53.1-Meta

