Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527253;
	b=cGRkzceFYNClE5YIn00LeRJq9CRuZpv/91WOfLGIrweSifB+Tqovy60ATZ737kozdCi2
	 7Zb2ukeSAtpb5SbetkjebGl9nxtnub3cApHtejpmwkmnhmFDY1P7FhGCwrHlCnrNsVGzL
	 rBeNB96rXFHMWti7q90syK7PTxr2NtN1SIHQMXbTTumfLfqelk8PuXhitOs80DSLw2HSv
	 i1IRHucVCQp5JT4MdYfSTbeyYBmm6vIjJs3qdQRI5t5FIjVsVj5d3eltTWRBp+NepCXv6
	 cbBiE7jRIW9MWeg/hyUbeLMcjh30dUnzBfkpmXhfJkU2D6tiJHlKqbZEgJ4plt04GVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ii3mU59wpi1qBKY0Lr6fKgKGwqZdiCHH+bSvJS8/uYg=;
	b=kUHxfYgOH5hpckVfe+5dcQCwoAWe4ZGn3cKTpa8cY2xQ2JafSdL7BmhD10AG8Uknk+4Z
	 xkd4wVAVUpKVU7hSV5+/AGGh4GnbvK63N0ucV60DGeRMZ7zFdyOrdQ3r4mDjxKxhN7mp6
	 TVgt6qP/uk8MiQDHJ3x7rKaVNGWk2udXy7xcTABZY6rh4aHO0a1/zMq0A2/L2Ro7uHZRX
	 aOIJsJqkNMHN7AHsaQWNCoGoi+cRB/YpR3yLHp7y1frSKQ7sZrpqR2z1efHryHpRK8XMC
	 EV7spzsRCFmFoAupiLxQD5lVQRwoKKdyk+XmpLmXxjyY0Vkho8fJrv2hZZpC2rNDRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mAZ/eyiL";
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C7F606A331
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C7F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAZ/eyiL
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-55e72101468so6175391cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527252; x=1798132052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ii3mU59wpi1qBKY0Lr6fKgKGwqZdiCHH+bSvJS8/uYg=;
        b=mAZ/eyiLzbR5gh7VqjojQwGVENuTXDgIN9xjrbwo83Zv48t8ns3dq2b3AjROYDgrPG
         QoxHHaXUjyydfEMtFRS7B9fNeGccqF6blW6uKHuowADmxDbiCIqZ9UXjS5bLDtPjBk3S
         KKapEvTNA5/3kbCe7lde/+u9jBZmNaB4uj7L3eHxFKayxdPYT0RQ4TZqjLbcfWdPhDxZ
         hCYSERdLQEMbqp+MDl9ZwDCOKT1a4FRwaDCxn7kUOw1DHDY+2M3q2jHc/W5SK8JLxgwx
         DUPAdW1rk625YHtziuxLQE4uy7qQJpQQ5wIM/i9toUI9j5KccVETJwhvc+xUirLLNHIi
         UmFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527252; x=1798132052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ii3mU59wpi1qBKY0Lr6fKgKGwqZdiCHH+bSvJS8/uYg=;
        b=tQvGrQeNLXmpMPH2VNfYUVDCa52+luAizjGecfJwBsJtmnfvafv70TIzCvIXryigJb
         VKk1SYuwc9lRjv90NY7RFH26mgHH55AabUOCfiJQC8/6Mli7IRRgNuU6HOP0HXJJ06jQ
         MFRnI3vVIj+TFeKb/MJ7772OHXM/u/Yfqo+Wrn7/flYj8pNuebfEDZPnjYeP50mxDci5
         n0Z3B2U9Bd9p4ri7KUcLQJ9MvWD4wIAEKcpvwQvspouzb4dTu96VdwX9gLk8rPp5s3FP
         F1YKBHFsEm1OSxpYbb7KpTxYsVXnA3r+HK2jqPnm6IJDBVbGzTJuOe/6zKD9f7MkYVk0
         2aBA==
