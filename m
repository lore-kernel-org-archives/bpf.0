Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100183;
	b=xHXthNflXFtCWNAew6T1simI9OQgKQIRQ3uSUN6sJGoApe5EWQesYYBijnVekgxHs78X
	 8HnlhdL2FFo5lOrRLjbDP7ebhYwm4LbAihbnYPeTJ2DYAbkPPwUp35pjMCUSnnTgVzDEw
	 8X4SIr3rNkx7M+cyol3Oocddexn450jGqeTcypPH8S9uC3iTyRzna04YQJKz01C4OYeg8
	 AY8+AYNcK2u2TU6X4ixjOIJ0p+cy5hYUYoezNwrybHzvYm0qaFdwKUEzuxJmnWtE3E66g
	 GOxe5YnhYRRlqLN97lUlSW/+ybIduSB5L6493uiEvZ+fcK4PJ2sk8ehn5vdzNZh96eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=vot98sOO9Y3SndwXKYxIEtVLAPygcQQMWOjPeDcLZvk=;
	b=LntwOrnGAaI8dK3zLAu4TvdRra4t2eItlwoo2BVPRMwh4xkb6gCBlkuBnPAgcq5I3W2Z
	 nPH/IvxNsD807rS14PiLgUXadhKUyL0EQLfL4NtxQ1XtkXl6mg2W+FdzmXBytQWhkzxEV
	 qcqWdKAj/aRJpZz4vn8GIrQExGW0/PjFO99kvotLagN8YDaiaLN+OFjgIzAkKUBrNBPOq
	 g1XzQw7IrXomZhC3Lqmdfh/qrgTegeGj9ntRuiPu0rY44Zjih7+6UZ2FtYMIlPb9ora2n
	 //+0+ri8/HLDfQEhLlaTfTtHSZEkRpsDIJlzBJnDgd7tqmmq/ZzcRqP5N/UTmWrc7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rulNX4Vx;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE341606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE341606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rulNX4Vx
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so726715eaf.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100182; x=1796704982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vot98sOO9Y3SndwXKYxIEtVLAPygcQQMWOjPeDcLZvk=;
        b=rulNX4Vx8lOlxboV6BR/HJnVqq8pSwJ+0kyT9Ra9A532BDXu/ThfSq+2oxL8hGsk9X
         nlWHTeN3/8lPei6R3AwR0ppMfdFDPGpAiccVcLSszSNVTxrapyq/g9s4PMMgPdn6YbUA
         cIY6/NEe2AUcc0JTXqGGghuU9PhYg94dT6u62y//bKtynEcGOqMtU+1J5hJBL63GisEg
         aoBW+UN0OKWs8dhWfI4zw2N30DURZs35Y52yOSi8CiipmwSEee43FN5mswqGlKibGCe4
         NulEKFlChMPXo4VU+kRDfmdR90DaOgLNvKwp9PEGVWVLWbYsWwOYINt2cG2JY7AKVien
         wJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100182; x=1796704982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vot98sOO9Y3SndwXKYxIEtVLAPygcQQMWOjPeDcLZvk=;
        b=Tyg6CtDbc3YpI2t2I54Wg+jLhTE2U+6qsCdQyLSYrljgkMWDqPgASgUgP0spjUWbIN
         XQ7F078R4UPho01/QDOTMo8Ce7/rTFp2+5T3+Qehpkd+93dx2+CJ4fio5YfzH8yL9chO
         H9RbgV/Fka1MOX24RuSGgsIhp8nUd2O5cPrv9e7+lN26nvBwvZTVdPhJNJlipeEXri5z
         40mqu+20lUaQX9uys4oRrp1LXGupcTHKCb1VPveZDh+DeAs1XsPe4POZrpwrUr5J8Wua
         TpphJubLKQdGoO3gkB/C5BV4YAs80xi7F/5UV4IokUojnRxctzGgnCbIcGNpRFGU1iOZ
         KN7Q==
