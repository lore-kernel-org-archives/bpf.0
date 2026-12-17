Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527263;
	b=Aec7Ey1BuQGFr+j4hEwvbZSNVAJmzjX1qlYUMYBVxnFL5MVwCtoE5L6ja/VLtY4jUm6Y
	 rP3YpDqfoWaDCv11zzfAKMJr4vYjDEOSBfz+kGdzL3S2nDClqwOSRYGGCu5LQYhkucPFt
	 nyvUu4jVm/3oj3V9QwQ4KROtp5N23W2cLvVSXc/AA9UxNU4Go0+g84cOJDnDGK6wY7d9t
	 6AyC8gGKxWPL6+nV+RLjBFdaoLcvWmkXp3whXCVpvvB8/d0TGZDWeRuv/yNPcqkYl3qXt
	 h13I5pEsPRFagrdrVI7MC4CJ9yhRsih8Igss+Y8kmw43xEGTtse/FSjcdK6gQriCWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Azs1NhJI6Jd7gL6c1QYXHeaNDk1+lt4jQZOj+YRSu/g=;
	b=sOCJl6MTSZeaPda7HzEJV0es5kBSamq3VNedlBi/05mAZHmrT3OboOB98mQF/gWOswE/
	 eLqEJKlYIvKtjg+YdrumEVOMigYsx9wuFxEknE0sisaxxuwBMmAvFdJ5RSggbz07tVhwL
	 UN6g1/zUCC99UJnD03+EgVrak80MuydcDh5C3k3HA2QZ9wI3pQ9OYsRdI16rJRMAIwPgw
	 yERpnM60tzkuKSf5CW0wChSbqc5hgGcYsMlxwG3UpL4du4sMcDvQiD8Ch69qkOyNypM5Q
	 FzJkhWFJofAQgsITJIMsmkKp0+ufGWf/uyYKPi1R70rEF5wVvXRrZuDVGw5T5ohZcpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be3997kv;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15D9606A680
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15D9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=be3997kv
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-55e72101468so6176801cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527262; x=1798132062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Azs1NhJI6Jd7gL6c1QYXHeaNDk1+lt4jQZOj+YRSu/g=;
        b=be3997kvdes3ht+zIDx0w2wiglK5LuRPw0ZykKCuTxlV0m4mv9r3EJGhXyhAAqQ65M
         GLrmOa3VA1aqfDKktbr+M2novqadtqKLBoggfAshFJuBL46M39aD1nDbDYPCJiGQ3jrO
         tT7R0Ez3E6OXYBqGomVt4zAYcDewJeO/NDBlK6QNuHQ1sCtLmtSxBVfxuW60nEuRZhq2
         sR2aq1TTH9RW1ttye3KAkMGDJckVMw4ppwy61hwOmN6AqB8Tmgeq0rdlDlZyt/mie/bW
         XCqM39vZxYKChzuj4lsQCFhMQXmhxB1a6i3XGVWtV2ga+BLDI0sgPgoBu0j1Vakw7GRX
         Phxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527262; x=1798132062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Azs1NhJI6Jd7gL6c1QYXHeaNDk1+lt4jQZOj+YRSu/g=;
        b=X3Vh9MujbdKk8eQ9hxyndXhNC15BYqpAutrCpPzZECd1OR5P4RaGA07d/Y9dx0GN4r
         RUd9mFandXSrotFIjCuNt+MesPa1/CneFn0DfR5za4MDNJqKYE6u3C0OKTKNfTzdn84i
         oQ+9xmIclw1fY++/jPeuOdSAjHTQmmcIeL4WBkx29/e0bXKtcY1rctqWX338EPkqWAPL
         S8xb//5P4badwWU+b+0IBEXGKTdH97zo3ZsHuLL8LXGyk3I1v/6nRd2i0KPVJwtd8Hu/
         n2y/Zdq7pnB8lLTuAosfOE87eB3ZzWgqvY7YLwVxjmEXBzxvxdTb3liD83C725IlrrXF
         W+Jw==
