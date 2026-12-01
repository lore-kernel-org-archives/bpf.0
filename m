Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086695;
	b=2D60FG3VypXePwSmmKUhMbzI4E7bJfcwVIh6vfQb391gTiUeq/iP0hf5wGtqEYCpkkqJ
	 Mvh/jum+kL19FyGCc98YCVH9JlQFDhC5w1cEEA2pD1iGUSPA9mmaG9yxrX+dQ9cVtDreL
	 ZQvaLflwf+7QumecZTGDbk3UEpf3j6YDACYVXhG37V/lTiidQB9mx175r43+N7XCiLx28
	 k8kLPC2wiwJob9nw00seqb4k6Wsrqhf//QsBagFzK3fRmqERYwB9oNm8mHX4UnEstlRtd
	 RmIau28iejrmBVgqEbj6dVZvySji69iiFECKSX5U31s2SuDQXIVjGIk6uzDQbL0qvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=sRZLyK5pemP2hiv18N1mAT71UIRd18keUqsb4FzlT8I=;
	b=EmQp62Y9dl92KLknbsLgHstJelpmY+9+fjX+NvBKWT+xdEXoCt+7/LrIKoWv13+Pur3j
	 Mn9cXaQs/fNRrbaRAh72mzqFk65JeKeoouNsiTQJ8i/uBFHw97LZqB+s84fVU1BDv9AJL
	 HLB7JxtBfFQVhS71KBgVzksw42i80b64Nc8dbXGDtTC3n4LNawCkbC7Udis/CjbtDC3XG
	 ksdTBhAD6/qO049+sG6vxzxYhwNfNiYNhyuBXV0/sPkPIKb5saDlfOFVerLZFw1jPTRvz
	 HGQcgMpc4kXD/j15nCEwpCQPpx+NLJ3b3O5dMARvCVtm0U0qxXxqrFJCK2Cpu9vvBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI5a6xvC;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD91F606A32E
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 00:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD91F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI5a6xvC
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso4859889a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 16:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796086694; x=1796691494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sRZLyK5pemP2hiv18N1mAT71UIRd18keUqsb4FzlT8I=;
        b=fI5a6xvCZ+txRsZUwGMeRP3iWBwrO45dhaPuEIVVCd8tKIUPKhklpQzwQLW/cQIWnk
         HWrARz1LRV1NaGl8xa3O8dlBhBezfBXGA6OzPRJcM5zkAzELGoTCY3b/gF4goChjOAq2
         g2Cmz5aITw2L5spMNBrfdo6rEpsl//YwprEiJ1J40dxL6gjkfrSHWMOM/OXEORQHSGng
         wmM1O8nuy1J8SC2t3RhX8k3wUp46I5Dzpn2m56bbJ9KOWKhMnFwnFcZbx1vrfqGCq81q
         GM8+19XnZvUck04rZ49Ufbsf46MGlkYO5M6Q9epiILq/dPXzJDUikKOh5H8Rx8r63FxA
         P0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086694; x=1796691494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRZLyK5pemP2hiv18N1mAT71UIRd18keUqsb4FzlT8I=;
        b=qkGqDwM03eoE9LwvJV2bcRFNqgYerQJJChf7IiPDNvzc6qZUnsh3ezm9NkIXCZ0U5u
         qlcZ5pfoZkjTbt3SHWnZkiB6bgtMxRJ8OeDQ8iuaEfb/jERfSLKEQb4SpiCR8wswGmSv
         jp4wdIATjDKOphO6MIeMkVIdCGEfo0OjDad/4p8q/pFss/36CmPQ7tJUi4K99XUYWrFO
         4/WgU56t/yvtgg4azfPntmqyZ6fdZkE8Oh4jkQLclg3s4ztPp7mJLcNWCGCz98OBaLN0
         DYZXVhSa7NWq6jXa3bApRau43S3pFjItZy9fPvSacnhZhIxSDvCBi0NCZmghRQHOWd+N
         7JaQ==
X-Gm-Message-State: APuU4Z9k6qLQadIvymKvWKixiwgCrcneR09wJZeXd8hBbvVphTM71Olp
	TApvwv1AFI7KxhRFXrvfhlcT4CYKRckqiXjiF7ayZFnstWSy/vmgxDhxSriwyTYNXYE=
