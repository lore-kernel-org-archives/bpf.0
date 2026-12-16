Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426291;
	b=HQhIINYxuhrrd6XAPzexbFefp2nsyKekYZ7MhvLVMC4h2r5CySezoMH8DtIV0y4/uWGJ
	 n2zcA8YFWk3maiTU2v6LN5Q5qKuTwBe6pU1XPp7nnaKKplI+UXWCvIqxPrN9106TeDXlt
	 3y4CxyseIWHZAFpJ3cks1XCSAINfzKBvaiGdqOV0kuU2iFR1/M0MIi2Na33gh61nNg9SC
	 kOf+Tv/3o6b5xAFOn9BaeWk/RAHYpWIXIr89MZ5Pp/lTgbd4THzpDJW3tOae7MElpUbgy
	 Ef1b3Wa+DpJjELwtJ6FPwNubGZAAe3pVOPCB0I+sRH/Pd7EbYwRvgRCEAbzJBma+AGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oVpLBbfgGnaHnysOsNn9pHcwwxlDU60G3QC0DzAjo1I=;
	b=zbTGScK1cFbCz7S07vWVwR4XEcyrsqEdlohPhjdSpAiKjMgrjrdV3kiHTpYNDc2llxzR
	 39tM1C8UAMjJyZJYe4J+7UtRH9OhhPpe2shmIGfLnhKiBg/hlwdV+ZPmXmCifGGhV21GH
	 qyb2LDZRJjS54EL6pdEfeqI1+EyTAAO5WrixYrrAyoJQvDJithX+PjGKb5UHc6X3DU0xI
	 8Cl5PzKdBvKEcPUALW6fsapuWdwFdGM/5i8JbA/QPTK/4GM5YVV0bTLTOd/zcan2TPjhe
	 xTiTf3xUQbW0YI6lDv+EhfT4Ut1Cixc/xHIMHFMnOZXn+e1oxNXKqrfVJHDOf//41Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcY+qb5;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EBA606A32D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcY+qb5
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559930c761so281114366b.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426289; x=1798031089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVpLBbfgGnaHnysOsNn9pHcwwxlDU60G3QC0DzAjo1I=;
        b=KXcY+qb5Sp/Chxw1Z/vN9QOVk4WbEkTgWk0sl+imVJ8ee2T5NlN3vdGewxNwMZj++7
         XcTsQgDFSGM5oslIjFndbBfv5Px90ORTu3wn4XDu6JL5b2Oku1kh5YkKHK7od7BIzqiI
         pJ9hA07c8bHif5yJ/nJtrTqo3bHaaPXi15HTQ55bQ7NE7gPmFoXafDY8gHXiIob1Fh40
         mQGT+yBtcbijs4Gp8yOEp0Dsl77MXwvsAnYmtA6lRMdIeY1u7Fc1niihvQ8h6Tb2erNR
         XejP4Pnonscl+8LG6oYrqefLF4iIe3amKaCqZsZsZ6jrztznoaFBkI5VSOaJyiaBilEz
         /evw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426289; x=1798031089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oVpLBbfgGnaHnysOsNn9pHcwwxlDU60G3QC0DzAjo1I=;
        b=v1AwtbT8+WoOzSgMmOckIhr3pHbUfZCq6i4XQpbSTEZRV2QFk9fA4oTheBakDmpQ9M
         bztKfRWKPfUBPL/jz2PGbDbV1clN0PZrDqDJMcrzLdV+0S118W5oC3xIwiA/t99zx7+y
         y+sHNBk9NwgR1F64afdWBiGR11+ncS1eCbNFmMmTrDTjNNrT2P5pPXmd8pXbHhQjI9ve
         yYQiOBng4UFWd9RNtcVhQTzToNDi0hAYW+HcKyLmTwaPo2Qi40GDDamJBKJO9e1nf9Ol
         B6vMJGDM4gEKf9emRjXOwxkQhzbwIS/Z/tHiVhGWi4vx3Z1m8Fek6ajppUQt1RSqiAJP
         wmww==
X-Gm-Message-State: AB4q+uH9qYkElw/xZ36/XqmpCT3uuDQVW2Xj6NdeyEeBuNIAJFp9sXGj
	qts4ujBXVGXDY3CWBT4HAe0B73qtytIRuigu8W/q3QJQueaQetnlZ5ZjCHxBSfq1
X-Gm-Gg: AZFdTZfH6rcQs4pejjJgoar6rScRQIgbyFm6qbzQXPwsessYnBflaz7rK7e1LHfXx53
	Uz6Q55EceJ860+7h3BZ6BzJ3XhG6iUeUcEL2kVsTT//zTfqLk36VZdysgWuhdODg4nIzTFu3v6Z
	OPwTU/Pykb2CKgOCMM6PneRKZwGTITTKKZ2oGfxQedwaKoJwHacCEz6qtQZX6hbYo3Mg67/lzkm
	aHvxF7gI2w0I2MdCX9tUKekA0KS8KgLsAaE+mCAJyvx11PfLtgBLD0IXAr3ziOwSl00M4Grp8OX
	AFefcNYEK1wMo3poYNfBJVxR9Ujm3f0Zo6CEYgKjCL3ObEvgUP/Nrm9NyyRLRuBP4q4dYSpw+fi
	Z1sfy3+nUmjA/dLgKwdvRB48dMPPse8+qqtLcr6bz62GgffdYFtPPxls3Uw5JYJlu1UMujw1RBD
	c2yP5+VN4f+JcJzBz+EtQdLWlFHKs93yer2ClQht3lvTK5XJnuc84EwuWnBXggDbLZX0OU6Bu9I
	96oQ0KoVvl3eG66irJMicdl4jYbZQ+/WTiEjJrFicLmpEdM3ja8Lit11qNAGZLNlZ03OnIlIq7T
	t76bPAjKxfEuQQztdBPnHovfj3i4fXM04mk/3wEH8dPQzKPnRaVnn8rR7Lh1zIw+MXyT