X-Gm-Message-State: AB4q+uFEg38G3qIE6p9vOH4iX/Z5IVxg5FNTvdDSem1SnVxCp9S3cvT+
	VPJ23PQixIuSdMdkv6RB2iCim3pT2nM19Mb5HbCqEoBDonx7SBo6rcwebi6fQHK5K4k=
X-Gm-Gg: AZFdTZcvGK6xPbZ2wPQxDHrtZ0zwpgm2RfimCoyEaqKTTempfUOSlHzmpkhKKT7JAIc
	0PGsnPuPVICEinxW9AQtyc2N1D4RabFBCITzgWIkTSO4EHz50l1AdRUA0n1aYRYMilQP4+j91vZ
	nWksPw3PuTuD70RFunPE8WVo4T01JAoAtTVz5pr6m8FTku3Q/mfIE8QrIh0SvqLF7x7b3eTecTv
	c8IJAL9oenKsfO+dMcDFrse1suJJxEHz/t/GYHWYrtJ1PzilZs9qjn80U0lP8UqoVa46gV8/a6Y
	GfCgUlYEWsTkdFzeLbN0lgFkCvP1TvzyolmOlBlAFbcz8Q2u1pVcrxjvnw+C2su+32IB/TGojaD
	fGaRm+p69ARBjnHv1m3z4aDZKWzZkktvrzUSFRrtDnpRkh1eaS0Cwni1K8NmS6g9IyeY+l0FDha
	V71UQ9ytoxuXUgpQuSERzotYr8bjlyXVcUbGi8gqqPfMHTrgvdGGRsL9EEoHSDHXl7ozDp5LDGl
	XBZa3qOcw1lBFBMpK8vkh9DNt8cZIPDbcIoFltNJol1WBoBCTzxKWf/nLGPtugwTv0eInjiBxyv
	BEkU0KFcDgRzJTv+V7RggDuxSVl6I2uQ6rdg4dLLTT5i4E7d9iRljVvpZmSbKI1+DLdPvFIWFfO
	xKf8sB0yTEQeUl2uT2ROMIilJ+ytTLyGH1c9u9WXQQaz0S6pq7L8aLXNmNw==
X-Received: by 2002:a05:622a:164e:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-56050ac09a5mr32587911cf.50.1797527261306;
        Thu, 17 Dec 2026 09:07:41 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1b::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm49534701cf.1.2026.12.17.09.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:40 -0800 (PST)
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
Subject: [PATCH bpf-next v1 34/36] selftests/bpf: Test typed arena casts and registration
Date: Thu, 17 Dec 2026 18:06:36 +0100
Message-ID: <c06c0ee3942d8e6833abe05cd67680b59a529e41.1797527076.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=24151; h=from:subject:message-id; bh=eNZ6G6fuQexArF8scIDn8xrO5WR8mIGfLkTq+qocWPA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTEMh1nT3ea/sTwvFZCIqQjLNreaF/33KVreWdRn7g/0y j8s7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJGPxxkZzihpPv87a+F7wy957ec3KS Z3z+m6K5HLdIlX4HTnv5VOjxj+GXla6bAs85p8lv+B4+JtLE+vSrGzCDvdDPe5bbTuLUcaLwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Clang has no builtin for arena_type_cast yet. Without it,
bpf_arena_type_cast() in bpf_experimental.h emits the instruction with a
placeholder in imm and a typedef named after the placeholder. Programs
that use it are in SEC("typed_arena"). typed_arena_setup() registers the
libbpf handler of that section, which puts the BTF ID of the typedef into
the instruction before the load, and skips the test where the kernel has
no typed arenas. SEC("typed_arena/no_map") loads a program without the
arena. With a clang that has the builtin, the macro in bpf_helpers.h is
used and the handler has nothing to replace.

The verifier tests check what a cast accepts and what it produces:
 - the lowering, a mask with the slot size and an add of the region base,
   and no code for a cast of an object start of the same struct
 - that the slot index is in the low 32 bits of the value
 - the accepted sources: a scalar, a raw arena pointer, a pointer into an
   object, a typed arena pointer of another struct, and one that may be
   NULL; and two rejected ones, an object of bpf_obj_new() and the stack
 - that a cast to a type without special fields copies the value, and that
   a pointer to a typed struct does not make a struct typed
 - that a cast needs a valid type ID and the arena, and the structs that
   get no typed arena: one with an unsupported field, one with a
   misaligned kptr, one with a slot larger than a PMD

