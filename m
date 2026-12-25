Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204227;
	b=qtF2VdvR+j3zbExqDxYuAKTDcnfqOdtXnd50DHx3tmamd+qCv8E20S79vr/R+2ZX37Zx
	 ECXQl9+sBxFR6W/EqY7qnu44CI0BdO7qQW+FB0w4r7UC7acZtW0jEd1MUCOl+knUK7dNv
	 FpW3S6/MUIQqlqz2ZLWtvJJte/MhT9aPtjdTXePuTqZIYmdW8ShJIQ3JyjN8zVCZEC5O3
	 HvF6iUKqeehMGAc3g07J8YFsdq+LIHoor+kstXT/STrZpcYor+A12PYd1mDQfB786IsUl
	 iylHEF3lDXTq8DaaR9s/5XChW91nNpsYZVLdryilPuULn3Py7emn13Ho+9hlVdOX+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p9p5xgdLI31mGx4d33gin16nHYU0LEAPuVdhO65pOms=;
	b=LXkJNdE7w9M5cZxDevGPEAs/ojq5yg8dvx4iurkzKNYbwZfV2K4E/uAAxu8m09QR8sRx
	 ylzNNiL1V6WTPZkgzE04Fr3A316iNS80jQwBmjneWXZiBdJ3lc82K1cT3Toplq5xGhe3S
	 i9SqnK81cw/CZNtXHOG/YfRIxRCp+8GSQkWVVT98CutkP9azFihiMiHNR2JbmdEOT++FA
	 LzMsEH1lp6+6nCjVwBOnTcYx4VLC4wAc0k3WoQ0G3NQxrY8pV7/rrpgRlrjVqx6XRiVYM
	 pq/rSQkVXlNuBZ8AwuVx9NCQxQ8ah4VhlYdB1s5/jVwAsN0AE6c/kyaEHyl1+CXHG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=B5imDqEO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA536606A326
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA536606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=B5imDqEO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so25885565e9.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204225; x=1798809025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9p5xgdLI31mGx4d33gin16nHYU0LEAPuVdhO65pOms=;
        b=B5imDqEOt77bkKo5kjiDs5U8DdbomlW3E8hccyvkbkMaZ0zm//Ua60ofzA2dlCW/mM
         sHrQJIt8hQskKH6JLOW2JqxFRzzqLzKH3lZwJ0uIJDq2CJYHIrpiJs+5scoeBctkJEm5
         GtplrdYZfItFsQZBbZXBO5P+qCUp/U7/ki9E8T2+/kXgsz6qFd7o07fXajujYiz2/8pJ
         S84cIihG96IfGAu9cX1gFyNLZCMyPGAFlvrN9eMsXXOKU7b7eUKNsqTBKYzGOIuA9NaL
         aY7Jt7mZ906ZIQ2s65irFBEf/5w8aG4VR6uIcHFXmW4y/nYAgMadTXEp9RALO64jrXZk
         y6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204225; x=1798809025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p9p5xgdLI31mGx4d33gin16nHYU0LEAPuVdhO65pOms=;
        b=18QYbOOvzv9VAnAYdpUpoUqOJSX7kw63GwWe2PY78zhlkZHK/cYbDM5bzhDLsq/zNz
         BDw9EaAs1aVNwk1nrZVc45zoPtWCaRG/maPYxrK8wLU8F9XDa8K0yyXJPobvhzyWmHTo
         ru4fvvHiGCd2adili2DnMg0v9mJgDkNqvR0H/xeK392QJIareueCihnKdm6pUhQTOVDv
         6bcPruf344YsDvaaJCfaEcL1vmRLMn6Xl7v/mjuoYpZercODI1EgtRdhCGOLvatL5BCI
         sDC1UfKhv0o3nSxKLX4UnyAoTWYL4AbVTGSWA2fFwWQ/5lBp3y+OZNg82gTg32iFZSix
         x7wQ==
X-Gm-Message-State: AB4q+uGpAKWSMQwEK90AEIvpLzBuUGQfhLSj7Xw7BWxeb3VvI54QnFzN
	UGXKNJGS9aMuV6AcWQRp1vZymhfaoMYZC8YEOHn57wRFVdiXiiC9Fcfp43os9a4YWDP40RozU1c
	9vqZ/rrY1KJA=
X-Gm-Gg: AZFdTZdphlyqEO1hzdKh7uoX3ngXqR+E1+/JcGG9iCLzYLqAKG4Wg2jqiq2ujs+Brlz
	xhlyZsWiGvphaq8VqafBq7keSYZATLR+aF00vw7flgZG9IKLxU0JVi9EHz/YMUpAxyOXOuJtKRn
	nZzSD0+64sIofxI5grLOBkuPvkYMqlAZIOT/XQNl/TqQNs5eMg+Ms6dMS200tKm7qpHBKY2Rubf
	h1uyxuCzonPuOVryQw1SMd7mYxTcmL9OaNJttZUyTuni6+7Af/LLh82YDIyW5cPrjOycu4dNR1j
	IMZBFnlbDpQsuDh9ewuywdQNETrLnqj3WVJTh72qZeKyxlvUCRGqlhtSctERxL0u023nVvg1a94
	NWHHlmA1G1SlHZl33vllrMaCxOHwdcxAQ8pywNojxrmqUNIPoHRxamiSuAYa9Vi9iEEqkzeRfE8
	w2ruFYRPfteqJT5Qh3TLMOwXi6RmfBuRBKG19y1h6sj3PCbhbnfqKBBS0k1k+/LLTMv/dHkKlxf
	UDu1jQPWL+pKXOChneyOBYV2wbJ6gFD/Od2sN26l6eYyzTWuDrybWNhGnZN0UfDr6TWTfhZe2ev
	X+n5W2pPjs7iSsUuNZYskswqQX+65hjVyL+Y+L+4+2xe0Kr5PAxBFfraE1rXMdL6Z+lAorS9bH6
	zW7IhJFX1w65IGB9DhdSiFt8/Rh2O4zVaCyg3fVRsahj94pGUlymNKhpT6JS6+GIw7QWsk04rQd
	21S3+VSAeX25jMjkC5eBgaaQWmPK3uSaP/9tpsIFmO3suNP0HlzJyxfOfpm5Y6VSE=
