Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581865;
	b=YEHlbNVa+zdcgESlSGcjzcXmo6KODyWOPntTlo5iaJa6j8ThXQMw5P19vzV2lToFlZgr
	 IZRa4PM3wH+d4UZrDX+JNzFECWdqI3HEdetAw3pucLLr6CBWdbp741V1xryQvG+ZiOK0a
	 9i9zdQfjSSihWLiFW+Detbj1D5Wb4eOxKfdyeZRDExbmCDhV7w8lAhYJInL2B3wa9QaXe
	 qOSqmNlAC5bFvOHBUFQAZYmdyk5GdDUF14xPaYm2nJZA6SOydj7ZURMimoNuSQ0DaRHVE
	 PbeOWAuL0GEZaHzbpBf94/mK9sgkO1gya3ZAXv2nFMepc4TBmf46GtDvkweS/MuQeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581865;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rjYC24e5JLhi89m14C/SYIPxf36wwe73bryN8SPk15s=;
	b=xJqQ7dU5f8JMrtgKSENpbq33igaMRv5IDv5NvmUCSnbafzcluFryxE45/bccHNTDxRwd
	 npVcGop/fH0SW9PuDLUxXupRY6jlvTEzVq9CAPWjwFxLneqs/eopvSQLpW/Lm314ig+7z
	 k+7zVJdCZ06ukX2iKIWJrS/iT6xmQ8bplMSlSe9g2N8T9pDDWcWzvX5fkO3HlaJMD/YQK
	 KPv4I2zYWiNRQBzALCdOEBu0V/r+Z8pH5YQCmmYjUYoVBRhXTmqRgQy40nXLxMCEyA4Sl
	 6G/GF+ik/Min/jL0+2Z2hXCJ5rUusvhhs7iAdlLKrWRm6R4rWNtBkxrF1ei6xdT/5Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bmb1pjGS;
	arc=none smtp.remote-ip=91.218.175.177
Received: from mta0.migadu.com (out-177.mta0.migadu.com [91.218.175.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AAA606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bmb1pjGS
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5/MrtUOCY3QVjin5mzqibNqn1XV7vaYo/ARb4c0/PGc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581862; v=1; x=1797186662;
 b=bmb1pjGSMcqqAcE5EraclUbimNhm1XdnlWFyt4zPbHnWXnLhGpV3FlYpeD4mT/kJHHmF8hcx
 cMdHQ/NpeHcTEfbei7eNUUEnFM+4QDr6cZcsCtiojGkAxM4mn+yTSP18fSIj/uSN2+YsI3anOiW
 aaNYGHm9GVkOxmNseVfMpO3U=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23d5c93bfcb2fd3f;
	Sun, 06 Dec 2026 18:31:02 +0000
X-Mizu-Trace-ID: 23d5c93bfcb2fd3f
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 2/3] selftests/bpf: Test enum value relocations within the imm range
Date: Sun,  6 Dec 2026 10:30:56 -0800
Message-ID: <20261206183056.35592-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261206183026.35420-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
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

Test the previous patch with enum value relocations of enums with the
preserve_access_index attribute, whose target values fit in the imm of
the mov that loads them, so they are relocated.

The new test_core_reloc_enumval_pai has the enums of
test_core_reloc_enumval, with the attribute, and reads their values by
plain reference, so clang loads them with a mov: ALU64 for an int
enumerator, ALU for an unsigned int one.

The program is loaded with the target BTF of the existing enumval and
enumval___diff cases, and of two new cases with enums as they can be in
the kernel:
  - ___enum64: the target enums are 8 bytes, but the relocated values
    fit in int.
  - ___negative: a negative target value for an int enumerator.

With a compiler without preserve_access_index on enums, e.g., GCC, all
cases are skipped.

These cases pass without the libbpf patch too. They check that the patch
does not poison a value that fits, e.g., 0x80000001 for an unsigned int
enumerator, or a value of an 8-byte target enum under ___enum64.

Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 .../selftests/bpf/prog_tests/core_reloc.c     | 44 +++++++++
 .../progs/btf__core_reloc_enumval___enum64.c  |  3 +
 .../btf__core_reloc_enumval___negative.c      |  3 +
 .../selftests/bpf/progs/core_reloc_types.h    | 49 ++++++++++
 .../bpf/progs/test_core_reloc_enumval_pai.c   | 90 +++++++++++++++++++
 5 files changed, 189 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___enum64.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___negative.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index 98b3c5fb1028..e22798b1341f 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -370,6 +370,20 @@ static int duration = 0;
 	.fails = true,							\
 }
 