The registration test checks that a failed load leaves no typed arena in
the map, and that the first load that succeeds keeps it for later ones.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../testing/selftests/bpf/bpf_experimental.h  |  43 +++
 .../selftests/bpf/prog_tests/typed_arena.c    | 186 +++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |   8 +
 .../testing/selftests/bpf/progs/typed_arena.c |  52 +++
 .../bpf/progs/verifier_typed_arena.c          | 306 ++++++++++++++++++
 tools/testing/selftests/bpf/typed_arena.h     |  17 +
 6 files changed, 612 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/typed_arena.h

diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 92ed34e8233f..ffeb7d52adfe 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -9,6 +9,49 @@
 
 #define __contains(name, node) __attribute__((btf_decl_tag("contains:" #name ":" #node)))
 
+/*
+ * bpf_arena_type_cast(v, type) emits arena_type_cast, see bpf_helpers.h, until
+ * clang has a builtin for it. Inline assembly cannot take the local type ID as
+ * an immediate, since clang emits bpf_core_type_id_local() as a 64-bit load
+ * with a relocation. So the instruction carries -1 - N in imm, and the
+ * typedef __ta_type_N names the type in BTF. The unused input operand makes
+ * clang emit the typedef. typed_arena_setup() in prog_tests/typed_arena.c
+ * registers the handler of SEC("typed_arena"), which replaces imm with the
+ * BTF ID of the typedef before the program is loaded. The cast uses r1 as
+ * source and destination: the two 4-bit register fields share a byte, and
+ * 0x11 reads the same in either byte order.
+ */
+#ifndef __BPF_FEATURE_ARENA_TYPE_CAST
+#define __ta_cast(v, type, n) ({						\
+	typedef type __ta_type_##n;						\
+	unsigned long __v = (unsigned long)(v);					\
+	asm volatile("r1 = %[value]; .byte 0xbf, 0x11; .short %[off]; .long %[num];"	\
+		     "%[value] = r1;"						\
+		     : [value] "+r"(__v)						\
+		     : [off] "i"(BPF_ARENA_TYPE_CAST), [num] "i"(-1 - (n)),	\
+		       "r"(bpf_core_type_id_local(__ta_type_##n))		\
+		     : "r1");							\
+	(type *)__v;								\
+})
+#define __ta_cast_expand(v, type, n) __ta_cast(v, type, n)
+#define bpf_arena_type_cast(v, type) __ta_cast_expand(v, type, __COUNTER__)
+#endif
+
+/*
+ * Allocate zeroed pages for objects of the struct with the local BTF type ID,
+ * at addr, or anywhere if addr is NULL. page_cnt is rounded up to whole chunks.
+ * Return a pointer to the first object, or NULL.
+ *
+ * Free page_cnt pages, rounded up to whole chunks, from the chunk of ptr. Like
+ * bpf_arena_free_pages(), it returns nothing and ignores an address outside the
+ * typed arenas of the map. Programs running at the time of the free can still
+ * read the objects; after that a stale pointer can refer to a new allocation
+ * or to a slot without a page. Both kfuncs can be called under a BPF spin lock.
+ */
+extern void *bpf_typed_arena_alloc_pages(void *map, __u64 type_id, void *addr, __u32 page_cnt,
+					 int node_id) __ksym;
+extern void bpf_typed_arena_free_pages(void *map, void *ptr, __u32 page_cnt) __ksym;
+
 /* Convenience macro to wrap over bpf_obj_new */
 #define bpf_obj_new(type) ((type *)bpf_obj_new(bpf_core_type_id_local(type)))
 
