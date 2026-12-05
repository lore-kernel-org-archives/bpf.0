Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432729;
	b=mFK396hL2dO/q1aY+9MmQoeqJmHByPORdr9FxwwV6jgd17wEei5BRpe5+qjRzaNKuM+K
	 iIKEGIE485Gs/08NIfGPZP1gJK5bQf/j3Fh99JwN6Bvo2zxViPvJSjbwOcKh8dR4mDwup
	 4HOh1DMPVlZLcQyVScnZ1mvHc4ct+eMH2Sv3z86ax0Yv/lUknH10L7kSG7BO7yM6l8LjC
	 odcKUNpSP+1TVbVEDAc5WKvEQRMzFzAsOqLEKzwPh3qHFY84USPHlpSkvpHm1p7tXeKQl
	 3alDkPU+IH1y8mpvARuggx3BPamQtOlfbudHAZW76ncpcQngjRj1dAQ75IlZMTcbJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8wHUReU7BBljaFbUx3h4BoXC8+4phFHrLRYW+cotKk=;
	b=T7EHIzXcuKlgmtTeP/Md2OPmYc0ZqpjXs0KbhoF1hsHAl2C45RRnlNEN7Oj3Kk+HA8B9
	 80130dBI3bsCfQlgKlKVbmOJV057NN/ARqiWIo3WTHF1AqyMXIvWbrT1jH5t3ow0/MuxF
	 EyCHWD9Yg0I1E8x5BaCVygTZgKolIDGJKirdWrZ9XsF2Jkf2T4J3y07VWnjISrMBBswGn
	 403Ibjbm55XoxgmC3q+YZen3NENXzKFW6a+RtMv4ACzqiAjrbGFlao9gN+x0x328HMikl
	 ttEXxrpBXvbMnG4tLqsgIG08gN9Bku/hwcbYqp0A9cqrWVa3UzChEAtJOisirIxoIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tn/RtcvW";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA8C606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tn/RtcvW
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so11544205ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432729; x=1797037529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8wHUReU7BBljaFbUx3h4BoXC8+4phFHrLRYW+cotKk=;
        b=tn/RtcvWh37SSAe757+eQSwz1I5LoaFqJUgP/hvT2mAn76ujAYNRd3jUbxXYyMfudM
         rNtuR2tTIHrHxzV5UenPfN43sTkAVkGZo0HdL+g9HYhmh6lqdNUNRkhl5dkXqhAN8l4K
         UXh0dfrrCA+DJl5+TRnmfL8zCyiOg7LxDpk0UoshNIiK4q//aALWsZBzYfn05IO4SiC5
         UbQqUVovd3SNYRs4URuRx0NzzkJKE5W9PZnKiUdvjO1OUBJ03DcsBHH0wzD1UbbIMIxC
         CJhyS/LTgLQZGRTwFh582gJ5qLTMuGnitPBu2xZ4NB8EVddW2On5hfmRjaHI9zVLHqhu
         ZjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432729; x=1797037529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8wHUReU7BBljaFbUx3h4BoXC8+4phFHrLRYW+cotKk=;
        b=goT8vrRYyUOOG4MW6yk8J9g87ArtEKMGIDfAZEruSNxuaZ8epOVQXlOk/EuGrn7ian
         t1xMH+wX6P6JAPD7MkRP12hp/GQ1mfhKCxBK8IC6If9C8YFZc+T6Jr4IYDxBeBkL4eRK
         NGEzfq1yUdRyDXtuL5rYTNxpNapa7VaFmfm9CxhFQgD7yRSZXH3PI7mrYqSC3lJ6bFqs
         pCNQGFYZdJ0C72lPax0AwubsmmEJr/ip6/vNVNj8CGm3jXKwQhu+Gd0KXDy78GM5XNsQ
         FOeD9KLU1q6eUOn5jslvUD0StT5LIoWrF16W/xHEj7YOc18d7M0AfPvHbNV6Vr64yI83
         C7Pw==
X-Gm-Message-State: AB4q+uEru8rUMM0nzJoKAqYWzAoQzlfJA+gQniXYxlja1ueIgMRSp/+v
	jVteDrWmmVAKV+8DXp4mIbTToap1I/3ub4KEah2nc+7RvZdmZ6fUWE8X+Tkg+g==
