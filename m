Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421368;
	b=zhW6Q6nEqvpD7YdVaOXsvWUKvjpnHFmXiSzbO/7Y10hzDZIbMIz+HmOyny1yhzy/dsnv
	 qK9K4Vqbv0NwoQliTrqEGdB9coX8rGNDrLx1INyiZik9NHE0z8x2S/sPstSB4IlvZSnM3
	 3AHkCuba3513lD9qQuHBrT8PdfGcHVoPy6/FwSXkleMroMaAxsOklzNj4dtEMv85HgEIt
	 eaAC++1SScwcwihC4jQev77L030fw2qN9239g/Zm6HXwm95k1t+U+YdBfGDO+l3V1OCyJ
	 vP9lyugXoMyaVqjNOKOQH7UoV6ar2sXPGpY7VDlNCqjxmg+w6PegNXOA6r7O6RlS11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UkVE++s8J3l8TjgpIfpTAkBULZgZH2cKO2nojEjonTw=;
	b=v6izu+34RcnO9dzPGKGH9OiuO1wY94132j+x6bRsJRMIQUYHO7z8daloVan+LeDTcppr
	 IHSib589c1PInrFBZzuI5sMtc7yulU9ZhJJ5cZi/Cff1d4ds7+OdaDKee3r5XdJ2UtkzN
	 m7P9GjnTe1v2lBW7Cbjg9GKseO6LgWT44hXFkUP4+QTC8sPgwqQvfOosF39iwYA/ARn8M
	 BZg8HxgsrBNm6jTGOKJRtNapgc/LoAwsfrksELFzK2WN5L/Kxi42QZVnCPvbnQgiHcHuB
	 x85l+co58IJOPN7E1VrQjSHqPzyLCcva379omnlzKDzUG8owxM09ACFYN5g7LMIHGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f07+COID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DD9606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f07+COID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790261F00936;
	Wed, 16 Dec 2026 11:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421368;
	bh=UkVE++s8J3l8TjgpIfpTAkBULZgZH2cKO2nojEjonTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f07+COIDiQgO65PUcQlIP+HMSErHsigOTP8SdbLgeMmYeQe+Sv3jneBpOI4VsFhlf
	 wqYck0T3QL1O4lBr+b7aRomMDSeq7RaepVG/F5oFFVN2fQZYmJ5PmNAWHK3Sv6dEvy
	 qTCjAvj3tYjO7eEajL3mXLoUUlOdkaHGHvChEfVwJIi5oKkBYT3l2UMIYzbpI0KAHk
	 AUxBmf9allj0vQUAuuobmslekTM8ACKb2Af/EfcuUxhqqDj4R6j1pE5jBidc7QUJy5
	 RoZZApFae5mmEZYXIttuYElZqv2HVrewjcQkOVtfhZtor7xU8bKoy2I8kqZyht7Qam
	 JdKi8Oucz88kw==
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
Subject: [PATCHv2 bpf-next 5/6] selftests/bpf: Add section-relative address to bpftool btf dump test
Date: Wed, 16 Dec 2026 12:41:52 +0100
Message-ID: <20261216114153.1076562-6-jolsa@kernel.org>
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

Add BTF_KIND_LOC_PARAM address with the section name to the location
dump test and check bpftool displays the section with the offset in
the LOC_PARAM, LOC_PROTO and LOCSEC output:

  [10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'

The named type is added with btf__add_loc_param_opts.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 .../bpf/prog_tests/bpftool_btf_dump.c         | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
index 3600e7eff992..8ba540d18ce1 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
@@ -202,6 +202,10 @@ static struct btf *mk_legacy_arena_split_btf(void)
 
 static struct btf *mk_loc_btf(void)
 {
+	LIBBPF_OPTS(btf_loc_param_opts, data_opts,
+		.name = ".data",
+		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
+	);
 	struct btf *btf;
 
 	btf = btf__new_empty();
@@ -216,6 +220,7 @@ static struct btf *mk_loc_btf(void)
 	btf__add_func_param(btf, "arg4", 1);
 	btf__add_func_param(btf, "arg5", 1);
 	btf__add_func_param(btf, "arg6", 1);
+	btf__add_func_param(btf, "arg7", 1);
 	btf__add_func(btf, "foo", BTF_FUNC_STATIC, 2);
 
 	btf__add_loc_param(btf, 4, BTF_LOC_PARAM_REG);
@@ -239,6 +244,11 @@ static struct btf *mk_loc_btf(void)
 			    BTF_LOC_PARAM_SIGNED);
 	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
 	btf__add_loc_param_value(btf, -0x20);
+	/* The address relative to the section, stored in the type name. */
+	btf__add_loc_param_opts(btf, 8, &data_opts);
+	btf__add_loc_param_value(btf, 0x40);
+	btf__add_loc_param_value(btf, 0);
+
 	btf__add_loc_proto(btf);
 	btf__add_loc_proto_param(btf, 4);
 	btf__add_loc_proto_param(btf, 5);
@@ -246,8 +256,9 @@ static struct btf *mk_loc_btf(void)
 	btf__add_loc_proto_param(btf, 7);
 	btf__add_loc_proto_param(btf, 8);
 	btf__add_loc_proto_param(btf, 9);
+	btf__add_loc_proto_param(btf, 10);
 	btf__add_locsec(btf, "inline.text");
-	btf__add_locsec_loc(btf, 3, 10, 64);
+	btf__add_locsec_loc(btf, 3, 11, 64);
 
 	return btf;
 }
@@ -419,13 +430,14 @@ static void test_loc_dump(const char *btf_path)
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
@@ -433,15 +445,17 @@ static void test_loc_dump(const char *btf_path)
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