X-Gm-Message-State: AB4q+uF6eUEVbAxS7dhHTGNA/q4QfjI+UPJY7+7BkhNruNWMUzLZ0pjG
	5XAoJGHRA/oIqazP1INJXMVakw2kMbdjAATZCsmpNU7O/qNY5TEnKYeaIiRbdXSeE3U=
X-Gm-Gg: AZFdTZdj6eA1H2J9Glb9fcaMQOvdQo52XONPBUz46QVwznDaeFIz5BM2SF3F+/dubdP
	iu/5YuRW3QcZ+nO1fZpOK8++teTjNLBtj3T9XFw1QU+Ig+glWuzAFWgHupczy6CD770sx0z57k9
	yFNBnxvpAE4jLjwiVUo/cy/n+wTtXBjEXrl0rpeuKjma8Aa+rbQXJuvlDv4MM49+maE3eieZc+0
	8ZqLRd2yH5ssRkANV/GAC+ISDQnVUci4suZvFpO9Ihoy/8dBDgEboCcOhiBruT6msiCb2dhgZnM
	55bAfOZ8vDZowbYON5qsKQYKPe15CoNGgwe1zJS0Q1WdHjwp49cd1XTtxVWUsCF9aKKoTI/yQOT
	Zm07hQWMe+pepD2p7EZ1fHNCcfOcclgNJL3RMbzCRhX9ZC2JV/BU9bEOXqq0b+7xxRdO7R5PRSH
	qUPzQY6HHh4BlHDE0J2msgVBEZYBmJ7Tob0mlXMXy8cF6SGiZH+SP15Cs+u4v6MG9ifSPI8ajnL
	sMhQYPkIqqUBsDvORuZ5rc9jGXruvQXJ4oofxX171dt1tZCFYuNX5PapI2w7NxWQA56Fc5K/IRt
	IdfzDwcypqEjZoZsiHUnGsyLqh2CjIf03M7CowaOmv2nNJyCK/QTF8KqlkHgt4oNTsp08+Q8YaB
	Bu8IC0K/7ajGtNjyJgR/u6bOZ0+lPr0RuL9Fpy747quj2fQFbf4fAVf9uwAldlkgzS97uZhCH63
	hIDA==
X-Received: by 2002:ac8:5a0d:0:b0:560:1f8e:14f9 with SMTP id d75a77b69052e-56050ac0369mr43431741cf.44.1797527251456;
        Thu, 17 Dec 2026 09:07:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:6::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603df20f01sm49024841cf.0.2026.12.17.09.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:31 -0800 (PST)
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
Subject: [PATCH bpf-next v1 28/36] bpf: Add the arena_type_cast instruction
Date: Thu, 17 Dec 2026 18:06:30 +0100
Message-ID: <19bb4211f81d9bf428a8ec2494e52e71fcf800ce.1797527076.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=22941; h=from:subject:message-id; bh=F6dw0s2sP9kiHRrfQ28Y4K3bnFUh1wl9y+aFk4s5bb8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTIPhTS97bfhKbmGeJ6o8n7u2VjM/4g485HDQr0dPcKfz sQUdpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisT2BAuTgGYiMs1hv9u8xUZ8gWWap433m+2Zdp5/e VdZVU7GT2nXrFY3KTFuvYtI8MPbtlPDhP/xH2UsV0iHW6+TZgjetIHU8sPbwuWlDaKGTIBAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A program keeps pointers to typed arena objects in memory: as links from
one object to another, in raw arena memory, or as values that user space
writes. When the program loads such a pointer back, the verifier sees a
scalar, which cannot be dereferenced. Add an instruction that turns a
value into a typed arena pointer:

	dst = arena_type_cast(src, imm)

It is BPF_ALU64 | BPF_MOV | BPF_X with BPF_ARENA_TYPE_CAST in off and a
positive type ID of the program's BTF in imm. A program follows a link
like this:

	next = node->next;
	if (!next)
		break;
	node = arena_type_cast(next, struct node);

If imm names a struct with special fields, the cast is lowered to

	dst = base + ((u32)src & ~(slot - 1))

