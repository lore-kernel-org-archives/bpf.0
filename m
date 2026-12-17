Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527248;
	b=rZOeSxwIRdZ14tDnWmrNR0tDF2e09RG+SrE5v5g4Y48pJhJ2GDwqJioLjWb1eeliNvBZ
	 7AeSkkHIrDDyG5akxU6+7KGoglmR5+57MTlCNNeoEw6dP5DTZNnX5PPM2d2Y+8NHaUDyG
	 vlnxc5E6Nvq+IuP/wHayoAJCfWz/CG4JOxGVM/44osp3H/2fPFuip/+MWHiOJkARfw7UR
	 Cf8xi2IboL4pTtY2QKXalo5QIB5Ysbd7I1ND4sJv3VUlRrilXjU6jY6oopp/MQn0sxO2G
	 EMeGTN57TjkWFSFsv8/qSQbXX/4Bn+iqf1IYba0hPLv7L+5j0M9DH8DNF9dCqI5YDXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=3N42zimhs8vvgQljs6C7YBahiKabUqaAlMdkFbR/MsA=;
	b=srnWx/T/1rvxsCqtRN1VA/hetNncQ+Tfv/OstfWmYDvoFsO/nH/9zR3/b+t4ywmbBrPn
	 LS7Lb3n4zVJQn/hku3GPSaiKzprayzoq/qmqpSPY2bIVSFsIlCpW0tVaItGX6FGzzamNL
	 JSLDmIcJH83LVPEr5Nvt+Rfnkf/xiw5L92j5S9BJImaDFp7DHsHnA/iy3lKrIqsfKEGNR
	 6O2INgdrJyjRD2dckpvJDxE8hkgLuxasqCgtl2CIHM0XR6G6pH9T6vABD3vIRee0ACSHn
	 4xcqAXmEOuCkM866GVRa9SIMj9waJa0JCBoBAVzOxEOBDHD0kWPLcTep7vhqSJJw1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZsUY5Ep;
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5081606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5081606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZsUY5Ep
Received: by mail-qk2-f8.google.com with SMTP id af79cd13be357-94968d4ab7aso58024485a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527247; x=1798132047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3N42zimhs8vvgQljs6C7YBahiKabUqaAlMdkFbR/MsA=;
        b=MZsUY5EpZRStuhcNyXuWJ7pTYh876wqNFyjYPlKb7CyWYZujkPhsrf7b8cON06ye+1
         HXIyj5vA27jfZAFCeTzbcQ8OAX8YC7iY/vLOaA3Ctrfvc0EP+7XbGgI2KrOH5Ew5enLz
         bodp/HATsF05R4g4RfXKpEQOSVEf/F8orComjwg+shQch1D2U0pgiXeFuDoSZ0//RjGx
         UgBcpNkr6HDTMe0plRhaLzBs/Xrtb/s/OF54wyfYQSDIqxFFyC2YVYZlQ+9bq11sSvvj
         oHRcA5bp6V+Wsm5S8kLAVbs4J+Sicco6okRu/WfjL0yGiGYLLHxuIVjIH15Rr4u36Ro6
         KmoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527247; x=1798132047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3N42zimhs8vvgQljs6C7YBahiKabUqaAlMdkFbR/MsA=;
        b=Lhk1umU5UPGOx/jmtTVl32jXDrZXwCwucTgm4KTYiBgJw9Zk6NZ72xJC54sw8/ZkSd
         OXrZ3wYOcuFwsEnJlUm9yXsjbZLLHDYQbSildY5l6hJVIvbwWVL5fzdx011BD1lXG91k
         TfXjoP/BU1Y3ZTqS6GKNpuypfcuYoWotw+xQQIGU7+9UNdqjLEsMq8jr3alXjS8+UbUp
         Lb14jOioGx+HWfE/s7ZtCJIEzo6RHx6syBnr8DT5g5et0VE4XHk0ag4BtzKRt9HeJuDu
         8kErrHzSVFQnkLynNlczU5XdX7K00eBwT+RUWhRAAPqL2ygO81IwAIl/BgvJEWyshUI0
         OPVQ==
X-Gm-Message-State: AB4q+uGvfFyXVlk9OEc4EFeu6HJ2335ZRP48n27cWShUMCO4fPalV4W7
	+SBH4RdLdxH8cYD5c0AntsWr9JCO22SQ8c4RYRjy0bWZ69ZOwnAU8KNMRMaMUUfclmE=
