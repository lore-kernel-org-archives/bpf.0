Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284099;
	b=W/BcjXuS45+wb4PoWQxKcpdoFTkyZH0XArW6QR0zaBrsNO0FEIDaGt4eUUietSVLYdFb
	 V4zDXHE6Mdw/AzmcteFW5s8dvhfHzu+HBuIobq2CV5octfjJvV0UbFZ5h8mFczh69F8L7
	 OWcd8D7JD4qXVSANU/myZph2lG5TyXgiVMtOMVU5Yl2aSTi4WCVEgYj2h7u8A8j/pVDhS
	 fLDuZGsLM6dUBwIkaP5YpqCXjJ0+dw9vv9WEPjSl6+AOEoTy7t0Uk4ZGVhqj6UVL35tFC
	 am8s9lKMazmmWiRWQA4secgSoL1DSMe/e2m0RD7VecdRjQRYLwx/svMKnAgvPU0sV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7uh93Mg6oOHO0i/5e5NjOYGb7nrydG70NyrIAj5WrA8=;
	b=UcUAfdk9EAN0qNFicfK0ICUhgrjaznFsHoy9piGalNBgbFz3A9B1xWX+Tw05KRgMq5Yf
	 Q2uv1HcmSJ49GMqUyBlMA7xdskkRw+TKbyxDeErryc670GOyNGXBKpQ0Ae8c0GCZ21sWo
	 qEO1OCs996GnRUPr/ck1cvI27JQk2dNVBgq+IrmMn45xDvKoTXIsUhrQCrnronnmDVLt6
	 UH3QO1/4oKLzwVAYAvf/BOy+SKyTd11GkMbF4YctDUrgSXHdsujNjplwrzDtU2cfseL+z
	 3g/hzH0Ug3zrCen3lmS4wM4us6bd2Tu7qUDSLt/MXrlhkoKfEmce2uK+fZCd+JEOHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkqzGiWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED3F606A69F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkqzGiWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926B61F00936;
	Mon, 14 Dec 2026 21:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284099;
	bh=7uh93Mg6oOHO0i/5e5NjOYGb7nrydG70NyrIAj5WrA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bkqzGiWU1ZT+YT7Gcu9WI/IX5mgiLuAeR0Ctq3MtQah8IqzfxonCvT8DR5K6aBbac
	 4kLLHQby9SfqlHCB+3QVzkuWIdpetdv9hZp0cHyBUe3bUd8o7w+uaRlEonlSKx7266
	 HO7u+Atei490Ps4kVGLIi7lH0/H8a6sR7LY2zpihjHgVeqVk7OTwCgPwWmNob1AIGs
	 LH5D7IiXKiIuqyBBvBg0hzWCJBbjF4XL8dOtq4X3nRTWRiUgktymWNkmuefHppJ4jQ
	 2UmIpR1Wtuwn5UeTQAF8+t+ou5K/e/WTIOrD1cuRNsHZw2d9AO4TIZGGSpXxPYdgfc
	 df8rF+K0p3m6g==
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
Subject: [PATCH bpf-next 6/6] selftests/bpf: Add dereferenced address to bpftool btf dump test
Date: Mon, 14 Dec 2026 22:33:50 +0100
Message-ID: <20261214213350.856157-7-jolsa@kernel.org>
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

Add dereferenced address locations to the bpftool btf dump test and
check they are displayed as dereference of the address:

  [11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'
  [12] LOC_PARAM '(anon)' size=8 flags=0x16 vlen=2 values='*(address 0x1000)'

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 .../bpf/prog_tests/bpftool_btf_dump.c         | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
index f50d7a39df38..655437207134 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
@@ -217,6 +217,8 @@ static struct btf *mk_loc_btf(void)
 	btf__add_func_param(btf, "arg5", 1);
 	btf__add_func_param(btf, "arg6", 1);
 	btf__add_func_param(btf, "arg7", 1);
+	btf__add_func_param(btf, "arg8", 1);
+	btf__add_func_param(btf, "arg9", 1);
 	btf__add_func(btf, "foo", BTF_FUNC_STATIC, 2);
 
 	btf__add_loc_param(btf, 4, BTF_LOC_PARAM_REG);
@@ -245,6 +247,15 @@ static struct btf *mk_loc_btf(void)
 				 BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST);
 	btf__add_loc_param_value(btf, 0x40);
 	btf__add_loc_param_value(btf, 0);