X-Received: by 2002:a17:906:7947:b0:c55:908d:b598 with SMTP id a640c23a62f3a-c5674fda1c1mr160006266b.11.1797426288628;
        Wed, 16 Dec 2026 05:04:48 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:48 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v5 1/5] bpf: Use the prototype of a module function for a vmlinux ID
Date: Wed, 16 Dec 2026 13:16:36 +0000
Message-ID: <20261216131642.27619-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216131642.27619-1-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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

A program can be loaded with the BTF of a module and the ID of a
vmlinux function. It then attaches to the function of the same name
in the module, but with the prototype of the vmlinux one. When the
two prototypes differ the program reads the arguments as wrong
types. And if the module function takes more arguments the
trampoline doesn't save them, so the BPF programs can clobber them.
libbpf passes such an ID for "mod:func" when vmlinux has a function
of that name.

Take the FUNC of the module instead when the module has one of that
name. Otherwise the dedup of BTF merged the module function into the
vmlinux FUNC of the same prototype and the vmlinux ID is right.
Loaders which pass the vmlinux ID keep working and get the prototype
of the module function.

Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to modules")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 include/linux/btf.h  |  1 +
 kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--------
 kernel/bpf/syscall.c |  1 +
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/include/linux/btf.h b/include/linux/btf.h
index 6014282feacb..06f6c6b78782 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -254,6 +254,7 @@ int btf_check_and_fixup_fields(const struct btf *btf, struct btf_record *rec);
 bool btf_type_is_void(const struct btf_type *t);
 bool btf_type_is_arena_ptr(const struct btf *btf, const struct btf_type *t);
 s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind);
+u32 btf_remap_func_id(const struct btf *btf, u32 id);
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p);
 struct btf *btf_get_module_btf(const struct module *module);
 __u32 btf_relocate_id(const struct btf *btf, __u32 id);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1b5594..0d6258036733 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -664,19 +664,13 @@ static s32 btf_find_by_name_kind_bsearch(const struct btf *btf, const char *name
 	return btf_nr_types(btf);
 }
 
-s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+/* Look up only the types of btf, not of its base */
+static s32 btf_find_by_name_kind_own(const struct btf *btf, const char *name, u8 kind)
 {
-	const struct btf *base_btf = btf_base_btf(btf);
 	const struct btf_type *t;
 	const char *tname;
 	s32 id, total;
 
-	if (base_btf) {
-		id = btf_find_by_name_kind(base_btf, name, kind);
-		if (id > 0)
-			return id;
-	}
-
 	total = btf_nr_types(btf);
 	if (btf->named_start_id > 0 && name[0]) {
 		id = btf_find_by_name_kind_bsearch(btf, name);
@@ -707,6 +701,42 @@ s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
 	return -ENOENT;
 }
 
+s32 btf_find_by_name_kind(const struct btf *btf, const char *name, u8 kind)
+{
+	const struct btf *base_btf = btf_base_btf(btf);
+	s32 id;
+
+	if (base_btf) {
+		id = btf_find_by_name_kind(base_btf, name, kind);
+		if (id > 0)
+			return id;
+	}
+
+	return btf_find_by_name_kind_own(btf, name, kind);
+}
+
+/*
+ * The address of an attach target is looked up by name in the module. Take
+ * the FUNC of the module when it has one of that name. Otherwise the dedup
+ * merged it into the FUNC of vmlinux.
+ */
+u32 btf_remap_func_id(const struct btf *btf, u32 id)
+{
+	const struct btf_type *t;
+	s32 own_id;
+
+	if (id >= btf->start_id)
+		return id;
+
+	t = btf_type_by_id(btf, id);
+	if (!btf_type_is_func(t))
+		return id;
+
+	own_id = btf_find_by_name_kind_own(btf, btf_name_by_offset(btf, t->name_off),
+					   BTF_KIND_FUNC);
+	return own_id > 0 ? own_id : id;
+}
+
 s32 bpf_find_btf_id(const char *name, u32 kind, struct btf **btf_p)
 {
 	struct btf *btf;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..7ba992c7f065 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
 					goto put_token;
 				}
 			}
+			attach_btf_id = btf_remap_func_id(attach_btf, attach_btf_id);
 		} else if (dst_prog->aux->is_entry &&
 			   dst_prog->aux->func_info[0].type_id != attr->attach_btf_id) {
 			/* what an entry calls is a function of its owner */
