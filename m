Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284080;
	b=OCRr/49qNBpJJpSDEGm47VYjLOCwDducbJhEdHAFfxbCOQra+6iGs+2RWV9arvZMjQKy
	 zeqjMT8T86sijLdBfu16uRRP8DZ2pOH8jodf0DXuDTvYV0oGb1s6MmI3YHZFZ62SO8lIu
	 +0ErMo1gNemCcSzlKJkmJWTpiB3WtCx14j09p/zffe9hthEy/lQy3p46j96ZoXiKkIr1N
	 cnoKLztsSjV3znLjCHdE+AefXOR9sMsJXApccMgfu4ZxOcT4mCBeX3aS7fRloXPaDts8G
	 W7xhElQpa5Gmg5OYXdFt+nLSx4nkr60es7LVbBeIS4l05JZ9KiktbWGVOHxFPIvEryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=P5uY6QbLbeXkue6Gm869y7OPX3DbG/Sz9NVymwTNmo4=;
	b=Tn896ZgzULj09QlHTFQEyeHGHTmM01ODI8BH5Uh8uxtX5saMU7PxMGImLqbAJBseED+V
	 n2KK4XWIk7pJKKmdSfZEV7a8vtEkrlP7mlEd1TSy8F/OQ34sJ6Q3GOSBUL5jbgOekiDvQ
	 vv/0pYNByeVPQmqQo2bLSCPiCcEA+dyxrmTVUEQimMUnhpYDTTLoRQohgfguQEqi6XjRq
	 cN9Yvl0kmsSLVBDxWNUKzyTp53i9HThawr2JheVPYgwwNchUebBJborFmSxWEoFEVu4bX
	 p9uzV1R8FXmVewLJkYD6NrA3WI1LatekhDCcp8ab4ANnaiGNn/FbLMgAxBUh/V0eWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epGyh3tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C49F606A6A2
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epGyh3tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4167C1F00936;
	Mon, 14 Dec 2026 21:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284079;
	bh=P5uY6QbLbeXkue6Gm869y7OPX3DbG/Sz9NVymwTNmo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=epGyh3tvzYQoM5/oPN2hUSijirnqcxB4x4LqVVOYBpDT9/HhK1nofF6KTDJknXKBy
	 gNcKTG1GhbTX3DupLNtzDRG+OesJfbLnGmJzoRDnYuVz9zeRppIZg4yP5N5C/1/+gd
	 Y5hWAlRZ8CKdd0J+UsJOs4MecDjBvJ6iJ+zkOz4Pc0bz+krSVDKMBm+Ssm61Q3K3lK
	 GFPmVGcDJM0Sllv1QUAsY2xCz0tnpp+GL6G2PBwQLdYzKNWsOaC3tcAxRyqsLz/r88
	 dZt6sLmJ2Xh8UxDH1paI6rYQS8RjiiAmA1ImJFm+/jCP7HuSL0KVepTVvqymc0+nY5
	 e7Admdz0xgjNg==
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
Subject: [PATCH bpf-next 4/6] bpftool: Show section of section-relative address location
Date: Mon, 14 Dec 2026 22:33:48 +0100
Message-ID: <20261214213350.856157-5-jolsa@kernel.org>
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

The BTF_KIND_LOC_PARAM address can now have a name, which is the ELF
section the address is relative to. Display the section together with
the offset when printing the location, so it's visible also in the
LOC_PROTO and LOCSEC output:

  [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x0'
  [20] LOC_PARAM '.bss' size=8 flags=0x6 vlen=2 values='address .bss+0x20'
  [21] LOC_PARAM '.rodata' size=8 flags=0x6 vlen=2 values='address .rodata+0x0'
  [22] LOC_PROTO '(anon)' vlen=3
          type_id=19 value='address .data+0x0'
          type_id=20 value='address .bss+0x20'
          type_id=21 value='address .rodata+0x0'

The address without the section is displayed as before.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 tools/bpf/bpftool/btf.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
index 71e8043c1ffc..510487583129 100644
--- a/tools/bpf/bpftool/btf.c
+++ b/tools/bpf/bpftool/btf.c
@@ -148,9 +148,10 @@ static void btf_loc_param_raw_str(const struct btf_loc_param *p, __u32 vlen,
 		snprintf(str + off, sz - off, "]");
 }
 
-static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
+static void btf_loc_param_str(const struct btf *btf, const struct btf_type *t,
+			      char *str, size_t sz)
 {
-	const char *op = "", *prefix = "";
+	const char *op = "", *prefix = "", *sec = "";
 	const struct btf_loc_param *p;
 	__u32 i = 0, vlen;
 	__u64 value;
@@ -234,10 +235,14 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
 						(1ULL << bits) - value;
 			}
 		}
-		if (p->flags & BTF_LOC_PARAM_ADDR)
+		if (p->flags & BTF_LOC_PARAM_ADDR) {
 			prefix = "address ";
-		else if (p->flags & BTF_LOC_PARAM_CONST)
+			/* The name is the section the address is relative to. */
+			if (t->name_off)
+				sec = btf_str(btf, t->name_off);
+		} else if (p->flags & BTF_LOC_PARAM_CONST) {
 			prefix = "const ";
+		}
 		snprintf(num, sizeof(num), "0x%llx",
 			 (unsigned long long)value);
 	}
@@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
 	if (num[0])
 		op = regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
 
-	snprintf(str, sz, "%s%s%s%s%s%s",
+	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
 		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
 		 prefix,
+		 sec,
+		 sec[0] ? "+" : "",
 		 regs,
 		 op,
 		 num,
@@ -333,7 +340,7 @@ static void btf_locsec_func_str(const struct btf *btf,
 			break;
 		} else if (loc_params[i]) {
 			param_loc = btf__type_by_id(btf, loc_params[i]);
-			btf_loc_param_str(param_loc, param_str, sizeof(param_str));
+			btf_loc_param_str(btf, param_loc, param_str, sizeof(param_str));
 		} else {
 			snprintf(param_str, sizeof(param_str), "<unavailable>");
 		}
@@ -656,7 +663,7 @@ static int dump_btf_type(const struct btf *btf, __u32 id,
 		__u32 vlen = btf_vlen(t);
 		char param_str[256] = {};
 
-		btf_loc_param_str(t, param_str, sizeof(param_str));
+		btf_loc_param_str(btf, t, param_str, sizeof(param_str));
 
 		if (json_output) {
 			jsonw_uint_field(w, "size", t->size);
@@ -687,7 +694,7 @@ static int dump_btf_type(const struct btf *btf, __u32 id,
 
 			if (*params) {
 				p = btf__type_by_id(btf, *params);
-				btf_loc_param_str(p, param_str, sizeof(param_str));
+				btf_loc_param_str(btf, p, param_str, sizeof(param_str));
 			} else {
 				snprintf(param_str, sizeof(param_str), "<unavailable>");
 			}
-- 
2.56.1

