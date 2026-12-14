Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284089;
	b=f0AqSLRETQj6lh8aPGH5OQAUah5x0792CZWKa6VpWcE72L7gev3ZwxZghbQjrL30z6WH
	 ui9IgL8tnX66nY/4Z25V0yVnNgDne6CrnwiWKxlVFOl+tIwHO7KfkgSUTWTEs7lUUlqGp
	 PTMjG57yuT7P3xFe3jKXxWhVdRsymp0FHrhna5CD42Rcok1ThBSxhtAe23Ri5XcuMlPSl
	 eR4I2tqTYyKuk1VV6owljctgC/Q3wIPPtFJOX8YgoGJrAntHGqd206os/goXQ1aiHCc0v
	 nw0uSFRmNV+rryTnM9SXcZVoCN2DKUEjvkUQ8e0KN0B0BrpuXVwNs9/BXAUPrG6LGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3/uyOs02rvAAxsRVWTvcVuIhoKMNZkVF+wd7y3abp54=;
	b=JSR3PDIxIKpGXLYVs2LDypLWSBvFxONP4g4rIIg1iNZUnNkIn9BCvmni7d3Dz8vOo5gB
	 hBko4+kgP2fkfWy0lTRDkdO4kanFFTqS1TeCB63pRhPJ+RfcWPY/QnaGcF8KK90zrxn4c
	 9McoOitWX/IHp5BFW8qwF6fDLfqcuyvj+SzxrpjHg5EK3/gEaVbWnpQko+yheDBhN4i/j
	 AQ1K/+tBVq+r02AK3GwRpQvduG8+pqond4P1gi30yblDtzOnN3YfQ2aZhvSuKLvVdvLWm
	 wjAKkCY+Tccj91qW6At+ZT0uBKcQtwbD7a6I1R7gXgs2jyBpsAvcjLoA1VwT4NJ/3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYtSFKe+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7227606A6A0
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYtSFKe+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C5E1F01569;
	Mon, 14 Dec 2026 21:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284089;
	bh=3/uyOs02rvAAxsRVWTvcVuIhoKMNZkVF+wd7y3abp54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KYtSFKe+7r8AIwAhRr1YECbvmacP0PKPkraiUakZUsvC3pRdW2Cd/3jQAs7FxYg0a
	 Xav+Kz9wQsTYYyz/d+u0DfAAW38VsPiIfki14QoSklcEEmfOGsT2uGhkCilEJd9ndD
	 bGmOA7iyZG7yFGtfkBQJHeucBOuD3EYz4WdvHQLcOlR3fHV7aRkEvv1zryHPp+J8LM
	 ZRaERDxYlndiTv19jzP32JswjW2KnClfOF9cljlgPA6T7zyifhbzDXFko0TW7XHfiz
	 TgyACI5iXfxQUSo0zRX8uODlntWAHIG7hWykaUKK/VIEfIKGQNe1wIE4I/I71fuUex
	 mdf+GEFywkTrg==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH bpf-next 5/6] selftests/bpf: Add section-relative address to bpftool btf dump test
Date: Mon, 14 Dec 2026 22:33:49 +0100
Message-ID: <20261214213350.856157-6-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214213350.856157-1-jolsa@kernel.org>
References: <20261214213350.856157-1-jolsa@kernel.org>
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

Add BTF_KIND_LOC_PARAM address with the section name to the location
dump test and check bpftool displays the section with the offset in
the LOC_PARAM, LOC_PROTO and LOCSEC output:

  [10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'

The named type is added with btf__add_loc_param_named.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 .../bpf/prog_tests/bpftool_btf_dump.c         | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
index 3600e7eff992..f50d7a39df38 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
@@ -216,6 +216,7 @@ static struct btf *mk_loc_btf(void)
 	btf__add_func_param(btf, "arg4", 1);
 	btf__add_func_param(btf, "arg5", 1);
 	btf__add_func_param(btf, "arg6", 1);
+	btf__add_func_param(btf, "arg7", 1);
 	btf__add_func(btf, "foo", BTF_FUNC_STATIC, 2);
 
 	btf__add_loc_param(btf, 4, BTF_LOC_PARAM_REG);
@@ -239,6 +240,12 @@ static struct btf *mk_loc_btf(void)
 			    BTF_LOC_PARAM_SIGNED);
 	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
 	btf__add_loc_param_value(btf, -0x20);
