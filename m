Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146426;
	b=DFEQDyx0RuCMAcd96BlpiU1PBVIZKeB/vfpPpR1b705TmGWRGQvCCeo5KpNqSUyPVAtN
	 OH6KnBZf+u3dZ+rIEPjVTMMGUccFo3iI6iRLNLlRvJIgqZDHiqm34+8z5J72Yn8uyO/Pc
	 0icYuurN6085foG63AXehusIP8zWzhX/MOGHvbZRCnx8YYOA+R3aJwJoESvGkW2IQZR20
	 9Kw6bDBt9mg69ewC2azq39XTpIi4EiVCtCAg96y61KI0g/DJXCxg9rlmWyYvImlpaNZZL
	 Vxf++AQAFfbmpvldGwKQh5ntOe7bzQ1skiSbnBPIShZsD3euoFpwbO3rapA6CXUa7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=STGratr6bgWUr6z82Sht+KAKNxnwVhtbscxzJVs0/S4=;
	b=4H+4KCe8MOOJxNW52BO3kuRUCGeLZ11Ikw4sQMNbtFa5RWoyzbdxIMryfMhlMYGmeFD/
	 toN+qoWSYi9GZLCRgYCURD8nI088y4wlTIM1stFwroa3LCtLJcGhRO4zyuRd6Hr/s7oy5
	 bod8N0P9vSv/YZAROnnc6NYgCKsgow8dQO9qzxF1E/L/86mR7wpLkubPYRry/Qd88Lmy+
	 S1JpGcsdyjqK/5cUdrA+bA9luY3TNu6+S3iyXipdzWAY+a2AgphF6i2kC4r3KzEL+4Rqz
	 cpPD5ODuSVIEyNreDOyQ9sw/OnNjfz/TOcdxf3MGW5GZeMbQnbdRWcsuv5iJmIYj40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XjeCEGBd;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698BD606A331
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 17:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698BD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--sidnayyar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XjeCEGBd
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so1734394585a.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 09:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146425; x=1796751225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STGratr6bgWUr6z82Sht+KAKNxnwVhtbscxzJVs0/S4=;
        b=XjeCEGBdrQm06xBN/5TvNif8AUS16y8zy9O4rCWzVZysRA1y0Mqt3F27gSyr2r01kF
         rO1dl6b3OAX/FJVnrecT3j7S23xclcrzvWAtUnXLDdb4EGd1F0WbddRSv5T3TkI6Y5dW
         cDME1ar6kVtqK+JLxQU9Qdfemsk+m00XoEgXzf/y1+tK9mvctPgEmqcmQhdXt9WwdKqv
         zFkjJ+PTygw2cZtUUF8euX2bRW1k6nJDIfOZ97RwWdwKjI0JIcR8PBM3f/pCbJsCpuTK
         UHu7vWLEb8JDAy3e+6lQa74amVPcaPsZQzv2IXRlNKJtGMBUWDcSFKmKESDBGr2RWuSE
         nymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146425; x=1796751225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STGratr6bgWUr6z82Sht+KAKNxnwVhtbscxzJVs0/S4=;
        b=wrj66MJUuxdNITSdUhPlHVnJKVVgOigomt06YVESDjLmkzeTRnPi/7FtiEZ9ZEvMiK
         o+QiLAXgKuV9yfzQ0s6vWsy3yBrz5z64eXygdf8l8JGBvgZ83UppZsHRp7zCAv6EHl1i
         Kl6kuLsPw1aqfYVt18oDND9g08elIRGQzORaKWYf7PwhobQqg1cm4GJDy6MB1lDRIwlM
         jhMtdZ4xK1ektGRjA2zgU+c77kz7ELGWRkxOR5soHI7AN6dhYGh0K071RbpUCf8gym+k
         Vh1uSmplacexhxTRUmgpuhMEJUS7cV3FS3OD4dp8ewEHqKyULTQ5Y2wuVG5HyAPsWpml
         e9Jg==
