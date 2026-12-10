Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891873;
	b=d7fhhgUto1szkyV5HTtOhC6Qg4fuHhntq5x4ss8GWC5mLOiAFiM27KIDXOLiB9l1oV4m
	 NG4Sw/w9MvR5jq+1pZUSddg8Bwz6K9q8hnpc5ybgQNDVQRc/MW9MIUwM1PsYen1sLaHVQ
	 G7vg9W4Hf2B0UrjDRXCePlkNIITST25aUgssX2eYUwWOtVadfVK8HVvMTU5gEXdYrvTi2
	 KRS5r1WIhzNH2AXUx3zVSX2oK3ZZOGiqPMniZbpVtNoriqoyo7Xq+A4WdQhS4GrahpdoO
	 /HA0lakLfkAg7caNTv606tq25s+7M3JlosOT1Wl4IA0EYwplQhOMPaKzQHbvN6n6bEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
	b=kJhaRrlM3KkNsD/QNeja2nirKnTdiG3wFGltfwxhjAHl/PtNT4ve87CuBS4DC3XEyqiU
	 xDwdaDPsLmilUlvB0SsTk5BQOnqilIbD+9CkmnIkJ7oFIst2i63Ajaw1JCmB+P+msXIqt
	 T5z2RUSXIWX/NzXeaDg5kBMoqG+WwoDJRqdz3gIv6yKaoz1ex7FCGrZmovB5KroLWVwZC
	 0UbJOGLhFd0FzuDplaa5eEqzIUElXCnbLobq+BTDhINoE2Lmo2AD3Q/cKWDq6ukqxKm/X
	 5g4994JX1c5OiI6TltU4qZkNgRzKYWyTWLPfieA6UuNTjbal9h/Rkhf8DpRc8QIWn/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36E2606A325
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36E2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdece95eca4so853736a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891872; x=1797496672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=IwFd7l44d7g2sBdWCnIp+GMkOqOyLK/sJRHiIr4dA5PJq0BMs39h4qhqsx63W2FY2q
         gkZnsVlDKeYHOvfR/D+ZHqyge7ruRY2Lu47HAwseSoG0UVJ8EjNytBoBhlhxsQevTNJ5
         xrFrRfceSxl6rdtABVFBfy3e4blxl/6YxavykTXuTdmOFSPG5MmqVg+m84Lz+e/kDhsr
         v5LNQlMl9eogwNkQp6ZaWIi6Sg03XzyYqS3Kkd5mA/Rbi6KM588HwlnJFQEnI4QyJ1Jw
         Wcs0Rq/KbIYc0e+c6s6fj8PSAe+eNM4rFI5b/jcseaP4NceCZYJ7LIIp5M0abEuGQsuH
         l8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891872; x=1797496672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=C0C63oHICJ+sKa7mEk8hUqdubLnFq5qi3X09kEF6TidwnyRVNcpQ2d1ZlyzeX4l1Pc
         d1RtJGNFMZ/s/aydA6XpQWiYZc/npR/ORJWn45aWnZf9CCnqaBLam1Dfv64KkTOclLaf
         HWxEtHueWm/OedvT8MDmRkirbBVG0UmtoBTMwtko1Pgdzccd0Q7Z4QMIL5U5GH29az9b
         DX54zzeTFVXgAz05anYj5vHoParptzHQR2YbVwDCqaLcboEzdoaiOBLLbW97jTVzFEhW
         iJQKpNJlcYTazAVHOhAbQgcnVdjnS1TyKT5Xv53kFOrK9w60O19ED9ZbfntnW2YCRXcL
         jq5A==
X-Gm-Message-State: APuU4Z9z7YYVbgK1CFdsmmqNJM7A3B3xFw/vuizmWA1ysmxZR6anLpLl
	Fbga5SumNzRd5razRJadCYLEEKQxV7upT6RWSE9iZVVp2YktDla4Xj6HtDvzFjzKmVMopw==