with the base and the slot size of the struct's typed arena. The region
is aligned to its 4 GiB size and the slot size is a power of two, so any
src gives the start of an object of the struct, and dst is a typed arena
pointer to that object, never NULL. The verifier needs to know nothing
about src: a wrong value gives another object of the struct, never other
memory. The rules:

  - src must be a scalar, a raw arena pointer or a typed arena pointer of
    any struct. A pointer to the stack, to a map value or to an object of
    bpf_obj_new() is rejected, so that a program cannot give such memory
    a typed arena type by mistake.
  - NULL is not special: a NULL src gives the first object. A program
    tests a link for NULL before it casts it, as above.
  - A cast of a pointer that is already at the start of an object of the
    same struct costs nothing: it becomes a move, or nothing when dst is
    src.
  - For any other type, a struct without special fields included, dst is
    a copy of src. A cast can thus be emitted for any pointer without
    knowing which structs have special fields.

The first cast to a struct registers its typed arena with the program's
arena map. Kptr fields are supported. bpf_spin_lock, bpf_res_spin_lock,
list and rbtree heads and nodes, bpf_refcount, bpf_rcu_head and uptrs
are not supported in a typed arena, and a struct that has one is
rejected rather than treated as plain memory. The load holds a reference
to each typed arena that it registered until bpf_check() returns, and a
successful load hands it to the map.

The lowered sequence loads the base into AX with a 64-bit immediate
load, which constant blinding leaves alone. A cast does not check that
the object has a page; an access to an object without one cancels the
program.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h            |   7 ++
 include/linux/bpf_verifier.h   |  12 +-
 include/uapi/linux/bpf.h       |  10 ++
 kernel/bpf/arena.c             |   9 +-
 kernel/bpf/disasm.c            |   9 ++
 kernel/bpf/fixups.c            |  53 ++++++++-
 kernel/bpf/syscall.c           |   7 ++
 kernel/bpf/verifier.c          | 198 ++++++++++++++++++++++++++++++++-
 tools/include/uapi/linux/bpf.h |  10 ++
 9 files changed, 306 insertions(+), 9 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index bee3c99a6199..a82ffd28c4c6 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -746,7 +746,14 @@ void __percpu *bpf_arena_stack_percpu(struct bpf_arena *arena);
 u64 bpf_arena_stack_get(struct bpf_prog_aux *aux, u64 busy);
 void bpf_arena_stack_put(struct bpf_prog_aux *aux, u32 base);
 u64 bpf_arena_map_kern_vm_start(struct bpf_map *map);
+#if defined(CONFIG_MMU) && defined(CONFIG_64BIT)
 struct bpf_map *bpf_prog_arena(struct bpf_prog *prog);
+#else
+static inline struct bpf_map *bpf_prog_arena(struct bpf_prog *prog)
+{
+	return NULL;
+}
+#endif
 int bpf_obj_name_cpy(char *dst, const char *src, unsigned int size);
 
 struct bpf_offload_dev;
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 6247c41c97b1..df6afff495b5 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1313,7 +1313,10 @@ struct bpf_insn_aux_data {
 		u64 call_with_percpu_alloc_ptr;
 		u64 call_num;	/* any of these, or the offset of a refcount */
 	};
-	struct btf_struct_meta *kptr_struct_meta;
+	union {
+		struct btf_struct_meta *kptr_struct_meta;
+		struct bpf_typed_arena *typed_arena; /* arena_type_cast */
+	};
 	u64 suspect_loops; /* of the states that got here */
 	u64 map_key_state; /* constant (32 bit) key tracking for maps */
 	int ctx_field_size; /* the ctx field size for load insn, maybe 0 */
@@ -1326,6 +1329,7 @@ struct bpf_insn_aux_data {
 	u64 non_sleepable:1; /* helper/kfunc may be called from non-sleepable context */
 	u64 cast_arena:1; /* addr_space_cast of an address in arena */
 	u64 cast_mov:1; /* addr_space_cast of a pointer that is not in arena, it's a move */
+	u64 cast_mask:1; /* arena_type_cast that needs the mask on some path */
 	/* how a call passes pointers into arena, the same on all paths, see check_arena_call_site() */
 	u64 arena_call:2;
 	u64 loop_guard:1; /* may_goto is added in front of this instruction */
@@ -2811,6 +2815,11 @@ static inline bool type_is_local_obj(u32 type)
 	return type & (MEM_ALLOC | MEM_TYPED_ARENA);
 }
 