X-Gm-Gg: AZFdTZfVns6P97uoFBfOOa9m1Qkn27J1T1DysxvIf0RvcasC1FOLMejL8BJ1FWpjmEE
	Uvpg8eO3w2qEhAfIkHNIGqCp5z99i/NMBLSEwqFG2A7hUJuhQx6htOpluH8a0LZ4/3nNeJB6fTT
	c5c58R00CMlcEcybi5PQTDR4+hkjysD4A7BIUpo+5Bobi5lOEYgyaGUiWpEsOfOJ9hWWcMEQEUp
	dxsRAp2tN0a98yBdzefhEGt4hfjgirJd+0XLauU79DKDhrtX9AREUFxFKOeYxyTH/p0jCw9T43k
	xF8HqPIX/n1NYX1WsLiT3leLyMBjZJz3lYqv6oS5cxkKzKu/WLFvpwyDhs4PK7nmuwU3yIFCuz5
	MZ4CgfdSpez5jBguOyJUwHHi+mtFQQEhqnus+PKk5MAjQXVWweZCB8RPOR04/TA/IN8IRA7xyEB
	w+nt6yBXqd8BKq1um4nycot4vn6F/yzYwuI6bbaKWASeMVquronxEGaUV+cfwkM7Y7zSHGOfqK9
	WeH0UuBk1W5LY6VJTiOFH6aKdLVT16Cr0fhdRblsP5ZpbM/IA/zRLiunFlYvvJ9yWOZgZHzNiLa
	2rorlCXPlWFnwYC+3FweqGPb872S2w/9ltmcfcEkoeLPwIcZuocP8L/QXegYMAfDSXOpQtddLnO
	214mEKSBn3BHsziNpqG9z2V7ntnTZ4bUosYEaW5rAH91MQb/4nWlMmqv4PA==
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr436076485a.5.1797527246600;
        Thu, 17 Dec 2026 09:07:26 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm451553585a.43.2026.12.17.09.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:26 -0800 (PST)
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
Subject: [PATCH bpf-next v1 25/36] bpf: Add a typed arena pointer type and check accesses through it
Date: Thu, 17 Dec 2026 18:06:27 +0100
Message-ID: <5f856761c862d66842f506d5cc90f981c1049c2c.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16100; h=from:subject:message-id; bh=w6Hd8RTzbU430iQ6BBWxDV22UvMoECP2quUupIDkp0k=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTN1w4c3mNyXZ/99U7642uz4rwnSmlWDJnVVh0iEly41O PfDrKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwETyXjL8z1r/aKabT+TN++1dK0I2C5 9kc+3at9rvZMHmV++/JduvzGFkaPtjWXqp5UjR697d2wtOTNhRuL9TeL/qnw/sfW8yzXa/4gUA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A typed arena holds objects of one struct with special fields, one per
slot, so each slot has the layout of that struct. A program can then use
such an object like a map value: read and write its members at known
offsets, and reach its kptrs only through bpf_kptr_xchg() and the atomic
exchange instruction. For that the verifier needs a pointer type that
names the struct, and the struct's field record.

Add the flag MEM_TYPED_ARENA for PTR_TO_BTF_ID. The btf_id of such a
register is a struct in the program's BTF, and the register points into
the struct's typed arena. The field record belongs to the typed arena,
struct bpf_typed_arena. env->typed_arenas holds the typed arenas that the
program uses, and reg_btf_record() now takes env to look the struct's
BTF ID up there.

check_typed_arena_access() checks an access through such a pointer before
btf_struct_access() walks the struct:

  - The offset must be constant and the access inside the struct, so that
    the verifier knows which member it touches.
  - The access must not overlap a special field.

check_ptr_to_btf_access() lets the program write such an object, as it
lets it write an object of bpf_obj_new(). btf_struct_access() walks the
struct as for an object of bpf_obj_new(), but loads every pointer member
of a typed arena object as a scalar: the verifier cannot trust what the
program stored in its own memory, whatever the declared type. Objects of
bpf_obj_new() keep loading a pointer to a non-struct type as a read-only
untrusted pointer.