X-Gm-Message-State: APuU4Z/HBxEO2y9yvT1XKDrv1lOzfjDVy1T7sLNtK7qF6ES5XkneWK+Q
	tzi+T5vIDi1tSzPv44PC5UM5NwoGKt7Yonveyle16ZvioNsFaJsoljzwWumxYfk2iealF9Yqy4n
	A6ubJGHbX4kERYErTig==
X-Received: from qkaw28-n1.prod.google.com ([2002:a05:620a:a2dc:10b0:949:a126:3644])
 (user=sidnayyar job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:44c4:b0:949:68b6:db42 with SMTP id af79cd13be357-949ba966a29mr7302880285a.23.1796146424991;
 Tue, 01 Dec 2026 09:33:44 -0800 (PST)
Date: Tue, 01 Dec 2026 17:33:38 +0000
In-Reply-To: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-lskel-struct-ops-v3-2-057f3d23ac0c@google.com>
Subject: [PATCH bpf-next v3 2/4] libbpf: Support struct_ops in light skeleton loader
From: Siddharth Nayyar <sidnayyar@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>, 
	Giuliano Procida <gprocida@google.com>, Neill Kapron <nkapron@google.com>, 
	"=?utf-8?q?Thi=C3=A9baud_Weksteen?=" <tweek@google.com>, Maxime Ripard <mripard@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>, Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="utf-8"

Teach libbpf's gen_loader to create, load, and populate
BPF_MAP_TYPE_STRUCT_OPS maps and BPF_PROG_TYPE_STRUCT_OPS programs using
the BPF object's own BTF, relying on the kernel to resolve the target
struct_ops type and members by name:

- In bpf_object__init_kern_struct_ops_maps(), sync callback pointers
  from st_ops->data, validate callback programs, and record the local
  struct type ID and member index in prog->attach_btf_id and
  prog->expected_attach_type when generating a loader program.
- Keep create_attr.btf_value_type_id set in bpf_object__create_map() so
  bpf_gen__map_create() passes the local struct's BTF type ID and size
  along with the object's btf_fd.
- In bpf_gen__prog_load(), populate attach_btf_obj_fd from btf_fd on the
  loader stack for BPF_PROG_TYPE_STRUCT_OPS programs.
- Add bpf_gen__struct_ops_update_elem() and wire it up in
  bpf_object_prepare_struct_ops() to embed the local struct value (with
  userspace bpf_program pointers zeroed out), copy initial_value when
  unsigned, write each loaded callback's FD at its local member offset,
  and emit BPF_MAP_UPDATE_ELEM.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Siddharth Nayyar <sidnayyar@google.com>
---
 tools/lib/bpf/bpf_gen_internal.h |   3 ++
 tools/lib/bpf/gen_loader.c       |  35 +++++++++++++
 tools/lib/bpf/libbpf.c           | 110 +++++++++++++++++++++++++++++++++++++--
 3 files changed, 145 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/bpf_gen_internal.h b/tools/lib/bpf/bpf_gen_internal.h
index c30e05b66abc..6fc3eb02f173 100644
--- a/tools/lib/bpf/bpf_gen_internal.h
+++ b/tools/lib/bpf/bpf_gen_internal.h
@@ -76,6 +76,9 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 			struct bpf_prog_load_opts *load_attr, int prog_idx);
 void bpf_gen__map_update_elem(struct bpf_gen *gen, int map_idx, void *value, __u32 value_size,
 			      __u64 flags);