X-Received: by 2002:a5d:5d0e:0:b0:4f1:5f1d:5665 with SMTP id ffacd0b85a97d-4f15f1d5d65mr314591f8f.19.1798204224923;
        Fri, 25 Dec 2026 05:10:24 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:24 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
Date: Fri, 25 Dec 2026 14:09:45 +0100
Message-ID: <20261225130949.55536-12-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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

The verifier has no name for data_end - data. A jump that compares a
pointer with data_end only gives a range to the pointers with the same id:
the number of bytes that are there for the largest offset. The relation
between the offset and the end is lost:

  __u16 len = ...;
  if (p + len > data_end) return;
  read(p, len);			refused: "invalid access to packet"

  n = data_end - p;			a number without bounds
  if (n < 0 || n > 64) return;
  read(p, n);				refused

Make the length an xreg. It is the offset of data_end, as each pointer has
its offset. A jump on two packet pointers relates their offsets, and
data_end - p is the difference of two offsets. Both use the code for other
objects. The next patch lets the accesses use the length. The log shows it
as pkt_len. A helper that moves the packet makes all packet pointers
invalid in clear_all_pkt_pointers(). The length is forgotten there too.

This needs CAP_PERFMON, as the equations of other pointers do, because the
cpu can speculate past the jump, see the link.

Two addresses compare as their offsets do if no sum of base and offset
wraps. data_end is in or right behind an allocation, so its sum does not.
For the pointers:

 - The length is at most MAX_PKT_LEN = 2^29 - 1. An allocation has at most
   KMALLOC_MAX_SIZE bytes, 2^29 with 64k pages, a BUILD_BUG_ON checks it.
   The linear part of an skb, the header that a flow dissector program
   reads and an xdp frame have other data or room behind them there. The
   buffer of a sockopt program and an XSk frame have at most one page. The
   sk_msg helpers refuse 2^29 bytes since the patch before this one.
 - The length is not below 0. The patch before this one makes sure of that
   for the flow dissector. All other code that sets data and data_end does
   it, if a device never reports a frame that is shorter than what its XDP
   driver subtracts from it.
 - A jump counts only if the offsets are in 0..MAX_PKT_PTR_OFF, that is
   2 * MAX_PKT_LEN, less than 1 GB. A register that is compared with
   itself needs no limit, the difference is 0.
 - No packet is in the last GB of the address space. The 64-bit
   architectures with a BPF JIT have ERR_PTR values, fixmaps, modules, the
   vmemmap or nothing there. On LoongArch vmalloc() and the KFENCE pool
   can have addresses close to the end, so MAX_PKT_PTR_OFF is
   MAX_PACKET_OFF there, and a loop that only data_end stops is still
   refused. On 32-bit architectures a 32-bit address is in a 64-bit
   register, so the sum does not wrap.
 - A signed jump needs the same at 2^63. No kernel address is in the 1 GB
   below it.

A state gets one equation for the length, and a jump adds one for the
difference if an unproven insn needs it, also if the jump only decides
whether that insn runs. struct bpf_reg_state and struct bpf_verifier_state
do not grow. Three rules limit the cost:

 - If no equation has the length, a jump shows nothing about an offset of
   1..MAX_PKT_LEN - 1: there are packets for both ways. So
   "if (data + 14 > data_end)" costs no more than today.
 - "p == data_end" in a loop, if p can be before data_end and behind it,
   takes one number out of the middle. That says nothing about the length,
   so forget it, unless a number that is not a trip index is related to
   it. Of 8839 programs that are made to be hard for the equations, one
   needs 833492 insns without this rule instead of 3819. But without it
   the others that load need 0.2% less in total, and 12 more load. Today
   all 13 are refused.
 - In "while (p + 8 <= data_end) p += p[1];" a trip can end behind
   data_end. The length proves nothing before the next test. So a peeled
   trip forgets it, if the first unproven insn is in no loop. Without this
   rule two_strides_bad needs twice the insns. With it find_newline_bad
   needs 3500 instead of 1707. Both must be refused. If a loop needs the
   length it stays. Else a loop over u32 with a loop over the last bytes
   behind it is refused after 2 million insns.

A register keeps its bounds in every state. The length has no register:

 - The clean-up keeps its equation if the sym has a lower or an upper
   bound, as after "if (data_end - data < 8) return;".
 - If its sym has one value, as after "if (data + 64 != data_end) return;",
   the length is a constant in the equations. A join and the end of a trip
   keep that value, see join_known_pkt_len(). With such a length
   "p += data_end - p" leaves no sym in the offset of p, so give the
   constant to the range of p.
 - clang subtracts data from data_end with "w4 -= w3". The low 32 bits of
   a constant are a constant, if the result can have this value. A 64-bit
   fill of a 32-bit spill has unknown bits above it.
 - The first trip of a loop often has constants: p = data + 62, and the
   packet has 64 bytes or more. No equation shows p + 2 <= data_end then,
   and the join at the header keeps only what the first trip has. So
   join_pkt_dists() makes the equation. cls_filter of bpf-examples needs
   2014 insns with it, 2900 without it and 2723 today.

These rules let more random programs load, but one program can cost more:

 - known length at the end of a trip, about 2600 loops: 15 more load, none
   less. One that is refused either way needs 4354408 insns for 3010.
 - join_pkt_dists(), the same loops: 4 more load, none less. In total
   348213 insns for 372884, the worst one found elsewhere 28984 for 5801.
 - constant for a pointer, 51215 programs: 3570 more load, 3 no longer do.
   Base refuses these 3 too. The worst needs 62709 insns for 1728.
 - bounds that the clean-up keeps: one of 41257 programs loads today, with
   1662 insns, and is refused now, after 529069. It has two nested loops
   over 32-bit numbers behind a test that the packet is empty. The length
   is 0 there, and the verifier follows the inner loop trip by trip.
   Four nested loops over numbers up to 15 that add
   t[(i * 16 + j) * 16 + k + l], with only the usual
   "if (data + 34 > data_end)" in front, need 50632 insns for 3749.

