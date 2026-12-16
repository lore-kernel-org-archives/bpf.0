Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421378;
	b=SJwReM0Vq/aXO5cA2Jlq1A49i/WAUp6wXGOv+r8ghOeInetBhZCqUOcfhiFPTLEuHJJ0
	 Nly9aSrVBWo3nd7M4ttRUbGt98VRJSQZIaVXN1wo/DnQujRabbV21XQ8KYC6fj3JtLpb5
	 94xFnHd1EGbt8BXH/Fw0zVK8xTXQWkRyL7thOzid0L6Eusinbl4truyRwy90o0b+ZeZfd
	 REUFTs3p2ao/+ERMaz+PHhn/ABASUWrL3zVcPE9E8C6Zz8U0B10+Mbv/R0w+O4umylDy6
	 Mk41GMbZDUV7yehAIlgDZbCFKSD2XBLrU6EnnFUJACRBmK0emnjeJ022tchYqKhzGSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421378;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sxmss6YAocXOOANjmj/7x+kuvUm/Gqg6S5wXVSBhJL8=;
	b=iiPh/hWcvuHozs9aRLeCTgFrFtjTQtr8BONu1hJBczoYa7AsvhUGXa04e9WgSJI/J4Mq
	 OZC8k6GxaxcTEo//nWFZwEDQdXvDgIAMEvowNkvNZx2VL7Ma0L2MR4cx6pRfY7WJ46fE5
	 DAIqD2IovycimFUOU10VBPPUW/DyhCihyAhxkdpwhnBpjgQQYeLD7zUZvtm0eJaWzq+Q6
	 g4e11fbQFklxzYqKEm9bHQI4lqJ0bl/g8mnHGCFCSsqk5cH5cM2lCe02dcedOHqLizHTv
	 u4kWYH9/G9zw7+MQbhJghb5WgKfA/lFdWe6aKO7aWM2KvA0wGVQQhlfKEWyd8NmynnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNIYABWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0A4606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNIYABWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447DC1F00936;
	Wed, 16 Dec 2026 11:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421377;
	bh=sxmss6YAocXOOANjmj/7x+kuvUm/Gqg6S5wXVSBhJL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JNIYABWOhA5sAZ8RE8hlBXDPxGtgbavv9H1e1EqbYgGlALI8jIMT7mHrlNipAJQx8
	 DdzOFV0XsoUANlZEb4WDagG7yoDQCbFde7NcMwcZrrEKLOO9no0D1xDKBQW03K48x5
	 RRp68cWog9ft+gINFUTvQl0US5+EeMxLog5kg5+bbrC0Zk3F+K0iGb0cdAi6k0MeJo
	 8gEuFR5wIGj2j4PD+RkdajY8DgetqmtekvsZ2rPAyKYCOL4nLd9qUJPBv3xq37YCCb
	 zvs+5Hy7vC8n40hTbUPqnA3Ma5EFPLK6Ztjx7RPGLTyn+2wKvqyBcR9ycWdFdicSeC
	 3af2A1sBFjAIA==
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
Subject: [PATCHv2 bpf-next 6/6] selftests/bpf: Add dereferenced address to bpftool btf dump test
Date: Wed, 16 Dec 2026 12:41:53 +0100
Message-ID: <20261216114153.1076562-7-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216114153.1076562-1-jolsa@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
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
 .../bpf/prog_tests/bpftool_btf_dump.c         | 33 ++++++++++++++++---
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
index 8ba540d18ce1..1325862df644 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
@@ -206,6 +206,11 @@ static struct btf *mk_loc_btf(void)
 		.name = ".data",
 		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
 	);
+	LIBBPF_OPTS(btf_loc_param_opts, bss_opts,
+		.name = ".bss",
+		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
+			 BTF_LOC_PARAM_DEREF,
+	);
 	struct btf *btf;
 
 	btf = btf__new_empty();
@@ -221,6 +226,8 @@ static struct btf *mk_loc_btf(void)
 	btf__add_func_param(btf, "arg5", 1);
 	btf__add_func_param(btf, "arg6", 1);
 	btf__add_func_param(btf, "arg7", 1);
+	btf__add_func_param(btf, "arg8", 1);
+	btf__add_func_param(btf, "arg9", 1);
 	btf__add_func(btf, "foo", BTF_FUNC_STATIC, 2);
 
 	btf__add_loc_param(btf, 4, BTF_LOC_PARAM_REG);
@@ -248,6 +255,14 @@ static struct btf *mk_loc_btf(void)
 	btf__add_loc_param_opts(btf, 8, &data_opts);
 	btf__add_loc_param_value(btf, 0x40);
 	btf__add_loc_param_value(btf, 0);
+	/* The value stored at the address. */
+	btf__add_loc_param_opts(btf, 4, &bss_opts);
+	btf__add_loc_param_value(btf, 0x20);
+	btf__add_loc_param_value(btf, 0);
+	btf__add_loc_param(btf, 8, BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST |
+			   BTF_LOC_PARAM_DEREF);
+	btf__add_loc_param_value(btf, 0x1000);
+	btf__add_loc_param_value(btf, 0);
 
 	btf__add_loc_proto(btf);
 	btf__add_loc_proto_param(btf, 4);
@@ -257,8 +272,10 @@ static struct btf *mk_loc_btf(void)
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
@@ -430,7 +447,7 @@ static void test_loc_dump(const char *btf_path)
 {
 	const char expected[] =
 		"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED\n"
-		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=7\n"
+		"[2] FUNC_PROTO '(anon)' ret_type_id=1 vlen=9\n"
 		"\t'arg1' type_id=1\n"
 		"\t'arg2' type_id=1\n"
 		"\t'arg3' type_id=1\n"
@@ -438,6 +455,8 @@ static void test_loc_dump(const char *btf_path)
 		"\t'arg5' type_id=1\n"
 		"\t'arg6' type_id=1\n"
 		"\t'arg7' type_id=1\n"
+		"\t'arg8' type_id=1\n"
+		"\t'arg9' type_id=1\n"
 		"[3] FUNC 'foo' type_id=2 linkage=static\n"
 		"[4] LOC_PARAM '(anon)' size=4 flags=0x8 vlen=1 values='reg1'\n"
 		"[5] LOC_PARAM '(anon)' size=8 flags=0x38 vlen=2 values='*(reg2 + 0x10)'\n"
@@ -446,7 +465,9 @@ static void test_loc_dump(const char *btf_path)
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
@@ -454,8 +475,10 @@ static void test_loc_dump(const char *btf_path)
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

