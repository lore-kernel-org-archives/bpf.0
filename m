Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367589;
	b=yuuAqLKUWCobs+ArJKYQAsMRGWgf0fcQTheyZI+RcP6vYqzZlzR9rt87vfMigK874uGu
	 dELApge1G1GOPyAbZM68XVXLWxLsoh7w9lIWkiO8qX1yIruEAzFyNTe+bz3WtbnIjOUYI
	 tk8b+S1aXEA9xs9uN1futiGMA7YGCRqI+wo2YIZvPdrVQ5TM5Okf0e+h/3jXbdBFydAdu
	 Al5K+i3aYnX9XsOZDrfSpbS+uY4fUx1SfNWZKUJ1Prp1bRgeb3xznPoG/1zh3dZM1zTbx
	 Y4zmm5ZB91yiwxsAmABTmBtY3ZRY4aRmc1YaTmdH4+R+WWIRjn+4CgTfjdhQdGPY24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jcrDO+E03xHbsOrSnmP9V+rM6g8ryJghrNsLNZUSbA=;
	b=pVn+WNLiZrphoubn0xTceuzEm62QNbCvyS1oypA6vY1NwbIPYX2FWoPECgg2a5SnUv4m
	 2G+httIr4U6uYY7m7Tu+/JX+kHedPLbzYNzUP9EUVQ+aAMVlrSYtP3MsYMqIf/wKEFuP1
	 UzbTHe5u3Mr3zhD6uvphpGqjIauzmipIONBiQhnVnB+Rcaqt8JNMILJxm3d7kc+Rktc3V
	 FPZX8G4M8XMICloh2WhsOz+AD3+OEOM1z9DKBMSrmYq5v/vfPZEcPVbe6bZBGySZvsxfu
	 6LXuOGzXPNOdDEHACyoSL4FxOp0gpVI9FNmlXKLXHywtwxo+bufkPVs/8t1dyWjpabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Em04A5uG;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C942606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C942606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Em04A5uG
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso470185a12.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367588; x=1796972388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jcrDO+E03xHbsOrSnmP9V+rM6g8ryJghrNsLNZUSbA=;
        b=Em04A5uGvrQkdc+F9ERsysHhvvC72ZUCg64orKScdear6eTV6zIgHJrYVSXsUAgJwY
         K73F/AwqQduWfMLC05X1T1iemFPmBiOM5XSwdDzt+uVHcAA9tYLxKiuSbBt3jKq0z5zq
         lrKfSyDGPmrfQbD38ZWot2jsPBJgaYZ7E4LySDvof92gpNzOxN38lyINKE7rY1l74WqA
         BsaM8pppvj2ixqbQll+KeISzSF4LMCI9KmbhouplFhIv5WAra5StEoy5YHU1LzTsp073
         eRlFlb3B4qric8x9Cl8bT81WY1a5/UidhABgDhi5wCDy7BmWkgcnnabRmBThvZkwdTVI
         8csw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367588; x=1796972388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jcrDO+E03xHbsOrSnmP9V+rM6g8ryJghrNsLNZUSbA=;
        b=h1dp7eFVpWQxvHG28tl8uiy4quebnVmhQBZlzgZebEfMthk/UDGFLr/D/TlaxH/gdP
         V/rR82G+PaV9V1vaKKTyHq8xsQke5dlU+Jw9XeCem9g+Wd+akkiIRknd8mOFwkHzvmZ8
         wO/X8VNV2Gc5Vx8FeAwNFfRZouUIKbcBRx8K8uHZMGJq0d+kKXynSs4i1U5x+tQEikJO
         oxK87zWvhyFE90vQC6QLd2g7u1TkB4pOK+LpWF+jZ1G68PZQgHckELClJS5Wq4VSrmB4
         0u6xwMk0kD+G+Aav0WLxEhL4HYLQVhFYzCwChhyOucD48f8lRAvCMfaYGO6VVr98Zx/D
         rGrQ==
X-Gm-Message-State: APuU4Z/6S3lbZ3xgpmiY0OEuhmPU2ouzxbvBb5jPGlnlJScM+QotgXi9
	jJ/aAAOG+8Mehq/K0/AIvBQHjCURrgjTUGikssRwp0Hn4RXKvTmjX14lBL9ZXcJUnKlEEQ==