In the selftest "pkt_ptr spill into caller stack 9" the caller has checked
8 bytes. The callee checks them again, and the branch for a shorter packet
is dead now. So the pointer has its range, and the read of 4 bytes is
accepted. The test had to fail, now it has to load.

Link: https://lore.kernel.org/bpf/20230913122827.91591-1-gerhorst@amazon.de/
Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h                 |  11 +
 kernel/bpf/equation.c                        | 296 +++++++++++++++++--
 kernel/bpf/equation.h                        |   1 +
 kernel/bpf/equation_join.c                   |  30 ++
 kernel/bpf/verifier.c                        |   1 +
 tools/testing/selftests/bpf/verifier/calls.c |   4 +-
 6 files changed, 315 insertions(+), 28 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 1bce5a8f4f..f4a6b1caaf 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -436,6 +436,11 @@ static inline u32 bpf_xreg_to_spi(u32 xregno)
 
 /* The trip index of a loop is an xreg too. The loops of a frame come after its slots. */
 #define BPF_XREG_TRIP MAX_BPF_XREG
+/*
+ * The length of the packet, 'data_end - data', is an xreg too. It has no frame, frame 0 stands
+ * for that. A state stores only its equation, see bpf_find_var_bounds().
+ */
+#define BPF_XREG_PKT_LEN U32_MAX
 /* A loop that can make more trips gets may_goto */
 #define BPF_MAX_TRIPS BIT_ULL(32)
 
@@ -3201,6 +3206,12 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
  */
 #define MAX_PKT_LEN	(BPF_MAX_VAR_OFF - 1)
 