+static inline bool insn_is_arena_type_cast(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) && insn->off == BPF_ARENA_TYPE_CAST;
+}
+
 static inline bool type_is_non_owning_ref(u32 type)
 {
 	return type_is_ptr_alloc_obj(type) && type_flag(type) & NON_OWN_REF;
@@ -3260,6 +3269,7 @@ int bpf_optimize_bpf_loop(struct bpf_verifier_env *env);
 void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env);
 int bpf_opt_remove_dead_code(struct bpf_verifier_env *env);
 int bpf_opt_remove_nops(struct bpf_verifier_env *env);
+int bpf_lower_arena_type_casts(struct bpf_verifier_env *env);
 void bpf_lower_cast_mov(struct bpf_verifier_env *env);
 int bpf_insert_arena_stack(struct bpf_verifier_env *env);
 int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env, const union bpf_attr *attr);
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c8163a..bcf37a9c2295 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -1448,6 +1448,16 @@ enum {
 
 enum bpf_addr_space_cast {
 	BPF_ADDR_SPACE_CAST = 1,
+	/*
+	 * dst = arena_type_cast(src, imm), where imm is a type ID in the
+	 * program's BTF and src is a scalar or a pointer into arena. If imm
+	 * names a struct with special fields, objects of the struct live in
+	 * its typed arena, a kernel-only part of the program's arena, and dst
+	 * points to the object there at offset (u32)src, rounded down to the
+	 * start of an object. A NULL src thus gives the first object, so test
+	 * for NULL before the cast. For any other type dst = src.
+	 */
+	BPF_ARENA_TYPE_CAST = 2,
 };
 
 /* flags for BPF_MAP_UPDATE_ELEM command */
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 2dcdcf22a3e7..d2b8a35573b5 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -293,10 +293,11 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * The start of the region, base (ta.base), is aligned to 4 GiB, so the low 32
  * bits of an address in the region are its offset from base. For any value,
  * base + ((u32)value & ~(slot - 1)) is thus the start of a slot, and the start
- * of a slot maps to itself. So a program can turn a scalar or a raw arena
- * pointer into a pointer to an object, see bpf_typed_arena_mask(). Whatever
- * the value, the result points to the start of a slot, so each access through
- * it lands on the field that the verifier checked it against.
+ * of a slot maps to itself. The arena_type_cast instruction turns a scalar or
+ * a raw arena pointer into a pointer to an object this way, see
+ * bpf_typed_arena_mask(). Whatever value a program casts, the result points
+ * to the start of a slot, so each access lands on the field that the verifier
+ * checked it against.
  *
  * The pages of a chunk are separate allocations, so an object larger than a
  * page is contiguous only in the region, not in the direct mapping. The
diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
index ffde0a46841d..38ee70f8a18c 100644
--- a/kernel/bpf/disasm.c
+++ b/kernel/bpf/disasm.c
@@ -196,6 +196,12 @@ static bool is_addr_space_cast(const struct bpf_insn *insn)
 		insn->off == BPF_ADDR_SPACE_CAST;
 }
 