bpf_kptr_xchg() and the atomic exchange instruction take a kptr field of
such an object, checked against the same record. Kfuncs that take a
pointer to a struct, such as bpf_obj_drop(), do not take these pointers:
the object belongs to its typed arena. The verifier log shows the type
with a typed_arena_ prefix.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h          |  3 ++
 include/linux/bpf_verifier.h | 16 ++++++
 kernel/bpf/btf.c             | 12 +++--
 kernel/bpf/log.c             |  5 +-
 kernel/bpf/verifier.c        | 97 +++++++++++++++++++++++++++++-------
 5 files changed, 109 insertions(+), 24 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 1cdea18cd4fa..2808693eb7b5 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -971,6 +971,9 @@ enum bpf_type_flag {
 	/* DYNPTR points to file */
 	DYNPTR_TYPE_FILE	= BIT(20 + BPF_BASE_TYPE_BITS),
 
+	/* PTR_TO_BTF_ID is an object in a typed arena, at its kernel address. */
+	MEM_TYPED_ARENA		= BIT(21 + BPF_BASE_TYPE_BITS),
+
 	__BPF_TYPE_FLAG_MAX,
 	__BPF_TYPE_LAST_FLAG	= __BPF_TYPE_FLAG_MAX - 1,
 };
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 4c79d35c8bb0..eaab4477397f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1990,6 +1990,10 @@ struct bpf_verifier_env {
 	u32 loop_entry_cnt;		/* see loop_stack_entry.entry_id */
 	);
 	struct bpf_verifier_state *cur_state; /* current verifier state */
+	/* The typed arenas that the program uses, one reference each until bpf_check() ends. */
+	struct bpf_typed_arena **typed_arenas;
+	struct bpf_index typed_arena_index;
+	u32 typed_arena_cnt;
 	struct bpf_map **used_maps;	/* array of map's used by eBPF program */
 	struct btf_mod_pair *used_btfs;	/* array of BTF's used by BPF program */
 	struct bpf_index used_index;	/* address of a map or BTF -> entry of these two */
@@ -2791,6 +2795,18 @@ static inline bool type_is_ptr_alloc_obj(u32 type)
 	       !(type_flag(type) & PTR_UNTRUSTED);
 }
 