+/*
+ * A packet pointer with this offset does not wrap: no packet is in the last GB of the address
+ * space. On LoongArch vmalloc() and KFENCE can have addresses close to the end.
+ */
+#define MAX_PKT_PTR_OFF	(IS_ENABLED(CONFIG_LOONGARCH) ? MAX_PACKET_OFF : 2 * MAX_PKT_LEN)
+
 #define CALLER_SAVED_REGS 6
 
 enum bpf_reg_arg_type {
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 6dda711713..cb1afe5075 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -6,9 +6,10 @@
  *	sym  = coef * sym + coef * sym + off	(sum)	sym2 = sym0 + sym1
  *	sym  = what an insn makes of two exprs	(op)	sym3 = (sym2 + 7) & 0xf8
  *
- * An xreg is a register, a stack slot or the trip index of a loop. The number in a pointer is
- * its offset. A sym is a number that the program had or could have had. The state says: there
- * are numbers for the syms, in their ranges, for which all equations hold (mod 2^64).
+ * An xreg is a register, a stack slot, the trip index of a loop or the length of the packet. The
+ * number in a pointer is its offset. A sym is a number that the program had or could have had.
+ * The state says: there are numbers for the syms, in their ranges, for which all equations hold
+ * (mod 2^64).
  *
  *	insn	deletes the equation of the xreg that it writes, the result gets a new equation
  *	jump	refines an xreg -> its sym -> the other syms -> their xregs
@@ -22,6 +23,7 @@
 #include <linux/slab.h>
 #include <linux/tnum.h>
 #include "equation.h"
+#include "precision.h"
 
 static u64 low_bits(u32 bits)
 {
@@ -514,6 +516,20 @@ static bool ptr_off_is_tracked(struct bpf_verifier_env *env, const struct bpf_re
 	       !(reg->type & PTR_UNTRUSTED);
 }
 
+/* No register has the length of the packet, so its range is made here. It is not inlined. */
+static noinline struct scalar *pkt_len_bounds(struct bpf_verifier_env *env)
+{
+	struct scalar *len = &env->eq_env->pkt_len;
+
+	/* The allocation has other data too, or a sk_msg helper checks the length */
+	BUILD_BUG_ON(MAX_PKT_LEN < KMALLOC_MAX_SIZE - 1);
+	scalar_set_unknown(len);
+	len->var_off = tnum_range(0, MAX_PKT_LEN);
+	len->r64 = cnum64_from_urange(0, MAX_PKT_LEN);
+	len->r32 = cnum32_from_urange(0, MAX_PKT_LEN);
+	return len;
+}
+
 /* The bounds of @var. NULL if there are none. */
 struct scalar *bpf_find_var_bounds(struct bpf_verifier_env *env,
 				   const struct bpf_verifier_state *st, u64 var, bool *is_ptr)
@@ -525,6 +541,8 @@ struct scalar *bpf_find_var_bounds(struct bpf_verifier_env *env,
 	*is_ptr = false;
 	if (var_is_sym(var))
 		return &st->equations.syms[idx];
+	if (var == BPF_XREG_PKT_LEN)
+		return pkt_len_bounds(env);
 	f = fr <= st->curframe ? st->frame[fr] : NULL;
 	if (!f)
 		return NULL;
@@ -545,6 +563,14 @@ u64 bpf_reg_to_xreg(const struct bpf_verifier_state *st, u32 regno)
 	return regno <= BPF_REG_FP ? bpf_xreg(st->curframe, regno) : VAR_NONE;
 }
 
+/* The same, but the offset of the end of the packet is the length of the packet */
+static u64 bpf_reg_to_number(const struct bpf_verifier_state *st, u32 regno)
+{
+	return regno <= BPF_REG_FP &&
+	       st->frame[st->curframe]->regs[regno].type == PTR_TO_PACKET_END ?
+	       BPF_XREG_PKT_LEN : bpf_reg_to_xreg(st, regno);
+}
+
 /* A pointer that became a scalar is another number */
 static struct scalar *equation_xreg_bounds(struct bpf_verifier_env *env,
 					   const struct bpf_verifier_state *st,
@@ -573,6 +599,12 @@ bool bpf_xreg_expr(struct bpf_verifier_env *env, const struct bpf_verifier_state
 	xreg_eq = bpf_find_xreg_equation(&st->equations, xreg);
 	*expr = xreg_eq && xreg_eq->is_ptr == *is_ptr ?
 		sym_expr(xreg_eq->coef, xreg_eq->sym, xreg_eq->off) : make_expr(1, xreg, 0);
+	/* only the sym shows that the packet has one length */
+	if (xreg == BPF_XREG_PKT_LEN && xreg_eq) {
+		s = &st->equations.syms[xreg_eq->sym];
+		if (tnum_is_const(s->var_off))
+			*expr = make_expr(0, 0, expr->coef * s->var_off.value + expr->off);
+	}
 	return true;
 }
 
@@ -989,6 +1021,14 @@ static void refine_carry(struct bpf_verifier_env *env, struct bpf_verifier_state
 	propagate_bounds(env, st, false);
 }
 
+/* Two pointers to the packet, one can be its end. What moves the packet makes them unusable. */
+static bool same_packet(const struct bpf_reg_state *a, const struct bpf_reg_state *b)
+{
+	return (a->type == PTR_TO_PACKET &&
+		(b->type == PTR_TO_PACKET || b->type == PTR_TO_PACKET_END)) ||
+	       (a->type == PTR_TO_PACKET_END && b->type == PTR_TO_PACKET);
+}
+
 /* The jump compares two numbers, or the offsets of two pointers into one object */
 static bool compares_numbers(const struct bpf_verifier_state *st, const struct bpf_insn *insn)
 {
@@ -997,7 +1037,24 @@ static bool compares_numbers(const struct bpf_verifier_state *st, const struct b
 
 	if (dst->type == SCALAR_VALUE)
 		return src->type == SCALAR_VALUE;
-	return BPF_CLASS(insn->code) == BPF_JMP && bpf_same_memory_origin(dst, src);
+	return BPF_CLASS(insn->code) == BPF_JMP &&
+	       (bpf_same_memory_origin(dst, src) || same_packet(dst, src));
+}
+
+/*
+ * No equation has the length of the packet, and for each offset that the pointer can have there
+ * are packets for both ways of the jump:
+ *	if (data + 14 > data_end)
+ */
+static bool pkt_jump_shows_nothing(const struct bpf_verifier_state *st,
+				   const struct bpf_reg_state *dst, const struct bpf_reg_state *src)
+{
+	const struct bpf_reg_state *ptr = dst->type == PTR_TO_PACKET_END ? src : dst;
+
+	return (dst->type == PTR_TO_PACKET_END || src->type == PTR_TO_PACKET_END) &&
+	       ptr->type == PTR_TO_PACKET &&
+	       cnum64_umin(ptr->r64) && cnum64_umax(ptr->r64) < MAX_PKT_LEN &&
+	       !bpf_find_xreg_equation(&st->equations, BPF_XREG_PKT_LEN);
 }
 
 /*
@@ -1013,28 +1070,41 @@ void bpf_equations_jump(struct bpf_verifier_env *env, struct bpf_verifier_state
 	const struct bpf_reg_state *src = &st->frame[st->curframe]->regs[insn->src_reg];
 	u8 op = taken ? BPF_OP(insn->code) : bpf_rev_opcode(BPF_OP(insn->code));
 	bool jmp32 = BPF_CLASS(insn->code) == BPF_JMP32;
-	bool src_is_reg = BPF_SRC(insn->code) == BPF_X, is_ptr;
+	bool src_is_reg = BPF_SRC(insn->code) == BPF_X, is_ptr = dst->type != SCALAR_VALUE, tmp;
 	s64 max = jmp32 ? S32_MAX : S64_MAX / 2, min = -max - 1;
 	struct expr a, b, untruncated[2];
 	struct cnum64 lim;
 
-	if (!env->eq_env)
+	if (!env->eq_env || (src_is_reg && pkt_jump_shows_nothing(st, dst, src)))
 		return;
 	refine_from_reg(env, st, insn->dst_reg);
 	if (src_is_reg)
 		refine_from_reg(env, st, insn->src_reg);
-	if (!st->equations.xreg_equation_cnt)
+	/* two packet pointers with known offsets need no equation */
+	if (!st->equations.xreg_equation_cnt &&
+	    !(src_is_reg && dst->type == src->type && same_packet(dst, src) &&
+	      tnum_is_const(dst->var_off) && tnum_is_const(src->var_off)))
 		return;
 	propagate_bounds(env, st, false);
 	if (!src_is_reg || BPF_OP(insn->code) == BPF_JSET || !compares_numbers(st, insn) ||
-	    !bpf_xreg_expr(env, st, bpf_reg_to_xreg(st, insn->dst_reg), &a, &is_ptr) ||
-	    !bpf_xreg_expr(env, st, bpf_reg_to_xreg(st, insn->src_reg), &b, &is_ptr))
+	    !bpf_xreg_expr(env, st, bpf_reg_to_number(st, insn->dst_reg), &a, &tmp) ||
+	    !bpf_xreg_expr(env, st, bpf_reg_to_number(st, insn->src_reg), &b, &tmp))
 		return;
 	if (op == BPF_JEQ || op == BPF_JNE) {
+		/* the length of the packet fits too */
 		jmp32 |= scalars_fit_in_bits(scalar_of(dst), scalar_of(src), 32);
 	} else {
-		/* the difference does not wrap. An object is not in the first page. */
-		if (is_ptr)
+		/*
+		 * The difference does not wrap. An object is not in the first page. A program can
+		 * test a pointer that is far behind the packet:
+		 *	for (p = data; p + 8 <= data_end; p += 8)
+		 * A register minus itself is 0, wherever the pointer is.
+		 */
+		if (dst == src)
+			lim = CNUM64_UNBOUNDED;
+		else if (same_packet(dst, src))
+			lim = cnum64_from_srange(0, MAX_PKT_PTR_OFF);
+		else if (is_ptr)
 			lim = cnum64_from_srange(-SZ_4K, BPF_MAX_VAR_OFF);
 		else if (op != bpf_signed_opcode(op))
 			lim = cnum64_from_srange(0, max * 2 + 1);
@@ -1376,15 +1446,96 @@ void bpf_equations_fill(struct bpf_verifier_env *env, struct bpf_func_state *fra
 	env->eq_env->fill_bits = size * BITS_PER_BYTE;
 }
 
+/* An equation relates the length of the packet to a number that is not a trip index */
+static bool pkt_len_has_number(struct bpf_verifier_env *env)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_xreg_equation *xreg_eq, *len, *trip;
+	const struct bpf_sym_equation *sym_eq;
+
+	len = bpf_find_xreg_equation(&st->equations, BPF_XREG_PKT_LEN);
+	trip = bpf_find_xreg_equation(&st->equations,
+				      bpf_xreg(st->curframe, BPF_XREG_TRIP +
+					       st->frame[st->curframe]->loop_stack_cnt - 1));
+	if (!len)
+		return false;
+	for_each_xreg_equation(env, &st->equations, xreg_eq) {
+		if (xreg_eq->is_ptr || (u32)xreg_eq->xreg >= BPF_XREG_TRIP ||
+		    (trip && xreg_eq->sym == trip->sym))
+			continue;
+		if (xreg_eq->sym == len->sym)
+			return true;
+		for_each_sum(env, &st->equations, sym_eq)
+			if (find_sym_pos(sym_eq, len->sym) < 3 &&
+			    find_sym_pos(sym_eq, xreg_eq->sym) < 3)
+				return true;
+	}
+	return false;
+}
+
+/*
+ * The first unproven insn is in no loop. In another loop it can need what this one shows about
+ * the last bytes:
+ *	for (; p + 4 <= data_end; p += 4) ...; for (; p < data_end; p++) ...
+ */
+static bool unproven_is_outside(struct bpf_verifier_env *env)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_subprog_info *sub;
+	u32 idx = env->precision->first_unproven_insn;
+
+	sub = &env->subprog_info[st->frame[st->curframe]->subprogno];
+	return !env->path_sensitive && idx >= sub[0].start && idx < sub[1].start &&
+	       bpf_loop_at_index(env, idx) < 0;
+}
+
+/*
+ * while (p + 8 <= data_end) p += p[1];
+ * After this trip the end of the packet can be behind @p, so the distance proves no access.
+ * If no insn in the loop needs the length, the next trip does not have to pay for it.
+ */
+static void forget_pkt_len_after_trip(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
+				      const struct loop_stack_entry *e)
+{
+	const struct bpf_equations *eqs = &st->equations;
+	const struct bpf_xreg_equation *xreg_eq, *len;
+	struct expr len_expr, expr, dist;
+	struct equation_pos pos;
+	struct scalar bounds;
+
+	len = bpf_find_xreg_equation(eqs, BPF_XREG_PKT_LEN);
+	if (!len || !e->peeled || st != env->cur_state || !unproven_is_outside(env) ||
+	    pkt_len_has_number(env))
+		return;
+	/* the other equations use a known length as a constant, so the search below would not find it */
+	if (tnum_is_const(eqs->syms[len->sym].var_off))
+		return;
+	len_expr = sym_expr(len->coef, len->sym, len->off);
+	for_each_xreg_equation(env, eqs, xreg_eq) {
+		if (!xreg_eq->is_ptr || xreg_eq == len)
+			continue;
+		expr = sym_expr(xreg_eq->coef, xreg_eq->sym, xreg_eq->off);
+		pos = (struct equation_pos){};
+		if (!bpf_find_next_diff(env, eqs, &len_expr, &expr, &pos, &dist))
+			continue;
+		bpf_eval_expr(env, st, &dist, &bounds);
+		if (cnum64_smin(bounds.r64) >= 0)
+			return;
+	}
+	bpf_equations_forget_xreg(env, st, BPF_XREG_PKT_LEN);
+}
+
 /*
  * The state came back to the header of the loop at @depth.
  * A trip count or may_goto ends the loop long before the trip index gets to 2^63.
  */
 void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_verifier_state *st, u32 depth)
 {
-	struct scalar *trip_index = &st->frame[st->curframe]->loop_stack[depth].trip_index;
+	struct loop_stack_entry *e = &st->frame[st->curframe]->loop_stack[depth];
+	struct scalar *trip_index = &e->trip_index;
 	struct bpf_xreg_equation *xreg_eq;
 
+	forget_pkt_len_after_trip(env, st, e);
 	scalar_add_const(trip_index, 1);
 	trip_index->r64 = cnum64_intersect(trip_index->r64, cnum64_from_urange(0, S64_MAX));
 	scalar_bounds_sync(trip_index);
@@ -1398,6 +1549,15 @@ void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_verifier_s
 	bpf_equations_clean(env, st);
 }
 
+/* A jump that tests a packet pointer guards the accesses, so the control_deps count too */
+static bool pkt_guard_is_needed(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+
+	return bpf_xreg_in_deps(env, st, st->curframe, insn->dst_reg) ||
+	       bpf_xreg_in_deps(env, st, st->curframe, insn->src_reg);
+}
+
 /* Another xreg has the number in @regno, or a number that is made of it */
 static bool reg_has_copy(struct bpf_verifier_env *env, u32 regno)
 {
@@ -1456,13 +1616,18 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
 	const struct bpf_reg_state *dst = &regs[insn->dst_reg], *src = &regs[insn->src_reg];
 	const struct loop_stack_entry *e = bpf_top_loop(st->frame[st->curframe]);
 	u16 operands = BIT(insn->dst_reg) | BIT(insn->src_reg);
+	bool pkt = same_packet(dst, src);
 
 	/* the range of the other operand shows it all */
-	if (tnum_is_const(dst->var_off) || tnum_is_const(src->var_off))
+	if (!pkt && (tnum_is_const(dst->var_off) || tnum_is_const(src->var_off)))
 		return false;
 	/* a distance to a number that is gone shows nothing */
-	if (!(number_is_used(env, insn, insn->dst_reg) &&
-	      number_is_used(env, insn, insn->src_reg)))
+	if (!pkt && !(number_is_used(env, insn, insn->dst_reg) &&
+		      number_is_used(env, insn, insn->src_reg)))
+		return false;
+	/* see forget_pkt_len_after_trip() */
+	if (pkt && e && e->peeled && e->trip && unproven_is_outside(env) &&
+	    !bpf_find_xreg_equation(&st->equations, BPF_XREG_PKT_LEN))
 		return false;
 	/*
 	 * low and high of a binary search: each trip gets both and changes them, so no trip
@@ -1474,13 +1639,14 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
 			   env->insn_aux_data[e->loop->header].live_regs_before)))
 		return false;
 	/* the loop does not write the numbers: all trips go the same way, and no copy needs it */
-	if (e && e->loop->kind == BPF_LOOP_JUMPS &&
+	if (!pkt && e && e->loop->kind == BPF_LOOP_JUMPS &&
 	    !(e->loop->def_regs & operands) &&
 	    !reg_has_copy(env, insn->dst_reg) && !reg_has_copy(env, insn->src_reg))
 		return false;
 	if (env->path_sensitive ||
 	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) ||
-	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg))
+	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg) ||
+	    (pkt && pkt_guard_is_needed(env, insn)))
 		return dst->type != SCALAR_VALUE || !st->frame[st->curframe]->loop_stack_cnt ||
 		       bpf_find_xreg_equation(&st->equations,
 					      bpf_reg_to_xreg(st, insn->dst_reg)) ||