X-Gm-Gg: AZFdTZcU6NPtmrwweuufEE1Bdld8pFFYFJ8QKb58wCUuJ9qRGI3BOf0Xj2L19w+I7qN
	wgzuOVjcvBVYjwX8KrNStuTasic/g0rSMK8Dji3VSkdymknz1Qw+16ZPbl9/pcR3caReTWCVbdK
	RbDgfesEiDyxMFAI5ggyhtWA8oF59IFWnNFOrt75k/OudCiVBac1eMMHX9U6M335NCGjLuMNq2O
	qDMKp6SY8q/vOnjktbYXMBtUS179P8wczKXeACuR3m7RrrrGKJNGbNOrmkdiQZZ/pzoRUyoW0IA
	sN4sN0pc24VFtCLGNQ0wBbLQrLxNVF+/8I/q4CD1ASwfaxnB2HDTnZu/HSKAx3hqwMQb7KnLwVH
	s20M6ccVPvIb3KN4/SoXY4zHFas9J/30eU7nFwG+6wrCtPbtz8mpqKnjpiuKeTgh1OCjdE1rS0L
	yM++e4abV/9xnpMOqVzm1ZY0xEgpcTB+midEUzCYwxxGU1MJqrU/r6KxkDuBNYrZBoV6yLzwX0y
	OnvV2YeazjB9AwNUckMsNfMJPSvjQ6q5mDWFrJFn/qgVTB2yWR9k/WgeQdei8d7eVpqWexU0+Dw
	lCH+qg16O434IEugHEavXVm7u/uAnFG4ibinOoVSrjHsJACQwZKGnTWfExg0IVwk97CaIfh6rSy
	g1kClfGlwP1XE+D64/Dz0eeiZYTfGjlz7yANerWUkBx3EyQhtrAX1u5hV+rNZc33HmAM2qSA0PV
	lIgGG2olW2weUiZyi4gsFs
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b5e06392f9mr2827932a91.36.1796432728309;
        Fri, 04 Dec 2026 17:05:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm6173537a91.9.2026.12.04.17.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:05:27 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/4] libbpf, bpftool: Keep places of programs and maps in light skeletons
Date: Sat,  5 Dec 2026 01:05:16 +0000
Message-ID: <20261205010519.2565529-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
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

A light skeleton has a field for each program. The loader stores the fds
in the order of loads, so a program that is not loaded shifts all that
are behind it:

  SEC("?raw_tp/sys_enter") int a(void *ctx)  progs.a.prog_fd = fd of b
  SEC("syscall")           int b(void *ctx)  progs.b.prog_fd = 0

A map that is not created, SEC("?.struct_ops.link"), fails the generation
with "nr_progs nr_maps mismatch". SEC("?raw_tp") crashes bpftool, retsnoop
and wprof have it.

Index programs and maps by their places in the object. The fd of what is
not loaded stays 0 and the skeleton doesn't attach it. An insn that refers
to such a map is poisoned, as it is without the loader.

The count of maps was also what refused reused maps. Check it directly.
It fails earlier now, so reset the fake fd of BTF. Otherwise close of
the object closes fd 0.

A struct_ops map turns on its SEC("?struct_ops/...") programs. Count them
when fd_array is sized for maps with pointers to functions.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/bpftool/gen.c          |  7 +++++--
 tools/lib/bpf/bpf_gen_internal.h |  4 ++--
 tools/lib/bpf/gen_loader.c       | 29 +++++++++--------------------
 tools/lib/bpf/libbpf.c           | 28 ++++++++++++++++++++--------
 4 files changed, 36 insertions(+), 32 deletions(-)