+	/* The address relative to the section, stored in the type name. */
+	btf__add_loc_param_named(btf, ".data", 8,
+				 BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST);
+	btf__add_loc_param_value(btf, 0x40);
+	btf__add_loc_param_value(btf, 0);
+
 	btf__add_loc_proto(btf);
 	btf__add_loc_proto_param(btf, 4);
 	btf__add_loc_proto_param(btf, 5);
@@ -246,8 +253,9 @@ static struct btf *mk_loc_btf(void)
 	btf__add_loc_proto_param(btf, 7);
 	btf__add_loc_proto_param(btf, 8);
 	btf__add_loc_proto_param(btf, 9);
+	btf__add_loc_proto_param(btf, 10);
 	btf__add_locsec(btf, "inline.text");
-	btf__add_locsec_loc(btf, 3, 10, 64);
+	btf__add_locsec_loc(btf, 3, 11, 64);
 
 	return btf;
 }
@@ -419,13 +427,14 @@ static void test_loc_dump(const char *btf_path)
 {
 	const char expected[] =
 		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED\n"
-		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=6\n"
+		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=7\n"
 		"\t'arg1' type_id=1\n"
 		"\t'arg2' type_id=1\n"
 		"\t'arg3' type_id=1\n"
 		"\t'arg4' type_id=1\n"
 		"\t'arg5' type_id=1\n"
 		"\t'arg6' type_id=1\n"
+		"\t'arg7' type_id=1\n"
 		"[3] FUNC 'foo' type_id=2 linkage=static\n"
 		"[4] LOC_PARAM '(anon)' size=4 flags=0x8 vlen=1 values='reg1'\n"
 		"[5] LOC_PARAM '(anon)' size=8 flags=0x38 vlen=2 values='*(reg2 + 0x10)'\n"
@@ -433,15 +442,17 @@ static void test_loc_dump(const char *btf_path)
 		"[7] LOC_PARAM '(anon)' size=8 flags=0x6 vlen=2 values='address 0x123456789abcdef0'\n"
 		"[8] LOC_PARAM '(anon)' size=8 flags=0x2 vlen=2 values='const 0xdeadbeeffeedface'\n"
 		"[9] LOC_PARAM '(anon)' size=8 flags=0x39 vlen=2 values='*(fbreg - 0x20)'\n"
-		"[10] LOC_PROTO '(anon)' vlen=6\n"
+		"[10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'\n"
+		"[11] LOC_PROTO '(anon)' vlen=7\n"
 		"\ttype_id=4 value='reg1'\n"
 		"\ttype_id=5 value='*(reg2 + 0x10)'\n"
 		"\ttype_id=6 value='fbreg - 0x10'\n"
 		"\ttype_id=7 value='address 0x123456789abcdef0'\n"
 		"\ttype_id=8 value='const 0xdeadbeeffeedface'\n"
 		"\ttype_id=9 value='*(fbreg - 0x20)'\n"
-		"[11] LOCSEC 'inline.text' vlen=1\n"
-		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)])' func_type_id=3 loc_proto_type_id=10 offset=64\n";
+		"\ttype_id=10 value='address .data+0x40'\n"
+		"[12] LOCSEC 'inline.text' vlen=1\n"
+		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3 loc_proto_type_id=11 offset=64\n";
 	char *dump;
 
 	dump = dump_raw(btf_path);
-- 
2.56.1

