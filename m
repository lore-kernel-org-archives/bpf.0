Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246902;
	b=p0a20CdWxIqkbzTxij27QbP62dvQ2MKsrICAnUzp/Ytv8NVa2A1VaBt8NgQDZuZDCNJh
	 GbF2IMsRtluiLQo8NYY2WgjibgAMfIxMIwQRyiDt9+8NqZIewxND2cfdP4WI13IWCxCNh
	 zp6whpM1sgr4BKYwQDT3E14uUuRIry9C7TR/X6dTEhapAva2wXUnK7joyqPGrgxxZbyK2
	 n4xqRs43V4BbkWoj2RMOxobFWa40/BT75oHWH6Xxcs+Wm4Bn1LVnCwzh+xJ40NvWXAdos
	 hQJkmM/h2iD+YuZE9MAz1WjzecZhX2qfF5K/2Qz1haOM6BOGSsthWzfnm5Cv/3TGdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pywi5/ZY6xi2Yx826S2crFr7TPUuTWtjduEDNP6WFww=;
	b=W0ueCDGpNJ7zoxfisVW5bk21QALqqsPQUDG5znv6efb6HKhenIw0rtmD2tSG6nJnp69v
	 VT907H7Su660tFQ8T/q4jRkY9MOGrtiDl/8g56Vb8ZVHZ4Qzbkk7OzN21tJB37mv4p+7T
	 eIRAVYvcA1XUfyOm9xeHWL/rRxR+esrvate9EfJMCu6ivhuiOEUDSmTMwuLhTr7P4Thq2
	 Mgl6x1+vpC8xUBK3wDAkbysbqDBSlNh4l2cvOzzFPPQTiugiwngbIZW7MxSZoraJzyAci
	 t22GsvddCnxr4SJCTw3ryRdGlW4MIxD4ewJ3+9DG2ZRejqSoEkW/TPX9z02OJTcpUNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdWt5hUb;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5295D606A32F
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5295D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdWt5hUb
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso68006115ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246901; x=1796851701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pywi5/ZY6xi2Yx826S2crFr7TPUuTWtjduEDNP6WFww=;
        b=rdWt5hUbCOrP30SCSe7/JouVvCTOoU4fSjkubN0M2aT3sCmkcQLdqwQ4arI2X0Ocyu
         MbQx14IkrV0L74gy40bKl+08eqCcJaGTvyubZjP1LsLW7p9Xw35thyyK8lfX3/Rv8dzW
         1BCLyJqhjeP6x5dQP3oUWIpx56En5HL3334lhXucHbHmR+1Vl+rqTksb3MM22Tk6j77s
         /F8u5m6hz3YmaJs0UzQuOnY7au9mSfi7Ot98cW9+h+J2+SKZMl+Z59hpzTks6yjpTuga
         UrEdck47ipmlH7mKuWmdMl261Ux76NucUg2/TTpCnCV/oHA0Wy297hL46OCNLhrbnFIv
         QVhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246901; x=1796851701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pywi5/ZY6xi2Yx826S2crFr7TPUuTWtjduEDNP6WFww=;
        b=1er4vGBEJej523Pht0BcnyosfVjON0oBsz9nr99t9d9qqfFhgtOcOZ2gfctdYWw++u
         fef0OufsuyOb8hhSahCyB7QxMVJYYe2V9o5e5uhZPY4LiFzgtewiyMJWvYA41V6I2xG6
         wk/YF1f0UHPjDlb/WqGLIUqRdLE1+eI2sbyfnawbOtf/etSUTrk+in7Kohy8+vsMB9mn
         7q9TB+xm/1JKRoDgekpJdttp1aMDu/xhdpKXN/HCEIf7K9pnT5KP3HODjz4b9bI5YZ/a
         4m7TD/ytfWVn1ByQkNHbmYEukZhiLM/4760rFBKMgG5lrt66t+7UjJ3MAva6tR8uNb6x
         ZOeg==
X-Gm-Message-State: APuU4Z+BKMrD62mHP2l64xdTDEApYbpM7F+GLSdQOFCSDHmUlowFhrRe
	jRiEp7ohusL3B/RDehKNIvYRf1jgiqmUI0JkUCoJj9XY/s26N1aGUMDuKANzaw==