diff --git a/tools/bpf/bpftool/gen.c b/tools/bpf/bpftool/gen.c
index da5f7c9d99ab..97b2a06f6ca0 100644
--- a/tools/bpf/bpftool/gen.c
+++ b/tools/bpf/bpftool/gen.c
@@ -573,6 +573,7 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 	char ident[256];
 
 	bpf_object__for_each_program(prog, obj) {
+		enum bpf_prog_type type = BPF_PROG_TYPE_UNSPEC;
 		const char *tp_name;
 
 		codegen("\
@@ -584,7 +585,9 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 				int prog_fd = skel->progs.%2$s.prog_fd;		    \n\
 			", obj_name, bpf_program__name(prog));
 
-		switch (bpf_program__type(prog)) {
+		if (bpf_program__autoload(prog))
+			type = bpf_program__type(prog);
+		switch (type) {
 		case BPF_PROG_TYPE_RAW_TRACEPOINT:
 			tp_name = strchr(bpf_program__section_name(prog), '/') + 1;
 			printf("\tint fd = skel_raw_tracepoint_open(\"%s\", prog_fd);\n", tp_name);
@@ -656,7 +659,7 @@ static void codegen_attach_detach(struct bpf_object *obj, const char *obj_name)
 			continue;
 		if (bpf_map__type(map) != BPF_MAP_TYPE_STRUCT_OPS)
 			continue;
-		if (!(bpf_map__map_flags(map) & BPF_F_LINK))
+		if (!(bpf_map__map_flags(map) & BPF_F_LINK) || !bpf_map__autocreate(map))
 			continue;
 
 		codegen("\
diff --git a/tools/lib/bpf/bpf_gen_internal.h b/tools/lib/bpf/bpf_gen_internal.h
index 50e260b17651..e8b5d74a0759 100644
--- a/tools/lib/bpf/bpf_gen_internal.h
+++ b/tools/lib/bpf/bpf_gen_internal.h
@@ -38,7 +38,7 @@ struct bpf_gen {
 	bool swapped_endian;
 	ssize_t cleanup_label;
 	__u32 nr_progs;
-	__u32 nr_maps;
+	__u32 prog_idx; /* of the next load */
 	int log_level;
 	int error;
 	struct ksym_relo_desc *relos;
@@ -64,7 +64,7 @@ struct bpf_gen {
 
 void bpf_gen__init(struct bpf_gen *gen, int log_level, int nr_progs, int nr_maps,
 		   int max_func_ptr_maps, int nr_kfuncs);
-int bpf_gen__finish(struct bpf_gen *gen, int nr_progs, int nr_maps);
+int bpf_gen__finish(struct bpf_gen *gen);
 void bpf_gen__free(struct bpf_gen *gen);
 void bpf_gen__load_btf(struct bpf_gen *gen, const void *raw_data, __u32 raw_size);
 void bpf_gen__map_create(struct bpf_gen *gen,
diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index a031e97c7b4c..9d0009ac998f 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -127,6 +127,7 @@ void bpf_gen__init(struct bpf_gen *gen, int log_level, int nr_progs, int nr_maps
 				 (nr_maps + max_func_ptr_maps + 1 + nr_kfuncs) * sizeof(int));
 	gen->prog_fds = add_data(gen, NULL, nr_progs * sizeof(int));
 	gen->log_level = log_level;
+	gen->nr_progs = nr_progs;
 	gen->nr_obj_maps = nr_maps;
 	gen->max_func_ptr_maps = max_func_ptr_maps;
 	/* their fds are closed like the fds of the maps of the object when loading fails */
@@ -371,16 +372,10 @@ static void emit_sys_close_blob(struct bpf_gen *gen, int blob_off)
 	__emit_sys_close(gen);
 }
 
-int bpf_gen__finish(struct bpf_gen *gen, int nr_progs, int nr_maps)
+int bpf_gen__finish(struct bpf_gen *gen)
 {
 	int i;
 
-	if (nr_progs < gen->nr_progs || nr_maps != gen->nr_maps) {
-		pr_warn("nr_progs %d/%u nr_maps %d/%u mismatch\n",
-			nr_progs, gen->nr_progs, nr_maps, gen->nr_maps);
-		gen->error = -EFAULT;
-		return gen->error;
-	}
 	emit_sys_close_stack(gen, stack_off(btf_fd));
 	/* programs hold their maps with pointers to functions, nothing else needs them */
 	for (i = 0; i < gen->nr_func_ptr_maps; i++)
@@ -388,11 +383,11 @@ int bpf_gen__finish(struct bpf_gen *gen, int nr_progs, int nr_maps)
 	for (i = 0; i < gen->nr_progs; i++)
 		move_blob2ctx(gen,
 			      sizeof(struct bpf_loader_ctx) +
-			      sizeof(struct bpf_map_desc) * gen->nr_maps +
+			      sizeof(struct bpf_map_desc) * gen->nr_obj_maps +
 			      sizeof(struct bpf_prog_desc) * i +
 			      offsetof(struct bpf_prog_desc, prog_fd), 4,
 			      blob_prog_fd_off(gen, i));
-	for (i = 0; i < gen->nr_maps; i++)
+	for (i = 0; i < gen->nr_obj_maps; i++)
 		move_blob2ctx(gen,
 			      sizeof(struct bpf_loader_ctx) +
 			      sizeof(struct bpf_map_desc) * i +
@@ -492,7 +487,7 @@ void bpf_gen__map_create(struct bpf_gen *gen,
 {
 	int attr_size = offsetofend(union bpf_attr, map_extra);
 	bool close_inner_map_fd = false;
-	int map_create_attr, idx;
+	int map_create_attr;
 	union bpf_attr attr;
 
 	memset(&attr, 0, attr_size);
@@ -559,13 +554,9 @@ void bpf_gen__map_create(struct bpf_gen *gen,
 		 */
 		emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_10, BPF_REG_7,
 				      stack_off(inner_map_fd)));
-	} else if (map_idx != gen->nr_maps) {
-		gen->error = -EDOM; /* internal bug */
-		return;
 	} else {
-		idx = gen->nr_maps++;
 		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_1, BPF_PSEUDO_MAP_IDX_VALUE,
-						 0, 0, 0, blob_fd_array_off(gen, idx)));
+						 0, 0, 0, blob_fd_array_off(gen, map_idx)));
 		emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_1, BPF_REG_7, 0));
 	}
 	if (close_inner_map_fd)
@@ -1058,7 +1049,7 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 		attr_size = offsetofend(union bpf_attr, entry_rec_size);
 	} else if (gen->has_entries) {
 		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_0, BPF_PSEUDO_MAP_IDX_VALUE,
-						 0, 0, 0, blob_prog_fd_off(gen, gen->nr_progs)));
+						 0, 0, 0, blob_prog_fd_off(gen, gen->prog_idx)));
 		emit(gen, BPF_LDX_MEM(BPF_W, BPF_REG_0, BPF_REG_0, 0));
 		out = emit_goto_unless(gen, BPF_JEQ, BPF_REG_0);
 	}
