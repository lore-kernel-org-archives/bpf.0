Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201156;
	b=4s9m5d14w2hhWqK4Gucc7zwf3xg5gIojb9DfAEBtF1prRDeEOYn5iqV2Op30aOzxd83V
	 5aA0UWhAqK5VuRWt9ZkKjAmtKwuDv1CbBrJKiCLDDTZdi3sY/Z0Lm/mfqqOX2Azwe7XUf
	 DRFjTAty8oItSeddRf4oB9+T0n9WI2bEuYhGxBUp8IEQ1G+/ZXSlJWXaCw2lF+fwuOBG/
	 0kAUwBQ/c7rPr+2XYvVtKftYLHEgSN5/++mdZJoBwZ1CKPcyt8t6DX/m0UhKR9dkR++ir
	 PAb26kC4qaJRpZYF3331IWsJgKKBjfV+PT62HmUzaZdc0+s1vKHmlwGgv2qzTNBRdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j01hk7hn6lZ/ekARFmwAWcWm+FLY2AfUpaw1ngVbiZM=;
	b=uO5paTmdZoFRW1N0rrcwY9bE+x5y/hHVGMPzyMc/V8w0jtRyZuERETY5uKoApNPkPK4G
	 owPtUU5YHZ9YZxo2rOxv4kBaAmdxiXOHvfyEKnhgY1SGSxO4/TlrUsonIMHQ6zAfdq7iS
	 8kfNRSnbZvShVViallEoBWG8oZ+2vSNnjygVBFEsXKk0Ail+/rn/wLaLgRyXD7DFwTQ2V
	 ooTBf0HpHUj9NzUwCnD00HVboeU7Gc38T6nOEr83Xt2QkzwacCbM6nI1f+u8pBzahCAqe
	 vX+WbBtz1klzwWwSU5zU9B8yDNXtJRRdGcG26TO6uEip1eBP2m+M5PIa5LtqehCgeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSgiFLqX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1E5606A329
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSgiFLqX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1187410a91.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201155; x=1797805955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j01hk7hn6lZ/ekARFmwAWcWm+FLY2AfUpaw1ngVbiZM=;
        b=eSgiFLqXbmXchPv/Fnho04Z6nR8gzGUM5eyyHlpt5ERFqLKe6A9Nkc3j5MHS8e3qaR
         lXWyOuPm26MrHlBecjGmGCQEeIuBcXRudb9cYZb79JdTjIy66oBBw9uX/3vgxMw8PG1k
         XmBKFOQmmJX2i8HurkOXV4AhLuzqrs0I/3/SkS8Z+cKNUxw23UqFZ7vrg0K7XX1l/fUh
         cInW2BgR1S6v3KSJ6044Vg521u522Lamk1OdTpsYaVnjCehanmtIX67dszl++rwJCIm8
         D2FD4/U6/QfKcocZD9KWHqGdg8ISka3Fexv/5OjdWQXaUgTMGNlcJWzJOy7rg+N/mvVJ
         O3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201155; x=1797805955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j01hk7hn6lZ/ekARFmwAWcWm+FLY2AfUpaw1ngVbiZM=;
        b=wPuQ/OyMIo42fMsowI55JrYpsnG715VaDSNFLPlHF1QJ73mofdJo6bxsFi4dkx7DLa
         rv4AP+h2oe/OuHZe/+XVNg0/f27uwAHV8u9Jek7TS7LBBt+/MMOSaBgktjkKxZhy4XPP
         6+qz6Kau/ME5VuuvOWhZ2LpF3oaQQoJCAwhAgaiHeBsOdPEhKoOP0LehW7e3Rqb5FKjP
         6k2lI3ULsjI5hocQQ6+940ajkCEbqooxtL/wP0X9bE7xlvkq90vljmx1Bf48kU6qcYM/
         s+jZr16iPnUAiakfFTYztr/FIXxU2eU7eibg0Fb5mNUULrmTY21LyXMN35WuYk6ukskp
         ckgA==
