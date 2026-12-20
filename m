Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795544;
	b=bWbSP6LRP7IfPC93OeDyFrezwp0fe0GFLv9Zm8++pQdt3Ij38QtYrcxsF0h3zWpko3VC
	 bvNT/TyFRxovpb+jWfk64aSkrHgVAIW6ENDeCN4OFyNGK/0SGQotl6p8Z9EgVK8SLIJv5
	 vNgihibGnmDTbIdnkVq9tw8WynsOu5q3xC47I8VvR9yvA0JXpntOpd0oGYVT9vlvHa4r5
	 RxgiMicc+b8M5VWXpREGe5lyXViHTKKf81+WUaNG9A2h1MSTVghRniq4VSFANNFyiyuTJ
	 +Bt5uN340xDQEXkAM1VXi4GBJWvcOofFTahccMiW0TUfB+9VNJ9HDLW8krsGYSQPNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wyHzvfbyIWoGLktNTpOdg836603x06gESoguBIm6udc=;
	b=uZO9PF0UWhuuEe/4/ZjEr3guFGECYzBnTiL6LlFOxAGepnr3L0iXG31jvBqd9hwgPvcf
	 4kqIxmgQ8NkfcJOtrO48lB4syYTw+nwLApPOdG7vg6mBpIvDdjGNzMFBOfFM3PpNifnJ1
	 bxnqFmBf+46wrYDdqQ+Xt4SLkszMyj2a6CP77hsqRegAtsOFQ+AFPvMVtuqqDiDGeFPDf
	 Vm9A1qeX8YkHjkcs8f9oCAdQRTG6CY/NKO23qEJ/VnTK0u+C2BKhZkGK5R5ZbKyTYuO1c
	 Jr5d6LtNMgrAkPvSOAYiZvKOoATEt/gwkNK0zKLVBMwuOzUD+frd3mRYk7Ns3a74HvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsZ0notW;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F649606A338
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 19:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F649606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsZ0notW
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1169640b3a.1
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 11:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795543; x=1798400343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyHzvfbyIWoGLktNTpOdg836603x06gESoguBIm6udc=;
        b=tsZ0notWARXnnWjoAWRHEb8TckXjjAnSOyQNN3SXbQfqTWzvz74X066l8MUyE7mAcp
         OfYauQb1Kui/V/R+66CVcdMrI/qGvhKjfdIwdoAaErmruqGr7wJav/P7Dd1RB5k4llhs
         uGK3Gj7KFmbJRn4P+zI7lRaM0Ne6Qh50D4Jeix8xSltrUSu2a909XokvP0YHE/5v14nb
         SjyRf5vrDsvaGN0pBNs7IpkDJvg9/uTmKySOTkzRZa9VYgVNu5T7ly8GjSXcA54XcuoW
         l3ZEbx2ZB9aAxvoM9P2bafUPLuJY5+A62WbyIyjWm59GR6UuXeTeJsDt0YOqPSRU8j9X
         mCdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795543; x=1798400343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wyHzvfbyIWoGLktNTpOdg836603x06gESoguBIm6udc=;
        b=Pg6bN4pG08SdDat1WkjMhjhzKRPosoL5BV+0o2XBn4w6bM7gWzYz4Km3Akz1198Xqh
         hOAxQrBt3jRw2eMhAAjBM2S8yBmbASKh0eh3SipIjsXlKMaXCCL+owxHUUDtDfXWDkWX
         JLZtdhl1sRUJ6su2OE019XvNEdNtBE8+UZDiYx8pcCh2BzTOnZPGMvyt/8e90i12seVG
         D0Fzj0l9pPmggScrZs9GfgWyz9ItzDy/tN88PxWAnsT+Jg17lwrNZwTxjWarbokNIcVW
         kj973c3nbkTHhcKFjdwf2l96g/P8qBoG6QDNWE71e0hBWlEqlYy9npsAawnqk+V9bZO9
         Mthw==
X-Gm-Message-State: AB4q+uE6tXoJ9WTqjWxQdyEF73bBByC5fYakYVgrSx12yQH4O0FKAslH
	bFh2pWpJQj1Rf8WFYmGy+4D/a85g6UXqab9SwmP0USTRIyUdupEzouJSzb4fOYfk
