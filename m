Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754424;
	b=e3Li5/W1aG+cW+6OmCVw6oZbzRxPuv8zaHlO1zDX5PcyCxo9CHYl4hRPeDJyTosTIvdw
	 fxwx0T4WI8yUyGa+rE2rhBrZgvlQCXscuCEC8Rpp+TIUvi5WREi15fo2Ac5agKFeBmk9q
	 cJ/C1AUUMQJ9pJVID3uxlgUBonzntgz4PEPZ4/Hc/VvSOSkp5PU3Vd0cv9AId4e+IXlk3
	 ZqIXTPkRQWRQVTu/N8UClSTjF1ffjrX8nXeWwHmKNZDc3PwU0tNzmXHrcY3Glg1G9fwY/
	 bm8TtJlaOq2Lbec7Dm5W0zVwtWcnXg2HVP0RT3eHAxG4NbpHAPbUAKc5MI7IzPGjQtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/wBS7McVwQpv20Olr/jodtJwdvTeCH/+pKlWbDT/O+E=;
	b=Aoa/bHd6WPP4+02u1cc5PFNZZKvOVQvPNbnr90uWbxwWBd2SqhpTsW6KA+3wvc5rEaY7
	 IjuUVgkEstUvJrdWY30B6I+/hP4wUsEzzs+VwOZ8esrd/z8O+TnBcNJeeiVGQ+yYl2dkd
	 OQk0mYOT0+W04e1V9YaPBdia+L8u3oCh7GC6U8MxXRo9SnYmVZqzmAoaYYOwP4ZjD/ncP
	 QY0vaHbYU6X6XwJPyzp7fIQ2JfLIx8TTS1KpzfcXpvzLqI51XLELKTxl8vElHT4SrzqqY
	 IH3Y9M1+TkLqgEzPq67d8cZFecM5KaHUH1NhVon63f+GvgnYN9ZN6SIv+utUbyVsbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJlP4Ses;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FB2606A33A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 08:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FB2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJlP4Ses
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f554371927so9267205ad.1
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 00:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797754423; x=1798359223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/wBS7McVwQpv20Olr/jodtJwdvTeCH/+pKlWbDT/O+E=;
        b=qJlP4SesyVFaMXT333tSK76fG72VRpGj8NfbL0OBnT4+j75pOTl1tPL1gAYgxhQ9vl
         K4PHciFZCJl8LDAHAeBxKQ5raeOoD7KDUt2zdHqVofXFVASU4Klo6Mh41I8tdNQ15x6y
         2qyizYxELmjb2qIZ0YpPNbRUcwlWbK1ceH06vYxZ+PMmaTl9yi08/0fRshu4gVFarp/l
         s6fHYUcC+W8VTv66M/148Bofqi4qcgYfYS7ISbtolO1OCYHCLfCyzWcn/udQWokhoHW8
         AH1yEMRgCbnnoX5rgy4AdTYweY6XbbT48Idw3EKKhlhyHl+sLfAa7/Im2jb1jWePy8Q2
         zBSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797754423; x=1798359223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/wBS7McVwQpv20Olr/jodtJwdvTeCH/+pKlWbDT/O+E=;
        b=009T0/vKoAXF9+EdLwDH88sNoYSk1HqaCsrDD+eoRjb7eryq8P35+tPI+kb0WnBwhH
         DxTiuYWzHSuZwTX0qKcrFVLw3/jAHGaKdZc4ey4Kn/dn5ioURbBsQiXXSm8K1OXA7MJ+
         Y37LzSCO4BVZcBMUnJpmhJuXBIwLTv2QSX/PeAp+eqTGcGDCgrJtj10Lg6mojzV2y2DH
         EBmcaNB+hz5+EBTqGkAIZkeLbpI84dHBEQvLnil1zm4DNu6pdOvD5oVFP45HQ+2d+Ym+
         fa/4wA8WednSHUfpSkPzk4cF/6v3vbsafEJUu+oIozk0FqcYWjriQCNT8YzNK/Qk7KKq
         vmtg==
X-Gm-Message-State: AB4q+uEJLXdpb3u1ufOfSS+Cac16qYWJHskG3dabeT8ot/3rEPb16P+u
	cq1nqlxWBplumT5qn1z2SAwRApBqaGTmcWq5sFrE/7EzP3BjCym8QgZ/9/m1cUkW
X-Gm-Gg: AZFdTZdcNdQva0zv+ZzX+/f+VOwNorplgqCxu5cyYoMKf3XNmV7CXa0w2Gc9o/LcXm9
	wemkKo34npOMjHX2uZw664t9rHUZym2CU07socyvXNeZbekt0uFDEDYtBK01kK9FvOa/WWqpbWN
	9mAWajIATCZ8J5U8EklGdyU2ZluYx4MgGH3MDxp/8PBZc/jnQNoPNOLxsPPSPovu4qsg42EUegb
	CLVpPN41vXOLGijOa00ICKiyOAyfGVyfLNvHyefQMKXQ2kXjML18ViXUEFBumdTae/sZuxTknLt
	2cvcp2Yu1kYDk5ZM+HFMys+fYQ2ww/ZbRh0EvfqFKfiSCCtqf0K3G2mjyJ3rNL+4vuZq0298v9o
	FkPbvkvxqRXK0A7/Ao1rOISV3fPe5kzV6Z5mqjRtUlRWL5hHF6qi3bYD+wt6bemVqXaB/mTdCkI
	2SnwdZUgfGc6oOUDfzRA5F0xoS7REMFGPKxeaSeM+LvEq66jZzWAeNTE3fK5CnKUMjZdqYHWfnE
	dTpcHLRUbFpfTx1oYsDSfn0r5pjmh+YA91dXZO6J6zkgUP7aF4p4zYgzIaQunU9PQkytjm2Fjzb
	O8FexzOEp+TSn1AMAo642uObsEhCOBtypq+9q2SLmD4j9Uy6yGK4otb9MQWv0WIOFJG1a94lJ7d
	Ybx31xITIgkvKGH7n4nemksb0hacNsw/W9STfbzNKFhIycNRUMnaT1NQPzA==
X-Received: by 2002:a17:902:d4c4:b0:2f0:94be:2224 with SMTP id d9443c01a7336-2f5808aef7dmr37175025ad.26.1797754423217;
        Sun, 20 Dec 2026 00:13:43 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm22057595ad.75.2026.12.20.00.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:13:42 -0800 (PST)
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
Subject: [PATCH bpf-next v2 1/2] bpf: Fill a narrow read from inside an 8-byte scalar spill
Date: Sun, 20 Dec 2026 00:12:14 -0800
Message-ID: <20261220081215.3950615-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220081215.3950615-1-priya13swarn@gmail.com>
References: <20261220081215.3950615-1-priya13swarn@gmail.com>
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

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20261207212227.1207691-1-priya13swarn@gmail.com/
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/states.c   |  3 +++
 kernel/bpf/verifier.c | 33 ++++++++++++++++++++-------------
 2 files changed, 23 insertions(+), 13 deletions(-)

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
-- 
2.53.0

