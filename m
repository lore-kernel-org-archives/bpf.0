Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617013;
	b=wxlQrcBc0RSyB4ub1hoLSPekH6lbUw/zek4yliqARq5Dn8BFb2Vihddq+hd30HBjX2In
	 ub9Ytk51tDKFqeQHtnDsqCkzsxbrXa7+CxK8VHyuSGDovYvAQ3qnKeRyM/1aUIQFXznz7
	 Ccu1JLoluktxth8Vg2Sp4x6JDb3P5v5twjWoav+yAS7S9XzrMsLW3ERc9Q7d8Vlyif+7n
	 hIoikxLGJJ2jo6LabJBYimpNkJ3arWBu4ZzKwYAbyZPnkKAP2JI2ROLOF5zH2k5iLqlhQ
	 RBjubwaD+mpY/u/Ssk3ehm3S6nKngRk3yk65w4Z6hq8hdBiJrGzguFT5Jos/CBdiKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzTYrEOkMiG+c/8cmDB5Kjt9KssgnXC8QDnRxkmdbFk=;
	b=4PsM5cnYm7alUunqq+oMAJcEiUpTNInb4aRqQsGjImneS3BKQ9jJSfukgxKCHdHRN69h
	 k70mRXQSplwXkLyOS1QMKxpGfaZ8rOrsR4GZainG1bNxgGmS/uvm+THGu12LPqJFu/VUt
	 W3aYDw+OpAkYE0Xpq+hLDm5VGGKDX7YKUUUhjxH/Fp02MIHNSmjqy/lo13wPqYhhr3+u4
	 f+pVy7Pcz58uoBWwA0qI3/y6r3CmBweoVR79NhmP7b/IsCIKtPppzb/P7FTpPDs/6ECTj
	 51smccseSNu0/clu/93WKfP1GTWA7cKu+QJFpGSa1sgnGu5D9OrOGjKLHdu1NCPXHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipR4OT2k;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852FA606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 04:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipR4OT2k
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdab938dc83so1051258a12.3
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 20:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796617013; x=1797221813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzTYrEOkMiG+c/8cmDB5Kjt9KssgnXC8QDnRxkmdbFk=;
        b=ipR4OT2k/llcrw56OME0n/UTXDqkkUigv/YAAjvgqDlg+SQ0SQPy2jjtqjsNvGgu05
         ucO5vrLnuwhFpgTUQCX50aECnRezPFxeY/Rl2FwuVMSTzUzdSuqoI5z2rUTMW5FwElTf
         Tr6dd36uO53GtIXpQ0ikxNfv6VNmbbHNwfJfeH1cwh+FVQFfLsDuiszonk9+xxpXaJKw
         c4AWMnLz8dOS7tZgI9PW/DABuvrFH9UFRODwc+Buhz1rUz403xa1L3M7gd6wrSiSxel4
         AiL0zQCuVxg3QFPGCsYX+chtay6lq7cXRNtDOlUwFWA+IaDQ+Q5UMku/zfFrYlWb3ZJG
         NyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617013; x=1797221813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzTYrEOkMiG+c/8cmDB5Kjt9KssgnXC8QDnRxkmdbFk=;
        b=Bb1o+QmW3iHa41gEKKXgxDsW7upf7qpJxGhKNBwabpaz6QtGOmjjVaqQ1TFZT7P2AK
         qGfQMjQVIV3ikTlmFcKxObTXhmd91ydk5lUgaweLtbditJ9fo6x6IZcrf0QCLwXOrwBf
         6GGhwKGK5FgWoZXiPRAur7If1y4sz0NAS2gChAoIWaYcWOoqB6kGsWn0/aSifj2CCF7n
         aD+jB8o0mEkw1plt/E8T7VIaDFbaqfnMHs799kDHrcUkP/SdF+yrepa9EajYndkrteFg
         RqTCRXCf/0pUIuM7lrLjJt59KQ+fjWCaC6h/XlLogjv84jI3N6+1SfuxyospguMwew9j
         hmSw==