@@ -1069,7 +1060,7 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 	/* add insns to blob of bytes */
 	insns_off = add_data(gen, insns, insn_cnt * sizeof(struct bpf_insn));
 	pr_debug("gen: prog_load: prog_idx %u type %u insn off %d insns_cnt %zu license off %d\n",
-		 gen->nr_progs, prog_type, insns_off, insn_cnt, license_off);
+		 gen->prog_idx, prog_type, insns_off, insn_cnt, license_off);
 
 	/* convert blob insns to target endianness */
 	if (gen->swapped_endian && !gen->error) {
@@ -1187,7 +1178,7 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 		emit_check_err(gen);
 	/* remember prog_fd in the blob, if successful */
 	emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_1, BPF_PSEUDO_MAP_IDX_VALUE,
-					 0, 0, 0, blob_prog_fd_off(gen, gen->nr_progs)));
+					 0, 0, 0, blob_prog_fd_off(gen, gen->prog_idx)));
 	emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_1, BPF_REG_7, 0));
 	for (i = 0; i < entry_cnt; i++)
 		move_blob2blob(gen, blob_prog_fd_off(gen, load_attr->entries[i].prog_fd), 4,
@@ -1196,8 +1187,6 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 		emit_label(gen, out);
 	if (entry_cnt)
 		gen->has_entries = true;
-	else
-		gen->nr_progs++;
 }
 
 /*
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 8ed4786e0e51..9ff6a580078d 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5919,6 +5919,12 @@ bpf_object__create_maps(struct bpf_object *obj)
 			}
 		}
 
+		if (map->reused && obj->gen_loader) {
+			pr_warn("map '%s': gen_loader does not support reused maps\n", map->name);
+			err = -EOPNOTSUPP;
+			goto err_out;
+		}
+
 		if (map->reused) {
 			pr_debug("map '%s': skipping creation (preset fd=%d)\n",
 				 map->name, map->fd);
@@ -6881,7 +6887,7 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 		switch (relo->type) {
 		case RELO_LD64:
 			map = &obj->maps[relo->map_idx];
-			if (obj->gen_loader) {
+			if (obj->gen_loader && map->autocreate) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX;
 				insn[0].imm = relo->map_idx;
 			} else if (map->autocreate) {
@@ -6912,7 +6918,7 @@ bpf_object__relocate_data(struct bpf_object *obj, struct bpf_program *prog)
 				insn[0].src_reg = obj->gen_loader ? BPF_PSEUDO_MAP_IDX_VALUE :
 								    BPF_PSEUDO_MAP_VALUE;
 				insn[0].imm = map_fd;
-			} else if (obj->gen_loader) {
+			} else if (obj->gen_loader && map->autocreate) {
 				insn[0].src_reg = BPF_PSEUDO_MAP_IDX_VALUE;
 				insn[0].imm = relo->map_idx;
 			} else if (map->autocreate) {
@@ -9140,16 +9146,14 @@ static int bpf_program_record_relos(struct bpf_program *prog)
 	return 0;
 }
 
-/* The loader keeps the fds of the programs in the order of bpf_object__load_progs() */
+/* The place of the program in a skeleton */
 static int bpf_program_gen_idx(const struct bpf_program *prog)
 {
 	const struct bpf_program *p;
 	int idx = 0;
 
 	for (p = prog->obj->programs; p != prog; p++)
-		if (!prog_is_subprog(prog->obj, p) &&
-		    p->load_strategy == BPF_PROG_LOAD_STRATEGY_AUTO)
-			idx++;
+		idx += !prog_is_subprog(prog->obj, p);
 	return idx;
 }
 