X-Gm-Message-State: APuU4Z81i8vpONf8Egnr6DBY6TZeXLChqs/mwcXYD8SAaeP034b9kZ+Z
	uCf9TBoZpCYyswbJMhOnOfYBsvw1/TiC9/d75YISuiEj5cHy9uk9zXM0gZKBXSjEEsw=
X-Gm-Gg: AZFdTZexCHehLCqStdsYT6bk106fQ0ny3JSNavgNWWiTVSl2ercObhTjAUmi5OttH7Q
	3xJH1RroSRxCn3ne8eaNX9KZ5vSNeZmqG6+tt1y6C3KRkDHy5QHc6TtUxxzAj7wh8kHvd1kcZqm
	zt0Aop79ur75d2p3X1iXEXOdqoPKmiqGbFSAWLMNOhWvxYESCWtSTierXZj8m8mLtVp1ad5KApT
	eKlUFTy1IGtFT19JQAR8fc14/qclaLpRwXHlt6BhE3TSemohlhgOkcTdc9EcYKg88lZpuoZsbpU
	70R0Wu72QcT9Ejs5M/BjrxWQw+OiwJpgo9tUwdziMRhO4ELGuX9PvK2g3racPj8wrC7qXDjEBWC
	rVn+SKUyxZT/VpaBz2RcZAmFGlwsb2wvt9U2YDzD9HRyWPTiJHQczk7jkFiVl0fV2A1hX/nHKZW
	aFuyfayGeI7vu8fUbNv4PIWDI91AdlE/nmN1Lhn/fsqM3gmHyuGiVMCaL/LXpCihvmq6nQQZlKa
	nhxVtpiez+Vu5SS87DXNUnI5sufSmXIr6boTZJVU/6djr4qkdv7qOXF+G2glOsv/m9wcqsigFlq
	UztDfty1B5ujParxKt6eAlFHgPNTXkF1KlEOvNNABNxj7CHiIjUNk3oPKLipMdH0LbNoMW68oW8
	7TZrOcBdIt6GduALBYcoKKKFzaWiojzomH3jc
X-Received: by 2002:a05:6820:7403:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71b395c57abmr27274758eaf.73.1796100181928;
        Mon, 30 Nov 2026 20:43:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4b::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86392f8d28dsm9452190a34.12.2026.11.30.20.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:00 -0800 (PST)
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
Subject: [PATCH bpf-next v1 58/73] bpf: Check that a helper whose callback may unwind has an unwind label
Date: Tue,  1 Dec 2026 05:39:25 +0100
Message-ID: <2907dc24ce96eb35a94b4d43a2b89928b3284905.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9835; h=from:subject:message-id; bh=RLCEt8S5D+MmhN4NtcAR4JZNy2GqjGZU0APyKfqCLLc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb9GqVM//9csei10W8J15pqTM/MeardLqqd9KJTLyv807 EN7eUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIlc6mT4H2LyrHy5ldjWuBUVH8OOmS z10nzoqNpgcn33p7a/f3rfLmBkeH/z+d6Ks86ceQK3blgtjlO5Khufb6yU7SsSecJd9dgvJgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the verifier knows which helpers and kfuncs have an unwind
label from two lists that are kept by hand, helper_has_cb_pad() and
kfunc_has_cb_pad(), and it takes every map_for_each_callback() op to have
one. Nothing checks the lists against the functions.

A function that is in a list and has no unwind label is not noticed at
run time. unwind_exit or cancel_exit of its callback looks up a return
address in the text of the kernel and finds no exception table entry.
That is no error for the lookup, because a frame that the kernel called,
such as an async callback, has no entry either. So the callback returns
to its helper as if it had not unwound, the program continues, and
nothing warns.

Check when a program is loaded. Where the lists say that a call has an
unwind label, check_cb_pad() looks for an exception table entry of
bpf_call_cb() in the function that is called: the helper, the kfunc, and
for bpf_for_each_map_elem() also the op of the map. If there is none, the
load fails with a verifier bug. If bpf_find_vma() lost its label, the
message would be:

  verifier bug: bpf_find_vma has no landing pad for its callback

The message says "landing pad" where it means the unwind label.