@@ -1490,11 +1656,35 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
 	return false;
 }
 
+/*
+ * A loop tests with == or != if a packet pointer is at the end of the packet. If the pointer can
+ * be before the end and behind it, the test takes one number out of the middle:
+ *	loop { if (p == data_end) break; if (x) p += 4; }
+ */
+static bool tests_middle(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	struct equation_pos pos = {};
+	struct expr a, b, diff;
+	struct scalar bounds;
+	bool is_ptr;
+
+	if (!bpf_xreg_expr(env, st, bpf_reg_to_number(st, insn->dst_reg), &a, &is_ptr) ||
+	    !bpf_xreg_expr(env, st, bpf_reg_to_number(st, insn->src_reg), &b, &is_ptr))
+		return false;
+	if (bpf_find_next_diff(env, &st->equations, &a, &b, &pos, &diff))
+		bpf_eval_expr(env, st, &diff, &bounds);
+	else
+		bpf_eval_diff(env, st, &a, &b, &bounds);
+	return cnum64_smin(bounds.r64) < 0 && cnum64_smax(bounds.r64) > 0;
+}
+
 /*
  * The ranges of two numbers do not show how far they are from each other:
  *	for (i = 0..3; i != n; i++)		for (p = t + 0..3; p != t + n; p++)
  *	if (len > 64 - off) return; read(buf + off, len);
  *	if (off > len) return; read(buf + off, len - off);
+ *	if (p + len > data_end) return; read(p, len);
  * Give the difference a sym. bpf_equations_jump() refines it if it does not wrap.
  * For an iv and its bound the first trip makes the equation. The other trips find it.
  */