+	/* The value stored at the address. */
+	btf__add_loc_param_named(btf, ".bss", 4, BTF_LOC_PARAM_ADDR |
+				 BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_DEREF);
+	btf__add_loc_param_value(btf, 0x20);
+	btf__add_loc_param_value(btf, 0);
+	btf__add_loc_param(btf, 8, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
+			   BTF_LOC_PARAM_DEREF);
+	btf__add_loc_param_value(btf, 0x1000);
+	btf__add_loc_param_value(btf, 0);
 
 	btf__add_loc_proto(btf);
 	btf__add_loc_proto_param(btf, 4);
@@ -254,8 +265,10 @@ static struct btf *mk_loc_btf(void)
 	btf__add_loc_proto_param(btf, 8);
 	btf__add_loc_proto_param(btf, 9);
 	btf__add_loc_proto_param(btf, 10);
+	btf__add_loc_proto_param(btf, 11);
+	btf__add_loc_proto_param(btf, 12);
 	btf__add_locsec(btf, "inline.text");
-	btf__add_locsec_loc(btf, 3, 11, 64);
+	btf__add_locsec_loc(btf, 3, 13, 64);
 
 	return btf;
 }
@@ -427,7 +440,7 @@ static void test_loc_dump(const char *btf_path)
 {
 	const char expected[] =
 		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED\n"
-		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=7\n"
+		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=9\n"
 		"\t'arg1' type_id=1\n"
 		"\t'arg2' type_id=1\n"
 		"\t'arg3' type_id=1\n"
@@ -435,6 +448,8 @@ static void test_loc_dump(const char *btf_path)
 		"\t'arg5' type_id=1\n"
 		"\t'arg6' type_id=1\n"
 		"\t'arg7' type_id=1\n"
+		"\t'arg8' type_id=1\n"
+		"\t'arg9' type_id=1\n"
 		"[3] FUNC 'foo' type_id=2 linkage=static\n"
 		"[4] LOC_PARAM '(anon)' size=4 flags=0x8 vlen=1 values='reg1'\n"
 		"[5] LOC_PARAM '(anon)' size=8 flags=0x38 vlen=2 values='*(reg2 + 0x10)'\n"
@@ -443,7 +458,9 @@ static void test_loc_dump(const char *btf_path)
 		"[8] LOC_PARAM '(anon)' size=8 flags=0x2 vlen=2 values='const 0xdeadbeeffeedface'\n"
 		"[9] LOC_PARAM '(anon)' size=8 flags=0x39 vlen=2 values='*(fbreg - 0x20)'\n"
 		"[10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'\n"
-		"[11] LOC_PROTO '(anon)' vlen=7\n"
+		"[11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'\n"
+		"[12] LOC_PARAM '(anon)' size=8 flags=0x16 vlen=2 values='*(address 0x1000)'\n"
+		"[13] LOC_PROTO '(anon)' vlen=9\n"
 		"\ttype_id=4 value='reg1'\n"
 		"\ttype_id=5 value='*(reg2 + 0x10)'\n"
 		"\ttype_id=6 value='fbreg - 0x10'\n"
@@ -451,8 +468,10 @@ static void test_loc_dump(const char *btf_path)
 		"\ttype_id=8 value='const 0xdeadbeeffeedface'\n"
 		"\ttype_id=9 value='*(fbreg - 0x20)'\n"
 		"\ttype_id=10 value='address .data+0x40'\n"
-		"[12] LOCSEC 'inline.text' vlen=1\n"
-		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3 loc_proto_type_id=11 offset=64\n";
+		"\ttype_id=11 value='*(address .bss+0x20)'\n"
+		"\ttype_id=12 value='*(address 0x1000)'\n"
+		"[14] LOCSEC 'inline.text' vlen=1\n"
+		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40], arg8 [*(address .bss+0x20)], arg9 [*(address 0x1000)])' func_type_id=3 loc_proto_type_id=13 offset=64\n";
 	char *dump;
 
 	dump = dump_raw(btf_path);
-- 
2.56.1