X-Gm-Message-State: APuU4Z8fkSWO7rjeM54Vf8/HReEQqC4k4SPY+E/wy8Eht36s/D+WwWaq
	gnzooo08MNStugYcJOiRwipX82xCdgYK3xdGrW8Ya8oGMMHN3oANkTE2OmjWag==
X-Gm-Gg: AZFdTZcgR3BEfxsSQbKuxF1N7jkqqHNFS8KvQ/Gqg676qLX0c0EIukx99g7BZU/VsaU
	ahe466j9A/Za0S27JydCnCDmiDEQ/8EEmBNsG7JnB/acU6QR6zzxotRWhUJF7MtEYtHNWpw4pPH
	xKjiIyaGmVelPErqn4kND4ta9JA/Vgq4Mbq3+ZDItFWpkB4vMzSM7429E2UDM3DgPv8sQ57isLx
	VHVZgNqG92m8S1HMxGHltkEUiuU5MOoiA1trd6nyiVo/ktulCNl5zZUCpolCDwjcz0ZQXYQuttz
	IuDIDKTHYK4ApcxjMH5NtFsNw5fy5ToQ08Pm7fGof+bAEIcJ3JTDTZ3lZk44lNdZaswBMVjnZ5U
	IwMeRkNl+1UVZZimsxS7/hSPtGqfQVH+mYvuyHSvmN88+X+KDK95Yjp3nqS3u6gYIPHRBc8aZmj
	isUGo/liFPYYpyIK/+r5E4yyQiximAc9iYPf2f9/ZbUMmroleTiGuc0UwSUopjfKjVtUmSgWYOP
	XpTaB0JFhRtEYlNEg21uWjpRzA1VdSAQRybMzU6JitwbrCzbxqp40eBoZ/uu+gWVJjizHoRjCht
	TXPVWzX6QlNJm4BkgIoAduALz88HKSPG0Tz59JeYYvvW4SsKyOpO5xB0R7X51haaa4apQSkhSAd
	/D+v+xEunKqzYAR1lQZFu5U+glV5GeHyPg6H2t/J2Rmb/gu28WbznzG1llq0A+EwGhNivwomZjg
	==
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-41561d35c68mr9104205637.43.1796617012473;
        Sun, 06 Dec 2026 20:16:52 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm4077948a12.15.2026.12.06.20.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:16:52 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/2] libbpf: Bind the arena to programs of a light skeleton
Date: Mon,  7 Dec 2026 04:16:43 +0000
Message-ID: <20261207041644.1801926-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
References: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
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

struct_ops callbacks can take pointers to arena as arguments, like
set_cmask() of sched_ext. The program has to be bound to an arena, even if
it doesn't refer to the arena map. libbpf takes care of that: it passes the
arena in fd_array of every program of the object. The loader program of a
light skeleton doesn't, and the same program is rejected:

  arena argument of ... requires a program with an associated arena

The loader cannot pass its fd_array with fd_array_cnt. It's one array for
all programs, with all maps and with empty slots. With fd_array_cnt the
kernel binds every map in the array and rejects empty slots.

When the object has an arena pass another array to BPF_PROG_LOAD:

  slot 0    arena
  slot 1..  BTF of the module, one slot for each kfunc

and store fds of maps into ld_imm64 insns instead of indices into fd_array.
Only at run time the loader finds out whether a kfunc is in a module. If
it's not, its slot has the arena again.

As with libbpf, all programs of the object get the arena. A light skeleton
with an arena now requires a kernel with fd_array_cnt, and its loader grows
by 6 insns for each reference to a map. Without an arena the loader doesn't
change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/lib/bpf/bpf_gen_internal.h |  4 ++-
 tools/lib/bpf/gen_loader.c       | 52 +++++++++++++++++++++++++++++++-
 tools/lib/bpf/libbpf.c           |  6 ++--
 3 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/tools/lib/bpf/bpf_gen_internal.h b/tools/lib/bpf/bpf_gen_internal.h
