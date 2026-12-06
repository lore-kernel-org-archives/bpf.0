Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581876;
	b=vXoOjFu0QNXw2YehQC5twbP8Kv4mTTETGSiQrR0bg35mN17mnhwN3jmejaF5YYPXJ7pS
	 MQshm7qvx1s0R2ryeCGJJtp/v9Xd5/sH5+J87FNMV3ltaQvBYQishbR/VXpLIyYTbu30j
	 UW2gtcQh49DXwSLqdD4GEw5tzBqOtei8fENzYeAr5wnJR9qV+QdvgLWAVwZGuk7wp2ZJe
	 f0WIFhfVIbaJ01mtK2PUYXF5eWoWZHpkcXVe5wTc4imZkDwHMih1Totn1Rb6xmMQm9kBA
	 lvxs8ap0baQuvosIfdKWOddfy4oqKHLTExZsQ+gzLOzL/9R4yRgw4xo6ScGZ+iID6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581876;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IFKbQYUICJi/ka+zyvThvTSi9C9uvn5jx+6dq/vnPYk=;
	b=eccb7iVtjQ2BpezYhQr06Y3JqqDNbPzeh1a6hLbx4udHnrY+z1U/oS52TG9shV5GFvfA
	 csiweGSKSqgq07uJxT8CQm9HTO4KgyU3VAG7jbg7sDLnMaxPFBsU2hFFmhjz7Qmiq/Kt0
	 EIMK80DG2WBwWdUX73VsFNGCSx5JXtMVfQY8cniVZ938XjhIYfgpijGYj9s3iJy/pYzlJ
	 ingCuy3au1055Qv3573DwIvlgDk+iBcZdWRj387KcWwiLczylegoSstqzLTiVxUMgIvDs
	 stqFZk+YCzioGoc+JtEOE/A5KpYqKU2i5AYi2NoxjP/dchZPlfRznIV38/HZKBx1PcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f01WFXav;
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69DD606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f01WFXav
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DpHD912AIibhjYQN9Jg4gXqpcjWjxsmwhIcjHVoNld4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581873; v=1; x=1797186673;
 b=f01WFXav9XbBdYx6/nR+TGAk4HaQmE2eq1kWS/0phe9gFY0GD+63M6sMgpvvWZv+jnY3GwC+
 jyJCmsH8Ei13acdRSdFZVlUCVEOnQYqtLnfBuqCCbWoU0G2lz0f1OEzDlt05Ikxdl6sswBa7uKL
 g0BFl7tUtTggrcD6FsBMgJR4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e8947c3e046e89c;
	Sun, 06 Dec 2026 18:31:12 +0000
X-Mizu-Trace-ID: 6e8947c3e046e89c
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: Test enum value relocations out of the imm range
Date: Sun,  6 Dec 2026 10:31:07 -0800
Message-ID: <20261206183107.35661-1-yonghong.song@linux.dev>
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

Test the libbpf patch, which poisons an enum value relocation whose
target value does not fit in the imm of the mov that loads it. In each
new case of test_core_reloc_enumval_pai, the poisoned instruction is
reachable, so the load fails:
  - ___err_too_big: 0x200000000 for an int enumerator, from an 8-byte
    target enum.
  - ___err_too_small: -0x100000000 for an int enumerator, from a signed
    8-byte target enum.
  - ___err_int: 0x80000000 for an int enumerator, from an unsigned
    4-byte target enum.
  - ___err_uint: 0x100000000 for an unsigned int enumerator, from an
    8-byte target enum.

Without the libbpf patch, all four load and the program gets a truncated
value:

  run_core_reloc_tests:FAIL:obj_load_should_fail unexpected obj_load_should_fail: got TRUE
  #122/79  core_reloc/enumval_pai___err_too_big:FAIL
  run_core_reloc_tests:FAIL:obj_load_should_fail unexpected obj_load_should_fail: got TRUE
  #122/80  core_reloc/enumval_pai___err_too_small:FAIL
  run_core_reloc_tests:FAIL:obj_load_should_fail unexpected obj_load_should_fail: got TRUE
  #122/81  core_reloc/enumval_pai___err_int:FAIL
  run_core_reloc_tests:FAIL:obj_load_should_fail unexpected obj_load_should_fail: got TRUE
  #122/82  core_reloc/enumval_pai___err_uint:FAIL

Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 .../selftests/bpf/prog_tests/core_reloc.c     |  9 ++++
 .../progs/btf__core_reloc_enumval___err_int.c |  3 ++
 .../btf__core_reloc_enumval___err_too_big.c   |  3 ++
 .../btf__core_reloc_enumval___err_too_small.c |  3 ++
 .../btf__core_reloc_enumval___err_uint.c      |  3 ++
 .../selftests/bpf/progs/core_reloc_types.h    | 44 +++++++++++++++++++
 6 files changed, 65 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_int.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_big.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_small.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_uint.c

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index e22798b1341f..410d5848e17e 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -384,6 +384,11 @@ static int duration = 0;
 	.output_len = sizeof(struct core_reloc_enumval_pai_output),	\
 }
 
