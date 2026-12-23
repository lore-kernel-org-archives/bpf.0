Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060046;
	b=d+2kp4pF5Cznpm2U5JSPsdVTpbmYZi42DxiDSzaegfDKKQkJKegHJTWNQ1Vdqne11GJ4
	 p7/feC70mkfapTo8F4eLOBKaverMETdVPr6z58D1Idoo8Uy+CWELBLLB+82XJwrGfdiQq
	 WYcotrB6wSvjLCwWIfLTsR7x1j2HrJrpB9MyD3yI6VVsB0pVd6ZM60BLZ2W74HYQnCaY2
	 BScKTg/hjS6Cqptzwr9UhOjKHNhGseVdNN4+0v7gUbNBVd08clYq7PDcA9ZiIvzwK2kVI
	 xWe4pYOWp4Xdu5inXQLXDw/z5JtIUFGkizIQdgyWoXLJmxqoJXGUfzepq0PH3QylbYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
	b=IDjfSnehhsduCf9lK4R6i6DIxuqkXPKBv543fX96a2E+nMIvERrCZUN53BSbYwyNfZqy
	 /WJrPSggm2Fo3Fkg2VGGmYsieFc5WkVmK/XElSWuaIOCJ8jc2SRu4irTZ7X3w0WXliaNo
	 NXYKzpIoaFMZuXTfdRczdbCqbpGIO1Vjp8aqQuIoNF/5S2YWPyy6qhsgpHhX40DUIIzvY
	 WtI/SddmllrDLSTIBcU+I4N3wuEUrJPcd0XnrPYnYpfg7PmXuzUprSa9LS5tNMAV5mMSj
	 N1pr/3LFz8QtJjDToeZvcNMoeWBYxpxBpHZ854W76T1hoDeEY/boETlXa170CeN3B6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H9Y/S0ru";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96164606A338
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 21:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96164606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Y/S0ru
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1482431f8f.1
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 13:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060044; x=1798664844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
        b=H9Y/S0ruzlZZneBsztua0cxW9qkIwXODFrySipB1c5Bmkmn1aFed/zVVK2LbMGyC4Z
         xllvwhXQg2aZ0WM+6RBJIb5QPom+CGvCdkxvX6u5AeJZvNh6z3sq9Iiq8cW20xoL8jhg
         TZ9nfq49EP2Bvr+MwsfXHj3Xw6VT4JiC48H+RPmYqJrj2XSy5AAytt0b42FDdXYE19+n
         3NcQ4/BMNc8am23h50kojUzVAFIzsE1YcXLHTLnH3vxRCIca1rE1uqqinDjYH6052V61
         L0zSmUuMDvK3ZfsvDM3tKHCL6qFU6nKMJcqieERqkvICiJoIm6KGcDUq+cVr4Nr+JxqE
         qxuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060044; x=1798664844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
        b=EgIJ4UpOBT04Q8hW5KPWDYcQdUb7NDwFPVZRROZNdlBReiC6nylN7rvOzJNx+E7n9t
         8YQ5tGqxJ9SJmvA1HlQpX4PmnzfjYQL5ik3VueoyNZlGbd6Rp62E26VajqQWrp8FhiQN
         Mfnc4d6bw7eH7DhOn8U9hmBhJDnm15yXs90dK1t/rYi71++72Dh0I7YBLTcZmftebXiH
         I6lqQnbuuj+kxqowaW4m3OtuEJQU/mnDzCS6g9es7vM/8KHgHIXZmuiVZBKauFpaCsJ2
         38yxoHs24XuFThhVx3ps8NSSKnVSj7EZ5hoExRG98Cq2t3479TCiS6V3/3X8C1F8R1+4
         yMcQ==
X-Gm-Message-State: AB4q+uEGqWPryrxIwz2a+9ve52IAB8WiuinyAR+SSbM5oRohYOvOLR98
	AZNtfGh5jPpv4rHo8YmGCG5/s2ZcEICXyPbPmjc+DC+72CpA2gVMjvug5ZB8hnafM0o=
X-Gm-Gg: AZFdTZe9yif2QbQH1aRbGDRhrc2wzsze8bm0fZuCjmcojafY9imigp8gqzZNR5xDQ3/
	dnwrGiZtPlEGEaWhN0CgDwobUr71G+BCZQlysptzdY+zHmfIW59YBwkGoHZoOasADa66ZG6bqC9
	eWO9h3Pk/HgtRT1LKjn4XDg3QJXEVsYo+tqRFACV3OxkVIOycMm3TGV/BpaOaxdFK8AazlE/Mfv
	MrWebsmOovk1k8Bzzqy/00fS8IL0pnbSYyWm1uUueV9weBYrGEdhfT4IO+Qthwn1ttVUyldZ9Jw
	5tIMd/T+k4649YgJGFvw42aa4M98fZSMUxB87RP8FzTqbmWbmDJK5uHwTyRRAJWRqDxroINUjnd
	aHCcq14gquNHDivw7KME4Xjf9JqetC9L1dWptfb8Jqu0ceLuAfhS6L3xAPG1KQvNxSrpC0IFvK2
	s1i7AC91j4AIAgZ7IGK8WUs7D5sN1tq+Lkg3CHZ723oEx/PAubbJoevfhDLaAGQneimLocab6EQ
	PQnqKySQzZWM/nwjIMAObkkRkbOoyXhlzAoxShyvDID+OgpC4BIDB/JweyW/SGGQljAWJ1fVv3E
	8aUw4d06A+WTovMTvEJg24Q70Ez1DEqelVbhuyAkSpSbalccQeBTuxfSSoc+F3ZOGmUDBrN5+SB
	gtfIofSH8hog4gy7dZsW5Kv0oKRUXmRokj0PQdzEQa/klpxjpE4EUCzqX
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr12025617f8f.34.1798060043757;
        Wed, 23 Dec 2026 13:07:23 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:23 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf, x86: Do not reach the traced function via call *%rbx