func_has_cb_pad() finds the entry with what a JIT has already. It walks
the exception table of the kernel, or of the module that has the
function, and asks bpf_unwind_target() about every entry whose key is
inside the function. The lookup returns another address only for an entry
of bpf_call_cb().

The lists are trusted without a check in two cases:

 - Without kallsyms, because the size of a function is not known.
 - In a kernel whose JIT does not unwind, where no callback unwinds.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 13 +++---
 arch/x86/net/bpf_jit_comp.c   | 13 +++---
 include/linux/bpf_verifier.h  |  3 ++
 kernel/bpf/verifier.c         | 77 +++++++++++++++++++++++++++++++++--
 4 files changed, 88 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 18ec626762f6..c41e649c735f 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1807,13 +1807,12 @@ static u64 unwind_target(u64 ret_addr, int key)
 		return (unsigned long)&e->fixup + e->fixup +
 		       (key == CANCEL_EXKEY ? BPF_CB_CANCEL_OFF : BPF_CB_PAD_OFF);
 	/*
-	 * No pad. That is how it ends when the kernel called an async callback
-	 * or the main prog of an extension: it's exit. A call in a prog of what
-	 * can unwind has unwind_goto behind it, which is an entry also when the
-	 * pad is the next insn, and cancel_goto behind a call of what has
-	 * cancel_exit. So a return address in a prog without an entry is an
-	 * unwind_exit or a cancel_exit that gets lost: the verifier sent it to
-	 * a pad.
+	 * No entry: the kernel called the frame, as it calls an async callback
+	 * or the main prog of an extension, and the frame returns like exit.
+	 * In a prog, unwind_goto or cancel_goto follows every call whose callee
+	 * can leave this way, so a return address in a prog is a bug here. A
+	 * helper without an unwind label would not show: the verifier checks
+	 * for that at load time, see check_cb_pad().
 	 */
 	scoped_guard(rcu)
 		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 1c7bc301784f..fc57ab6a238c 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2440,13 +2440,12 @@ static u64 unwind_target(u64 ret_addr, int key)
 		return (unsigned long)&e->fixup + e->fixup +
 		       (key == CANCEL_EXKEY ? BPF_CB_CANCEL_OFF : BPF_CB_PAD_OFF);
 	/*
-	 * No pad. That is how it ends when the kernel called an async callback
-	 * or the main prog of an extension: it's exit. A call in a prog of what
-	 * can unwind has unwind_goto behind it, which is an entry also when the
-	 * pad is the next insn, and cancel_goto behind a call of what has
-	 * cancel_exit. So a return address in a prog without an entry is an
-	 * unwind_exit or a cancel_exit that gets lost: the verifier sent it to
-	 * a pad.
+	 * No entry: the kernel called the frame, as it calls an async callback
+	 * or the main prog of an extension, and the frame returns like exit.
+	 * In a prog, unwind_goto or cancel_goto follows every call whose callee
+	 * can leave this way, so a return address in a prog is a bug here. A
+	 * helper without an unwind label would not show: the verifier checks
+	 * for that at load time, see check_cb_pad().
 	 */
 	scoped_guard(rcu)
 		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index c500504cbfe1..6efe11f458b7 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1902,6 +1902,9 @@ struct bpf_verifier_env {
 	bool run_over_budget;		/* in one of its functions, see find_failing_path() */
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
+	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
+	unsigned long cb_pads[8];
+	u8 cb_pad_cnt;
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
 	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
 	bool pad_releases;		/* see release_frame_resources() */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3cade295dd8d..76ba16991a24 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11807,6 +11807,64 @@ static bool insn_has_cb_pad(const struct bpf_insn *insn)
 		(bpf_pseudo_kfunc_call(insn) && kfunc_has_cb_pad(insn->imm)));
 }
 