+/* A pointer to an object in a typed arena. */
+static inline bool type_is_typed_arena_obj(u32 type)
+{
+	return base_type(type) == PTR_TO_BTF_ID && type_flag(type) & MEM_TYPED_ARENA;
+}
+
+/* An object of a program-BTF struct: allocated by the program, or in a typed arena. */
+static inline bool type_is_local_obj(u32 type)
+{
+	return type & (MEM_ALLOC | MEM_TYPED_ARENA);
+}
+
 static inline bool type_is_non_owning_ref(u32 type)
 {
 	return type_is_ptr_alloc_obj(type) && type_flag(type) & NON_OWN_REF;
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b5594..10d855b7f2e6 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -8195,13 +8195,14 @@ int btf_struct_access(struct bpf_verifier_log *log,
 	t = btf_type_by_id(btf, id);
 	do {
 		err = btf_struct_walk(log, btf, t, off, size, &id, &tmp_flag,
-				      field_name, !type_is_alloc(reg->type), arrays, &arrays_cnt);
+				      field_name, !type_is_local_obj(reg->type), arrays, &arrays_cnt);
 		switch (err) {
 		case WALK_PTR:
-			/* For local types, the destination register cannot
+			/*
+			 * For local types, the destination register cannot
 			 * become a pointer again.
 			 */
-			if (type_is_alloc(reg->type)) {
+			if (type_is_local_obj(reg->type)) {
 				ret = SCALAR_VALUE;
 				goto check_variable_offset;
 			}
@@ -8217,6 +8218,11 @@ int btf_struct_access(struct bpf_verifier_log *log,
 			ret = PTR_TO_BTF_ID;
 			goto check_variable_offset;
 		case WALK_PTR_UNTRUSTED:
+			/* Every pointer member of a typed arena object is plain memory. */
+			if (type_is_typed_arena_obj(reg->type)) {
+				ret = SCALAR_VALUE;
+				goto check_variable_offset;
+			}
 			*flag = MEM_RDONLY | PTR_UNTRUSTED;
 			ret = PTR_TO_MEM;
 			goto check_variable_offset;
diff --git a/kernel/bpf/log.c b/kernel/bpf/log.c
index dfe40d866770..c1c80aa248a6 100644
--- a/kernel/bpf/log.c
+++ b/kernel/bpf/log.c
@@ -432,14 +432,15 @@ const char *reg_type_str(struct bpf_verifier_env *env, enum bpf_reg_type type)
 			strscpy(postfix, "_or_null");
 	}
 
-	snprintf(prefix, sizeof(prefix), "%s%s%s%s%s%s%s",
+	snprintf(prefix, sizeof(prefix), "%s%s%s%s%s%s%s%s",
 		 type & MEM_RDONLY ? "rdonly_" : "",
 		 type & MEM_RINGBUF ? "ringbuf_" : "",
 		 type & MEM_USER ? "user_" : "",
 		 type & MEM_PERCPU ? "percpu_" : "",
 		 type & MEM_RCU ? "rcu_" : "",
 		 type & PTR_UNTRUSTED ? "untrusted_" : "",
-		 type & PTR_TRUSTED ? "trusted_" : ""
+		 type & PTR_TRUSTED ? "trusted_" : "",
+		 type & MEM_TYPED_ARENA ? "typed_arena_" : ""
 	);
 
 	snprintf(env->tmp_str_buf, TMP_STR_BUF_LEN, "%s%s%s",
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a0c4b4d108ea..2e74d61b5632 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -390,13 +390,26 @@ static bool reg_not_null(struct bpf_verifier_env *env, const struct bpf_reg_stat
 		type == CONST_PTR_TO_MAP;
 }
 
-static struct btf_record *reg_btf_record(const struct bpf_reg_state *reg)
+static struct bpf_typed_arena *find_typed_arena(struct bpf_verifier_env *env, u32 id)
+{
+	int i = bpf_index_find(&env->typed_arena_index, id);
+
+	return i < 0 ? NULL : env->typed_arenas[i];
+}
+
+static struct btf_record *reg_btf_record(struct bpf_verifier_env *env,
+					 const struct bpf_reg_state *reg)
 {
 	struct btf_record *rec = NULL;
 	struct btf_struct_meta *meta;
+	struct bpf_typed_arena *ta;
 
 	if (reg->type == PTR_TO_MAP_VALUE) {
 		rec = reg->map_ptr->record;
+	} else if (type_is_typed_arena_obj(reg->type)) {
+		ta = find_typed_arena(env, reg->btf_id);
+		if (ta)
+			rec = ta->record;
 	} else if (type_is_ptr_alloc_obj(reg->type)) {
 		meta = btf_find_struct_meta(reg->btf, reg->btf_id);
 		if (meta)
@@ -540,9 +553,10 @@ static bool subprog_is_exc_cb(struct bpf_verifier_env *env, int subprog)
 	return subprog_info(env, subprog)->is_exception_cb;
 }
 
-static bool reg_may_point_to_spin_lock(const struct bpf_reg_state *reg)
+static bool reg_may_point_to_spin_lock(struct bpf_verifier_env *env,
+				       const struct bpf_reg_state *reg)
 {
-	return btf_record_has_field(reg_btf_record(reg), BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK);
+	return btf_record_has_field(reg_btf_record(env, reg), BPF_SPIN_LOCK | BPF_RES_SPIN_LOCK);
 }
 
 static bool type_is_rdonly_mem(u32 type)
@@ -7204,6 +7218,39 @@ static int check_arena_member_load(struct bpf_verifier_env *env, struct bpf_reg_
 	return 0;
 }
 
+/*
+ * A program can access a typed arena object at a constant offset inside its
+ * struct, outside its special fields. Only helpers, kfuncs and the atomic
+ * exchange instruction touch those.
+ */
+static int check_typed_arena_access(struct bpf_verifier_env *env, const struct bpf_reg_state *reg,
+				    const char *tname, int off, int size)
+{
+	const struct btf_type *t = btf_type_by_id(reg->btf, reg->btf_id);
+	const struct btf_record *rec = reg_btf_record(env, reg);
+	s64 start;
+	u32 i;
+
+	if (!tnum_is_const(reg->var_off)) {
+		verbose(env, "variable offset access to struct %s in a typed arena\n", tname);
+		return -EACCES;
+	}
+	start = reg->var_off.value + off;
+	if (start < 0 || start + size > t->size) {
+		verbose(env, "access beyond struct %s at off %lld size %d\n", tname, start, size);
+		return -EACCES;
+	}
+	if (verifier_bug_if(!rec, env, "typed arena of struct %s has no record", tname))
+		return -EFAULT;
+	i = btf_record_first_field(rec, start);
+	if (i < rec->cnt && rec->fields[i].offset < start + size) {
+		verbose(env, "direct access to %s is disallowed\n",
+			btf_field_type_name(rec->fields[i].type));
+		return -EACCES;
+	}
+	return 0;
+}
+
 static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
 				   struct bpf_reg_state *regs, struct bpf_reg_state *reg,
 				   argno_t argno, int off, int size,
@@ -7264,7 +7311,7 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
 		return -EACCES;
 	}
 
-	if (env->ops->btf_struct_access && !type_is_alloc(reg->type) && atype == BPF_WRITE) {
+	if (env->ops->btf_struct_access && !type_is_local_obj(reg->type) && atype == BPF_WRITE) {
 		if (!tnum_is_const(reg->var_off)) {
 			char tn_buf[48];
 
@@ -7287,10 +7334,13 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
 				"%s cannot write into ptr_%s at off=%d size=%d\n",
 				reg_arg_name(env, argno), tname, off, size);
 	} else {
-		/* Writes are permitted with default btf_struct_access for
-		 * program allocated objects (which always have id > 0).
+		/*
+		 * Writes are permitted with default btf_struct_access for
+		 * program allocated objects (which always have id > 0) and
+		 * for typed arena objects, see check_typed_arena_access().
 		 */
-		if (atype != BPF_READ && !type_is_ptr_alloc_obj(reg->type)) {
+		if (atype != BPF_READ && !type_is_ptr_alloc_obj(reg->type) &&
+		    !type_is_typed_arena_obj(reg->type)) {
 			verbose(env, "only read is supported\n");
 			return -EACCES;
 		}
@@ -7307,6 +7357,11 @@ static int check_ptr_to_btf_access(struct bpf_verifier_env *env,
 			return -EFAULT;
 		}
 
+		if (type_is_typed_arena_obj(reg->type)) {
+			ret = check_typed_arena_access(env, reg, tname, off, size);
+			if (ret)
+				return ret;
+		}
 		ret = btf_struct_access(&env->log, reg, off, size, atype, &btf_id, &flag, &field_name);
 	}
 
@@ -8192,7 +8247,7 @@ static struct btf_field *kptr_xchg_field(struct bpf_verifier_env *env, const str
 		return NULL;
 	if (!is_kptr_xchg_dest(reg->type))
 		return NULL;
-	rec = reg_btf_record(reg);
+	rec = reg_btf_record(env, reg);
 	if (IS_ERR_OR_NULL(rec))
 		return NULL;
 	return btf_record_find(rec, reg->var_off.value + insn->off,
@@ -8920,7 +8975,7 @@ static int process_spin_lock(struct bpf_verifier_env *env, struct bpf_reg_state
 		btf = reg->btf;
 	}
 
-	rec = reg_btf_record(reg);
+	rec = reg_btf_record(env, reg);
 	if (!btf_record_has_field(rec, is_res_lock ? BPF_RES_SPIN_LOCK : BPF_SPIN_LOCK)) {
 		verbose(env, "%s '%s' has no valid %s_lock\n", map ? "map" : "local",
 			map ? map->name : "kptr", lock_str);
@@ -9120,8 +9175,8 @@ static int process_kptr_func(struct bpf_verifier_env *env, int regno,
 	struct btf_record *rec;
 	u32 kptr_off;
 
-	if (type_is_ptr_alloc_obj(reg->type)) {
-		rec = reg_btf_record(reg);
+	if (type_is_ptr_alloc_obj(reg->type) || type_is_typed_arena_obj(reg->type)) {
+		rec = reg_btf_record(env, reg);
 	} else { /* PTR_TO_MAP_VALUE */
 		map_ptr = reg->map_ptr;
 		if (!map_ptr->btf) {
@@ -9791,6 +9846,7 @@ static const struct bpf_reg_types kptr_xchg_dest_types = {
 		PTR_TO_BTF_ID | MEM_ALLOC,
 		PTR_TO_BTF_ID | MEM_ALLOC | NON_OWN_REF,
 		PTR_TO_BTF_ID | MEM_ALLOC | NON_OWN_REF | MEM_RCU,
+		PTR_TO_BTF_ID | MEM_TYPED_ARENA,
 	}
 };
 static const struct bpf_reg_types dynptr_types = {
@@ -9994,6 +10050,7 @@ static int check_reg_type(struct bpf_verifier_env *env, struct bpf_reg_state *re
 		return -EFAULT;
 	}
 	if (is_kfunc(meta) && base_type(arg_type) == ARG_PTR_TO_BTF_ID &&
+	    !type_is_typed_arena_obj(type) &&
 	    (base_type(type) == PTR_TO_BTF_ID || reg2btf_ids[base_type(type)]))
 		goto found;
 
@@ -10054,12 +10111,13 @@ static int check_reg_type(struct bpf_verifier_env *env, struct bpf_reg_state *re
 }
 
 static struct btf_field *
-reg_find_field_offset(const struct bpf_reg_state *reg, s32 off, u32 fields)
+reg_find_field_offset(struct bpf_verifier_env *env, const struct bpf_reg_state *reg, s32 off,
+		      u32 fields)
 {
 	struct btf_field *field;
 	struct btf_record *rec;
 
-	rec = reg_btf_record(reg);
+	rec = reg_btf_record(env, reg);
 	if (!rec)
 		return NULL;
 
@@ -10127,6 +10185,7 @@ static int check_func_arg_reg_off(struct bpf_verifier_env *env,
 	case PTR_TO_BTF_ID | MEM_RCU:
 	case PTR_TO_BTF_ID | MEM_ALLOC | NON_OWN_REF:
 	case PTR_TO_BTF_ID | MEM_ALLOC | NON_OWN_REF | MEM_RCU:
+	case PTR_TO_BTF_ID | MEM_TYPED_ARENA:
 		/* When referenced PTR_TO_BTF_ID is passed to release function,
 		 * its fixed offset must be 0. bpf_refcount_acquire() returns the
 		 * pointer it was given while incrementing the refcount at the
@@ -10853,7 +10912,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 		if (!type_is_non_owning_ref(reg->type) && reg_is_referenced(env, reg))
 			meta->arg_owning_ref = true;
 
-		rec = reg_btf_record(reg);
+		rec = reg_btf_record(env, reg);
 		if (!rec) {
 			verifier_bug(env, "Couldn't find btf_record");
 			return -EFAULT;
@@ -13174,7 +13233,7 @@ static int set_rbtree_add_callback_state(struct bpf_verifier_env *env,
 	 */
 	struct btf_field *field;
 
-	field = reg_find_field_offset(&caller->regs[BPF_REG_1],
+	field = reg_find_field_offset(env, &caller->regs[BPF_REG_1],
 				      caller->regs[BPF_REG_1].var_off.value,
 				      BPF_RB_ROOT);
 	if (!field || !field->graph_root.value_btf_id)
@@ -15768,7 +15827,7 @@ static int process_irq_flag(struct bpf_verifier_env *env, struct bpf_reg_state *
 
 static int ref_set_non_owning(struct bpf_verifier_env *env, struct bpf_reg_state *reg)
 {
-	struct btf_record *rec = reg_btf_record(reg);
+	struct btf_record *rec = reg_btf_record(env, reg);
 
 	if (!env->cur_state->active_locks) {
 		verifier_bug(env, "%s w/o active lock", __func__);
@@ -16048,7 +16107,7 @@ __process_kf_arg_ptr_to_graph_root(struct bpf_verifier_env *env,
 		return -EINVAL;
 	}
 
-	rec = reg_btf_record(reg);
+	rec = reg_btf_record(env, reg);
 	head_off = reg->var_off.value;
 	field = btf_record_find(rec, head_off, head_field_type);
 	if (!field) {
@@ -16117,7 +16176,7 @@ __process_kf_arg_ptr_to_graph_node(struct bpf_verifier_env *env,
 	}
 
 	node_off = reg->var_off.value;
-	field = reg_find_field_offset(reg, node_off, node_field_type);
+	field = reg_find_field_offset(env, reg, node_off, node_field_type);
 	if (!field) {
 		verbose(env, "%s not found at offset=%u\n", node_type_name, node_off);
 		return -EINVAL;
@@ -17271,7 +17330,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			ref_set_non_owning(env, &regs[BPF_REG_0]);
 		}
 
-		if (reg_may_point_to_spin_lock(&regs[BPF_REG_0]) && !regs[BPF_REG_0].id)
+		if (reg_may_point_to_spin_lock(env, &regs[BPF_REG_0]) && !regs[BPF_REG_0].id)
 			regs[BPF_REG_0].id = bpf_new_id(env);
 	} else if (btf_type_is_void(t)) {
 		if (meta.btf == btf_vmlinux) {
-- 
2.53.1-Meta