X-Gm-Gg: AZFdTZd2DxJqxZR4pxMaRO4d5kGmzgq2gcSesbiB+U9XFaLrEfp+Obu9sX4eahAicYh
	4cXPBUJEQDAnnoB3WjJpNyHdL/jfZTr04MFK03UveYQZz/E6QWetj9LCaiB59crQYlfZfx+dgdB
	XP6e1ep8nRiKW7BtAr/AsC1bncxEXYpck/8eCykcDn5JrO3fSB2Ifpmu3h7HIm9cpiwdYiJdKUE
	Z3D0y9dLc0OU7oAxPczEPlGniK7Iid4sL4AHvL8WiiceeIhXFbhIuyjwr4GTj9GamE6YkFA3I3i
	3sly63oVMq8aJSast+Kodk3dp0pLWCW9jIb4YYK8p+wpggAOy3hguofR3aDZEHmkfMnkTzbP+Gi
	/CU6uuL4sWXpkIMO4ZXifodywqHt5jy6lVru2N7cAHoDwidmkMvuk3LJgZ7I1nQG3yXhug4m+l1
	8hgChOEUXl+YggFbZR8EVRjimXs7LkN9MVyZrXl9g/xf3HY7FouvOFR+Vpkk6bIViA4aGNg2NGO
	1szJ9CO5LwQobNJ+lL+EuioF9O8LvxHoPKF3m7b7mwedE3Tlz8f3RoOh+6/zazjVRtwGPcbpODQ
	kAXdVm+wOok2Knuye7jdC/HC5lBqXpSkuq1UA7QTTq4wwY8c80O7eNI/A/NIK4qOLXO9YXXeCwR
	AuWhrfnP1hH4FdZHN0nDx00o4OpghB3aXKxBm
X-Received: by 2002:a05:6830:448d:b0:862:a901:2202 with SMTP id 46e09a7af769-86315657d67mr36429390a34.17.1796086693619;
        Mon, 30 Nov 2026 16:58:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm24198239a34.0.2026.11.30.16.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:58:11 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Puranjay Mohan <puranjay@kernel.org>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v3 2/3] bpf, x86: Skip the PROBE_MEM address range check under SMAP
Date: Tue,  1 Dec 2026 01:58:01 +0100
Message-ID: <857caa44a42b3af1cc262553464d138165a1a15c.1796086624.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796086624.git.memxor@gmail.com>
References: <cover.1796086624.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10177; h=from:subject:message-id; bh=OJhKDzucjGxOnwZDzXVRMdRGzDbcUK3WdU6Axk3hBBQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZtPOnFNzzrucr7n313vlRx66ty5X3i2yz/fYq7ip7eL+d6s dbXpKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwET+LmFk6PS5NsXhpG9/rt3h9uh7bO IvnY/f1L/aH95/ZVLdFPeD1gz/8+SFVOuNJ5+WtwzkfXv2rq/GG55Wq6gJEUd2nP5w/rYOOwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The x86 JIT puts a range check in front of every PROBE_MEM load to keep
user addresses, the guard page above them and the vsyscall page away from
it. A fault on a user or vsyscall address used to oops under SMAP instead
of using the load's exception table entry. The check is five instructions
(lea, shr, jne, xor, jmp) and 17 or 18 bytes, for a load of three to eight
bytes.

do_user_addr_fault() now fixes up such a fault when the faulting
instruction has an EX_TYPE_BPF exception table entry. With LASS the access
raises #GP, which exc_general_protection() has always fixed up. So emit the
bare load when SMAP is enabled. The feature cannot change after boot, so it
is checked at JIT time. Kernels without SMAP, including those booted with
clearcpuid=smap, keep the check. bpf_arch_uaddress_limit() still returns 0
on x86, so the verifier adds no check of its own.

Programs loaded without CAP_BPF keep the check too. The fault handler finds
a program's exception table through the BPF ksym tree, and
bpf_prog_kallsyms_add() leaves such programs out of it. They can still have
PROBE_MEM loads: with kernel.unprivileged_bpf_disabled=0, a socket filter
loaded with only CAP_PERFMON can call bpf_skc_to_tcp_sock() and walk
pointers from the result. bpf_prog_load() now records whether the loader
had CAP_BPF, and the new bpf_prog_kallsyms_allowed() gives that answer to
both the JIT and bpf_prog_kallsyms_add().