index e8b5d74a0759..f33feccc3cc7 100644
--- a/tools/lib/bpf/bpf_gen_internal.h
+++ b/tools/lib/bpf/bpf_gen_internal.h
@@ -53,6 +53,8 @@ struct bpf_gen {
 	int prog_fds;
 	bool has_entries;
 	int nr_fd_array;
+	int dense_fds; /* see add_dense_fd_array() */
+	int nr_dense_fds;
 	/*
 	 * Maps with pointers to functions, that programs get their own copies
 	 * of, take slots in fd_array after nr_obj_maps maps of the object.
@@ -74,7 +76,7 @@ void bpf_gen__map_create(struct bpf_gen *gen,
 void bpf_gen__prog_load(struct bpf_gen *gen,
 			enum bpf_prog_type prog_type, const char *prog_name,
 			const char *license, struct bpf_insn *insns, size_t insn_cnt,
-			struct bpf_prog_load_opts *load_attr);
+			struct bpf_prog_load_opts *load_attr, int arena_idx);
 void bpf_gen__map_update_elem(struct bpf_gen *gen, int map_idx, void *value, __u32 value_size,
 			      __u64 flags);
 void bpf_gen__struct_ops_update_elem(struct bpf_gen *gen, int map_idx, void *value,
diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 7b36a84ee3e2..d18804d44d4a 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -688,6 +688,13 @@ static void emit_bpf_kallsyms_lookup_name(struct bpf_gen *gen, struct ksym_relo_
 	debug_ret(gen, "kallsyms_lookup_name(%s,%d)", relo->name, relo->kind);
 }
 
+/* Copies an fd to the next slot of the dense fd_array. R1 points to the slot. */
+static int add_dense_fd(struct bpf_gen *gen, int blob_off)
+{
+	move_blob2blob(gen, gen->dense_fds + gen->nr_dense_fds * sizeof(int), 4, blob_off);
+	return gen->nr_dense_fds++;
+}
+
 /* Expects:
  * BPF_REG_8 - pointer to instruction
  *
@@ -749,6 +756,14 @@ static void emit_relo_kfunc_btf(struct bpf_gen *gen, struct ksym_relo_desc *relo
 	emit(gen, BPF_JMP_IMM(BPF_JA, 0, 0, 1));
 	/* store index into insn[insn_idx].off */
 	emit(gen, BPF_ST_MEM(BPF_H, BPF_REG_8, offsetof(struct bpf_insn, off), btf_fd_idx));
+	if (gen->nr_dense_fds) {
+		/* the slot repeats the arena unless the kfunc is found in a module */
+		btf_fd_idx = add_dense_fd(gen, gen->dense_fds);
+		emit(gen, BPF_ALU64_IMM(BPF_ARSH, BPF_REG_7, 32));
+		emit(gen, BPF_JMP_IMM(BPF_JSLE, BPF_REG_7, 0, 2));
+		emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_1, BPF_REG_7, 0));
+		emit(gen, BPF_ST_MEM(BPF_H, BPF_REG_8, offsetof(struct bpf_insn, off), btf_fd_idx));
+	}
 log:
 	if (!gen->log_level)
 		return;
@@ -1019,6 +1034,29 @@ static int add_entries(struct bpf_gen *gen, struct bpf_prog_load_opts *load_attr
 	return off;
 }
 
+/*
+ * gen->fd_array has holes and all maps, so it cannot go with fd_array_cnt.
+ * Put the fds of maps into the insns and pass another array: arena | kfuncs.
+ * The fds are copies. They are closed through gen->fd_array.
+ */
+static void add_dense_fd_array(struct bpf_gen *gen, int arena_idx, int insns, size_t insn_cnt)
+{
+	struct bpf_insn *insn;
+
+	for (insn = gen->data_start + insns; insn_cnt--; insn++) {
+		if (is_ldimm64_insn(insn) && insn->src_reg == BPF_PSEUDO_MAP_IDX)
+			insn->src_reg = BPF_PSEUDO_MAP_FD;
+		else if (is_ldimm64_insn(insn) && insn->src_reg == BPF_PSEUDO_MAP_IDX_VALUE)
+			insn->src_reg = BPF_PSEUDO_MAP_VALUE;
+		else
+			continue;
+		move_blob2blob(gen, (void *)&insn->imm - gen->data_start, 4,
+			       blob_fd_array_off(gen, insn->imm));
+	}
+	gen->dense_fds = add_data(gen, NULL, (1 + gen->relo_cnt) * sizeof(int));
+	add_dense_fd(gen, blob_fd_array_off(gen, arena_idx));
+}
+
 #define entry_field(entries, i, field) \
 	(entries + i * sizeof(struct bpf_prog_entry) + offsetof(struct bpf_prog_entry, field))
 