@@ -9430,6 +9434,9 @@ bpf_object__load_progs(struct bpf_object *obj, int log_level)
 		}
 		prog->log_level |= log_level;
 
+		if (obj->gen_loader)
+			obj->gen_loader->prog_idx = bpf_program_gen_idx(prog);
+
 		bpf_object_load_shared(obj, prog);
 		if (prog->fd >= 0)
 			continue;
@@ -10275,6 +10282,9 @@ static int bpf_object_prepare(struct bpf_object *obj, const char *target_btf_pat
 	err = err ? : bpf_object_prepare_progs(obj);
 
 	if (err) {
+		/* it's a fake fd 0 */
+		if (obj->gen_loader && obj->btf)
+			btf__set_fd(obj->btf, -1);
 		bpf_object_unpin(obj);
 		bpf_object_unload(obj);
 		obj->state = OBJ_LOADED;
@@ -10308,6 +10318,7 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 		 * Every program that has callx may get a copy of every map with
 		 * pointers to functions. Which functions a program calls is not
 		 * known yet. Any of them may call the ones that have callx.
+		 * Nor is it known which programs struct_ops maps turn on.
 		 */
 		for (i = 0; i < obj->nr_maps; i++)
 			if (obj->maps[i].autocreate && obj->maps[i].func_ptr_cnt)
@@ -10317,7 +10328,8 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 			    prog_has_callx(&obj->programs[i]))
 				text_has_callx = true;
 		for (i = 0; i < obj->nr_programs; i++)
-			if (obj->programs[i].load_strategy != BPF_PROG_LOAD_STRATEGY_DISABLED &&
+			if ((obj->programs[i].load_strategy != BPF_PROG_LOAD_STRATEGY_DISABLED ||
+			     obj->programs[i].type == BPF_PROG_TYPE_STRUCT_OPS) &&
 			    !prog_is_subprog(obj, &obj->programs[i]) &&
 			    (text_has_callx || prog_has_callx(&obj->programs[i])))
 				nr_progs++;
@@ -10344,7 +10356,7 @@ static int bpf_object_load(struct bpf_object *obj, int extra_log_level, const ch
 		if (obj->btf)
 			btf__set_fd(obj->btf, -1);
 		if (!err)
-			err = bpf_gen__finish(obj->gen_loader, obj->nr_programs, obj->nr_maps);
+			err = bpf_gen__finish(obj->gen_loader);
 	}
 
 	bpf_object_post_load_cleanup(obj, false /* !force */);
-- 
2.55.0

