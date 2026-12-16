Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421358;
	b=o4mCsQ9qIvYCnv49Iul/VssWZpF+27loWBMZ6t6VZAL9HKeQoxCdqEAgWruyz67W2rhA
	 ZDZeLi5tpU6W+rHDei8S13ABZm/OuF67QO1SXGp3ezvpSpSa9TFWlspHtwfnzjqUbqD0Y
	 /GItDb9PMi9zPytAIVHFYH9GZbbaQ5Wf86+NUCmmOwldTTR34wp5ESbuIaZOOa96WpAPF
	 PNlgJkMN71CByh9d52hIcE8W7BpvKy5fj8NoulRW2anUqOgF9xQPpoNCn1wBkWQqMgAcA
	 ZdMPDGTJJR++3F5rimRh4J4+2cyMaFQSiU2o/SGExo/6f6e048zsWmALZpyAuojhmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f55roaGHuuzvNN0UPLvKNL+4UrFr/ME7G+JZFlV0x4w=;
	b=gzySWEWWvvN1pZZu1PPdd56M1vHE2vAf1HlOlV2K7jk4ykaclLwkEohdCh6uAZxwNEQU
	 O3nt9bFfVDWi72ibs3Je0XPX5DOq/nypivAvcFndqbBKZbTfiVT9WPUuEJjBYd4SwXLee
	 RVQj3zH9JLUCoOaDNzvwK8h3jGYc7tHoMX3CrLYLQTOcp2ZhlwaRR1deI2jvKlsDyOcwk
	 hy3pKFYwXXmZmkUP5kzzusloZs1oAzExQLyOsTFXsizR2DD0wvRW4q+fWkKRo1Vl+qwWs
	 Cj3iRabSEoHMHMqAGrUCuTrBalcPJ6DGgDGm3NqFC3RmywomGJg6+si/LdzThZal7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNV3qxME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77D7606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNV3qxME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B3F1F01562;
	Wed, 16 Dec 2026 11:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421358;
	bh=f55roaGHuuzvNN0UPLvKNL+4UrFr/ME7G+JZFlV0x4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jNV3qxMEha4h1xCgLUYy3zkkHUq2XIrgAlGwCDu0DWVWgktYFyrzRpwjE/1mWABvJ
	 L5mXHUwwsXUNJoLHMWY9LO7B+Vl39UgqSU2rlrEOqZEAep0Ig1OPzXknZ2lBnvcBfm
	 pHTwsMB13LaJ+/8hJaKjW2vUi9U6lPDolwPAV2u7vPMM1L4fcMwcuIG+/kISc+6+xu
	 nGfp9+PqoPHR7YESllM58VJYiQcbc5SsikDwlu/+y13Rn+bK/LWbY7kPwWxYdBUJJr
	 0IYnGHusLXettj1Ulj0vyi6spKd4PYhGjJKi9wbfgdMll8W//+g+SQ4PAzORZSVcxj
	 oybPf9yJN1v1A==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Alan Maguire <almagui@kernel.org>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: [PATCHv2 bpf-next 4/6] bpftool: Show section of section-relative address location
Date: Wed, 16 Dec 2026 12:41:51 +0100
Message-ID: <20261216114153.1076562-5-jolsa@kernel.org>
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

Acked-by: Alan Maguire <almagui@kernel.org>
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