X-Gm-Gg: AZFdTZdcRfmg4CXKX77AvAYabwPRyq8aQ0viw05YDmvfU6Oat7bso/SOJ4E2qhjRkun
	MkgE2r0om6OOVArsBpmBKGMY+8uqSVsw+Lbe+e1JTJpfBybKjwEY1oJPahrG3DzN+Ea66O+BhoU
	3kpU4Zza1b7Lp352KffLUp6C8y+J3Anm/m99z5HMX5J/N4BR1rgFeJoF+VLMs9N8sOVpGcQDUcN
	FZ+JQY3HhNxaaqS5y1PFMkn7+XRBtbXqO1yPtqOtMaUx1m9+T+wbR9tNIJJID5VgYhXrEMR94Wp
	IENoUA7Bj0AAD3UpNAcWZuvkoE8QVrnue1mPEB3nm2Yj3PARvitziFPvGFzg1Novsywr5lWzeNj
	LfxKNR2IQxsRlxwFoYijXxgyjwnpDxVIe0Ct2iBa3dQB72I1nrZvupHx0MZyr73atvDA0CwwNXP
	YRpWL4XxfoYvVUe0vW4YpPTMNDSxPM40a9K8WcTdAl84bx4nRHpkwnAXvfHj87hiTfXVuMM07gF
	8ioWQzervhcIz3pE5hhTHeIHnp8fnLTrS7lXYdGgkqKDkp8tZlzyFp3ICIjdqXd2FgQEDL/gh8Q
	LXFbYhZvDPjM2nb3AB22KC6PkXEFseioZeHgyuHlIccuOVL4Oe4yxRF2razK0D9S6OOby1NbtmU
	n0IXue0ye3td6OpPs1SQYdGZsUdqrv6fPdMHHRs4B+HpvbUyVpEa2+sQTKGFAeUA5yxs7rXG6ig
	==
X-Received: by 2002:a17:903:41c2:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f03f1bff81mr472353415ad.38.1796246901258;
        Wed, 02 Dec 2026 13:28:21 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b7be3347sm149839145ad.15.2026.12.02.13.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:20 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 6/7] libbpf: Share subprogs in light skeletons
Date: Wed,  2 Dec 2026 21:27:42 +0000
Message-ID: <20261202212743.647706-7-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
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

A light skeleton has a copy of each called function in each program, and
so do signed programs, because their loader is a light skeleton.

The kernel is not known when the loader is generated. So emit the load
with entries first, and keep the loads of the copies. The loader skips
them when the programs have their fds already.

The records of the entries are in the blob, so the signature of the loader
covers them. The blob has the merged image on top of the copies.
For 172 objects of public projects:

               x86-64 code       blob, bytes
  copies           9131554          48438960
  shared           5917044          56340432

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/lib/bpf/bpf_gen_internal.h |  3 +-
 tools/lib/bpf/gen_loader.c       | 83 +++++++++++++++++++++++++++++---
 tools/lib/bpf/libbpf.c           | 50 ++++++++++++-------
 3 files changed, 111 insertions(+), 25 deletions(-)