diff --git a/tools/testing/selftests/bpf/prog_tests/typed_arena.c b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
new file mode 100644
index 000000000000..96d63df10764
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/typed_arena.c
@@ -0,0 +1,186 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <test_progs.h>
+#include <bpf/btf.h>
+#include <unistd.h>
+
+#include "typed_arena.h"
+#include "typed_arena.skel.h"
+
+/*
+ * bpf_arena_type_cast() in bpf_experimental.h leaves -1 - N in imm, and the
+ * typedef __ta_type_N names the type. Look the typedef up in the BTF that the
+ * program is loaded with and put its ID in imm.
+ */
+static int set_cast_type_ids(struct bpf_program *prog, int btf_fd)
+{
+	size_t count = bpf_program__insn_cnt(prog), i;
+	struct bpf_btf_info info = {};
+	__u32 info_len = sizeof(info);
+	struct bpf_insn *insns;
+	struct btf *btf;
+	void *raw;
+	int err;
+
+	err = bpf_btf_get_info_by_fd(btf_fd, &info, &info_len);
+	if (err)
+		return err;
+	raw = malloc(info.btf_size);
+	if (!raw)
+		return -ENOMEM;
+	info.btf = (__u64)(uintptr_t)raw;
+	err = bpf_btf_get_info_by_fd(btf_fd, &info, &info_len);
+	btf = err ? NULL : btf__new(raw, info.btf_size);
+	free(raw);
+	if (!btf)
+		return err ?: -errno;
+
+	insns = malloc(count * sizeof(*insns));
+	if (!insns) {
+		err = -ENOMEM;
+		goto out;
+	}
+	memcpy(insns, bpf_program__insns(prog), count * sizeof(*insns));
+	for (i = 0; i < count; i++) {
+		struct bpf_insn *insn = &insns[i];
+		char name[32];
+		int id;
+
+		if (insn->code != (BPF_ALU64 | BPF_MOV | BPF_X) ||
+		    insn->off != BPF_ARENA_TYPE_CAST || insn->imm >= 0)
+			continue;
+		snprintf(name, sizeof(name), "__ta_type_%d", -1 - insn->imm);
+		id = btf__find_by_name_kind(btf, name, BTF_KIND_TYPEDEF);
+		if (!ASSERT_GT(id, 0, name)) {
+			err = -EINVAL;
+			goto out;
+		}
+		insn->imm = id;
+	}
+	err = bpf_program__set_insns(prog, insns, count);
+out:
+	free(insns);
+	btf__free(btf);
+	return err;
+}
+
+/*
+ * Load a program in SEC("typed_arena") as a sleepable syscall program, as
+ * SEC("syscall") is. libbpf passes the arena map with each program of an
+ * object that has one. Pass no maps with a program in
+ * SEC("typed_arena/no_map"), so that it has no arena.
+ */
+static int prepare_typed_arena(struct bpf_program *prog, struct bpf_prog_load_opts *opts,
+			       long cookie)
+{
+	opts->prog_flags |= BPF_F_SLEEPABLE;
+	if (!strcmp(bpf_program__section_name(prog), "typed_arena/no_map"))
+		opts->fd_array_cnt = 0;
+	return set_cast_type_ids(prog, opts->prog_btf_fd);
+}
+
+bool typed_arena_setup(void)
+{
+	LIBBPF_OPTS(libbpf_prog_handler_opts, opts,
+		.prog_prepare_load_fn = prepare_typed_arena,
+	);
+	static int handler_id;
+	struct bpf_program *prog;
+	struct typed_arena *skel;
+	int err;
+
+	if (sizeof(void *) != 8 || !is_jit_enabled()) {
+		test__skip();
+		return false;
+	}
+	if (!handler_id) {
+		err = libbpf_register_prog_handler("typed_arena+", BPF_PROG_TYPE_SYSCALL, 0, &opts);
+		if (!ASSERT_GT(err, 0, "register_prog_handler"))
+			return false;
+		handler_id = err;
+	}
+
+	/* Kernels without typed arenas fail the load with -EOPNOTSUPP. */
+	skel = typed_arena__open();
+	if (!ASSERT_OK_PTR(skel, "probe_open"))
+		return false;
+	bpf_object__for_each_program(prog, skel->obj)
+		bpf_program__set_autoload(prog, prog == skel->progs.probe);
+	err = typed_arena__load(skel);
+	typed_arena__destroy(skel);
+	if (err == -EOPNOTSUPP) {
+		test__skip();
+		return false;
+	}
+	return ASSERT_OK(err, "probe_load");
+}
+
+/* The memory that the map uses, the "memlock:" line of its fdinfo */
+static long map_memlock(int map_fd)
+{
+	char path[64], line[128];
+	long memlock = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/fdinfo/%d", map_fd);
+	f = fopen(path, "r");
+	if (!ASSERT_OK_PTR(f, "open_fdinfo"))
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "memlock:\t%ld", &memlock) == 1)
+			break;
+	}
+	fclose(f);
+	ASSERT_NEQ(memlock, -1, "parse_memlock");
+	return memlock;
+}
+
+/*
+ * A load that fails after its cast registered a typed arena leaves nothing
+ * behind. The first load that succeeds keeps the typed arena in the map, and
+ * later loads of the same BTF use it again.
+ */
+static void test_registration(void)
+{
+	long base, registered = 0;
+	struct typed_arena *skel;
+	char log[4096] = {};
+	int fd, err, i;
+
+	skel = typed_arena__open();
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	/* Load the programs one by one, with the same map and BTF. */
+	err = bpf_program__set_load_strategy(skel->progs.probe, BPF_PROG_LOAD_STRATEGY_MANUAL);
+	if (!ASSERT_OK(err, "manual") || !ASSERT_OK(bpf_object__prepare(skel->obj), "prepare"))
+		goto out;
+	fd = bpf_map__fd(skel->maps.arena);
+	base = map_memlock(fd);
+
+	bpf_program__set_log_buf(skel->progs.cast_then_fail, log, sizeof(log));
+	if (!ASSERT_ERR(bpf_program__load(skel->progs.cast_then_fail), "cast_then_fail") ||
+	    !ASSERT_HAS_SUBSTR(log, "direct access to kptr is disallowed", "reason"))
+		goto out;
+	ASSERT_EQ(map_memlock(fd), base, "failed_load_left_nothing");
+
+	for (i = 0; i < 3; i++) {
+		if (!ASSERT_OK(bpf_program__load(skel->progs.probe), "load"))
+			goto out;
+		if (!i) {
+			registered = map_memlock(fd);
+			ASSERT_GT(registered, base, "registered");
+		}
+		bpf_program__unload(skel->progs.probe);
+		ASSERT_EQ(map_memlock(fd), registered, "kept_after_unload");
+	}
+out:
+	typed_arena__destroy(skel);
+}
+
+void serial_test_typed_arena(void)
+{
+	if (!typed_arena_setup())
+		return;
+	if (test__start_subtest("registration"))
+		test_registration();
+}
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 2a96a3fb6e62..a31670fb3b4e 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -152,6 +152,8 @@
 #include "verifier_tailcall.skel.h"
 #include "verifier_tailcall_jit.skel.h"
 #include "verifier_trip_count.skel.h"