X-Gm-Message-State: AB4q+uHHbpNdLWZPZUFHvS3GDriGnYzLW0FqlC7tw/Tt13Viw3JsifTt
	iAT8wr5R50wLz2b9auzzhdpcsuaOxjI6i8XrFPY2Ov251wQ9kzaDIyJkuGaVxQ==
X-Gm-Gg: AZFdTZewuzrWl6SsyzbBn/rTONqB6WZletp4x70d0J6Uuqse8LOE5VW31r87PzE4ItM
	bzXP9vmlYi6EzRufTMAZSM8IPJNv2EbpUw5BVLPVXX9Xtg7H2de3nZw2qgu2UrZGpQE7nRvrLAu
	gTnGHcQPtCzhPQFlFkx4ESTGxYcc0vdvv/+09TbJBVI5O41Qr6hgBAoVFddZ2nxQ3mGh9Y+mqBA
	Az8sp/ENIW/cLnCa3EIG25Ej5WUJAq3vds7yKabjFNcHRc9yEQwuIcU8EsONJe7TDzGCdBR5pRM
	Fp5oznKdQ5xAaRWBfRX0mPckskNAhFXXFJtcAJe00sPdqh1357D5r4/3eTeWEUqCU99Y6YtuktT
	ns86xqziQL1aI3IV5Dw+ziTO7J7SH7CM8nVQ89wl58RLCuRfJN9rmeP02NFi6r8ztnkfA8Tn3GE
	zswbWlI5N9jhBiamZEBlRhBxOg/riFMjuNh6zKQGMCEkZgn+EWJqvhNs3dt4c9+jufjoTKcDF68
	T8JfmMchqtJdqHGa79IpJR0yachMV0dJq1QIziwgHG6Gl+g9G2xkzj4Y/+L+9TtCtnhpXmtNOC8
	eRFtVwuuMXFpj2NOmC66ZsAYVsPNqbf7vdv2FdA8ji2IGbx5g+0ZkqQ9guZCK2UMTdgiF9fgagM
	flCbFRBc93ps+HldarD6Aybr8HGBxLyU/Kz173qEWLXkbcuTjUV9uH3amhLq1weA8uNf0eT11Pz
	I=
X-Received: by 2002:a17:90b:4ecc:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b8e9fe2409mr3166515a91.23.1797201154352;
        Sun, 13 Dec 2026 14:32:34 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm13420614a91.6.2026.12.13.14.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:33 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 10/22] resolve_btfids: Check indirect call sites
Date: Sun, 13 Dec 2026 22:31:14 +0000
Message-ID: <20261213223126.3689016-11-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

A caller can also ignore the result of an indirect call. If a program
skips ext4_sync_fs(), sync() returns but does not commit the journal.

Use the BTF types of the caller's parameters to find the callees:

  sync_fs_one_sb(struct super_block *sb, ...)
    sb->s_op->sync_fs(sb, wait);     <- ignores the result
       |
       |  BTF gives the prototype and the offset of ->sync_fs
       v
  tables that have a function with this prototype at this offset
       |
       v
  ext4_sync_fs(), ...                <- untag

The kernel can copy a table into a larger struct, so try two offsets:

  dev->ops = foo_ops;
  dev->ops.fn();       <- the offset of fn in *dev, and in ops

Compare only the prototypes in these cases:

 - The tables have this prototype at only one offset.
 - A function is not in a table and has no direct caller. The kernel can
   set it as a callback at run time.

The match is not exact, so it can untag a function that the call never
reaches. For a callback in a module, the scan sees only the calls in that
module.

This removes 483 of 17760 tags on x86-64 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret.c       |   2 +-
 tools/bpf/resolve_btfids/fmodret_calls.c | 186 ++++++++++++++++++++++-
 tools/bpf/resolve_btfids/fmodret_scan.c  |  13 +-
 tools/bpf/resolve_btfids/fmodret_scan.h  |   7 +-
 tools/bpf/resolve_btfids/image.c         |   3 +-
 tools/bpf/resolve_btfids/text_insn.h     |   4 +-
 tools/bpf/resolve_btfids/text_mc_arm64.c |   1 +
 tools/bpf/resolve_btfids/text_mc_x86.c   |   9 ++
 8 files changed, 216 insertions(+), 9 deletions(-)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index ed50f160858b..5220ba944690 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -350,7 +350,7 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 	if (err)
 		goto out;
 	err = -EINVAL;