+#define ENUMVAL_PAI_ERR_CASE(name) {					\
+	ENUMVAL_PAI_CASE_COMMON(name),					\
+	.fails = true,							\
+}
+
 #define ENUM64VAL_CASE_COMMON(name)					\
 	.case_name = #name,						\
 	.bpf_obj_file = "test_core_reloc_enum64val.bpf.o",		\
@@ -976,6 +981,10 @@ static const struct core_reloc_test_case test_cases[] = {
 		.anon_val1 = -0x10,
 		.anon_val2 = 0x20,
 	}),
+	ENUMVAL_PAI_ERR_CASE(___err_too_big),
+	ENUMVAL_PAI_ERR_CASE(___err_too_small),
+	ENUMVAL_PAI_ERR_CASE(___err_int),
+	ENUMVAL_PAI_ERR_CASE(___err_uint),
 
 	/* 64bit enumerator value existence and value relocations */
 	ENUM64VAL_CASE(enum64val, {
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_int.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_int.c
new file mode 100644
index 000000000000..8235eb7f303d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_int.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___err_int x) {}
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_big.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_big.c
new file mode 100644
index 000000000000..6d329e2a4d4e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_big.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___err_too_big x) {}
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_small.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_small.c
new file mode 100644
index 000000000000..bb4b19c71e1d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_small.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___err_too_small x) {}
diff --git a/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_uint.c b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_uint.c
new file mode 100644
index 000000000000..33ad12fd61bd
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_uint.c
@@ -0,0 +1,3 @@
+#include "core_reloc_types.h"
+
+void f(struct core_reloc_enumval___err_uint x) {}
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index ff41479f522e..d1eff8b83be3 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -1404,6 +1404,50 @@ struct core_reloc_enumval___negative {
 	anon_enum___negative f2;
 };
 
+enum named_enum___err_too_big {
+	NAMED_ENUM_VAL1___err_too_big = 1,
+	NAMED_ENUM_VAL2___err_too_big = 0x200000000ULL,
+	NAMED_ENUM_VAL3___err_too_big = 3,
+};
+
+struct core_reloc_enumval___err_too_big {
+	enum named_enum___err_too_big f1;
+	anon_enum f2;
+};
+
+enum named_enum___err_too_small {
+	NAMED_ENUM_VAL1___err_too_small = 1,
+	NAMED_ENUM_VAL2___err_too_small = -0x100000000LL,
+	NAMED_ENUM_VAL3___err_too_small = 3,
+};
+
+struct core_reloc_enumval___err_too_small {
+	enum named_enum___err_too_small f1;
+	anon_enum f2;
+};
+
+enum named_enum___err_int {
+	NAMED_ENUM_VAL1___err_int = 1,
+	NAMED_ENUM_VAL2___err_int = 0x80000000,
+	NAMED_ENUM_VAL3___err_int = 3,
+};
+
+struct core_reloc_enumval___err_int {
+	enum named_enum___err_int f1;
+	anon_enum f2;
+};
+
+enum named_uint_enum___err_uint {
+	UINT_ENUM_VAL1___err_uint = 0x100000000ULL,
+	UINT_ENUM_VAL2___err_uint = 0xffffffff,
+};
+
+struct core_reloc_enumval___err_uint {
+	enum named_enum f1;
+	anon_enum f2;
+	enum named_uint_enum___err_uint f3;
+};
+
 enum named_unsigned_enum64___err_missing {
 	UNSIGNED_ENUM64_VAL1___err_missing = 0x1ffffffffULL,
 	UNSIGNED_ENUM64_VAL3___err_missing = 0x3ffffffffULL,
-- 
2.53.1-Meta