+#define ENUMVAL_PAI_CASE_COMMON(name)					\
+	.case_name = "enumval_pai" #name,				\
+	.bpf_obj_file = "test_core_reloc_enumval_pai.bpf.o",		\
+	.btf_src_file = "btf__core_reloc_enumval" #name ".bpf.o",	\
+	.raw_tp_name = "sys_enter",					\
+	.prog_name = "test_core_enumval_pai"
+
+#define ENUMVAL_PAI_CASE(name, ...) {					\
+	ENUMVAL_PAI_CASE_COMMON(name),					\
+	.output = STRUCT_TO_CHAR_PTR(core_reloc_enumval_pai_output)	\
+			__VA_ARGS__,					\
+	.output_len = sizeof(struct core_reloc_enumval_pai_output),	\
+}
+
 #define ENUM64VAL_CASE_COMMON(name)					\
 	.case_name = #name,						\
 	.bpf_obj_file = "test_core_reloc_enum64val.bpf.o",		\
@@ -933,6 +947,36 @@ static const struct core_reloc_test_case test_cases[] = {
 	}),
 	ENUMVAL_ERR_CASE(enumval___err_missing),
 
+	/* Relocations of enumerators of enums with preserve_access_index */
+	ENUMVAL_PAI_CASE(, {
+		.named_val1 = 1,
+		.named_val2 = 2,
+		.anon_val1 = 0x10,
+		.anon_val2 = 0x20,
+		.uint_val1 = 0x80000001,
+		.uint_val2 = 0xffffffff,
+		.int_val1 = -2,
+		.int_val2 = -3,
+	}),
+	ENUMVAL_PAI_CASE(___diff, {
+		.named_val1 = 101,
+		.named_val2 = 202,
+		.anon_val1 = 0x11,
+		.anon_val2 = 0x22,
+	}),
+	ENUMVAL_PAI_CASE(___enum64, {
+		.named_val1 = 1001,
+		.named_val2 = 2002,
+		.anon_val1 = 0x11,
+		.anon_val2 = 0x22,
+	}),
+	ENUMVAL_PAI_CASE(___negative, {
+		.named_val1 = 1,
+		.named_val2 = 2,
+		.anon_val1 = -0x10,
+		.anon_val2 = 0x20,
+	}),
+
 	/* 64bit enumerator value existence and value relocations */
 	ENUM64VAL_CASE(enum64val, {
 		.unsigned_val1_exists = true,
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___enum64.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___enum64.c
new file mode 100644
index 000000000000..6af92c96993e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___enum64.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___enum64 x) {}
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___negative.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___negative.c
new file mode 100644
index 000000000000..3028b0b86ccf
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___negative.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___negative x) {}
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74bd58..ff41479f522e 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -1219,6 +1219,17 @@ struct core_reloc_enumval_output {
 	long uint_val2;
 };
 