X-Gm-Gg: AZFdTZfPGI8+rFAqZsTv+cNie7V69caJSdVo4/eJVperSYvpzt3h+HCf2b38xb4SRc/
	gFpQlmt498sfCAq44oOjbq/+bqZvN8DJfpdR36gVHU09IDHTvIQyqqSCVCJbtQ87il5Z+xK4jrZ
	dmK7mN/2hUgJANRqIsSE6WVAcovPe18aZPZ9Mrp3jScmL6g3zja3sojmyuiFAhAdVRLz+Kt83fU
	wG/XGA+3Y88sBKcb8b9zWsTwf2KVe8WiQ7eZd1wxjv+E2dU7BahQTpS2SwzKbloPuCWPgbAs3ow
	9PE9ngGKPJR8hUcVCup6Ty9npCNKKdADwRiHC+az8SgmkH2xjfTqDnOaL6qgAfxZAR3720dyxNE
	ALGdrCHJoBBa1hiQMkwPThRxd+pjwhrtfhZsgMEtgF7mjV/O/sIgGIJ76RZcU4Cdlh/Ri2Xjzww
	350bdH8JzrNL2h7eWH4NzkMkaFel47TeLv+HHWhfMvmSP4/00zCKKO1ycSXp7+4dCpipAlSXlc4
	TKgCFAtlesZdqBTcd3tQQ0fOd0j9f/QQrEamepHZVY1HFpK03oTVOjW9Au8McLVJPYsKRV3HG6/
	StXquN4zHpwdvOtCwLIgA3XUCzkOyKouGnTPlSWUmU7jKn1pQBo9XWtmZ1k2KwuID8MwMkHMdWn
	tf78dFl8tT7RhTI+RcPyYkP6CPAK5/jT77gMnwvp6ZmTMcm1jgADSfxX/Wg==
X-Received: by 2002:a17:90b:1845:b0:3b9:511f:b0b9 with SMTP id 98e67ed59e1d1-3b9b418525fmr2512187a91.24.1797795542562;
        Sun, 20 Dec 2026 11:39:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm7880637a91.6.2026.12.20.11.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:39:02 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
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
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v3 1/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 11:38:44 -0800
Message-ID: <20261220193845.4016153-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220193845.4016153-1-priya13swarn@gmail.com>
References: <20261220193845.4016153-1-priya13swarn@gmail.com>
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

A read of 1, 2 or 4 bytes from an 8-byte scalar spill gets the spilled
value only when it starts at the low end of the spill. A read at any other
offset gets an unknown scalar. clang -O2 emits such reads, for example for
a struct passed to a bpf_loop() callback:

  struct { u32 off, len; } c = { 1, 3 };    r1 = 0x300000001 ll
                                            *(u64 *)(r10 - 8) = r1
  bpf_loop(4, cb, &c, 0);
  cb: buf[c->len] = 0;                      w1 = *(u32 *)(r2 + 4)

w1 is unknown and the program is rejected.

Any read inside a spill is the spill shifted right by its position, and
check_mem_access() already truncates the result to the size of the read.
Fill the read with spill >> (pos * 8), counting pos from the other end on
big endian. A read at the low end keeps its equation, as before. The
special case for a spill of zero is no longer needed.

In the example c.off is dead in the callback, so the clean-up of the stack
degrades the low half of the slot. Keep a constant 8-byte spill as a whole,
as is done for a spill of zero, so that its high half can still be read.