diff --git a/tools/lib/bpf/bpf_gen_internal.h b/tools/lib/bpf/bpf_gen_internal.h
index 6fc3eb02f173..50e260b17651 100644
--- a/tools/lib/bpf/bpf_gen_internal.h
+++ b/tools/lib/bpf/bpf_gen_internal.h
@@ -51,6 +51,7 @@ struct bpf_gen {
 	__u32 nr_ksyms;
 	int fd_array;
 	int prog_fds;
+	bool has_entries;
 	int nr_fd_array;
 	/*
 	 * Maps with pointers to functions, that programs get their own copies
@@ -73,7 +74,7 @@ void bpf_gen__map_create(struct bpf_gen *gen,
 void bpf_gen__prog_load(struct bpf_gen *gen,
 			enum bpf_prog_type prog_type, const char *prog_name,
 			const char *license, struct bpf_insn *insns, size_t insn_cnt,
-			struct bpf_prog_load_opts *load_attr, int prog_idx);
+			struct bpf_prog_load_opts *load_attr);
 void bpf_gen__map_update_elem(struct bpf_gen *gen, int map_idx, void *value, __u32 value_size,
 			      __u64 flags);
 void bpf_gen__struct_ops_update_elem(struct bpf_gen *gen, int map_idx, void *value,
diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 749a86c43e7f..a0e399e0d1ab 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -995,10 +995,51 @@ static void info_blob_bswap(struct bpf_gen *gen, int func_info, int line_info,
 		bpf_core_relo_bswap(cr++);
 }
 
+/* if (!(reg op 0)) goto label */
+static int emit_goto_unless(struct bpf_gen *gen, int op, int reg)
+{
+	emit(gen, BPF_JMP_IMM(op, reg, 0, 1));
+	emit(gen, BPF_JMP_A(0));
+	return gen->insn_cur - gen->insn_start;
+}
+
+static void emit_label(struct bpf_gen *gen, int from)
+{
+	struct bpf_insn *insn = gen->insn_start + from;
+	int off = (gen->insn_cur - gen->insn_start - from) / 8;
+
+	if (!gen->error)
+		insn[-1] = is_simm16(off) ? BPF_JMP_A(off) : BPF_JMP32_A(off);
+}
+
+/* The kernel wants them right after the attr */
+static int add_entries(struct bpf_gen *gen, struct bpf_prog_load_opts *load_attr)
+{
+	struct bpf_prog_entry *e, *src = load_attr->entries;
+	int i, off = add_data(gen, src, load_attr->entry_cnt * sizeof(*e));
+
+	for (i = 0, e = gen->data_start + off; i < load_attr->entry_cnt && !gen->error; i++, e++) {
+		e->insn_off = tgt_endian(e->insn_off);
+		e->prog_type = tgt_endian(e->prog_type);
+		e->prog_flags = tgt_endian(e->prog_flags);
+		e->expected_attach_type = tgt_endian(e->expected_attach_type);
+		e->attach_btf_id = tgt_endian(e->attach_btf_id);
+		e->prog_fd = 0;
+	}
+	return off;
+}
+
+#define entry_field(entries, i, field) \
+	(entries + i * sizeof(struct bpf_prog_entry) + offsetof(struct bpf_prog_entry, field))
+
+/*
+ * A load with entries is for the next program and for those with the indexes in
+ * prog_fd of the entries. It can fail. Their own loads are skipped when it does not.
+ */
 void bpf_gen__prog_load(struct bpf_gen *gen,
 			enum bpf_prog_type prog_type, const char *prog_name,
 			const char *license, struct bpf_insn *insns, size_t insn_cnt,
-			struct bpf_prog_load_opts *load_attr, int prog_idx)
+			struct bpf_prog_load_opts *load_attr)
 {
 	int func_info_tot_sz = load_attr->func_info_cnt *
 			       load_attr->func_info_rec_size;
@@ -1008,20 +1049,29 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 			       sizeof(struct bpf_core_relo);
 	int prog_load_attr, license_off, insns_off, func_info, line_info, core_relos;
 	int attr_size = offsetofend(union bpf_attr, core_relo_rec_size);
+	int i, entries = 0, entry_cnt = load_attr->entry_cnt, out = 0;
 	union bpf_attr attr;
 
+	if (entry_cnt) {
+		attr_size = offsetofend(union bpf_attr, entry_rec_size);
+	} else if (gen->has_entries) {
+		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_0, BPF_PSEUDO_MAP_IDX_VALUE,
+						 0, 0, 0, blob_prog_fd_off(gen, gen->nr_progs)));
+		emit(gen, BPF_LDX_MEM(BPF_W, BPF_REG_0, BPF_REG_0, 0));
+		out = emit_goto_unless(gen, BPF_JEQ, BPF_REG_0);
+	}
+
 	memset(&attr, 0, attr_size);
 	/* add license string to blob of bytes */
 	license_off = add_data(gen, license, strlen(license) + 1);
 	/* add insns to blob of bytes */
 	insns_off = add_data(gen, insns, insn_cnt * sizeof(struct bpf_insn));
