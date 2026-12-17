Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527254;
	b=L72BQkb82bK5d2cfHd4WA/BkxFEedHp7GICF/qLr0XiC6F91xDU8RUslod4dw9WR+WbR
	 O+gY6iYLWNo6lTkmJPLBZXJWfsFWWU9f29iBJGivfn3vwo0JqVU8nyNsZ6bycUm2tSUKh
	 5yOGFBMGuotkad8l03Yro3iRDbof9jknubX28J7fumlVBKrdFe5ENZLNoQ+xYOk5px6iX
	 vI7R24pr4gUr12y+ERRhlqizsdE42WKZeIYjqBDkHDqODukNxpYagzDk53TxbE4ynd8mr
	 p9LmxCl/nZzH18r7vCRL++nCtFZiGHFHJJ6u7UTInBZe61iytsM2I7cldL02duMmLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=2hI/NCw2qtGRazjU7UezBP2DwWAuiDPZ7lNh5ol4ppw=;
	b=SCW2lQV7rAB2RdMMpojy4+AcTAzrCJH9+LQr1bG2wZaSpkropBu2fq1XmVHZLu75X3jJ
	 RRt7ppXwInk6z70akCXJqA/ULtpkdhcH17OBahnWFBjq2i6JHope13npFHSQ+cYB0musP
	 BIOIiyzkmPRSMIIrjzI4MTF9vFybhiqMHiRJAzxvOWGdF+lMCDDujAnP1D0Q7CIGBGYoS
	 3waHi4dxyUj+jHyXxS6ivaGESdWtG8oyfewIZMUI+pc8fdiNY999F/hc4wh1Uju1c3l3l
	 3bhfzlG9iRBwfhDOI2wqhKyweJXq7c+ZEdpVaTIPseoG5Qd7ScYpe4XJ346FrjhvB8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOvcdjbT;
	arc=none smtp.remote-ip=74.125.230.139