+static bool is_arena_type_cast(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) &&
+		insn->off == BPF_ARENA_TYPE_CAST;
+}
+
 /* Special (internal-only) form of mov, used to resolve per-CPU addrs:
  * dst_reg = src_reg + <percpu_base_off>
  * BPF_ADDR_PERCPU is used as a special insn->off value.
@@ -229,6 +235,9 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 			verbose(cbs->private_data, "(%02x) r%d = addr_space_cast(r%d, %u, %u)",
 				insn->code, insn->dst_reg,
 				insn->src_reg, ((u32)insn->imm) >> 16, (u16)insn->imm);
+		} else if (is_arena_type_cast(insn)) {
+			verbose(cbs->private_data, "(%02x) r%d = arena_type_cast(r%d, %d)",
+				insn->code, insn->dst_reg, insn->src_reg, insn->imm);
 		} else if (is_mov_percpu_addr(insn)) {
 			verbose(cbs->private_data, "(%02x) r%d = &(void __percpu *)(r%d)",
 				insn->code, insn->dst_reg, insn->src_reg);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index f75c4d85d855..6b61597b27b7 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -1379,11 +1379,58 @@ static bool insn_is_nop(struct bpf_verifier_env *env, int i, int next)
 	       !memcmp(&insn, &MAY_GOTO_0, sizeof(MAY_GOTO_0));
 }
 
-/* Is @insn an addr_space_cast of a register into itself? bpf_lower_cast_mov() may remove it. */
+/*
+ * dst = (u32)src & mask, then dst += base. A 32-bit AND zero-extends its
+ * result, so the upper half of src is dropped. A 64-bit AND would sign-extend
+ * the mask and keep it.
+ */
+static struct bpf_insn *lower_arena_type_cast(struct bpf_verifier_env *env, int i,
+					     const struct bpf_typed_arena *ta)
+{
+	const struct bpf_insn *insn = &env->prog->insnsi[i];
+	bool in_place = insn->dst_reg == insn->src_reg;
+	struct bpf_insn buf[] = {
+		BPF_MOV64_REG(insn->dst_reg, insn->src_reg),
+		BPF_ALU32_IMM(BPF_AND, insn->dst_reg, bpf_typed_arena_mask(ta)),
+		BPF_LD_IMM64(BPF_REG_AX, (unsigned long)ta->base),
+		BPF_ALU64_REG(BPF_ADD, insn->dst_reg, BPF_REG_AX),
+	};
+
+	/* Leave out the move when dst is src. */
+	return bpf_patch_list_add(env, i, buf + in_place, ARRAY_SIZE(buf) - in_place);
+}
+
+/*
+ * Lower each arena_type_cast that some path needs to mask, see
+ * check_arena_type_cast(). On a path that brings the start of an object of
+ * the struct the sequence changes nothing. Any other arena_type_cast is a move.
+ */
+int bpf_lower_arena_type_casts(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_insn *patch;
+	int i;
+
+	for (i = 0; i < env->prog->len; i++) {
+		if (!insn_is_arena_type_cast(&env->prog->insnsi[i]))
+			continue;
+		if (!aux[i].cast_mask) {
+			aux[i].cast_mov = true;
+			continue;
+		}
+		patch = lower_arena_type_cast(env, i, aux[i].typed_arena);
+		if (IS_ERR(patch))
+			return PTR_ERR(patch);
+	}
+	return bpf_patch_list_commit(env);
+}
+
+/* bpf_lower_cast_mov() may remove a cast of a register into itself. */
 static bool cast_may_be_nop(const struct bpf_insn *insn)
 {
 	return insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) &&