+#include "typed_arena.h"
+#include "verifier_typed_arena.skel.h"
 #include "verifier_typedef.skel.h"
 #include "verifier_uninit.skel.h"
 #include "verifier_unpriv.skel.h"
@@ -413,6 +415,12 @@ void test_verifier_subreg(void)               { RUN(verifier_subreg); }
 void test_verifier_tailcall(void)             { RUN(verifier_tailcall); }
 void test_verifier_tailcall_jit(void)         { RUN(verifier_tailcall_jit); }
 void test_verifier_trip_count(void)           { RUN(verifier_trip_count); }
+void serial_test_verifier_typed_arena(void)
+{
+	if (typed_arena_setup())
+		RUN(verifier_typed_arena);
+}
+
 void test_verifier_typedef(void)              { RUN(verifier_typedef); }
 void test_verifier_uninit(void)               { RUN(verifier_uninit); }
 void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
diff --git a/tools/testing/selftests/bpf/progs/typed_arena.c b/tools/testing/selftests/bpf/progs/typed_arena.c
new file mode 100644
index 000000000000..57ae9cf71df7
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/typed_arena.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_experimental.h"
+#include "bpf_arena_common.h"
+#include "../test_kmods/bpf_testmod_kfunc.h"
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 8);
+#ifdef __TARGET_ARCH_arm64
+	__ulong(map_extra, 0x1ull << 32);
+#else
+	__ulong(map_extra, 0x1ull << 44);
+#endif
+} arena SEC(".maps");
+
+/* 32 bytes, in 32-byte slots. The timer is there for a helper to touch. */
+struct obj {
+	struct prog_test_ref_kfunc __kptr *ref;
+	__u64 value;
+	struct bpf_timer timer;
+};
+
+/*
+ * The address of an object, set by user space between runs. The programs
+ * cast it, so any value names an object.
+ */
+void *addr;
+
+/* The cast registers a typed arena, so this loads only where the kernel has them. */
+SEC("typed_arena")
+int probe(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	barrier_var(o);
+	return 0;
+}
+
+/* The cast registers a typed arena, then the load fails. */
+SEC("!typed_arena")
+int cast_then_fail(void *ctx)
+{
+	struct obj *o = bpf_arena_type_cast(addr, struct obj);
+
+	return o->ref != NULL;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_typed_arena.c b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
new file mode 100644
index 000000000000..4244fbbba510
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_typed_arena.c
@@ -0,0 +1,306 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include <vmlinux.h>
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+#include "bpf_experimental.h"
+#include "bpf_arena_common.h"
+
+/*
+ * Programs in SEC("typed_arena") are syscall programs, loaded with the handler
+ * of typed_arena_setup() in prog_tests/typed_arena.c. A program in
+ * SEC("typed_arena/no_map") is loaded without the arena.
+ */
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1);
+#ifdef __TARGET_ARCH_arm64
+	__ulong(map_extra, 1ull << 32);
+#else
+	__ulong(map_extra, 1ull << 44);
+#endif
+} arena SEC(".maps");
+
+/* 16 bytes, in 16-byte slots */
+struct typed_obj {
+	struct task_struct __kptr *task;
+	__u64 value;
+};
+
+/* 24 bytes, in 32-byte slots */
+struct other_obj {
+	struct task_struct __kptr *task;
+	__u64 a;
+	__u64 b;
+};
+
+/* No special fields, so no typed arena */
+struct plain_obj {
+	__u64 value;
+};
+
+/* Unknown to the verifier. The tests that run leave it 0. */
+void *addr;
+
+#define TYPE_ID(T) bpf_core_type_id_local(T)
+
+/* The first object of a newly allocated chunk of T, or NULL */
+#define alloc_obj(T) \
+	((T *)bpf_typed_arena_alloc_pages(&arena, TYPE_ID(T), NULL, 1, NUMA_NO_NODE))
+
+SEC("typed_arena")
+__description("a cast keeps the slot index of a 32-byte slot and adds the base of the region")
+__success __log_level(2)
+__msg("R{{[0-9]}}=typed_arena_ptr_other_obj(")
+__xlated("w1 &= -32")
+__xlated("r13 = 0x{{[0-9a-f]+}}")
+__xlated("r1 += r13")
+int cast_lowers_to_mask_and_base(void *ctx)
+{
+	struct other_obj *obj = bpf_arena_type_cast(addr, struct other_obj);
+
+	return obj->b;
+}
+
+/*
+ * The second cast gets the start of an object of the same struct, so it is
+ * removed. The builtin casts in place and leaves nothing; with the asm of
+ * bpf_experimental.h the move into r1 is followed by the move out of r1.
+ */
+SEC("typed_arena")
+__description("a cast of a pointer to the start of an object of the same struct emits nothing")
+__success
+__xlated("w1 &= -16")
+__xlated("r13 = 0x{{[0-9a-f]+}}")
+__xlated("r1 += r13")
+#ifdef __BPF_FEATURE_ARENA_TYPE_CAST
+__xlated("r0 = *(u64 *)(r1 +8)")
+#else
+__xlated("...")
+__xlated("r1 = r{{[0-9]}}")
+__xlated("r{{[0-9]}} = r1")
+#endif
+int cast_again_emits_nothing(void *ctx)
+{
+	struct typed_obj *obj;
+
+	obj = bpf_arena_type_cast(addr, struct typed_obj);
+	obj = bpf_arena_type_cast(obj, struct typed_obj);
+	return obj->value;
+}
+
+SEC("typed_arena")
+__description("a cast keeps bit 31 and ignores the high 32 bits")
+__success __retval(0)
+int cast_uses_low_32_bits(void *ctx)
+{
+	struct typed_obj *first, *upper, *same;
+
+	first = bpf_arena_type_cast(0, struct typed_obj);
+	upper = bpf_arena_type_cast(0x80000000ULL, struct typed_obj);
+	same = bpf_arena_type_cast(0xffffffff80000000ULL, struct typed_obj);
+	return upper == first || upper != same;
+}
+
+SEC("typed_arena")
+__description("a raw arena pointer casts to the object that its low 32 bits select")
+__success __retval(0)
+int cast_arena_pointer(void *ctx)
+{
+	struct typed_obj *from_ptr, *from_scalar;
+	void __arena *page;
+
+	page = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
+	if (!page)
+		return 1;
+	from_ptr = bpf_arena_type_cast((void *)page, struct typed_obj);
+	from_scalar = bpf_arena_type_cast((__u32)(unsigned long)page, struct typed_obj);
+	return from_ptr != from_scalar;
+}
+
+SEC("typed_arena")
+__description("a pointer into an object casts back to the start of the object")
+__success __retval(0)
+int cast_interior_pointer(void *ctx)
+{
+	struct typed_obj *obj, *again;
+	void *p;
+
+	obj = bpf_arena_type_cast(addr, struct typed_obj);
+	p = (void *)obj + 8;
+	barrier_var(p);
+	again = bpf_arena_type_cast(p, struct typed_obj);
+	return obj != again;
+}
+
+SEC("typed_arena")
+__description("a typed arena pointer casts to an object of another struct")
+__success
+int cast_to_other_struct(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+	struct other_obj *other = bpf_arena_type_cast(obj, struct other_obj);
+
+	/* Past the end of struct typed_obj */
+	return other->b;
+}
+
+/* NULL is not special: test a pointer before the cast if it can be NULL. */
+SEC("typed_arena")
+__description("a cast of a pointer that may be NULL gives a pointer that is not NULL")
+__success __retval(0)
+int cast_maybe_null(void *ctx)
+{
+	struct typed_obj *obj;
+
+	obj = alloc_obj(struct typed_obj);
+	obj = bpf_arena_type_cast(obj, struct typed_obj);
+	obj->value = 0;
+	return obj->value;
+}
+
+SEC("typed_arena")
+__description("a cast does not take an object allocated by bpf_obj_new()")
+__failure __msg("arena_type_cast takes a scalar or a pointer into arena, R{{[0-9]}} is ptr_")
+int cast_rejects_allocated_object(void *ctx)
+{
+	struct typed_obj *obj;
+
+	obj = bpf_obj_new(struct typed_obj);
+	if (!obj)
+		return 1;
+	obj = bpf_arena_type_cast(obj, struct typed_obj);
+	bpf_obj_drop(obj);
+	return 0;
+}
+
+SEC("typed_arena")
+__description("a cast does not take a stack pointer, even to a struct without special fields")
+__failure __msg("arena_type_cast takes a scalar or a pointer into arena, R{{[0-9]}} is fp")
+int cast_rejects_stack(void *ctx)
+{
+	struct plain_obj local = {};
+	struct plain_obj *obj = &local;
+
+	obj = bpf_arena_type_cast(obj, struct plain_obj);
+	return obj->value;
+}
+
+SEC("typed_arena")
+__description("a cast to a type without special fields copies a raw arena pointer")
+__success __retval(0) __log_level(2)
+__not_msg("typed arena for struct")
+int cast_plain_copies_arena_pointer(void *ctx)
+{
+	struct plain_obj __arena *page;
+	struct plain_obj *obj;
+	__u64 *word;
+
+	page = bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
+	if (!page)
+		return 1;
+	page->value = 7;
+	obj = bpf_arena_type_cast((void *)page, struct plain_obj);
+	word = bpf_arena_type_cast((void *)page, __u64);
+	return obj->value != 7 || *word != 7;
+}
+
+/* A pointer to a struct with special fields is not a special field. */
+struct head_obj {
+	struct typed_obj *first;
+};
+
+SEC("typed_arena")
+__description("a cast of a scalar to a struct that only points to typed objects leaves a scalar")
+__failure __msg("invalid mem access 'scalar'")
+int cast_plain_leaves_scalar(void *ctx)
+{
+	struct head_obj *head = bpf_arena_type_cast(addr, struct head_obj);
+
+	return head->first != NULL;
+}
+
+SEC("typed_arena/no_map")
+__description("a cast to a struct with special fields needs the program's arena")
+__failure __msg("struct typed_obj has special fields but the program has no arena")
+int cast_needs_arena(void *ctx)
+{
+	struct typed_obj *obj = bpf_arena_type_cast(addr, struct typed_obj);
+
+	return obj->value;
+}
+
+SEC("typed_arena")
+__description("a cast needs a positive type ID")
+__failure __msg("arena_type_cast requires a positive type ID")
+int cast_zero_type_id(void *ctx)
+{
+	asm volatile("r1 = 0; .byte 0xbf, 0x11; .short %[off]; .long 0;"
+		     :: [off] "i"(BPF_ARENA_TYPE_CAST)
+		     : "r1");
+	return 0;
+}
+
+SEC("typed_arena")
+__description("a cast needs a type ID of the program's BTF")
+__failure __msg("type ID 2147483647 is not in the program's BTF")
+int cast_unknown_type_id(void *ctx)
+{
+	asm volatile("r1 = 0; .byte 0xbf, 0x11; .short %[off]; .long 0x7fffffff;"
+		     :: [off] "i"(BPF_ARENA_TYPE_CAST)
+		     : "r1");
+	return 0;
+}
+
+struct locked_obj {
+	struct bpf_spin_lock lock;
+	__u64 value;
+};
+
+SEC("typed_arena")
+__description("a struct with a special field that typed arenas do not support has no typed arena")
+__failure __msg("bpf_spin_lock in struct locked_obj is not supported in a typed arena")
+int cast_rejects_spin_lock(void *ctx)
+{
+	struct locked_obj *obj = bpf_arena_type_cast(addr, struct locked_obj);
+
+	return obj->value;
+}
+
+struct misaligned_obj {
+	__u8 pad;
+	struct typed_obj inner;
+} __attribute__((packed));
+
+SEC("typed_arena")
+__description("a kptr of an embedded struct must be aligned in the outer struct")
+__failure __msg("struct misaligned_obj has a misaligned special field at offset 1")
+int cast_misaligned_kptr(void *ctx)
+{
+	struct misaligned_obj *obj = bpf_arena_type_cast(addr, struct misaligned_obj);
+
+	barrier_var(obj);
+	return 0;
+}
+
+/* 8 bytes more than the largest struct of a typed arena */
+struct oversized_obj {
+	struct task_struct __kptr *task;
+	char pad[2 * 1024 * 1024];
+};
+
+SEC("typed_arena")
+__description("a struct larger than 2 MiB has no typed arena")
+__failure __msg("struct oversized_obj is too large for a typed arena, the limit is 2097152 bytes")
+int cast_rejects_oversized(void *ctx)
+{
+	struct oversized_obj *obj = bpf_arena_type_cast(addr, struct oversized_obj);
+
+	return obj->pad[0];
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/typed_arena.h b/tools/testing/selftests/bpf/typed_arena.h
new file mode 100644
index 000000000000..1014391f9091
--- /dev/null
+++ b/tools/testing/selftests/bpf/typed_arena.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __SELFTESTS_TYPED_ARENA_H
+#define __SELFTESTS_TYPED_ARENA_H
+
+#include <stdbool.h>
+
+/*
+ * Programs that use typed arenas are in SEC("typed_arena") sections. Register
+ * the libbpf handler of these sections, which puts the type IDs of
+ * bpf_arena_type_cast() into the instructions, see bpf_experimental.h. Return
+ * whether the kernel has typed arenas, and skip the test if not. Call this
+ * before opening an object with such programs. Defined in
+ * prog_tests/typed_arena.c.
+ */
+bool typed_arena_setup(void);
+
+#endif
-- 
2.53.1-Meta