Two selftests change with this. imprecise_scalar_spill_half_dead reads
the high half of a spill of 100500, which is now known to be 0, so the
read no longer goes out of bounds on the second path: spill 100500 in
both halves, so that the test still checks the precision of the dead
half. On big endian spill_64_bits_fill_32 reads the high half of a spill
of 0 .. 63, which is now known to be 0: the program is accepted on both
byte orders.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/states.c                           |  3 ++
 kernel/bpf/verifier.c                         | 33 +++++++++++--------
 .../selftests/bpf/progs/verifier_spill_fill.c |  2 +-
 .../selftests/bpf/progs/verifier_trip_count.c |  7 ++--
 4 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 4a2dbe48b26..942824b9c09 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -246,6 +246,9 @@ static void __clean_func_state(struct bpf_verifier_env *env,
 					/* keep what is known about the low half */
 					if (bpf_register_is_null(spill))
 						continue;
+					if (bpf_spill_size(slot) == BPF_REG_SIZE &&
+					    tnum_is_const(spill->var_off))
+						continue;
 					for (j = 0; j < 4; j++) {
 						u8 *t = &bpf_stack_slot(st, i)->slot_type[j];
 
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..3d78eaa5f73 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4318,6 +4318,14 @@ static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, i
 	bpf_diag_memory(env, env->insn_idx, problem, reason, suggestion);
 }
 
+static void scalar_rsh_const(struct scalar *s, u32 bits)
+{
+	struct scalar cnt = {};
+
+	scalar_set_const(&cnt, bits);
+	scalar_alu(s, &cnt, &BPF_ALU64_IMM(BPF_RSH, 0, bits));
+}
+
 /* Read the stack at 'off' and put the results into the register indicated by
  * 'dst_regno'. It handles reg filling if the addressed stack slot is a
  * spilled reg.
@@ -4352,6 +4360,7 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 
 	if (bpf_is_spilled_reg(ss)) {
 		u8 spill_size = bpf_spill_size(ss);
+		int pos = off & (BPF_REG_SIZE - 1);
 
 		if (size != BPF_REG_SIZE || spill_size != BPF_REG_SIZE) {
 			if (reg->type != SCALAR_VALUE) {
@@ -4360,31 +4369,32 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 				return -EACCES;
 			}
 
-			if (size <= spill_size &&
-			    bpf_stack_narrow_access_ok(off, size, spill_size)) {
+			if (pos + size <= spill_size) {
 				if (dst_regno < 0)
 					return 0;
 
 				/* coerce_scalar_to_size will adjust the boundaries. */
 				state->regs[dst_regno] = *reg;
-				bpf_equations_fill(env, reg_state, spi, size);
+				if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
+					pos = spill_size - size - pos;
+				if (pos)
+					scalar_rsh_const(scalar_of(&state->regs[dst_regno]),
+							 pos * BITS_PER_BYTE);
+				else
+					bpf_equations_fill(env, reg_state, spi, size);
 			} else {
 				/* the low bytes are from the spill */
 				bool fill_exceeds_spill =
 					size > spill_size && !(off % BPF_REG_SIZE) &&
 					!IS_ENABLED(CONFIG_CPU_BIG_ENDIAN);
-				int spill_cnt = 0, zero_cnt = 0;
+				int zero_cnt = 0;
 
 				if (fill_exceeds_spill)
 					bpf_equations_fill(env, reg_state, spi, spill_size);
 
 				for (i = 0; i < size; i++) {
 					type = stype[(slot - i) % BPF_REG_SIZE];
-					if (type == STACK_SPILL) {
-						spill_cnt++;
-						continue;
-					}
-					if (type == STACK_MISC)
+					if (type == STACK_SPILL || type == STACK_MISC)
 						continue;
 					if (type == STACK_ZERO) {
 						zero_cnt++;
@@ -4406,10 +4416,7 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 				if (dst_regno < 0)
 					return 0;
 
-				if (spill_cnt == size &&
-				    tnum_is_const(reg->var_off) && reg->var_off.value == 0) {
-					__mark_reg_const_zero(&state->regs[dst_regno]);
-				} else if (zero_cnt == size) {
+				if (zero_cnt == size) {
 					/* similarly to mark_reg_stack_read(), preserve zeroes */
 					__mark_reg_const_zero(&state->regs[dst_regno]);
 				} else {
diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 56a316d787a..5f185ba1a41 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1432,7 +1432,7 @@ __naked void imprecise_scalar_spill_half_dead(void)
 	"goto 2f;"
 "1:"
 	/* causes out of bounds access on a second path. */
-	"r6 = 100500;"
+	"r6 = 0x1889400018894 ll;" /* 100500 in both halves */
 "2:"
 	/* Force a checkpoint before the spill. */
 	"goto +0;"
diff --git a/tools/testing/selftests/bpf/progs/verifier_trip_count.c b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
index ec9be17700e..36511b54959 100644
--- a/tools/testing/selftests/bpf/progs/verifier_trip_count.c
+++ b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
@@ -3597,8 +3597,11 @@ LINKED(spill_32_bits_on_two_paths_fill_64_take_low_half, FIRST_BYTES_ARE_LOW,
 	"r3 = r8; r3 >>= 1; *(u32 *)(r10 - 16) = r3;"
 	"l_%=: r2 = *(u64 *)(r10 - 16); w2 = w2; if r2 > 63 goto out_%=;"
 	"r3 = *(u32 *)(r10 - 16); r1 = r6; r1 += r3;")
-/* The half-slot at r10 - 12 is dead: at the second jump the state has a 32-bit spill */
-LINKED(spill_64_bits_fill_32, FIRST_BYTES_ARE_LOW,
+/*
+ * The half-slot at r10 - 12 is dead: at the second jump the state has a 32-bit spill.
+ * On big endian r2 is the high half of r8, which is 0.
+ */
+LINKED(spill_64_bits_fill_32, VALID,
 	"*(u64 *)(r10 - 16) = r8; if r8 s> 63 goto out_%=; if r8 s< 0 goto out_%=;"
 	"r2 = *(u32 *)(r10 - 16); r1 = r6; r1 += r2;")
 
-- 
2.53.0