-	scan = scan_open(&img);
+	scan = scan_open(&img, btf);
 	if (!scan)
 		goto out;
 	set_protos(scan, &img, btf);
diff --git a/tools/bpf/resolve_btfids/fmodret_calls.c b/tools/bpf/resolve_btfids/fmodret_calls.c
index 109f745383d4..cd21cf37a3f0 100644
--- a/tools/bpf/resolve_btfids/fmodret_calls.c
+++ b/tools/bpf/resolve_btfids/fmodret_calls.c
@@ -24,6 +24,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 
+#include <linux/hashtable.h>
 #include <linux/kernel.h>
 
 #include "fmodret_scan.h"
@@ -32,6 +33,7 @@
 
 struct call_site {
 	struct func *callee;
+	u64 proto_hash, fptr_mask;	/* of an indirect call, see struct func */
 	struct text_retval_use retval;
 };
 
@@ -57,13 +59,140 @@ static const int status_errnos[] = {
 	117,	/* EUCLEAN */
 };
 
+/* Possible targets of indirect calls, keyed by proto_hash */
+static DEFINE_HASHTABLE(callbacks, 12);
+
+/* A hash of type ID without typedefs and top-level qualifiers: u8 * is the same as uint8_t * */
+static u64 hash_type(const struct btf *btf, u32 id)
+{
+	const struct btf_type *t = btf__type_by_id(btf, id);
+	u64 kinds = 0;
+
+	while (btf_is_ptr(t) || btf_is_mod(t) || btf_is_typedef(t)) {
+		if (btf_is_ptr(t) || (kinds && btf_is_mod(t)))
+			kinds = kinds * NR_BTF_KINDS + btf_kind(t);
+		id = t->type;
+		t = btf__type_by_id(btf, id);
+	}
+	return kinds << 32 | id;
+}
+
+/* A hash of the types in PROTO. Its id would depend on the names of the parameters too */
+static u64 hash_proto(const struct btf *btf, const struct btf_type *proto)
+{
+	u64 hash = hash_type(btf, proto->type);
+	unsigned int i;
+
+	for (i = 0; i < btf_vlen(proto); i++)
+		hash = hash * GOLDEN_RATIO_64 + hash_type(btf, btf_params(proto)[i].type);
+	return hash;
+}
+
+/* Return type ID without modifiers and typedefs, or NULL if it is void */
+static const struct btf_type *resolve_type(const struct btf *btf, u32 id)
+{
+	int type = btf__resolve_type(btf, id);
+
+	return type < 0 ? NULL : btf__type_by_id(btf, type);
+}
+
+/*
+ * Return the type which the pointer at OFF in a T points to, or NULL. Set INNER_OFF to
+ * its offset in the innermost named struct, if there is one.
+ */
+static const struct btf_type *pointee_type(const struct btf *btf, const struct btf_type *t, u32 off,
+					   u32 *inner_off)
+{
+	unsigned int i;
+
+	if (t && btf_is_struct(t) && t->name_off)
+		*inner_off = off;
+	for (i = 0; t && btf_is_composite(t) && i < btf_vlen(t); i++) {
+		u32 type = btf_members(t)[i].type;
+		u32 rel_off = off - btf_member_bit_offset(t, i) / 8;
+
+		if (rel_off < btf__resolve_size(btf, type))
+			return pointee_type(btf, resolve_type(btf, type), rel_off, inner_off);
+	}
+	return t && btf_is_ptr(t) ? resolve_type(btf, t->type) : NULL;
+}
+
+/* Return an instruction before I from which the code goes to I */
+static u32 prev_insn(const struct text_flow *flow, u32 i)
+{
+	u32 n;
+
+	/* An unknown instruction may not fall through: the ud2 of BUG(), the int3 behind a ret */
+	for (n = i; n--; )
+		if (flow->insns[n].target == i ||
+		    (text_flow_fallthrough(flow, n) == i && flow->insns[n].defs != TEXT_ALL_REGS))
+			return n;
+	/* Take it for the body of a loop, behind the jump to its test */
+	return i - 1;
+}
+
+/*
+ * Return the type which the register with the mask REG points into before instruction
+ * I of F, and add to OFF how far. If REG is 0 it is about the pointer which I loads.
+ * Follow one path back to a parameter, as in dev->ops->stop, and set FPTR_MASK to that
+ * of the last load. Behind a global, a spill or container_of() the result is NULL.
+ */
+static const struct btf_type *backtrack_reg_type(const struct scan *s, const struct func *f,
+						 u32 i, u32 reg, u32 *off, u64 *fptr_mask)
+{
+	const struct text_insn *insn = &s->flow.insns[i];
+	u32 inner_off;
+
+	while (reg && i && insn->addr != f->addr) {
+		i = prev_insn(&s->flow, i);
+		insn = &s->flow.insns[i];
+		if (!(text_flow_defs(&s->flow, insn) & reg))
+			continue;
+		reg = insn->kind == TEXT_MOV ? BIT(insn->src) : insn->load ? 0 : insn->base;
+		if (reg)
+			*off += insn->off;
+	}
+	if (!reg && insn->base) {
+		u32 load_off = insn->off;
+		const struct btf_type *t;
+
+		t = backtrack_reg_type(s, f, i, insn->base, &load_off, fptr_mask);
+		inner_off = load_off;
+		t = pointee_type(s->btf, t, load_off, &inner_off);
+		/* An embedded struct is a part of a table, or a copy of one */
+		*fptr_mask = FPTR_BIT(load_off) | FPTR_BIT(inner_off);
+		return t;
+	}
+	if (insn->addr != f->addr || !(reg & f->pointers))
+		return NULL;
+	for (i = 0; i < btf_vlen(f->proto) && i < s->flow.arch->nr_args; i++) {
+		u32 type = btf_params(f->proto)[i].type;
+
+		/* From here on parameter N is not in register N */
+		if (btf__resolve_size(s->btf, type) > 8)
+			break;
+		if (reg == BIT(s->flow.arch->args[i]))
+			return pointee_type(s->btf, resolve_type(s->btf, type), 0, &inner_off);
+	}
+	return NULL;
+}
+
 /* Fill in where instruction I of F goes. Return false unless it calls something with a result */
 static bool find_callee(const struct scan *s, const struct func *f, u32 i, struct call_site *call)
 {
 	const struct text_insn *insn = &s->flow.insns[i];
+	u32 reg = insn->load ? 0 : insn->uses & ~s->flow.arch->stack_pointer, off = 0;
+	const struct btf_type *proto;
 
 	if (insn->kind < TEXT_BRANCH || insn->kind == TEXT_RETURN || insn->target != TEXT_NO_INSN)
 		return false;
+	if (!insn->imm) {
+		proto = backtrack_reg_type(s, f, i, reg, &off, &call->fptr_mask);
+		if (!proto || !btf_is_func_proto(proto) || !proto->type)
+			return false;
+		call->proto_hash = hash_proto(s->btf, proto);
+		return true;
+	}
 	call->callee = scan_func_at(s, insn->imm);
 	return call->callee && !returns_void(call->callee);
 }