Date: Wed, 23 Dec 2026 23:06:51 +0200
Message-ID: <20261223210652.17483-2-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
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

When a fexit, fmod_ret or fsession trampoline shares a function with an
IPMODIFY ftrace_ops (livepatch, a kprobe with a post_handler,
fail_function), it is built with BPF_TRAMP_F_ORIG_STACK and calls the
original function through its own return address, i.e. wherever
ftrace_regs_caller left regs->ip:

	mov 8(%rbp), %rbx
	call *%rbx

With IBT enforced that is an indirect call to an address that is often
not a valid target:

 - func+9 (after the ENDBR and the __fentry__ call), which is where a
   kprobe post_handler leaves regs->ip, and where livepatch leaves it
   for tasks that still run the original function during a transition
   and for the nop functions of an atomic-replace patch;
 - just_return_func, which fail_function redirects to when it injects
   an error, and which has no ENDBR;
 - with FineIBT, also a normal function such as a livepatch
   replacement, since function ENDBRs are poisoned.

Each such call raises #CP, which is fatal unless booted with ibt=warn.
With the first subtest added in the next patch (Bochs, emulated CET):

  Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
  kernel BUG at arch/x86/kernel/cet.c:133!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:exc_control_protection+0x122/0x130
  Call Trace:
   <TASK>
   asm_exc_control_protection+0x26/0x40
  RIP: 0010:__x64_sys_nanosleep+0x9/0xf0
   bpf_trampoline_6442538952+0x77/0x121
   __x64_sys_nanosleep+0x9/0xf0
   do_syscall_64+0x10b/0x5f0
   ...

ftrace never branches indirectly to such an address, it returns to it.
When ftrace_regs_caller turns its return into a call to a direct
trampoline, it also adds a dummy CALL to keep the RSB balanced. Do the
same here. This also removes a raw indirect call that bypassed the
retpoline/ITS thunks, and accounts the call to the traced function for
call depth tracking, which the old code did not. The final RET is
always mispredicted; that is acceptable because ORIG_STACK is normally
only used while an IPMODIFY ftrace_ops shares the function (ftrace
ignores errors when switching back), so no direct-call fast path is
kept.

Found with an AI coding assistant (Claude Opus) while developing an
out-of-tree module with an IPMODIFY ftrace hook. The assistant also did
the analysis and wrote the patches.

Reproduced, without that module, in the Bochs x86 emulator with CET (not
tested on IBT hardware): with fail_function, with and without an
injected error (the selftest in the next patch), and with a kprobe
post_handler and a livepatch transition set up by small test modules.
The fix was tested against the same cases on gcc IBT, call depth
tracking and clang FineIBT kernels, with the new selftest and existing
trampoline-related BPF selftests. Without the fix, on a clang FineIBT
kernel with IBT fatal, the existing livepatch_trampoline selftest panics
the kernel when run without the new selftest.

arm64 fixed a similar problem with BTI, also by returning instead of
calling, in commit 738a96c4a8c3 ("bpf, arm64: Fixed a BTI error on
returning to patched function").

Fixes: 316cba62dfb7 ("bpf, x64: Allow to use caller address from stack")
Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
Please queue for stable. It uses emit_call_depth_accounting() from commit
71531b583c94 ("bpf, x86: Count the size of a trampoline, do not emit
it"). Trees without that commit need a small backport; I can send them.
Such a backport must be adapted if 71531b583c94 is queued later.

 arch/x86/net/bpf_jit_comp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index b3a390c6f8d4..c7e7e2fad281 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5263,8 +5263,30 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *rw_im
 			emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, -r11_off);
 
 		if (flags & BPF_TRAMP_F_ORIG_STACK) {
-			emit_ldx(&prog, BPF_DW, BPF_REG_6, BPF_REG_FP, 8);
-			EMIT2(0xff, 0xd3); /* call *rbx */
+			u8 *jmp_end;
+
+			/*
+			 * 8(%rbp) may not be a valid IBT target, so return to
+			 * it. This PUSH;RET unbalances the RSB, inject a CALL
+			 * to rebalance, like ftrace_regs_caller.
+			 */
+			emit_call_depth_accounting(&prog, NULL,
+						   image + (prog - (u8 *)rw_image));
+			EMIT1_off32(0xE8, 2);		/* call 1f */
+			EMIT2(0xEB, 0);			/* jmp 2f */
+			jmp_end = prog;
+			EMIT3(0xFF, 0x75, 8);		/* 1: push 8(%rbp) */
+			EMIT1_off32(0xE8, 1);		/* call 3f */
+			EMIT1(0xCC);			/* int3 */
+			EMIT4(0x48, 0x83, 0xC4, 8);	/* 3: add $8, %rsp */
+			if (cpu_feature_enabled(X86_FEATURE_CALL_DEPTH)) {
+				/* call 3f is not accounted: no return thunk */
+				EMIT1(0xC3);		/* ret */
+				EMIT1(0xCC);		/* int3 */
+			} else {
+				emit_return(&prog, image + (prog - (u8 *)rw_image));
+			}
+			emit_code(jmp_end - 1, prog - jmp_end, 1);	/* 2: */
 		} else {
 			/* call original function */
 			if (emit_rsb_call(&prog, orig_call, image + (prog - (u8 *)rw_image))) {
-- 
2.53.0