+extern struct exception_table_entry __start___ex_table[];
+extern struct exception_table_entry __stop___ex_table[];
+
+/*
+ * Does the function at @addr call a callback with bpf_call_cb()? Such a call has an exception
+ * table entry whose key is its return address.
+ */
+static bool func_has_cb_pad(unsigned long addr)
+{
+#ifdef ARCH_HAS_RELATIVE_EXTABLE
+	const struct exception_table_entry *e = __start___ex_table, *end = __stop___ex_table;
+	unsigned long size, off, key;
+	struct module *mod;
+
+	/* Only a JIT that unwinds can recognize such an entry. Without one, trust the lists. */
+	if (!bpf_jit_supports_unwind())
+		return true;
+	/* Without kallsyms the size of the function is not known, and the lists are trusted. */
+	if (!kallsyms_lookup_size_offset(addr, &size, &off))
+		return true;
+	addr -= off;
+	guard(rcu)();
+	mod = __module_address(addr);
+	if (mod) {
+		e = mod->extable;
+		end = e + mod->num_exentries;
+	}
+	for (; e < end; e++) {
+		key = (unsigned long)&e->insn + e->insn;
+		/* bpf_unwind_target() returns the key itself for an entry of any other kind */
+		if (key > addr && key - addr <= size && bpf_unwind_target(key) != key)
+			return true;
+	}
+#endif
+	return false;
+}
+
+/*
+ * The lists above say that the function @name at @addr has an unwind label. They are kept by hand,
+ * so check it. If a listed function had no label, unwind_exit or cancel_exit of its callback would
+ * find no exception table entry and return to the function like exit, and nothing would warn.
+ * Each function is checked once per load.
+ */
+static int check_cb_pad(struct bpf_verifier_env *env, unsigned long addr, const char *name)
+{
+	int i;
+
+	for (i = 0; i < env->cb_pad_cnt; i++)
+		if (env->cb_pads[i] == addr)
+			return 0;
+	if (verifier_bug_if(!func_has_cb_pad(addr), env,
+			    "%s has no landing pad for its callback", name))
+		return -EFAULT;
+	if (env->cb_pad_cnt < ARRAY_SIZE(env->cb_pads))
+		env->cb_pads[env->cb_pad_cnt++] = addr;
+	return 0;
+}
+
 /*
  * A helper or a kfunc is a C frame between its callback and the BPF code that called it. When the
  * callback unwinds, a helper with an unwind label releases what it holds and leaves to the
@@ -13628,6 +13686,12 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 	if (err)
 		return err;
 
+	if (insn_has_cb_pad(insn)) {
+		err = check_cb_pad(env, (unsigned long)fn->func, func_id_name(func_id));
+		if (err)
+			return err;
+	}
+
 	if (meta.release_regno) {
 		struct bpf_reg_state *reg = &regs[meta.release_regno];
 		bool convert_rcu = (func_id == BPF_FUNC_kptr_xchg) && in_rcu_cs(env) &&
@@ -13654,8 +13718,12 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 		}
 		break;
 	case BPF_FUNC_for_each_map_elem:
-		err = push_callback_call(env, insn, insn_idx, meta.subprogno,
-					 set_map_elem_callback_state);
+		/* The helper calls the op of the map, which calls the callback: check the op. */
+		err = BPF_HAS_CB_PADS ?
+		      check_cb_pad(env, (unsigned long)meta.map.ptr->ops->map_for_each_callback,
+				   "map_for_each_callback()") : 0;
+		err = err ?: push_callback_call(env, insn, insn_idx, meta.subprogno,
+						set_map_elem_callback_state);
 		break;
 	case BPF_FUNC_timer_set_callback:
 		err = push_callback_call(env, insn, insn_idx, meta.subprogno,
@@ -16538,8 +16606,9 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			if (err)
 				return err;
 		}
-		err = push_callback_call(env, insn, insn_idx, meta.subprogno,
-					 set_rbtree_add_callback_state);
+		err = insn_has_cb_pad(insn) ? check_cb_pad(env, desc->addr, func_name) : 0;
+		err = err ?: push_callback_call(env, insn, insn_idx, meta.subprogno,
+						set_rbtree_add_callback_state);
 		if (err) {
 			verbose(env, "kfunc %s#%d failed callback verification\n",
 				func_name, meta.func_id);
-- 
2.53.1-Meta