+struct core_reloc_enumval_pai_output {
+	int named_val1;
+	int named_val2;
+	int anon_val1;
+	int anon_val2;
+	long uint_val1;
+	long uint_val2;
+	long int_val1;
+	long int_val2;
+};
+
 struct core_reloc_enum64val_output {
 	bool unsigned_val1_exists;
 	bool unsigned_val2_exists;
@@ -1250,10 +1261,16 @@ enum named_uint_enum {
 	UINT_ENUM_VAL2 = 0xffffffff,
 };
 
+enum named_int_enum {
+	INT_ENUM_VAL1 = -2,
+	INT_ENUM_VAL2 = -3,
+};
+
 struct core_reloc_enumval {
 	enum named_enum f1;
 	anon_enum f2;
 	enum named_uint_enum f3;
+	enum named_int_enum f4;
 };
 
 enum named_unsigned_enum64 {
@@ -1355,6 +1372,38 @@ struct core_reloc_enumval___err_missing {
 	anon_enum___err_missing f2;
 };
 
+/* 8-byte target enums, whose relocated values fit in the int enumerators of
+ * the local enums
+ */
+enum named_enum___enum64 {
+	NAMED_ENUM_VAL1___enum64 = 1001,
+	NAMED_ENUM_VAL2___enum64 = 2002,
+	NAMED_ENUM_VAL3___enum64 = 0x300000000ULL,
+};
+
+typedef enum {
+	ANON_ENUM_VAL1___enum64 = 0x11,
+	ANON_ENUM_VAL2___enum64 = 0x22,
+	ANON_ENUM_VAL3___enum64 = 0x300000000ULL,
+} anon_enum___enum64;
+
+struct core_reloc_enumval___enum64 {
+	enum named_enum___enum64 f1;
+	anon_enum___enum64 f2;
+};
+
+/* negative value for an int enumerator */
+typedef enum {
+	ANON_ENUM_VAL1___negative = -0x10,
+	ANON_ENUM_VAL2___negative = 0x20,
+	ANON_ENUM_VAL3___negative = 0x30,
+} anon_enum___negative;
+
+struct core_reloc_enumval___negative {
+	enum named_enum f1;
+	anon_enum___negative f2;
+};
+
 enum named_unsigned_enum64___err_missing {
 	UNSIGNED_ENUM64_VAL1___err_missing = 0x1ffffffffULL,
 	UNSIGNED_ENUM64_VAL3___err_missing = 0x3ffffffffULL,
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c b/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c
new file mode 100644
index 000000000000..5c66826f7a6d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c
@@ -0,0 +1,90 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include <linux/bpf.h>
+#include <stdint.h>
+#include <stdbool.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_core_read.h>
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	char in[256];
+	char out[256];
+	bool skip;
+} data = {};
+
+/*
+ * With the preserve_access_index attribute on an enum, each reference to one
+ * of its enumerators is relocated.
+ */
+#ifdef __BPF_FEATURE_ENUM_PRESERVE_ACCESS_INDEX
+#define __pai __attribute__((preserve_access_index))
+#else
+#define __pai
+#endif
+
+enum named_enum {
+	NAMED_ENUM_VAL1 = 1,
+	NAMED_ENUM_VAL2 = 2,
+	NAMED_ENUM_VAL3 = 3,
+} __pai;
+
+typedef enum {
+	ANON_ENUM_VAL1 = 0x10,
+	ANON_ENUM_VAL2 = 0x20,
+	ANON_ENUM_VAL3 = 0x30,
+} __pai anon_enum;
+
+/* 4-byte enum with values out of the range of int, so it is unsigned */
+enum named_uint_enum {
+	UINT_ENUM_VAL1 = 0x80000000,
+	UINT_ENUM_VAL2 = 0xfffffff0,
+} __pai;
+
+/* signed enum with negative values only */
+enum named_int_enum {
+	INT_ENUM_VAL1 = -1,
+	INT_ENUM_VAL2 = -2,
+} __pai;
+
+struct core_reloc_enumval_pai_output {
+	int named_val1;
+	int named_val2;
+	int anon_val1;
+	int anon_val2;
+	long uint_val1;
+	long uint_val2;
+	long int_val1;
+	long int_val2;
+};
+
+SEC("raw_tracepoint/sys_enter")
+int test_core_enumval_pai(void *ctx)
+{
+#ifdef __BPF_FEATURE_ENUM_PRESERVE_ACCESS_INDEX
+	struct core_reloc_enumval_pai_output *out = (void *)&data.out;
+
+	out->named_val1 = NAMED_ENUM_VAL1;
+	out->named_val2 = NAMED_ENUM_VAL2;
+	out->anon_val1 = ANON_ENUM_VAL1;
+	out->anon_val2 = ANON_ENUM_VAL2;
+
+	/* enum named_uint_enum is optional */
+	if (bpf_core_enum_value_exists(enum named_uint_enum, UINT_ENUM_VAL1))
+		out->uint_val1 = UINT_ENUM_VAL1;
+	if (bpf_core_enum_value_exists(enum named_uint_enum, UINT_ENUM_VAL2))
+		out->uint_val2 = UINT_ENUM_VAL2;
+
+	/* enum named_int_enum is optional */
+	if (bpf_core_enum_value_exists(enum named_int_enum, INT_ENUM_VAL1))
+		out->int_val1 = INT_ENUM_VAL1;
+	if (bpf_core_enum_value_exists(enum named_int_enum, INT_ENUM_VAL2))
+		out->int_val2 = INT_ENUM_VAL2;
+#else
+	data.skip = true;
+#endif
+
+	return 0;
+}
-- 
2.53.1-Meta