-	       insn->off == BPF_ADDR_SPACE_CAST && insn->dst_reg == insn->src_reg;
+	       (insn->off == BPF_ADDR_SPACE_CAST || insn->off == BPF_ARENA_TYPE_CAST) &&
+	       insn->dst_reg == insn->src_reg;
 }
 
 /*
@@ -1412,7 +1459,7 @@ void bpf_mark_may_goto_nops(struct bpf_verifier_env *env)
 	}
 }
 
-/* addr_space_cast of a pointer that is not in arena is a move, see is_cast_mov() */
+/* Make a cast marked cast_mov a move, see is_cast_mov() and bpf_lower_arena_type_casts(). */
 void bpf_lower_cast_mov(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..be26acf930f7 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5403,6 +5403,13 @@ static struct bpf_insn *bpf_insn_prepare_dump(const struct bpf_prog *prog,
 		if (code != (BPF_LD | BPF_IMM | BPF_DW))
 			continue;
 
+		/* Only the verifier loads AX, with a kernel address such as a typed arena base. */
+		if (insns[i].dst_reg == BPF_REG_AX) {
+			if (!bpf_dump_raw_ok(f_cred))
+				insns[i].imm = insns[i + 1].imm = 0;
+			continue;
+		}
+
 		imm = ((u64)insns[i + 1].imm << 32) | (u32)insns[i].imm;
 		map = mtree_load(&maps, imm);
 		if (!map || imm > ULONG_MAX)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7ee81a1609c9..3734701b16ff 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19302,6 +19302,175 @@ static int check_addr_space_cast(struct bpf_verifier_env *env, struct bpf_insn *
 	return 0;
 }
 
+/* Check that a typed arena can hold the special fields of the struct. */
+static int check_typed_arena_fields(struct bpf_verifier_env *env, const char *tname,
+				    const struct btf_record *record)
+{
+	u32 i;
+
+	for (i = 0; i < record->cnt; i++) {
+		const struct btf_field *field = &record->fields[i];
+
+		/*
+		 * The kernel updates kptrs and async fields with xchg() and cmpxchg(),
+		 * which fault on arm64 at a misaligned address. btf_parse_fields() checks
+		 * the offset only within the innermost struct, so a packed outer struct can
+		 * still misalign it.
+		 */
+		if (!IS_ALIGNED(field->offset, sizeof(u64))) {
+			verbose(env, "struct %s has a misaligned special field at offset %u, special fields must be 8-byte aligned\n",
+				tname, field->offset);
+			return -EINVAL;
+		}
+		if (!(field->type & BPF_KPTR)) {
+			verbose(env, "%s in struct %s is not supported in a typed arena\n",
+				btf_field_type_name(field->type), tname);
+			return -EOPNOTSUPP;
+		}
+	}
+	return 0;
+}
+
+/*
+ * Return the typed arena of the struct that @btf_id names, after typedefs and
+ * modifiers, or NULL if the type is not a struct with special fields. The load
+ * holds a reference to the typed arena until bpf_check() ends.
+ */
+static struct bpf_typed_arena *typed_arena_register(struct bpf_verifier_env *env, u32 btf_id)
+{
+	struct bpf_map *map = bpf_prog_arena(env->prog);
+	struct btf *btf = env->prog->aux->btf;
+	struct bpf_typed_arena *ta;
+	struct btf_record *record;
+	const struct btf_type *t;
+	const char *tname;
+	int err;
+
+	if (!btf) {
+		verbose(env, "typed arenas need program BTF\n");
+		return ERR_PTR(-EINVAL);
+	}
+	if (!btf_type_by_id(btf, btf_id)) {
+		verbose(env, "type ID %u is not in the program's BTF\n", btf_id);
+		return ERR_PTR(-EINVAL);
+	}
+	t = btf_type_skip_modifiers(btf, btf_id, &btf_id);
+	if (!__btf_type_is_struct(t))
+		return NULL;
+	ta = find_typed_arena(env, btf_id);
+	if (ta)
+		return ta;
+	tname = btf_name_by_offset(btf, t->name_off);
+
+	record = btf_parse_fields(btf, t, BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK | BPF_TIMER | BPF_KPTR |
+				  BPF_LIST_HEAD | BPF_LIST_NODE | BPF_RB_ROOT | BPF_RB_NODE |
+				  BPF_REFCOUNT | BPF_WORKQUEUE | BPF_UPTR | BPF_TASK_WORK |
+				  BPF_RCU_HEAD, t->size);
+	if (IS_ERR(record)) {
+		verbose(env, "struct %s has invalid special fields\n", tname);
+		return ERR_CAST(record);
+	}
+	if (!record)
+		return NULL;
+	err = check_typed_arena_fields(env, tname, record);
+	if (err)
+		goto free_record;
+	if (!map) {
+		verbose(env, "struct %s has special fields but the program has no arena\n", tname);
+		err = -EINVAL;
+		goto free_record;
+	}
+	if (!bpf_table_next(env->typed_arenas, env->typed_arena_cnt)) {
+		err = -ENOMEM;
+		goto free_record;
+	}
+	/* A new typed arena keeps a copy of the record. */
+	ta = bpf_typed_arena_get(map, btf, btf_id, record);
+	btf_record_free(record);
+	if (IS_ERR(ta)) {
+		switch (PTR_ERR(ta)) {
+		case -E2BIG:
+			verbose(env, "struct %s is too large for a typed arena, the limit is %u bytes\n",
+				tname, BPF_TYPED_ARENA_MAX_SLOT);
+			break;
+		case -EOPNOTSUPP:
+			verbose(env, "typed arenas are not supported on this architecture\n");
+			break;
+		default:
+			verbose(env, "cannot create a typed arena for struct %s: %ld\n",
+				tname, PTR_ERR(ta));
+		}
+		return ta;
+	}
+	err = bpf_index_add(&env->typed_arena_index, btf_id, env->typed_arena_cnt);
+	if (err) {
+		bpf_typed_arena_put(map, ta, false);
+		return ERR_PTR(err);
+	}
+	env->typed_arenas[env->typed_arena_cnt++] = ta;
+	if (env->log.level & BPF_LOG_LEVEL2)
+		verbose(env, "typed arena for struct %s: slot %u bytes, chunk %u bytes, %llu objects, size %llu bytes\n",
+			tname, bpf_typed_arena_slot(ta), bpf_typed_arena_chunk(ta),
+			bpf_typed_arena_size(ta) >> ta->slot_shift, bpf_typed_arena_size(ta));
+	return ta;
+
+free_record:
+	btf_record_free(record);
+	return ERR_PTR(err);
+}
+
+/*
+ * dst = arena_type_cast(src, imm) casts src to a pointer to the struct with ID
+ * imm in the program's BTF, if that struct has special fields. A pointer that a
+ * program loads from arena memory is a scalar to the verifier, so the program
+ * casts it before it dereferences it:
+ *
+ *	next = node->next;
+ *	if (!next)
+ *		break;
+ *	node = arena_type_cast(next, struct node);
+ *
+ * The cast is lowered to dst = base + ((u32)src & ~(slot - 1)), with the base
+ * and slot size of the struct's typed arena, so dst points to an object of the
+ * struct whatever src holds. A NULL src gives the first object, hence the test
+ * before the cast. For a type without special fields the cast is a move, and
+ * dst keeps the verifier type of src.
+ */
+static int check_arena_type_cast(struct bpf_verifier_env *env, struct bpf_insn *insn)
+{
+	struct bpf_reg_state *regs = cur_regs(env);
+	struct bpf_reg_state *src = &regs[insn->src_reg];
+	struct bpf_reg_state *dst = &regs[insn->dst_reg];
+	struct bpf_typed_arena *ta;
+
+	if (src->type != SCALAR_VALUE && src->type != PTR_TO_ARENA &&
+	    (src->type & ~PTR_MAYBE_NULL) != (PTR_TO_BTF_ID | MEM_TYPED_ARENA)) {
+		verbose(env, "arena_type_cast takes a scalar or a pointer into arena, R%d is %s\n",
+			insn->src_reg, reg_type_str(env, src->type));
+		return -EACCES;
+	}
+	ta = typed_arena_register(env, insn->imm);
+	if (IS_ERR(ta))
+		return PTR_ERR(ta);
+	if (!ta) {
+		*dst = *src;
+		return 0;
+	}
+	cur_aux(env)->typed_arena = ta;
+	/* The start of an object of the struct needs no mask, see bpf_lower_arena_type_casts(). */
+	if (src->type == (PTR_TO_BTF_ID | MEM_TYPED_ARENA) && src->btf_id == ta->btf_id &&
+	    tnum_is_const(src->var_off) && !src->var_off.value) {
+		*dst = *src;
+		return 0;
+	}
+	cur_aux(env)->cast_mask = true;
+	mark_reg_known_zero(env, regs, insn->dst_reg);
+	dst->type = PTR_TO_BTF_ID | MEM_TYPED_ARENA;
+	dst->btf = env->prog->aux->btf;
+	dst->btf_id = ta->btf_id;
+	return 0;
+}
+
 /* check validity of 32-bit and 64-bit arithmetic operations */
 static int check_alu_op(struct bpf_verifier_env *env, struct bpf_insn *insn)
 {
@@ -19361,7 +19530,11 @@ static int check_alu_op(struct bpf_verifier_env *env, struct bpf_insn *insn)
 			struct bpf_reg_state *dst_reg = regs + insn->dst_reg;
 
 			if (BPF_CLASS(insn->code) == BPF_ALU64) {
-				if (insn->imm) {
+				if (insn->off == BPF_ARENA_TYPE_CAST) {
+					err = check_arena_type_cast(env, insn);
+					if (err)
+						return err;
+				} else if (insn->imm) {
 					/* off == BPF_ADDR_SPACE_CAST */
 					err = check_addr_space_cast(env, insn, dst_reg, src_reg);
 					if (err)
@@ -24248,6 +24421,11 @@ static int check_alu_fields(struct bpf_verifier_env *env, struct bpf_insn *insn)
 					verbose(env, "addr_space_cast insn can only convert between address space 1 and 0\n");
 					return -EINVAL;
 				}
+			} else if (insn->off == BPF_ARENA_TYPE_CAST) {
+				if (insn->imm <= 0) {
+					verbose(env, "arena_type_cast requires a positive type ID\n");
+					return -EINVAL;
+				}
 			} else if ((insn->off != 0 && insn->off != 8 &&
 				    insn->off != 16 && insn->off != 32) || insn->imm) {
 				verbose(env, "BPF_MOV uses reserved fields\n");
@@ -24731,6 +24909,20 @@ static int resolve_func_ptrs(struct bpf_verifier_env *env)
 	return 0;
 }
 
+/*
+ * Drop the load's references to its typed arenas, on every exit from
+ * bpf_check(). See bpf_typed_arena_get() for what a successful load leaves.
+ */
+static void release_typed_arenas(struct bpf_verifier_env *env, bool success)
+{
+	u32 i;
+
+	for (i = 0; i < env->typed_arena_cnt; i++)
+		bpf_typed_arena_put(bpf_prog_arena(env->prog), env->typed_arenas[i], success);
+	kvfree(env->typed_arenas);
+	kvfree(env->typed_arena_index.slots);
+}
+
 /* drop refcnt of maps used by the rejected program */
 static void release_maps(struct bpf_verifier_env *env)
 {
@@ -28252,6 +28444,8 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret == 0)
 		ret = bpf_insert_recursion_checks(env);
 
+	if (ret == 0)
+		ret = bpf_lower_arena_type_casts(env);
 	if (ret == 0)
 		bpf_lower_cast_mov(env);
 
@@ -28336,6 +28530,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 		ret = err;
 	if (ret)
 		release_insn_arrays(env);
+	release_typed_arenas(env, !ret);
 	if (!env->prog->aux->used_maps)
 		/* if we didn't copy map pointers into bpf_prog_info, release
 		 * them now. Otherwise free_used_maps() will release them.
@@ -28355,6 +28550,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (err)
 		ret = err;
 	release_insn_arrays(env);
+	release_typed_arenas(env, false);
 	release_maps(env);
 	release_btfs(env);
 err_free_env:
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 4cc342c8163a..bcf37a9c2295 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -1448,6 +1448,16 @@ enum {
 
 enum bpf_addr_space_cast {
 	BPF_ADDR_SPACE_CAST = 1,
+	/*
+	 * dst = arena_type_cast(src, imm), where imm is a type ID in the
+	 * program's BTF and src is a scalar or a pointer into arena. If imm
+	 * names a struct with special fields, objects of the struct live in
+	 * its typed arena, a kernel-only part of the program's arena, and dst
+	 * points to the object there at offset (u32)src, rounded down to the
+	 * start of an object. A NULL src thus gives the first object, so test
+	 * for NULL before the cast. For any other type dst = src.
+	 */
+	BPF_ARENA_TYPE_CAST = 2,
 };
 
 /* flags for BPF_MAP_UPDATE_ELEM command */
-- 
2.53.1-Meta