X-Gm-Gg: AZFdTZcOYWGP8XCGWOhsmVAX4o//u2vgME35L6w+rF4uCWP7R2nZq5rYTQUSuoR06M9
	gyX9Q4seVNRsLXSE6yvFFQyqv1gc7gzXqQaE5gkz3wStKFyMP+ECXRjWouPQpKt39Vsx9RPVxVC
	+qE0Ih95REoYjDOVyBkPjSWpz9rj802QgbMs1DaSa5F1RQfDBmxmxDHam2Dx4wsNl1A52t4yM8Q
	BzhHPD4IBtAXdRaz0auVRc1T3GZo2tsKwRJglT46hahvn1iSXX7zr9eTWskxnx7zWapBAO+Irv6
	Vz5vdCORuz6AmaixdzrdzVBrWzQXUTVcqWfJ5HIBqRVHGJOpS/h7Ol4DQOxr3jrjBJW/0reet0v
	uXEWOCTsvVQr6AgL4ir5tkveJGPy9kEwCBpljiKg9hQjTAJQRhvCHIL8YYZvqBcLFtxIWdQulA5
	jtdDNvj0i3CqrtaaLxL5ZkJFwkgxq4g7r6PGNZibTGlbodqvydZnnrLsKuccbx/asG6kDoocAQk
	0vb01obYu6NlNvJX4hIe4j24YBa8DtkL76BlFCH3SvwpgDoYHHAkMDF9R3Pk7bnfVHIqTkOrs2C
	VfL2KFYfZgjNQikVvMCREO4fsRV6uks/hwvbWiAeB3smYI0hQ7ounEs=
X-Received: by 2002:a17:90b:3c41:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b5e06590aamr959165a91.31.1796367588545;
        Thu, 03 Dec 2026 22:59:48 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm846019b3a.16.2026.12.03.22.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:59:48 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	ast@kernel.org,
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
	deso@posteo.net
Subject: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
Date: Fri,  4 Dec 2026 14:59:05 +0800
Message-ID: <20261204065906.1256-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261204065906.1256-1-denghaowen59@gmail.com>
References: <20261204065906.1256-1-denghaowen59@gmail.com>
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

Plain char has another mismatch: the kernel builds with -funsigned-char
while BPF programs can encode plain char as signed in their BTF. This
prevents CO-RE from matching types that contain char members, such as
task_struct::comm.

Require equal size for integer types. Then accept matching signedness
regardless of the integer names, or matching names regardless of
signedness. This lets plain char match across compiler flags. It also
lets bool match u8 and long match long long when their sizes match.

Codex assisted with preparing the implementation from the review and
running the CO-RE regression tests.

Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
Closes: https://github.com/libbpf/libbpf/issues/995
Closes: https://github.com/libbpf/libbpf/issues/996
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 Documentation/bpf/llvm_reloc.rst |  3 ++-
 tools/lib/bpf/relo_core.c        | 24 ++++++++++++++++++------
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e219..c420980b8 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,8 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: types match if size and signedness match, ``char`` matches
+    ``char`` of any signedness;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf..497fb28e9 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1551,6 +1551,7 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  * Then, depending on type:
  * - integers:
  *   - match if size and signedness match
+ *   - char matches char of any signedness
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1585,16 +1586,21 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!local_t || !targ_t)
 		return -EINVAL;
 
-	/* While the name check happens after typedefs are skipped, root-level
+	local_k = btf_kind(local_t);
+	targ_k = btf_kind(targ_t);
+
+	/*
+	 * Integer type names can differ by compiler. Compare their size
+	 * and signedness below.
+	 *
+	 * While the name check happens after typedefs are skipped, root-level
 	 * typedefs would still be name-matched as that's the contract with
 	 * callers.
 	 */
-	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
+	if (local_k != BTF_KIND_INT &&
+	    !bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
 		return 0;
 
-	local_k = btf_kind(local_t);
-	targ_k = btf_kind(targ_t);
-
 	switch (local_k) {
 	case BTF_KIND_UNKN:
 		return local_k == targ_k;
@@ -1653,7 +1659,13 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
 		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
 
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
+		if (local_t->size != targ_t->size)
+			return 0;
+
+		/* signedness of plain char depends on compiler flags */
+		return local_sgn == targ_sgn ||
+		       bpf_core_names_match(local_btf, local_t->name_off,
+					    targ_btf, targ_t->name_off);
 	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
-- 
2.43.0