@@ -100,11 +229,13 @@ static void remove_errnos(const struct prune_ctx *ctx, struct func *f)
 		if (ctx->verbose)
 			fprintf(stderr, "fmodret-prune: %s %d %s %s %s\n", f->sym->name,
 				(s32)f->values[i], ctx->caller->sym->name, ctx->reason,
-				ctx->call->callee->sym->name);
+				ctx->call->callee ? ctx->call->callee->sym->name : "(indirect)");
 		f->values[i] = f->values[--f->nr_values];
 	}
 }
 
+static void prune_call_targets(const struct prune_ctx *ctx, const struct call_site *call);
+
 /* Prune the errors of F, which CALL goes to, and those which F returns for its callees */
 static void prune_callee(const struct prune_ctx *ctx, const struct call_site *call, struct func *f)
 {
@@ -122,7 +253,53 @@ static void prune_callee(const struct prune_ctx *ctx, const struct call_site *ca
 	remove_errnos(ctx, f);
 	for (i = 0; i < f->nr_calls; i++)
 		if (f->calls[i].retval.returned)
-			prune_callee(ctx, &f->calls[i], f->calls[i].callee);
+			prune_call_targets(ctx, &f->calls[i]);
+}
+
+/*
+ * The targets of an indirect call are the callbacks with its prototype and table offset.
+ * The prototype alone may match if the callback is in no table, or if the tables have that
+ * prototype at one offset only. Such a match is inexact and is not pruned recursively.
+ * An errno compare is ignored for indirect calls.
+ */
+static void prune_call_targets(const struct prune_ctx *ctx, const struct call_site *call)
+{
+	u64 mask = 0;
+	struct func *f;
+
+	if (call->callee)
+		prune_callee(ctx, call, call->callee);
+	if (call->callee || ctx->error != ALL_ERRNOS)
+		return;
+	hash_for_each_possible(callbacks, f, node, call->proto_hash)
+		if (f->proto_hash == call->proto_hash)
+			mask |= f->fptr_mask;
+	hash_for_each_possible(callbacks, f, node, call->proto_hash) {
+		if (f->proto_hash != call->proto_hash)
+			continue;
+		if (f->fptr_mask & call->fptr_mask)
+			prune_callee(ctx, call, f);
+		else if (!f->fptr_mask || (call == ctx->call && !(mask & (mask - 1))))
+			remove_errnos(ctx, f);
+	}
+}
+
+/* A callback is in a table. Or it has no direct caller, and parameters to know it by */
+static void find_callbacks(const struct scan *s)
+{
+	struct func *f;
+	u32 i;
+
+	for_each_func(s, f)
+		for (i = 0; i < f->nr_calls; i++)
+			if (f->calls[i].callee)
+				f->calls[i].callee->has_direct_caller = true;
+	for_each_func(s, f) {
+		if (!f->proto || (!f->fptr_mask && (f->has_direct_caller || !btf_vlen(f->proto))))
+			continue;
+		f->proto_hash = hash_proto(s->btf, f->proto);
+		hash_add(callbacks, &f->node, f->proto_hash);
+	}
 }
 
 static void check_call_site(const struct func *caller, const struct call_site *call, bool verbose)
@@ -135,12 +312,12 @@ static void check_call_site(const struct func *caller, const struct call_site *c
 	else if (call->retval.trap_or_retry)
 		ctx.reason = "trap_or_retry";
 	if (ctx.reason)
-		prune_callee(&ctx, call, call->callee);
+		prune_call_targets(&ctx, call);
 	ctx.reason = "errno_compared";
 	for (i = 0; i < ARRAY_SIZE(status_errnos); i++) {
 		ctx.error = status_errnos[i];
 		if (test_bit(ctx.error, call->retval.cmp_errnos))
-			prune_callee(&ctx, call, call->callee);
+			prune_call_targets(&ctx, call);
 	}
 }
 
@@ -149,6 +326,7 @@ void prune_errnos(const struct scan *s, bool verbose)
 	const struct func *f;
 	u32 i;
 
+	find_callbacks(s);
 	for_each_func(s, f)
 		for (i = 0; i < f->nr_calls; i++)
 			check_call_site(f, &f->calls[i], verbose);
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_btfids/fmodret_scan.c
index 470102f427a2..7dccd2312667 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.c
+++ b/tools/bpf/resolve_btfids/fmodret_scan.c
@@ -64,6 +64,7 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 	const unsigned char *code;
 	uint64_t off;
 	size_t avail;
+	u32 r;
 
 	code = image_bytes(s->img, addr, &avail);
 	if (!code || avail < size)
@@ -109,6 +110,12 @@ static int decode(struct scan *s, uint64_t addr, uint64_t size)
 			insn->kind = TEXT_OTHER;
 			insn->nop = true;
 		}
