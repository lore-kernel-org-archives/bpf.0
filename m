Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880037;
	b=hegOo/EQYoNhN3jONzLIanByPLQ0pc5J3b6tIfGwKQUlMjt64xMUP8mdfzJtbblDLvgh
	 dO7ZDlWv6AfRIlSNKjg3rSep09EDEFFkoliqN/P/+mXaZq/DnMKvpRcFrLDknuIke3lnz
	 DPOfUphEDvM6l26cM0NWjwk0iNH1S5sWw2uYhRZVFhHOUyarlGv0nOkAq+fhnKKDWydhC
	 0Dxk0uCN3nt9Y4fnNbd75Bv2YBk9SERHhz4a7169EAnsWERAGo0XXUi/5wpWQ83/Cs3x/
	 hnhMI9bzfaFQgUiIDDg3BJNJpPndkJwcpKr9UXW1zb20CRXM7lOsH7xsUEVEBalMhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
	b=C0oy7a9YGzpX930V0rwFGaLrCzTyi22d5zsQMUvu3mF0f+leqHzz72fXxJSJwbvX5pZd
	 BOHJ/pr+jW29W+SEtORCFq5sORAxSIZ0bT8vF4fFA5KfXo2zZvo1kXesj7GFpzwWw0O13
	 1nzvosDad/qVaUTDUZAPW8xQHefrgUvR0Ycl++NW0tZ9Qy6G6LeS5q+0pbzbogNDlrlu+
	 Ly8/dpdz9vdE4+19WbZOOquu07mq+r+jYt12kXuaECJo2/c+2oSW5CqsE6zXzt8HNUnrw
	 lBRrUhitgmVfmZdFboSaklhlBk2nJH9GqgOt0TxtB+hefhVgE7auvXMezIt869gs1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXXjrXDp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D11606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D11606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXXjrXDp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso316466f8f.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880035; x=1797484835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
        b=EXXjrXDpkQrZEddE9Lai3EJ6GqWmO+V36UrbPLkzK2kMhoNHzpdIkEEsGUVKcYfQ+X
         nBNj2QItHNLq1iDiGU4q0C5tK67TuiR73ORMaMWZD3p2KQPhmnzpN6WUBI3/z5Z2qHjH
         g3rKKhn1t0ekpOlud95n9ebNVsIcCRwmBm486ccjWcQ2SZIxohAc8NZL6Y01VbJSHsxZ
         kG3AgW2gpfhkHxDlauDXMPpVQxDkViMvf7Tk4O8e3sGe53YCvo+r7OVEsvh3bTZNCeAZ
         0n1fU2CwS6XLcsKOpJ1djeVTBvsiewSqw5ZOu8GqAIsefQriZ7KLEt509xlnZL2fmW9N
         kE+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880035; x=1797484835;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMjk36ZxEw0x50agVKaf/8BzKLfgcpm2ANiBOQE/1rM=;
        b=YbiUo49hOLqmAKxSMb5r4E0pP35tlr1IXvNAJZfzT+p9XttjREoiyUSbkzBfK5OSsq
         AKw+GPdZjwjRcj/SX3gdb1oIEe9LNxC8C5h24id7PKFhEKlX7RJ4wdQzKGdZ2ruo60Ss
         jUEl7j8Y2yJBE1uCwOfr4q1Ob4d82CAr4mT2+dT95fidlo1+F5t2+j7Hw2zrc/bU7kbp
         HTplX/k1Ubq503aLObEsTcM47Veefcbw2H5naO3ZMvJVaieTxVvJQ80Au6lyNS3Tc0WN
         63UylrfzGmcQyg32/w7hQ5O7cuuXrCfPILfFGybwgLkbcv5C8BODt18uZl2BmlY0qr5x
         2IDg==
X-Gm-Message-State: AB4q+uGcWT2XOI7z6JFHafRfHWtOeIkNlLggQDKXXkXKBYSZbRKje8gn
	T3HwsHad/L1zz5PWMNca7Si6L+GubH250vBfSreKuzqDLrf2c9bc0I3EpzWvhtQ63g034EE1