JITed code size from veristat, on one kernel booted with and without
clearcpuid=smap, over the BPF selftests and 474 production objects from
Meta:

                        programs  with PROBE_MEM  reduction per program
                                                  mean  median    max
  BPF selftests             5486             100  20.2%  19.9%  58.2%
  Meta production programs  1942             262   3.5%   0.8%  51.4%

No program grows; dump_tcp6 of the selftests shrinks from 3142 to 2129
bytes. Most programs are unchanged, because loads through trusted pointers
and the probe_read helpers do not use PROBE_MEM.

flex_array_far_join in verifier_btf_array_access matched the lea of the
check to see that a far load got a fault handler. Under SMAP such a load is
now the bare load, so drop that expectation. flex_array_far_load still runs
a far load on an unmapped address.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/x86/net/bpf_jit_comp.c                   | 33 +++++++++++++++----
 include/linux/bpf.h                           |  1 +
 include/linux/filter.h                        |  1 +
 kernel/bpf/core.c                             | 16 +++++++--
 kernel/bpf/syscall.c                          |  1 +
 .../bpf/progs/verifier_btf_array_access.c     |  3 +-
 6 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 2b2a81e02cfc..daea13bcce5f 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -299,6 +299,9 @@ struct jit_context {
 	 */
 	int tail_call_direct_label;
 	int tail_call_indirect_label;
+
+	/* Emit the address range check in front of PROBE_MEM loads */
+	bool probe_mem_check;
 };
 
 /* Maximum number of bytes emitted while JITing one eBPF insn */
@@ -2573,6 +2576,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		const s32 imm32 = insn->imm;
 		u32 dst_reg = insn->dst_reg;
 		u32 src_reg = insn->src_reg;
+		bool probe_mem, bounds_check;
 		bool accesses_stack_only;
 		u8 b3 = 0;
 		u8 *start_of_ldx;
@@ -3117,6 +3121,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		case BPF_LDX | BPF_PROBE_MEMSX | BPF_B:
 		case BPF_LDX | BPF_PROBE_MEMSX | BPF_H:
 		case BPF_LDX | BPF_PROBE_MEMSX | BPF_W:
+			probe_mem = BPF_MODE(insn->code) == BPF_PROBE_MEM ||
+				    BPF_MODE(insn->code) == BPF_PROBE_MEMSX;
+			bounds_check = probe_mem && ctx->probe_mem_check;
 			insn_off = insn->off;
 			if (src_reg == BPF_REG_PARAMS) {
 				if (insn_off == 8 && !arena_sp) {
@@ -3134,8 +3141,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				 */
 			}
 
-			if (BPF_MODE(insn->code) == BPF_PROBE_MEM ||
-			    BPF_MODE(insn->code) == BPF_PROBE_MEMSX) {
+			if (bounds_check) {
 				/* Conservatively check that src_reg + insn->off is a kernel address:
 				 *   src_reg + insn->off > TASK_SIZE_MAX + PAGE_SIZE
 				 *   and
@@ -3176,6 +3182,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				/* populate jmp_offset for JNE above to jump to start_of_ldx */
 				start_of_ldx = prog;
 				end_of_jmp[-1] = start_of_ldx - end_of_jmp;
+			} else if (probe_mem) {
+				start_of_ldx = prog;
 			} else if (!accesses_stack_only) {
 				err = emit_kasan_check(env, &prog, src_reg,
 						       insn_off,
@@ -3189,14 +3197,14 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				emit_ldsx(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn_off);
 			else
 				emit_ldx(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn_off);
-			if (BPF_MODE(insn->code) == BPF_PROBE_MEM ||
-			    BPF_MODE(insn->code) == BPF_PROBE_MEMSX) {
+			if (probe_mem) {
 				struct exception_table_entry *ex;
 				u8 *_insn = image + proglen + (start_of_ldx - temp);
 				s64 delta;
 
 				/* populate jmp_offset for JMP above */
-				start_of_ldx[-1] = prog - start_of_ldx;
+				if (bounds_check)
+					start_of_ldx[-1] = prog - start_of_ldx;
 
 				if (!bpf_prog->aux->extable)
 					break;
@@ -4893,6 +4901,15 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		addrs[i] = proglen;
 	}
 	ctx.cleanup_addr = proglen;
+	/*
+	 * With SMAP enabled, a PROBE_MEM load of a user address faults (#PF, or
+	 * #GP with LASS) and the fault handler resolves the exception table
+	 * entry of the program, as for an unmapped kernel address. That lookup
+	 * only finds programs in the BPF ksym tree, so programs loaded without
+	 * CAP_BPF keep the address range check, as do kernels without SMAP.
+	 */
+	ctx.probe_mem_check = !cpu_feature_enabled(X86_FEATURE_SMAP) ||
+			      !bpf_prog_kallsyms_allowed(prog);
 skip_init_addrs:
 
 	/*
@@ -5235,7 +5252,11 @@ bool bpf_jit_supports_ptr_xchg(void)
 	return true;
 }
 
-/* x86-64 JIT emits its own code to filter user addresses so return 0 here */
+/*
+ * The x86-64 JIT keeps user addresses away from PROBE_MEM loads itself, with
+ * its own range check or by leaving the access to SMAP and the fault handler
+ * (see bpf_int_jit_compile()), so return 0 here.
+ */
 u64 bpf_arch_uaddress_limit(void)
 {
 	return 0;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f9c2bf64643..db55849b7383 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1936,6 +1936,7 @@ struct bpf_prog_aux {
 	enum bpf_attach_type saved_dst_attach_type;
 	bool verifier_zext; /* Zero extensions has been inserted by verifier. */
 	bool dev_bound; /* Program is bound to the netdev. */
+	bool bpf_capable; /* Program was loaded with CAP_BPF. */
 	bool offload_requested; /* Program is bound and offloaded to the netdev. */
 	bool attach_btf_trace; /* true if attaching to BTF-enabled raw tp */
 	bool attach_tracing_prog; /* true if tracing another tracing program */
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 06f128632d5c..40df54efb817 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1686,6 +1686,7 @@ int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		    char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
+bool bpf_prog_kallsyms_allowed(const struct bpf_prog *fp);
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
 void bpf_prog_kallsyms_del(struct bpf_prog *fp);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..f515c46a01ca 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -953,10 +953,22 @@ static bool bpf_prog_kallsyms_candidate(const struct bpf_prog *fp)
 	return fp->jited && !bpf_prog_was_classic(fp);
 }
 
+/*
+ * Programs loaded without CAP_BPF are kept out of the BPF ksym tree, so
+ * search_bpf_extables() does not find their exception tables. A JIT that
+ * relies on the exception table to recover from a faulting PROBE_MEM load needs
+ * this answer at JIT time, before bpf_prog_kallsyms_add() runs. Both get the
+ * answer that bpf_prog_load() recorded, so they cannot disagree, and the JIT
+ * makes no capability check of its own.
+ */
+bool bpf_prog_kallsyms_allowed(const struct bpf_prog *fp)
+{
+	return fp->aux->main_prog_aux->bpf_capable;
+}
+
 void bpf_prog_kallsyms_add(struct bpf_prog *fp)
 {
-	if (!bpf_prog_kallsyms_candidate(fp) ||
-	    !bpf_token_capable(fp->aux->token, CAP_BPF))
+	if (!bpf_prog_kallsyms_candidate(fp) || !bpf_prog_kallsyms_allowed(fp))
 		return;
 
 	bpf_prog_ksym_set_addr(fp);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 198438b95849..539ac76a28cb 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3104,6 +3104,7 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	/* move token into prog->aux, reuse taken refcnt */
 	prog->aux->token = token;
 	token = NULL;
+	prog->aux->bpf_capable = bpf_cap;
 
 	prog->aux->user = get_current_user();
 	prog->len = attr->insn_cnt;
diff --git a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
index 2d48abed9ad9..da8e6e958b9c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
@@ -569,8 +569,7 @@ int flex_array_far_load(void *ctx)
 
 /* The join has the offsets from the start of the array to 1 << 40. */
 SEC("tp_btf/exit_mmap")
-__success __arch_x86_64
-__jited("	leaq	0xa00000(%rbx), %r11")
+__success
 __naked void flex_array_far_join(void)
 {
 	asm volatile ("						\
-- 
2.53.1-Meta