+		for (r = 0; r < TEXT_MAX_REGS && insn->imm; r++) {
+			if (insn->imm == s->indirect_thunks[r]) {
+				insn->imm = 0;
+				insn->uses = BIT(r);
+			}
+		}
 		insn->trap = insn->imm && insn->imm == s->warn_thunk;
 		if (insn->kind != TEXT_CALL)
 			continue;
@@ -341,7 +348,7 @@ int scan_func(struct scan *s, const struct image_func *sym, const int64_t **valu
 	return f->err ?: (int)f->nr_values;
 }
 
-struct scan *scan_open(const struct image *img)
+struct scan *scan_open(const struct image *img, const struct btf *btf)
 {
 	struct scan *s = calloc(1, sizeof(*s));
 	GElf_Ehdr ehdr;
@@ -355,8 +362,12 @@ struct scan *scan_open(const struct image *img)
 		goto err;
 	}
 	s->img = img;
+	s->btf = btf;
 	if (s->flow.arch->return_thunk)
 		s->return_thunk = image_symbol(img, s->flow.arch->return_thunk);
+	for (i = 0; i < TEXT_MAX_REGS; i++)
+		if (s->flow.arch->indirect_thunks[i])
+			s->indirect_thunks[i] = image_symbol(img, s->flow.arch->indirect_thunks[i]);
 	if (s->flow.arch->warn_thunk)
 		s->warn_thunk = image_symbol(img, s->flow.arch->warn_thunk);
 	if (s->flow.arch->entry_hook)