@@ -1029,7 +1067,7 @@ static int add_entries(struct bpf_gen *gen, struct bpf_prog_load_opts *load_attr
 void bpf_gen__prog_load(struct bpf_gen *gen,
 			enum bpf_prog_type prog_type, const char *prog_name,
 			const char *license, struct bpf_insn *insns, size_t insn_cnt,
-			struct bpf_prog_load_opts *load_attr)
+			struct bpf_prog_load_opts *load_attr, int arena_idx)
 {
 	int func_info_tot_sz = load_attr->func_info_cnt *
 			       load_attr->func_info_rec_size;
@@ -1042,6 +1080,8 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 	int i, entries = 0, entry_cnt = load_attr->entry_cnt, out = 0;
 	union bpf_attr attr;
 
+	if (arena_idx >= 0)
+		attr_size = offsetofend(union bpf_attr, fd_array_cnt);
 	if (entry_cnt) {
 		attr_size = offsetofend(union bpf_attr, entry_rec_size);
 	} else if (gen->has_entries) {
@@ -1059,6 +1099,9 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 	pr_debug("gen: prog_load: prog_idx %u type %u insn off %d insns_cnt %zu license off %d\n",
 		 gen->prog_idx, prog_type, insns_off, insn_cnt, license_off);
 
+	if (arena_idx >= 0 && !gen->error)
+		add_dense_fd_array(gen, arena_idx, insns_off, insn_cnt);
+
 	/* convert blob insns to target endianness */
 	if (gen->swapped_endian && !gen->error) {
 		struct bpf_insn *insn = gen->data_start + insns_off;
@@ -1159,6 +1202,13 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 				      offsetof(union bpf_attr, attach_btf_obj_fd)));
 	}
 	emit_relos(gen, insns_off);
+	if (gen->nr_dense_fds) {
+		emit_rel_store(gen, attr_field(prog_load_attr, fd_array), gen->dense_fds);
+		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_1, BPF_PSEUDO_MAP_IDX_VALUE, 0, 0, 0,
+						 attr_field(prog_load_attr, fd_array_cnt)));
+		emit(gen, BPF_ST_MEM(BPF_W, BPF_REG_1, 0, gen->nr_dense_fds));
+		gen->nr_dense_fds = 0;
+	}
 	/* emit PROG_LOAD command */
 	emit_sys_bpf(gen, BPF_PROG_LOAD, prog_load_attr, attr_size);
 	debug_ret(gen, "prog_load %s insn_cnt %d", attr.prog_name, attr.insn_cnt);
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e64e356..4fc5cbdd5a5b 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -8669,7 +8669,7 @@ static int bpf_object__bind_arena(struct bpf_object *obj, struct bpf_program *pr
 	struct bpf_map *map;
 	int err;
 
-	if (obj->gen_loader || obj->arena_map_idx < 0 || !kernel_supports(obj, FEAT_FD_ARRAY_CNT))
+	if (obj->arena_map_idx < 0 || !kernel_supports(obj, FEAT_FD_ARRAY_CNT))
 		return 0;
 	map = &obj->maps[obj->arena_map_idx];
 	/*
@@ -8807,8 +8807,10 @@ static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog
 	}
 
 	if (obj->gen_loader) {
+		/* bpf_object__bind_arena() has set the count, the loader has its own fds */
 		bpf_gen__prog_load(obj->gen_loader, prog->type, prog->name,
-				   license, insns, insns_cnt, &load_attr);
+				   license, insns, insns_cnt, &load_attr,
+				   load_attr.fd_array_cnt ? obj->arena_map_idx : -1);
 		*prog_fd = -1;
 		return 0;
 	}