-	pr_debug("gen: prog_load: prog_idx %d type %u insn off %d insns_cnt %zu license off %d\n",
-		 prog_idx, prog_type, insns_off, insn_cnt, license_off);
+	pr_debug("gen: prog_load: prog_idx %u type %u insn off %d insns_cnt %zu license off %d\n",
+		 gen->nr_progs, prog_type, insns_off, insn_cnt, license_off);
 
 	/* convert blob insns to target endianness */
 	if (gen->swapped_endian && !gen->error) {
 		struct bpf_insn *insn = gen->data_start + insns_off;
-		int i;
 
 		for (i = 0; i < insn_cnt; i++, insn++)
 			bpf_insn_bswap(insn);
@@ -1061,7 +1111,14 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 		info_blob_bswap(gen, func_info, line_info, core_relos, load_attr);
 
 	libbpf_strlcpy(attr.prog_name, prog_name, sizeof(attr.prog_name));
+	attr.entry_cnt = tgt_endian(load_attr->entry_cnt);
+	attr.entry_rec_size = tgt_endian(load_attr->entry_rec_size);
 	prog_load_attr = add_data(gen, &attr, attr_size);
+	if (entry_cnt) {
+		entries = add_entries(gen, load_attr);
+		attr_size = gen->data_cur - gen->data_start - prog_load_attr;
+		emit_rel_store(gen, attr_field(prog_load_attr, entries), entries);
+	}
 	pr_debug("gen: prog_load: attr: off %d size %d\n",
 		 prog_load_attr, attr_size);
 
@@ -1097,6 +1154,9 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 		/* attach_btf_id is a struct in the BTF of the object */
 		move_stack2blob(gen, attr_field(prog_load_attr, attach_btf_obj_fd), 4,
 				stack_off(btf_fd));
+	for (i = 0; i < entry_cnt && prog_type == BPF_PROG_TYPE_STRUCT_OPS; i++)
+		move_stack2blob(gen, entry_field(entries, i, attach_btf_obj_fd), 4,
+				stack_off(btf_fd));
 	if (gen->attach_kind) {
 		emit_find_attach_target(gen);
 		/* populate union bpf_attr with btf_id and btf_obj_fd found by helper */
@@ -1119,12 +1179,23 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 				    attr_field(prog_load_attr, attach_btf_obj_fd));
 		gen->attach_kind = 0;
 	}
-	emit_check_err(gen);
+	if (entry_cnt)
+		out = emit_goto_unless(gen, BPF_JSGE, BPF_REG_7);
+	else
+		emit_check_err(gen);
 	/* remember prog_fd in the blob, if successful */
 	emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_1, BPF_PSEUDO_MAP_IDX_VALUE,
 					 0, 0, 0, blob_prog_fd_off(gen, gen->nr_progs)));
 	emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_1, BPF_REG_7, 0));