diff --git a/tools/bpf/resolve_btfids/fmodret_scan.h b/tools/bpf/resolve_btfids/fmodret_scan.h
index c7f3bc22c5e8..0d892b94b40a 100644
--- a/tools/bpf/resolve_btfids/fmodret_scan.h
+++ b/tools/bpf/resolve_btfids/fmodret_scan.h
@@ -29,12 +29,17 @@ struct func {
 	struct call_site *calls;
 	u32 nr_calls;
 	DECLARE_BITMAP(pruned, TEXT_NR_ERRNOS);
+	bool has_direct_caller;
+	u64 proto_hash;
+	struct hlist_node node;
 };
 
 /* Each thread works on a copy */
 struct scan {
 	const struct image *img;
+	const struct btf *btf;
 	uint64_t return_thunk;
+	uint64_t indirect_thunks[TEXT_MAX_REGS];
 	uint64_t warn_thunk;
 	uint64_t entry_hook;
 	struct func *funcs;	/* one for each of img->funcs, sorted by address */
@@ -52,7 +57,7 @@ static inline bool returns_void(const struct func *f)
 }
 
 /* Return NULL, after a message, if the code of IMG cannot be read */
-struct scan *scan_open(const struct image *img);
+struct scan *scan_open(const struct image *img, const struct btf *btf);
 void scan_close(struct scan *scan);
 /* Return the function which begins at ADDR, or NULL */
 struct func *scan_func_at(const struct scan *scan, uint64_t addr);