Received: from mail-qv2-f11.google.com (mail-qv2-f11.google.com [74.125.230.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C01606A339
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C01606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOvcdjbT
Received: by mail-qv2-f11.google.com with SMTP id 6a1803df08f44-9239f223d40so1150846d6.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527253; x=1798132053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hI/NCw2qtGRazjU7UezBP2DwWAuiDPZ7lNh5ol4ppw=;
        b=GOvcdjbT2LBnMyH8ugtELq9Hw5DuLjdLxneRWM2AvUUeRrOlLF1GJebFEBp3YKYVka
         u2WxiIzcN14qOAifm3aCz9m6B7lkKYo/ZVNORWHtt6L/XTTngo01nIB4xAUPs+R56dsB
         Rla3y9xVHXmpYSXA3nbn7jMZMzpgG5ikmPuNiwe2sukAZh5uxkf+/BqDD2+1SQBjxVTB
         4zYLQ+Ys8JULiLUL/OnClLppTtRm3IWzK3z0EraOPoSJdmHVAF5L9XRjiLa725fvwFpn
         UpeHmfB+Ml+MKVFZm4dy19HmnwPwLBAdx2+cNSw5mrI7lRSLpryxY6Tj5qt82fVpdEwI
         PqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527253; x=1798132053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hI/NCw2qtGRazjU7UezBP2DwWAuiDPZ7lNh5ol4ppw=;
        b=lAqcvgz+ovDzb/5I/Tt8EvBS+k+4q2x8+Uw6kFsexv8DTYE+1GkKn1/bbWd4rAHy1O
         I/1J6SX0f2K5tuSbKcKUOzYYZRGoumA3TzHn4jFPZglslNkxJWCkLupj0vEpMcRkVbB0
         ljH4pQhsIoDbbYXAm9m4fy4UFcXHbjRUTsnEve9se5lxV3sXTMoJmsAteq6wi4HCnyIM
         2XJJWe+gAJlfO/4T3Skb6qjuff3y7LPx7czwNBG5FNdDsgwPCQ1Pe6phV4D804zoOd6g
         v2bNHywsQTPeFDwOL1qqCxDYcEKo35y0SBIC6HqHrdhuf/H6TaKh3y6rpJoRHm9fhu2W
         SFhQ==
X-Gm-Message-State: AB4q+uFMz+dqQhsSVuzQe+LkEY5YecFfmjg2d3GsrBpsl8BeKExvxh03
	Kk4eghhAdY1Uw4h9Ey84zVFg3kiDyCApU8QF6bx7Q7XMojkk1eyoe/wN0qx47szCl30=
X-Gm-Gg: AZFdTZeInWk/zhZ2M0Q74YIr2F0NP7VGO4dmBdtN1CxuWt0/z35vd32HBMFme8vEHV/
	NsYMWzQ4dVtf0Q9XLNx1KuV/DiCdVnm8pWtWa39wBl71+FzM+n9f2ufX++2br0ABfwCNVNmMo4T
	D/itfCP0f83/lbBHbxSZLH0t8FBbLHOGdkyYVtCIy3r3EJvJh2rbkAkv0bBrOp1t74eeZCmwJZC
	1Esec3bfxtvu59le8/DCW2ivJyRa7aZE1HSAZJUr5mgimwIcnQovmL1U/MlvLC9IeUvmjaFIjZl
	lM6K/mdCTcchag30cihH5MweCIDP3wjNAVoUGTNFKAR3PuBLdZ9Tdt5eSpt0C6qVipiz12FJY8k
	knXLmQi5mRhRd1UaNKhwMC4BHS6yEU/t+yoY9q69cHFy7TAp2c9DD3CeWe7jr4Y9+2JoiNImp5B
	orJxPZ7EP9IdOEhMHIbJX67BsiTk5EEJ75WiOVHwR23xnmUsh9IYCG2Di1YhxVSHwBM3Wj8M9IA
	XwzaKGYrQNjMQQUUyRg5zL05VMhE9UbL2drN0Kbx1sjLEI7378kMzFMAn+34OkWm+ABQiihKzaK
	zZCweWoFExTzT8gX20OX7AerN7AZcUW7RT0i0DpFmJ4D1UqdRYYi9M7BnKHhASvZr9JFoZ/Tjo6
	6nJPM5Oi7HRkr+YNi6xgVmumek/yXMZVJTb1zI/Fa2yRyiZ9urqLD95Wrig==
X-Received: by 2002:a05:620a:458f:b0:94c:8544:ef29 with SMTP id af79cd13be357-94f11ffed7dmr419835085a.14.1797527252907;
        Thu, 17 Dec 2026 09:07:32 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8c53asm459387085a.32.2026.12.17.09.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:32 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 29/36] libbpf: Relocate local BTF IDs in arena_type_cast instructions
Date: Thu, 17 Dec 2026 18:06:31 +0100
Message-ID: <a44b9a904d59de0322c65719bad5572f2c4aea7b.1797527076.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3227; h=from:subject:message-id; bh=873HHkWHGRwV3ccHec3NMZAc3xe3+EU9ML1LB+iatIo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTOPgofsfWcxev97ZbMR+NWfxJUm+BXocDF2Ttgql3Nm2 5NSbjlIWBjEuBlkxRZaS//uYjE9U/g60XcYNM4eVCWQIAxenAEwkoYmR4XfAlNZtl2/xbT+y41yf1C +dPw8Y1t7feVs2qf1+xEzOfB1GhuZAc8F7cttv9fjV+d3xV/jP9vvXwimHO+9z7baPWtzkzQgA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_type_cast is a register move whose immediate holds a local BTF type
ID. bpf_core_patch_insn() rejects a relocation against an ALU instruction
with a register source. Accept it for the cast, for local type ID
relocations only.

Add bpf_arena_type_cast(v, type) to bpf_helpers.h. It expands to
__builtin_bpf_arena_type_cast(), which emits the cast and its relocation.
No released clang has this builtin, so the macro is defined only when
the compiler announces it with __BPF_FEATURE_ARENA_TYPE_CAST.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 tools/lib/bpf/bpf_helpers.h | 12 ++++++++++++
 tools/lib/bpf/relo_core.c   | 11 +++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/bpf_helpers.h b/tools/lib/bpf/bpf_helpers.h
index 9d160b5b9c0e..b0770d23ed5a 100644
--- a/tools/lib/bpf/bpf_helpers.h
+++ b/tools/lib/bpf/bpf_helpers.h
@@ -340,6 +340,18 @@ enum libbpf_tristate {
 /* Helper macro to print out debug messages */
 #define bpf_printk(fmt, args...) ___bpf_pick_printk(args)(fmt, ##args)
 
+/*
+ * Cast @v, a scalar or a pointer into arena, to a pointer to @type. If @type
+ * is a struct with special fields, the result points to the object of @type
+ * in its typed arena at offset (u32)@v, rounded down to the start of an
+ * object; otherwise the value is unchanged. A NULL @v gives the first object,
+ * so test for NULL before the cast.
+ */
+#ifdef __BPF_FEATURE_ARENA_TYPE_CAST
+#define bpf_arena_type_cast(v, type)					\
+	((typeof(type) *)__builtin_bpf_arena_type_cast((v), *(typeof(type) *)0))
+#endif
+
 struct bpf_iter_num;
 
 extern int bpf_iter_num_new(struct bpf_iter_num *it, int start, int end) __weak __ksym;
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index 11924a35ba8c..7be0220ab26c 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1054,7 +1054,8 @@ static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
  * 3. rX = <imm64> (load with 64-bit immediate value);
  * 4. rX = *(T *)(rY + <off>), where T is one of {u8, u16, u32, u64};
  * 5. *(T *)(rX + <off>) = rY, where T is one of {u8, u16, u32, u64};
- * 6. *(T *)(rX + <off>) = <imm>, where T is one of {u8, u16, u32, u64}.
+ * 6. *(T *)(rX + <off>) = <imm>, where T is one of {u8, u16, u32, u64};
+ * 7. rX = arena_type_cast(rY, <imm>), for a local type ID relocation only.
  */
 int bpf_core_patch_insn(const char *prog_name, struct bpf_insn *insn,
 			int insn_idx, const struct bpf_core_relo *relo,
@@ -1071,8 +1072,14 @@ int bpf_core_patch_insn(const char *prog_name, struct bpf_insn *insn,
 	switch (class) {
 	case BPF_ALU:
 	case BPF_ALU64:
-		if (BPF_SRC(insn->code) != BPF_K)
+		/* arena_type_cast is a register move with a local type ID in imm. */
+		if (insn->code == (BPF_ALU64 | BPF_MOV | BPF_X) &&
+		    insn->off == BPF_ARENA_TYPE_CAST) {
+			if (relo->kind != BPF_CORE_TYPE_ID_LOCAL)
+				goto bad_insn;
+		} else if (BPF_SRC(insn->code) != BPF_K) {
 			goto bad_insn;
+		}
 		if (res->poison)
 			return bpf_core_poison_insn(prog_name, relo_idx, insn, insn_idx);
 		if (res->validate && insn->imm != (__s32)orig_val) {
-- 
2.53.1-Meta