+void bpf_gen__struct_ops_update_elem(struct bpf_gen *gen, int map_idx, void *value,
+				     __u32 value_size, const __u32 *fd_offs,
+				     const int *prog_idxs, int cnt);
 void bpf_gen__map_freeze(struct bpf_gen *gen, int map_idx);
 int bpf_gen__func_ptr_map_create(struct bpf_gen *gen, const char *map_name, int obj_map_idx,
 				 void *value, __u32 value_size, const __u32 *ptr_offs,
diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 27b4bc9e55ac..749a86c43e7f 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -1093,6 +1093,10 @@ void bpf_gen__prog_load(struct bpf_gen *gen,
 	/* populate union bpf_attr with btf_fd saved in the stack earlier */
 	move_stack2blob(gen, attr_field(prog_load_attr, prog_btf_fd), 4,
 			stack_off(btf_fd));
+	if (prog_type == BPF_PROG_TYPE_STRUCT_OPS)
+		/* attach_btf_id is a struct in the BTF of the object */
+		move_stack2blob(gen, attr_field(prog_load_attr, attach_btf_obj_fd), 4,
+				stack_off(btf_fd));
 	if (gen->attach_kind) {
 		emit_find_attach_target(gen);
 		/* populate union bpf_attr with btf_id and btf_obj_fd found by helper */
@@ -1198,6 +1202,37 @@ void bpf_gen__map_update_elem(struct bpf_gen *gen, int map_idx, void *pvalue,
 	emit_map_update_elem(gen, map_idx, &attr, attr_size, key, value, value_size);
 }
 
+/*
+ * pvalue is the struct as the object has it. The kernel moves the members to
+ * where it has them. The fds of the programs prog_idxs go to fd_offs.
+ */
+void bpf_gen__struct_ops_update_elem(struct bpf_gen *gen, int map_idx, void *pvalue,
+				     __u32 value_size, const __u32 *fd_offs,
+				     const int *prog_idxs, int cnt)
+{
+	int attr_size = offsetofend(union bpf_attr, flags);
+	int value, key, zero = 0, i;
+	union bpf_attr attr;
+
+	memset(&attr, 0, attr_size);
+	value = add_data(gen, pvalue, value_size);
+	key = add_data(gen, &zero, sizeof(zero));
+
+	/* see bpf_gen__map_update_elem() */
+	if (!OPTS_GET(gen->opts, gen_hash, false))
+		emit_copy_initial_value(gen, map_idx, value, value_size, 0);
+
+	for (i = 0; i < cnt; i++) {
+		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_2, BPF_PSEUDO_MAP_IDX_VALUE,
+						 0, 0, 0, blob_prog_fd_off(gen, prog_idxs[i])));
+		emit(gen, BPF_LDX_MEM(BPF_W, BPF_REG_0, BPF_REG_2, 0));
+		emit2(gen, BPF_LD_IMM64_RAW_FULL(BPF_REG_1, BPF_PSEUDO_MAP_IDX_VALUE,
+						 0, 0, 0, value + fd_offs[i]));
+		emit(gen, BPF_STX_MEM(BPF_DW, BPF_REG_1, BPF_REG_0, 0));
+	}
+	emit_map_update_elem(gen, map_idx, &attr, attr_size, key, value, value_size);
+}
+
 void bpf_gen__populate_outer_map(struct bpf_gen *gen, int outer_map_idx, int slot,
 				 int inner_map_idx)
 {
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 61a388868373..e66e848eb463 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -1459,6 +1459,63 @@ static int bpf_map__init_kern_struct_ops(struct bpf_map *map)
 	return 0;
 }
 
+/*
+ * The kernel finds its struct_ops and the members by the names that they have
+ * in obj->btf.
+ */
+static int bpf_map__init_gen_struct_ops(struct bpf_map *map)
+{
+	const struct btf *btf = map->obj->btf;
+	struct bpf_struct_ops *st_ops = map->st_ops;
+	const struct btf_type *type = btf__type_by_id(btf, st_ops->type_id);
+	const struct btf_member *member = btf_members(type);
+	__u32 i, vlen = btf_vlen(type);
+
+	map->mod_btf_fd = -1;
+	for (i = 0; i < vlen; i++, member++) {
+		const struct btf_type *mtype;
+		struct bpf_program *prog;
+		const char *mname;
+		__u32 moff;
+
+		mname = btf__name_by_offset(btf, member->name_off);
+		if (btf_member_bitfield_size(type, i)) {
+			pr_warn("struct_ops init_kern %s: local bitfield %s is not supported\n",
+				map->name, mname);
+			return -ENOTSUP;
+		}
+
+		mtype = skip_mods_and_typedefs(btf, member->type, NULL);
+		if (!btf_is_ptr(mtype))
+			continue;
+		mtype = skip_mods_and_typedefs(btf, mtype->type, NULL);
+		if (!btf_is_func_proto(mtype))
+			continue;
+
+		moff = btf_member_bit_offset(type, i) / 8;
+		prog = *(void **)(st_ops->data + moff);
+		if (st_ops->progs[i] && st_ops->progs[i] != prog)
+			st_ops->progs[i]->load_strategy = BPF_PROG_LOAD_STRATEGY_DISABLED;
+		st_ops->progs[i] = prog;
+		if (!prog)
+			continue;
+
+		if (!is_valid_st_ops_program(map->obj, prog)) {
+			pr_warn("struct_ops init_kern %s: member %s is not a struct_ops program\n",
+				map->name, mname);
+			return -ENOTSUP;
+		}
+
+		/* The kernel rejects a prog that two maps use for different members */
+		if (prog->attach_btf_id)
+			continue;
+		prog->attach_btf_id = st_ops->type_id;
+		prog->expected_attach_type = i;
+	}
+
+	return 0;
+}
+
 static int bpf_object__init_kern_struct_ops_maps(struct bpf_object *obj)
 {
 	struct bpf_map *map;
@@ -1474,7 +1531,10 @@ static int bpf_object__init_kern_struct_ops_maps(struct bpf_object *obj)
 		if (!map->autocreate)
 			continue;
 
-		err = bpf_map__init_kern_struct_ops(map);
+		if (obj->gen_loader)
+			err = bpf_map__init_gen_struct_ops(map);
+		else
+			err = bpf_map__init_kern_struct_ops(map);
 		if (err)
 			return err;
 	}
@@ -5615,7 +5675,8 @@ static int bpf_object__create_map(struct bpf_object *obj, struct bpf_map *map, b
 		map->btf_value_type_id = 0;
 		break;
 	case BPF_MAP_TYPE_STRUCT_OPS:
-		create_attr.btf_value_type_id = 0;
+		if (!obj->gen_loader)
+			create_attr.btf_value_type_id = 0;
 		break;
 	default:
 		break;
@@ -9767,6 +9828,46 @@ static int bpf_map_prepare_vdata(const struct bpf_map *map)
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
+static int bpf_map_gen_struct_ops_update(struct bpf_map *map)
+{
+	struct bpf_struct_ops *st_ops = map->st_ops;
+	__u32 i, cnt = 0, *fd_offs = st_ops->kern_func_off;
+	struct bpf_object *obj = map->obj;
+	const struct btf_type *type;
+	int *prog_idxs;
+
+	type = btf__type_by_id(obj->btf, st_ops->type_id);
+	prog_idxs = calloc(btf_vlen(type), sizeof(*prog_idxs));
+	if (!prog_idxs)
+		return -ENOMEM;
+
+	for (i = 0; i < btf_vlen(type); i++) {
+		if (!st_ops->progs[i])
+			continue;
+		fd_offs[cnt] = btf_member_bit_offset(type, i) / 8;
+		/* struct bpf_program * doesn't go into the blob. The loader stores the fd here. */
+		memset(st_ops->data + fd_offs[cnt], 0, sizeof(__u64));
+		prog_idxs[cnt++] = bpf_program_gen_idx(st_ops->progs[i]);
+	}
+	bpf_gen__struct_ops_update_elem(obj->gen_loader, map - obj->maps, st_ops->data,
+					type->size, fd_offs, prog_idxs, cnt);
+	free(prog_idxs);
+	return 0;
+}
+
 static int bpf_object_prepare_struct_ops(struct bpf_object *obj)
 {
 	struct bpf_map *map;
@@ -9781,7 +9882,10 @@ static int bpf_object_prepare_struct_ops(struct bpf_object *obj)
 		if (!map->autocreate)
 			continue;
 
-		err = bpf_map_prepare_vdata(map);
+		if (obj->gen_loader)
+			err = bpf_map_gen_struct_ops_update(map);
+		else
+			err = bpf_map_prepare_vdata(map);
 		if (err)
 			return err;
 	}

-- 
2.56.1.839.g22a8290db9-goog