diff --git a/tools/bpf/resolve_btfids/image.c b/tools/bpf/resolve_btfids/image.c
index 8e0b7e7211bf..958fe2939117 100644
--- a/tools/bpf/resolve_btfids/image.c
+++ b/tools/bpf/resolve_btfids/image.c
@@ -26,7 +26,8 @@ uint64_t image_symbol(const struct image *img, const char *name)
 {
 	size_t i;
 
-	for (i = 1; i < img->nr_symbols; i++) {
+	/* The global ones are at the end */
+	for (i = img->nr_symbols; i--; ) {
 		const char *s;
 		GElf_Sym sym;
 
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 2c67ed574703..d498de211fe0 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -72,7 +72,7 @@ struct text_insn {
 	 * A branch which reads a register, like cbz, compares that one with 0.
 	 */
 	u8 cond;
-	/* The address of a common load or store: the mask of a register, and an offset */
+	/* The address of a common load, store or add: the mask of a register, and an offset */
 	u32 base;
 	s32 off;
 	bool store;	/* It writes there */
@@ -94,6 +94,8 @@ struct text_arch {
 	u32 stack_pointer;	/* a mask, 0 if it is not one of the registers */
 	/* A branch to this symbol is a return */
 	const char *return_thunk;
+	/* A call of symbol N, or a branch to it, goes to what register N holds */
+	const char *indirect_thunks[TEXT_MAX_REGS];
 	/* A call of this symbol is a WARN() */
 	const char *warn_thunk;
 	/*
diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve_btfids/text_mc_arm64.c
index a7c772c4a6ca..8ab663bcf21a 100644
--- a/tools/bpf/resolve_btfids/text_mc_arm64.c
+++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
@@ -40,6 +40,7 @@ static const struct mc_pattern arm64_patterns[] = {
 	WX("LDUR", "i", ADDRESS(1, 2, 1)), WX("STUR", "i", ADDRESS(1, 2, 1)),
 	{ "STRBBui", ADDRESS(1, 2, 1) }, { "STRHHui", ADDRESS(1, 2, 2) },
 	{ "STPWi", ADDRESS(2, 3, 4) }, { "STPXi", ADDRESS(2, 3, 8) },
+	{ "ADDXri", ADDRESS(1, 2, 1), .predicates = { IMM(3, 0) } },
 	/* HINT: nop, bti, yield, wfe ... */
 	{ "HINT", TEXT_OTHER }, { "AUTIASP", TEXT_OTHER }, { "PRFMui", TEXT_OTHER },
 	{ "HINT", TEXT_OTHER, .nop = true, .predicates = { IMM(0, 0) } },	/* nop */
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index 208d51ff0db2..dda35df5ca19 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -51,6 +51,8 @@ static const struct mc_pattern x86_patterns[] = {
 	{ "MOV32mr", MEM(0) }, { "MOV64mr", MEM(0) },
 	{ "MOV32mi", MEM(0) }, { "MOV64mi32", MEM(0) },
 	{ "MOV8mr", MEM(0) }, { "MOV16mr", MEM(0) }, { "MOV8mi", MEM(0) }, { "MOV16mi", MEM(0) },
+	{ "CALL64m", MEM(0) }, { "JMP64m", MEM(0) }, { "LEA64r", MEM(1) },
+	{ "ADD64ri8", ADDRESS(1, 2, 1) }, { "ADD64ri32", ADDRESS(1, 2, 1) },
 	{ "LOCK_PREFIX",	TEXT_OTHER },
 	{ "NOOPL",		TEXT_OTHER, .nop = true },
 	{ "NOOPW",		TEXT_OTHER, .nop = true },
@@ -150,6 +152,8 @@ static const struct mc_test x86_tests[] = {
 	{}
 };
 
+#define THUNK(reg)	"__x86_indirect_thunk_" #reg
+
 const struct mc_arch mc_arch = {
 	.arch = {
 		.retval = RAX,
@@ -160,6 +164,11 @@ const struct mc_arch mc_arch = {
 				BIT(R8) | BIT(R9) | BIT(R10) | BIT(R11),
 		.stack_pointer = BIT(RSP),
 		.return_thunk = "__x86_return_thunk",
+		.indirect_thunks = {
+			THUNK(rax), THUNK(rcx), THUNK(rdx), THUNK(rbx), NULL, THUNK(rbp),
+			THUNK(rsi), THUNK(rdi), THUNK(r8), THUNK(r9), THUNK(r10), THUNK(r11),
+			THUNK(r12), THUNK(r13), THUNK(r14), THUNK(r15),
+		},
 		.warn_thunk = "__SCT__WARN_trap",
 		.entry_hook = "__fentry__",
 	},
-- 
2.55.0