X-Gm-Gg: AZFdTZesf+d1tNUVKZzHGT7wPVtM9sVNQpDtPn8JLoQvTrc06H6ohekoJj0c8uJdICP
	CCrIC+1WhtRT31spm3EDEjj8dy1KzzBp/uQrAG49TZMvQG0Qoy3Pdtt0aN6Z5wfTcoTXQ5FWqVv
	5gdkMeveDx3qePhrBfKBXFD8k34t+OzQFc6oUNpl2NnDmEH6mv0unzKZ5+cn/yz/RU0ichxKReB
	QTHB1zEEI13I74jl4AVG7cNflPjroZiSuF4CrLcW+ciKpspjgSuYtoyv47LHwiJWyxpjyAThI6H
	Q0buRS4DHNrNd59UUsGBKWC/v550oNNQZs8no2GYaY7Zw/f64gouve61Fc4+P4aAzC+vMfuSxFE
	phyhngpZEzBrf4/ZEQJbeZleeO4aJzIbun4BicdyYxe/R6e6JCeCsj7goNB8JCv6nsaZ6FTuds9
	Xyl4P+0fJjNBYr8ECams85IFR+LouBPxDS9K0oZ2S+/DoKnFiULU4cyxc6qXKnOC5ZSK+jcW1yD
	W/+R5SQdDLSmPq2CGhzvittYgjP1iNt/s65kVOOi/UNYAmDIQv8/27RwGODv6FqJ6Z53Z34XvyO
	FVO3GqVxilpIRgqIg32UKQ1PNWc27dzg+dQ=
X-Received: by 2002:a05:6a21:e01a:b0:41c:2370:1961 with SMTP id adf61e73a8af0-41c5c0c5eb8mr4309410637.75.1796891871915;
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE relocations
Date: Thu, 10 Dec 2026 16:37:23 +0800
Message-ID: <20261210083724.1489-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Clang and GCC can give the same integer type different BTF names. For
example, an unsigned short parameter can appear as "short unsigned int"
in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
checking the integer representation rejects these equivalent types.

Match integers before the general name check. Require equal sizes, then
compare signedness unless either type is plain char. The kernel builds
with -funsigned-char while BPF programs can encode plain char as signed,
so allow two plain char types to match regardless of signedness. Keep
signed char and unsigned char distinct from plain char.

Codex assisted with implementing the proposed matching rule and
validating it with the CO-RE selftests.

Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
Closes: https://github.com/libbpf/libbpf/issues/995
Closes: https://github.com/libbpf/libbpf/issues/996
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 Documentation/bpf/llvm_reloc.rst |  4 ++-
 tools/lib/bpf/relo_core.c        | 42 ++++++++++++++++++++------------
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e219..d83669029 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,9 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: sizes must match. Plain ``char`` only matches plain
+    ``char``, regardless of signedness. All other integer types match
+    if their signedness matches;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf..166aaf221 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1550,7 +1550,9 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  *     enum64 (see below)
  * Then, depending on type:
  * - integers:
- *   - match if size and signedness match
+ *   - sizes must match
+ *   - if either type is plain char, both must be plain char
+ *   - otherwise signedness must match
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1585,6 +1587,29 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!local_t || !targ_t)
 		return -EINVAL;
 
+	local_k = btf_kind(local_t);
+	targ_k = btf_kind(targ_t);
+
+	if (local_k == BTF_KIND_INT) {
+		const char *local_name, *targ_name;
+		bool local_char, targ_char;
+
+		if (targ_k != BTF_KIND_INT || local_t->size != targ_t->size)
+			return 0;
+
+		local_name = btf__name_by_offset(local_btf, local_t->name_off);
+		targ_name = btf__name_by_offset(targ_btf, targ_t->name_off);
+		local_char = local_name && strcmp(local_name, "char") == 0;
+		targ_char = targ_name && strcmp(targ_name, "char") == 0;
+
+		/* The signedness of plain char depends on compiler flags. */
+		if (local_char || targ_char)
+			return local_char && targ_char;
+
+		return (btf_int_encoding(local_t) & BTF_INT_SIGNED) ==
+		       (btf_int_encoding(targ_t) & BTF_INT_SIGNED);
+	}
+
 	/* While the name check happens after typedefs are skipped, root-level
 	 * typedefs would still be name-matched as that's the contract with
 	 * callers.
@@ -1592,9 +1617,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
 		return 0;
 
-	local_k = btf_kind(local_t);
-	targ_k = btf_kind(targ_t);
-
 	switch (local_k) {
 	case BTF_KIND_UNKN:
 		return local_k == targ_k;
@@ -1643,18 +1665,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 			return bpf_core_composites_match(local_btf, local_t, targ_btf, targ_t,
 							 behind_ptr, level);
 		}
-	case BTF_KIND_INT: {
-		__u8 local_sgn;
-		__u8 targ_sgn;
-
-		if (local_k != targ_k)
-			return 0;
-
-		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
-		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
-
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
-	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
 			return 0;