-	gen->nr_progs++;
+	for (i = 0; i < entry_cnt; i++)
+		move_blob2blob(gen, blob_prog_fd_off(gen, load_attr->entries[i].prog_fd), 4,
+			       entry_field(entries, i, prog_fd));
+	if (out)
+		emit_label(gen, out);
+	if (entry_cnt)
+		gen->has_entries = true;
+	else
+		gen->nr_progs++;
 }
 
 /*
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 54bebd9215c3..1ab2d2817049 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -8797,8 +8797,7 @@ static int bpf_object_load_prog(struct bpf_object *obj, struct bpf_program *prog
 
 	if (obj->gen_loader) {
 		bpf_gen__prog_load(obj->gen_loader, prog->type, prog->name,
-				   license, insns, insns_cnt, &load_attr,
-				   prog - obj->programs);
+				   license, insns, insns_cnt, &load_attr);
 		*prog_fd = -1;
 		return 0;
 	}
@@ -9141,6 +9140,19 @@ static int bpf_program_record_relos(struct bpf_program *prog)
 	return 0;
 }
 
+/* The loader keeps the fds of the programs in the order of bpf_object__load_progs() */
+static int bpf_program_gen_idx(const struct bpf_program *prog)
+{
+	const struct bpf_program *p;
+	int idx = 0;
+
+	for (p = prog->obj->programs; p != prog; p++)
+		if (!prog_is_subprog(prog->obj, p) &&
+		    p->load_strategy == BPF_PROG_LOAD_STRATEGY_AUTO)
+			idx++;
+	return idx;
+}
+
 /* The struct_ops map that has the program. NULL if there is none, or more than one. */
 static struct bpf_map *find_prog_st_ops_map(struct bpf_object *obj, struct bpf_program *prog)
 {
@@ -9275,9 +9287,12 @@ static int append_shared_func(struct bpf_program *img, struct bpf_program *prog,
 	err = save_subprog_offsets(img, func);
 	for (i = 0; i < prog->nr_reloc && !err; i++) {
 		relo = prog->reloc_desc[i];
-		if (relo.type != RELO_INSN_ARRAY || relo.insn_idx < from || relo.insn_idx >= to)
+		if (relo.insn_idx < from || relo.insn_idx >= to)
 			continue;
 		relo.insn_idx += off - from;
+		img->reloc_desc[img->nr_reloc++] = relo;
+		if (relo.type != RELO_INSN_ARRAY)
+			continue;
 		err = create_jt_map(prog->obj, img, &relo);
 		img->insns[relo.insn_idx].imm = err;
 		err = min(err, 0);
@@ -9295,6 +9310,7 @@ static int append_shared_prog(struct bpf_program *img, struct bpf_program *prog)
 {
 	size_t old_cnt = img->insns_cnt, cnt = old_cnt + prog->subprogs[0].sub_insn_off, end;
 	struct bpf_program *subprog;
+	struct reloc_desc *relos;
 	struct bpf_insn *insns;
 	int i, err;
 
@@ -9311,6 +9327,11 @@ static int append_shared_prog(struct bpf_program *img, struct bpf_program *prog)
 		return -ENOMEM;
 	img->insns = insns;
 	img->insns_cnt = cnt;
+	relos = libbpf_reallocarray(img->reloc_desc, img->nr_reloc + prog->nr_reloc,
+				    sizeof(*relos));
+	if (!relos)
+		return -ENOMEM;
+	img->reloc_desc = relos;
 
 	err = append_shared_func(img, prog, prog, 0, prog->subprogs[0].sub_insn_off);
 	for (i = 0; i < prog->subprog_cnt && !err; i++) {
@@ -9339,6 +9360,8 @@ static void bpf_object_load_shared(struct bpf_object *obj, struct bpf_program *f
 	first->can_share = false;
 	img.insns = img.func_info = img.line_info = img.subprogs = NULL;
 	img.insns_cnt = img.func_info_cnt = img.line_info_cnt = img.subprog_cnt = 0;
+	img.reloc_desc = NULL;
+	img.nr_reloc = 0;
 	for (i = 0; i < obj->nr_programs; i++)
 		obj->programs[i].sub_insn_off = 0;
 
@@ -9360,16 +9383,19 @@ static void bpf_object_load_shared(struct bpf_object *obj, struct bpf_program *f
 			entry->expected_attach_type = prog->expected_attach_type;
 			entry->attach_btf_id = prog->attach_btf_id;
 			entry->attach_btf_obj_fd = prog->attach_btf_obj_fd;
+			entry->prog_fd = obj->gen_loader ? bpf_program_gen_idx(prog) : 0;
 			libbpf_strlcpy(entry->prog_name, prog->name, sizeof(entry->prog_name));
 		}
 	} while (cnt != img.entry_cnt);
 
+	if (!err && cnt && obj->gen_loader)
+		bpf_program_record_relos(&img);
 	if (!err && cnt)
 		err = bpf_object_load_prog(obj, &img, img.insns, img.insns_cnt,
 					   obj->license, obj->kern_version, &first->fd);
 	if (cnt)
 		pr_debug("prog '%s': load with %u entries: %s\n", first->name, cnt, errstr(err));
-	for (i = 0; i < cnt && !err; i++) {
+	for (i = 0; i < cnt && !err && !obj->gen_loader; i++) {
 		progs[i]->fd = img.entries[i].prog_fd;
 		bpf_object__bind_rodata(obj, progs[i], progs[i]->fd);
 	}
@@ -9381,6 +9407,7 @@ static void bpf_object_load_shared(struct bpf_object *obj, struct bpf_program *f
 	free(img.func_info);
 	free(img.line_info);
 	free(img.subprogs);
+	free(img.reloc_desc);
 }
 
 static int
@@ -9391,7 +9418,7 @@ bpf_object__load_progs(struct bpf_object *obj, int log_level)
 	int err;
 
 	bpf_object__for_each_program(prog, obj)
-		prog->can_share = !obj->gen_loader && !log_level && prog_can_share(obj, prog);
+		prog->can_share = !log_level && prog_can_share(obj, prog);
 
 	for (i = 0; i < obj->nr_programs; i++) {
 		prog = &obj->programs[i];
@@ -10099,19 +10126,6 @@ static int bpf_map_prepare_vdata(const struct bpf_map *map)
 	return 0;
 }
 
-/* The loader keeps the fds of the programs in the order of bpf_object__load_progs() */
-static int bpf_program_gen_idx(const struct bpf_program *prog)
-{
-	const struct bpf_program *p;
-	int idx = 0;
-
-	for (p = prog->obj->programs; p != prog; p++)
-		if (!prog_is_subprog(prog->obj, p) &&
-		    p->load_strategy == BPF_PROG_LOAD_STRATEGY_AUTO)
-			idx++;
-	return idx;
-}
-
 static int bpf_map_gen_struct_ops_update(struct bpf_map *map)
 {
 	struct bpf_struct_ops *st_ops = map->st_ops;
-- 
2.55.0