@@ -1509,14 +1699,20 @@ static void add_distance_equation(struct bpf_verifier_env *env, const struct bpf
 	bool is_ptr, is_eq = op == BPF_JEQ || op == BPF_JNE;
 	/* the first trip, or a trip that stands for all */
 	bool eq_in_loop = is_eq && e && !(e->peeled && e->trip);
+	bool pkt = same_packet(&cur_regs(env)[insn->dst_reg], &cur_regs(env)[insn->src_reg]);
 
-	if (op == BPF_JSET || !compares_numbers(st, insn))
+	if (op == BPF_JSET || !compares_numbers(st, insn) || (pkt && !env->bypass_spec_v1))
 		return;
-	if (!eq_in_loop && (is_eq || !needs_distance(env, insn)))
+	/* each trip would pay for the length, and no trip learns from it */
+	if (pkt && is_eq && e && tests_middle(env, insn) && !pkt_len_has_number(env)) {
+		bpf_equations_forget_xreg(env, st, BPF_XREG_PKT_LEN);
+		return;
+	}
+	if (!eq_in_loop && ((is_eq && !pkt) || !needs_distance(env, insn)))
 		return;
 	bpf_equations_clean(env, st);
-	if (!assign_sym(env, bpf_reg_to_xreg(st, insn->dst_reg), true, &a, &is_ptr) ||
-	    !assign_sym(env, bpf_reg_to_xreg(st, insn->src_reg), true, &b, &is_ptr) ||
+	if (!assign_sym(env, bpf_reg_to_number(st, insn->dst_reg), true, &a, &is_ptr) ||
+	    !assign_sym(env, bpf_reg_to_number(st, insn->src_reg), true, &b, &is_ptr) ||
 	    bpf_find_next_diff(env, &st->equations, &a, &b, &pos, &diff))
 		return;
 	bpf_eval_diff(env, st, &a, &b, &bounds);
@@ -1554,10 +1750,12 @@ static bool subs_ptrs(struct bpf_verifier_env *env, const struct bpf_insn *insn)
 	dst = &cur_regs(env)[insn->dst_reg];
 	src = &cur_regs(env)[insn->src_reg];
 	if (dst->type == SCALAR_VALUE ||
-	    !ptr_off_is_tracked(env, dst) || !ptr_off_is_tracked(env, src) ||
-	    !bpf_same_memory_origin(dst, src))
+	    (dst->type != PTR_TO_PACKET_END && !ptr_off_is_tracked(env, dst)) ||
+	    (src->type != PTR_TO_PACKET_END && !ptr_off_is_tracked(env, src)) ||
+	    !(bpf_same_memory_origin(dst, src) || same_packet(dst, src)))
 		return false;
-	if (env->path_sensitive ||
+	/* if (data_end - p < 8) */
+	if (env->path_sensitive || (same_packet(dst, src) && pkt_guard_is_needed(env, insn)) ||
 	    (bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) &&
 	     bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg)))
 		return true;