X-Gm-Gg: AZFdTZerp9eodxuga6O3NK9sBxLUZEI4fHHFediaqqAmsBQoVP05Cao42TCu1xJ4atp
	nrKEGEAGKYRe2im/CtGYNNAqbgd4bVwgoVHTWmapEjdKq79BJTakDGjO9yMhUqWsoYYD4tn/R0q
	PvSM0xQsbn6gnbO4DlKu6L/vTIS31uljtPej/s5OUZhmnpkHgNom1Kgt05Grl5BW9ny7kQS2qPh
	M87HSXESDr5Eq6G2EuUA6w6wBWeqXiDayPCPq/ApZDRNGzvQ9SJQSNCrDG2vEhBjU1gEXD/k6oc
	6M4uzjUsYVSDEniKXiLk1XOOpQZaNnNiPhJEFjIWt7C0WEnzFa/ceGWPOlJAP80FOATfT6X/GqT
	2CeLS/byUlMthqqYBgxaBFULADaehaaUmw8CmJYZqXd84CKJj0b5gu+HZ4FQzukfIxj1j7NPepm
	hOSmUnn1IGD+OEHRzFCHn2dthh4wO7W7zpJf3FxYznlt49+diSrUvGLRfHT7PVHo7WDWX2xBKSe
	7dQyloyucgwTATc+MtEY6FKd0w/+7L8yIx2EOR4OCvI3fHtdMZXWp6c7snH2CUoHM+zpnRYKTBh
	6iNibcSXPObHw+xsz/IaGbwI3YSd9br0TptEuqrR8MFTTDOGGaW/nnG26rDSHIvKH4jNrw==
X-Received: by 2002:a05:6000:2984:20b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4e1b7328076mr1998547f8f.4.1796880035536;
        Wed, 09 Dec 2026 21:20:35 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:35 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test libbpf on invalid BTF
Date: Thu, 10 Dec 2026 08:20:15 +0300
Message-ID: <20261210052021.119122-5-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a btf_invalid test with three subtests for the previous patches:

- func_proto_ret_type: BTF with a FUNC_PROTO whose return type ID does
  not exist is rejected, a FUNC_PROTO returning void is not.
- ref_loop: a PTR to itself and a CONST -> PTR -> CONST loop are
  rejected, a struct that points to itself is not.
- dump_zero_align: btf_dump prints a struct with a member of a size 0
  INT after a gap, instead of dividing by zero.

The BTF is built from raw bytes, as libbpf's btf__add_*() API refuses
these types. The test needs no BPF program and no kernel support.

Without the fixes, the first two subtests fail their assertions and the
third dies with SIGFPE; with them, all pass.

The test was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 .../selftests/bpf/prog_tests/btf_invalid.c    | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/btf_invalid.c

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_invalid.c b/tools/testing/selftests/bpf/prog_tests/btf_invalid.c
new file mode 100644
index 000000000..ee0d32a25
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/btf_invalid.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <linux/btf.h>
+#include <bpf/btf.h>
+#include "../test_btf.h"
+
+/* raw BTF with the given types and strings, followed by the string section */
+static struct btf *btf_from_raw(const __u32 *types, __u32 types_len,
+				const char *strs, __u32 strs_len)
+{
+	struct btf_header hdr = {
+		.magic = BTF_MAGIC,
+		.version = BTF_VERSION,
+		.hdr_len = sizeof(hdr),
+		.type_off = 0,
+		.type_len = types_len,
+		.str_off = types_len,
+		.str_len = strs_len,
+	};
+	char buf[512];
+	struct btf *btf;
+
+	if (sizeof(hdr) + types_len + strs_len > sizeof(buf))
+		return NULL;
+	memcpy(buf, &hdr, sizeof(hdr));
+	memcpy(buf + sizeof(hdr), types, types_len);
+	memcpy(buf + sizeof(hdr) + types_len, strs, strs_len);
+	btf = btf__new(buf, sizeof(hdr) + types_len + strs_len);
+	return libbpf_get_error(btf) ? NULL : btf;
+}
+
+static void test_func_proto_ret_type(void)
+{
+	static const __u32 types[] = {
+		BTF_FUNC_PROTO_ENC(100, 0),	/* [1] returns type 100 */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	static const __u32 ok_types[] = {
+		BTF_FUNC_PROTO_ENC(0, 0),	/* [1] returns void */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	struct btf *btf;
+
+	btf = btf_from_raw(types, sizeof(types), "", 1);
+	ASSERT_NULL(btf, "bad_ret_type");
+	btf__free(btf);
+
+	btf = btf_from_raw(ok_types, sizeof(ok_types), "", 1);
+	ASSERT_OK_PTR(btf, "void_ret_type");
+	btf__free(btf);
+}
+
+static void test_ref_loop(void)
+{
+	static const __u32 self_ptr[] = {
+		BTF_PTR_ENC(1),			/* [1] points to itself */
+	};
+	static const __u32 const_ptr[] = {
+		BTF_CONST_ENC(2),		/* [1] */
+		BTF_PTR_ENC(1),			/* [2] back to [1] */
+	};
+	static const __u32 struct_ptr[] = {
+		BTF_STRUCT_ENC(1, 1, 8),	/* [1] struct node */
+		BTF_MEMBER_ENC(6, 2, 0),	/*     struct node *next */
+		BTF_PTR_ENC(1),			/* [2] */
+	};
+	static const char strs[] = "\0node\0next";
+	struct btf *btf;
+
+	btf = btf_from_raw(self_ptr, sizeof(self_ptr), "", 1);
+	ASSERT_NULL(btf, "self_ptr");
+	btf__free(btf);
+
+	btf = btf_from_raw(const_ptr, sizeof(const_ptr), "", 1);
+	ASSERT_NULL(btf, "const_ptr_loop");
+	btf__free(btf);
+
+	/* a loop through a struct is fine */
+	btf = btf_from_raw(struct_ptr, sizeof(struct_ptr), strs, sizeof(strs));
+	ASSERT_OK_PTR(btf, "struct_ptr");
+	btf__free(btf);
+}
+
+static void dump_printf(void *ctx, const char *fmt, va_list args)
+{
+	vfprintf(ctx, fmt, args);
+}
+
+static void test_dump_zero_align(void)
+{
+	static const __u32 types[] = {
+		BTF_TYPE_INT_ENC(1, BTF_INT_SIGNED, 0, 8, 1),	/* [1] char */
+		BTF_TYPE_INT_ENC(6, 0, 0, 0, 0),		/* [2] z, size 0 */
+		BTF_STRUCT_ENC(8, 2, 8),			/* [3] struct s */
+		BTF_MEMBER_ENC(10, 1, 0),			/*     char a */
+		BTF_MEMBER_ENC(12, 2, 32),			/*     z b, after a gap */
+	};
+	static const char strs[] = "\0char\0z\0s\0a\0b";
+	struct btf_dump *d = NULL;
+	char *buf = NULL;
+	size_t buf_sz = 0;
+	FILE *f = NULL;
+	struct btf *btf;
+	int err;
+
+	btf = btf_from_raw(types, sizeof(types), strs, sizeof(strs));
+	if (!ASSERT_OK_PTR(btf, "btf"))
+		return;
+	f = open_memstream(&buf, &buf_sz);
+	if (!ASSERT_OK_PTR(f, "open_memstream"))
+		goto out;
+	d = btf_dump__new(btf, dump_printf, f, NULL);
+	if (!ASSERT_OK_PTR(d, "btf_dump__new"))
+		goto out;
+	/* divided by zero before the fix */
+	err = btf_dump__dump_type(d, 3);
+	ASSERT_OK(err, "dump_type");
+	fflush(f);
+	ASSERT_HAS_SUBSTR(buf, "struct s {", "dump");
+out:
+	btf_dump__free(d);
+	if (f)
+		fclose(f);
+	free(buf);
+	btf__free(btf);
+}
+
+void test_btf_invalid(void)
+{
+	if (test__start_subtest("func_proto_ret_type"))
+		test_func_proto_ret_type();
+	if (test__start_subtest("ref_loop"))
+		test_ref_loop();
+	if (test__start_subtest("dump_zero_align"))
+		test_dump_zero_align();
+}
-- 
2.43.0