@@ -1596,6 +1794,15 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 			eq_env->operand_expr[1] = make_expr(0, 0, insn->imm);
 			scalar_set_const(&eq_env->operand_bounds[1], insn->imm);
 			eq_env->has_expr[1] = true;
+		} else if (eq_env->subs_ptrs && bpf_reg_to_number(st, r) == BPF_XREG_PKT_LEN) {
+			eq_env->has_expr[i] =
+				assign_sym(env, BPF_XREG_PKT_LEN, true, &eq_env->operand_expr[i],
+					   &eq_env->is_ptr[i]);
+			if (eq_env->has_expr[i])
+				bpf_eval_expr(env, st, &eq_env->operand_expr[i],
+					      &eq_env->operand_bounds[i]);
+			else	/* no memory */
+				scalar_set_unknown(&eq_env->operand_bounds[i]);
 		} else if (r <= BPF_REG_FP && cur_regs(env)[r].type != NOT_INIT) {
 			eq_env->operand_bounds[i] = *scalar_of(&cur_regs(env)[r]);
 			eq_env->has_expr[i] =
@@ -1763,6 +1970,11 @@ static bool expr_low_bits(struct bpf_verifier_env *env, struct scalar *res,
 
 	if (bits == 64)
 		return true;
+	/* a constant: the 32-bit difference of two pointers, or of two equal numbers */
+	if (!expr->coef) {
+		operand = make_expr(0, 0, expr->off & low_bits(bits));
+		return take_expr_if_fits(env, res, expr, operand, bits);
+	}
 	if (!(expr->coef & low_bits(bits)))
 		return false;
 	if (take_expr_if_fits(env, res, expr, *expr, bits))
@@ -2046,6 +2258,9 @@ int bpf_equations_after_insn(struct bpf_verifier_env *env)
 	eval_expr_nosync(env, st, &expr, &bounds);
 	if (!is_ptr)
 		refine_bounds(&st->equations, res, &bounds);
+	/* r1 = data + off; r2 = 64 - off; r1 += r2; Only the range can show the constant. */
+	else if (!expr.coef)
+		refine_ptr(env, st, res, &bounds);
 	bpf_set_xreg_equation(env, &st->equations, dst, &expr, is_ptr);
 out:
 	return env->no_mem ? -ENOMEM : 0;
@@ -2106,7 +2321,9 @@ static bool substitute_sym(struct bpf_verifier_env *env, struct bpf_equations *e
 	if (over_limit(env))
 		return false;
 	for_each_xreg_equation(env, eqs, xreg_eq) {
-		if (xreg_eq->sym != sym)
+		/* no register has the length of the packet, so it keeps its sym */
+		if (xreg_eq->sym != sym ||
+		    (!expr->coef && xreg_eq->xreg == BPF_XREG_PKT_LEN))
 			continue;
 		xreg_eq->off += xreg_eq->coef * expr->off;
 		xreg_eq->coef *= expr->coef;
@@ -2280,7 +2497,11 @@ static void forget_useless_equations(struct bpf_verifier_env *env, struct bpf_ve
 	forget_sym_equations(env, eqs, S32_MIN);
 	next = eqs->xreg_equations;
 	for_each_xreg_equation(env, eqs, xreg_eq) {
-		if (xreg_eq->coef && !sym_has_one_use(scratch, xreg_eq->sym))
+		/* the bounds of the packet length are only here, a register has its own */
+		if (xreg_eq->coef && (!sym_has_one_use(scratch, xreg_eq->sym) ||
+				      (xreg_eq->xreg == BPF_XREG_PKT_LEN &&
+				       (cnum64_smin(eqs->syms[xreg_eq->sym].r64) > 0 ||
+					cnum64_smax(eqs->syms[xreg_eq->sym].r64) < MAX_PKT_LEN))))
 			*next++ = *xreg_eq;
 		else if (xreg_eq->coef)
 			scratch[xreg_eq->sym].use_cnt = 0;
@@ -2654,6 +2875,23 @@ static void join_trip_index(struct bpf_verifier_env *env, struct bpf_verifier_st
 	}
 }
 
+/* Both states know the length of the packet, and it is the same. No register keeps it. */
+static void join_known_pkt_len(struct bpf_verifier_env *env, const struct bpf_verifier_state *dst,
+			       const struct bpf_verifier_state *src, struct bpf_equations *join)
+{
+	struct expr a, b;
+	struct scalar len;
+	bool is_ptr;
+
+	if (!bpf_find_xreg_equation(&dst->equations, BPF_XREG_PKT_LEN) ||
+	    !bpf_xreg_expr(env, dst, BPF_XREG_PKT_LEN, &a, &is_ptr) || a.coef ||
+	    !bpf_xreg_expr(env, src, BPF_XREG_PKT_LEN, &b, &is_ptr) || !expr_equal(&a, &b))
+		return;
+	scalar_set_const(&len, a.off);
+	a = make_expr(1, bpf_new_sym(env, join, &len), 0);
+	bpf_set_xreg_equation(env, join, BPF_XREG_PKT_LEN, &a, false);
+}
+
 /*
  * Make the equations of @dst hold for @src too. Call it before the xregs are joined.
  * @leftover_loop: the states are at its header. @widen: @src came around it.
@@ -2673,6 +2911,7 @@ void bpf_equations_pre_join(struct bpf_verifier_env *env, struct bpf_verifier_st
 		if (enters && dst->equations.needs_refine)
 			bpf_equations_refine_all(env, dst);
 		bpf_guess_equations(env, dst, src, leftover_loop, widen);
+		join_known_pkt_len(env, dst, src, eqs);
 		normalize_equations(env, &env->eq_env->join_state);
 		while (!check_equations(env, eqs, dst, eqs) || !check_equations(env, eqs, src, eqs))
 			normalize_equations(env, &env->eq_env->join_state);
@@ -2734,6 +2973,11 @@ void bpf_equations_print(struct bpf_verifier_env *env, const struct bpf_verifier
 	     xreg_eq < eqs->xreg_equations + eqs->xreg_equation_cnt;
 	     xreg_eq++) {
 		xregno = xreg_eq->xreg;
+		if (xreg_eq->xreg == BPF_XREG_PKT_LEN) {
+			bpf_log(log, " pkt_len=%lld*sym%u%+lld", xreg_eq->coef, xreg_eq->sym,
+				xreg_eq->off);
+			continue;
+		}
 		bpf_log(log,
 			xregno < MAX_BPF_REG ? " %llu:r%d" : xregno < BPF_XREG_TRIP ? " %llu:fp%d" :
 			" %llu:trip%d", xreg_eq->xreg >> 32, xregno < MAX_BPF_REG ? xregno :
diff --git a/kernel/bpf/equation.h b/kernel/bpf/equation.h
index ca32560b6d..3d35f3bd4d 100644
--- a/kernel/bpf/equation.h
+++ b/kernel/bpf/equation.h
@@ -101,6 +101,7 @@ struct bpf_equation_env {
 	/* the operand of a jump and its bounds, see refine_from_reg() */
 	struct expr jump_expr;
 	struct scalar jump_bounds;
+	struct scalar pkt_len;	/* see bpf_find_var_bounds() */
 	struct sum_form forms[MAX_REWRITES + 1];	/* each is made of the one before it */
 	/* equation_join.c */
 	struct bpf_verifier_state join_state;	/* it has equations and no frames */
diff --git a/kernel/bpf/equation_join.c b/kernel/bpf/equation_join.c
index 65c4d4b29c..69800563e5 100644
--- a/kernel/bpf/equation_join.c
+++ b/kernel/bpf/equation_join.c
@@ -508,6 +508,34 @@ u64 bpf_guess_trip_threshold(struct bpf_verifier_env *env, const struct bpf_veri
 	return value;
 }
 
+/*
+ * The first trip has constants: p = data + 62, and the packet has 64 bytes or more. It has no
+ * equation for p + 2 <= data_end, and once a trip widens the ranges, they do not show it.
+ */
+static void join_pkt_dists(struct equation_join *j)
+{
+	const struct bpf_xreg_equation *xreg_eq = bpf_find_xreg_equation(j->eqs, BPF_XREG_PKT_LEN);
+	const struct bpf_reg_state *reg;
+	struct scalar *s;
+	struct expr len;
+	bool is_ptr;
+	u32 i;
+
+	if (!xreg_eq)
+		return;
+	len = sym_expr(xreg_eq->coef, xreg_eq->sym, 0);
+	/* join_diff() can move the tables */
+	for (i = 0; i < j->eqs->xreg_equation_cnt; i++) {
+		xreg_eq = &j->eqs->xreg_equations[i];
+		s = bpf_find_var_bounds(j->env, j->st[0], xreg_eq->xreg, &is_ptr);
+		if (!s || !is_ptr)
+			continue;
+		reg = container_of(&s->var_off, struct bpf_reg_state, var_off);
+		if (reg->type == PTR_TO_PACKET)
+			join_diff(j, sym_expr(xreg_eq->coef, xreg_eq->sym, 0), len, true);
+	}
+}
+
 /*
  * Guess the equations that hold for @dst and @src, see bpf_equations_pre_join().
  * The first join shows what a trip moves. The next walk finds the thresholds.
@@ -554,6 +582,8 @@ void bpf_guess_equations(struct bpf_verifier_env *env, const struct bpf_verifier
 		join_keep_diffs(&j, i, sym_cnt);
 		join_sym_equations(&j, i);
 	}
+	if (!both_inputs)
+		join_pkt_dists(&j);
 	/* the equations made phis too: i, and i before it was truncated to 32 bits */
 	if (leftover_loop)
 		join_keep_diffs(&j, 0, 0);
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8d455bca89..37c0074817 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11506,6 +11506,7 @@ static void clear_all_pkt_pointers(struct bpf_verifier_env *env)
 			mark_reg_invalid(env, reg);
 		}
 	}));
+	bpf_equations_forget_xreg(env, env->cur_state, BPF_XREG_PKT_LEN);
 	if (env->cur_state->instance_id)
 		env->cur_state->changed_pkt_data = true;
 }
diff --git a/tools/testing/selftests/bpf/verifier/calls.c b/tools/testing/selftests/bpf/verifier/calls.c
index d1bf9922a3..6d7534d313 100644
--- a/tools/testing/selftests/bpf/verifier/calls.c
+++ b/tools/testing/selftests/bpf/verifier/calls.c
@@ -2434,6 +2434,7 @@
 	BPF_STX_MEM(BPF_DW, BPF_REG_4, BPF_REG_2, 0),
 	BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 1, 0, 3),
 	BPF_LDX_MEM(BPF_DW, BPF_REG_4, BPF_REG_10, -8),
+	/* not checked in the callee, but the packet has 8 bytes */
 	BPF_LDX_MEM(BPF_W, BPF_REG_0, BPF_REG_4, 0),
 	BPF_EXIT_INSN(),
 
@@ -2456,8 +2457,7 @@
 	BPF_EXIT_INSN(),
 	},
 	.prog_type = BPF_PROG_TYPE_SCHED_CLS,
-	.errstr = "invalid access to packet",
-	.result = REJECT,
+	.result = ACCEPT,
 	.flags = F_NEEDS_EFFICIENT_UNALIGNED_ACCESS,
 },
 {
