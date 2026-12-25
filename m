Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204229;
	b=Oi580KIP1SFJEzaLpYUukx+GLYu1xgx/1S1jgzZ9eUXBmHEqTs0RWO5ufSDtv5U6s5zS
	 GNsLKrm9mjzIbQS8WsQ9U1QOxT9AdNl7t5OB6fxxP3eShBO/g/3qx1Qh5Gm3yXGBUTyDA
	 3WLxrBuaVgScit1LLazRMj4Qifp5hu9msClfOsOGOSoZ6cQrpSwBwrES/dX4UcwsbgHbo
	 fpr8yuP6Je1OEVHu0zhAb+q4w0YNsUByZoktuLhmBz5rncZZ+zPTJKlh9ChVrq4wnqveJ
	 oLmztqK/EBjo7Xbgrz7EF0IwOjxXLENA5NmS0KVew6sASaZfxI1LjTjE9oljIYuEKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/H3x8L9jr0LZpwHTj+8mOhC+3Xg3Cwu7e5Td0R9lQlU=;
	b=vdMYO7I5RKFVTZkAbdT/6EcZigtNdyfL0Wr/MNW+xZ67cax+uJubYVYSaK0TfbjFkK/r
	 L8/vSxMI95OOahYx2x38WiRbKklE5COqPGY9zURmTgEdRds6cbX6efIaQapeKzXup990Z
	 Gi7dWg6qbGG/RYEMt0TmFvhLWJH+Gw50Kn8oxxNAPDFjsFPGhhdE4PIP8cBKoiGbZo70o
	 tWvSKmeg9snbI7yOV1QkfjWm0YmJk+fAaY/kPKthaXNN/dVXp7jb00z5xN7Nt1ca5HrTJ
	 17X0V5GhVvhvTIM6IrQFnDWDpoqSpmheI71IJEeRdkPHrm9cjzr7zSZZCuvoPMGibyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=XHtHogK9;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322B9606A33E
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322B9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=XHtHogK9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so830636f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204227; x=1798809027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/H3x8L9jr0LZpwHTj+8mOhC+3Xg3Cwu7e5Td0R9lQlU=;
        b=XHtHogK9xlSgDIiDsxEf2NzlwJIoWd8WODBYjCWJYGPrI2jPbfHXGbF+PK6IUZmvMR
         FfvbFHEyViHgz7BlkpVSQ9aFjPnvhYaX1SLgF9lKfdelKiwqniU9cBhJUSvp8JzfPBHe
         Aojj7ZngXB7A21k5CSSFTdOpS07P74uxmQTA1sR4eciSG09qCUzHAaj2Br3T4kl4BLcQ
         SeGD6hJHRDVoStaNF0pf6xAY51Y7/2F5Jaf8dk1RDSKrB9NxAhfUbdmRfbHhmFENY6vr
         h6KCBzS+DfdfZlWa0qtadJbXY2B2Jds+aw8lcH36eOe0VLnTMzwqErVJryXIzSpuFBZU
         plMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204227; x=1798809027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/H3x8L9jr0LZpwHTj+8mOhC+3Xg3Cwu7e5Td0R9lQlU=;
        b=MC1fevw6kNL3mQMvR4DDR0hg3uhtHZJ+5K4WgSSyxFOHHbCz34TcmXEeIHDy8uuZ+m
         ovUxFSBAlYE88rPyzokjORL11ubQY2OX+d7A0Y1MGlaPOn2YCEBdspGjFZeyz0j+n+cU
         4HKTbjrnK+KSTcpXdjZuNab/mQ0gd/7qaiUTSal5gIGZa0nBl6X+rRoOYU6s7COYkihr
         3xLH51ReeQR7yt1D5VBKIQlJOgYQindBmU0gwyO4ojY2mDlIq/sZ+RjDrss8TPdMv5lD
         eBCfQpKVMhLtLlgWBNljFcO634xcciyaBeWlQJoqpfHVHY0IWVhH6ub5BCNA2twfRAlq
         CPdw==
X-Gm-Message-State: AB4q+uG/g+PDAfUGPYLjnHyiJmnqf5CrPudjCovgN9GPWU3NKgE+KARj
	qFUxkJI4XzcISgkxhmaxVx08+/OZQ7yWKYkj9fOKeMPY1nkOElwKChFwHyQMFGZ2IxXTZcu3Y7r
	5G3Oa9oOv9O4=
X-Gm-Gg: AZFdTZeS0GVBQSsXy6wW6tLBsB1Xc6UCNKMbGoVYbmGjqmlTFOduKEQZpJtaFtob3aA
	VtI17eg+2tYl6AfaemByiFNlE/hfLl4jA9YMYxiyNXz8BANfTpH9j5h5VBEEcmysiU6I1C8a3Ke
	TxB3YhusF0vviVVTI9+FloAUv6apRh/SQ4wJK5yXJybbEzURxLcMBknHsHOwbGSEPDv89hcLKEQ
	2I6Iw4X7PUrnISBZzzgUefpInditYYCqAbGBvWDNX+d3CN0CU8Ab7uQ9v4T35qm4LlkWn0UjvFt
	pPfDFcHYz/aMN2o1FBagXiNCi+uBf/WkfQYNWVddpZJTPYnzzfMvl5IEYIg9Pr9AScEDN/di2C4
	yHbNtwyGgH4Tx1xl8WyQPdM7BpOkQTKE+UlxfUijOxJ+aLejPaWgefEqVMYfXP7aQNpyEAOS/ix
	y+oWHLo6vePb89OORjwqFEjjDQkxyFED2iYD5BANBUov+54xMFTumfw+seQPm20/KuY8YnJrWTm
	chRNNHRYsUOVMTazbJBAD2XrO4C0ylnwFLpRx4j0J0Va/t1i6acUO4gqyh6TXNG+L1mrQ3UYK4R
	f17oz1k91gvIU550Q1SQePpN7Pd4DAMBv+nfTzcRz5rVwg0wMbIKZbG1kbRnMps98oHeLTL2+96
	5h3pgNpOlqiwKKzmkieaBordsbfD1GJnHQ95liHKz9nlEavTaF/ugX0lfnoA7E8ZLkXAu+hGXiD
	mviq6d/RwyxuZ83/IXw4HtWL/nY3WpEzq2mM2dZ4/QWloez1AoarWGAU01gV4379vC
X-Received: by 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr5906030f8f.16.1798204227457;
        Fri, 25 Dec 2026 05:10:27 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:27 -0800 (PST)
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next 13/15] bpf: Bound the pointers of a loop that only data_end stops
Date: Fri, 25 Dec 2026 14:09:47 +0100
Message-ID: <20261225130949.55536-14-sebastian@sebastiandrazsky.com>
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

Three bounds are missing for such loops: one for a pointer that gets a step
behind the packet, one that comes from the jump itself, and a trip count.
And the states of a loop with a branch on the data do not meet.

Today this loop is refused after 717113 insns:

  bpf_for(i, 0, 8000) {
	if (p + 8 > data_end) break;
	sum += *(u64 *)p;
	p += 8;
  }

clang keeps p + 8 in the register:

	r9 = data + 8
  loop:
	if r9 > data_end goto out
	r1 = *(u64 *)(r9 - 8)
	r9 += 8

So at the loop header r9 can be 8 bytes behind the packet. A join widens a
pointer to MAX_PKT_LEN and gives up above that, because the length does not
bound r9 there. The verifier then walks the loop trip by trip.

Add a second threshold, MAX_PACKET_OFF below the largest offset that a jump
can compare (MAX_PKT_PTR_OFF). After a step of up to MAX_PACKET_OFF bytes
the jump against data_end still counts, and it says that r9 is not above
the length. So the next join finds nothing new. The loop needs 321 insns.
On LoongArch no such offset is compared, and there is no second threshold.

A loop can also test one register and load with another that is a trip
behind. clang makes this when it puts the test at the end:

  loop:
	r4 = r1
	r0 = *(u32 *)(r3 + 0)
	r1 += 4
	r3 = r4
	if r1 <= data_end goto loop

An access lowers the range of its pointer, but there is none with r1, so
its range grows without an end. The jump knows a limit: a pointer that is
at or before data_end has an offset of at most MAX_PKT_LEN. Use it. This
loop is refused after 387626 insns today and after 3.8 million with the
patch before this one. Now it needs 84.

The register in the jump can be a sum that is made for it:

  for (;;) {
	q = p;
	p += 4;
	if (p + 4 > data_end) break;
	sum += *(u32 *)q;
  }

The equations have p + 4 and p as the same sym, so p gets the limit too.
The sym is a trip count without a limit here, and 4 * sym can wrap. For
numbers refine_from_reg() already takes the bound from the register in that
case. Let it do that for packet pointers.

For most loops the threshold or the limit from the jump is enough. Some
need both. The selftest test_another_pointer tests one register and loads
with another, and no equation relates the two. It needs 158 insns. If one
of the two is missing it is refused after about 2.8 million.

A loop that loads with the pointer it tests, and has it at or before
data_end at the header, needs neither of them. This one can be compiled
that way:

  for (p = data; p + 8 <= data_end; p += 8)
	sum += *(u64 *)p;

It loads since the patch before this one, but it gets may_goto, because its
step is above 2 bytes and nothing else limits the trips.

The verifier has p = 8 * k with the trip index k, and p is at most
MAX_PKT_LEN. This gives k no limit, because 8 * k can wrap. Only steps of 1
and 2 bytes have a trip count, k is below 2^63.

A trip over the packet takes at least one byte. So if no jump gives k a
threshold, and the state has an equation for the length, take MAX_PKT_LEN.
It is a guess like the other thresholds: the join drops it if a later trip
does not fit. With it 8 * k does not wrap, the jump lowers k, and this loop
has the trip count 67108863.

The same holds if a trip calls a helper that can move the packet and then
reads data and data_end again. Without this threshold the verifier walks
such a loop trip by trip. One needs 314 insns with it and 4407810 without
it. Today it is refused after 566444.

Then the loop needs no may_goto, and an offloaded program can have it. The
insns of the loop above stay the same. The threshold does not say in which
trip the loop ends, so it does not go to exit_trip, and the verifier does
not peel more trips.

A loop can have a branch on the data in each trip, such as a CRC:

  do {
	crc ^= *p++;
	for (k = 0; k < 8; k++)
		crc = (crc >> 1) ^ (crc & 1 ? 0xedb88320 : 0);
  } while (p < data_end);

The other side of a branch is checked when the header state has settled.
That one lost the checked bytes of p when it was widened, and the length
proves the access. A state of the first trips still has some.
bpf_hash_live_types() keeps the two apart. So this state does not meet the
header state that subsumes it and goes on trip by trip, until the rule is
over its budget. With p = data before the loop this needs 107549 insns. If
the loop ends with "p + 1 <= data_end", as in the selftest crc32, it is
refused after 614761 insns.

Before such a state becomes one more state of the header, look for a state
without checked bytes that subsumes it. Then the two loops need 3677 and
3491 insns. The hash keeps the checked bytes: without them these states
would be joined, and the join has no checked bytes. So this only prunes, it
adds no join. A few loops need more insns, because a later state no longer
finds this one to join with: one goes from 3712 to 4256, a generated one
from 368763 to 1192810. Two of 3408 generated loops get a may_goto that
they did not need, so they cannot be offloaded. Today both are refused.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |  2 +-
 kernel/bpf/equation.c        | 43 +++++++++++++++++++++++++++++++++++-
 kernel/bpf/flow.c            | 34 +++++++++++++++++++++++++++-
 kernel/bpf/join.c            |  4 ++++
 kernel/bpf/precision.c       |  7 +++---
 5 files changed, 84 insertions(+), 6 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f904339e62..d56cac6ec3 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -2377,7 +2377,7 @@ bool bpf_must_keep_apart(struct bpf_verifier_env *env, const struct bpf_verifier
 bool bpf_values_grew_in_deps(struct bpf_verifier_env *env, const struct bpf_verifier_state *old,
 			     const struct bpf_verifier_state *new);
 u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
-			u64 hash);
+			u64 hash, bool pkt_bytes);
 bool bpf_live_types_go_over(struct bpf_verifier_env *env, u64 apart_cost);
 u64 bpf_hash_apart_xregs(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			 u64 hash, bool consts);
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 19dfb4b3d5..d384401bac 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -903,7 +903,8 @@ static void refine_from_reg(struct bpf_verifier_env *env, struct bpf_verifier_st
 	if (!xreg_eq)
 		return;
 	refine_sym_from_xreg(env, st, xreg_eq);
-	if (is_plus_minus_one(xreg_eq->coef) || xreg_eq->is_ptr ||
+	if (is_plus_minus_one(xreg_eq->coef) ||
+	    (xreg_eq->is_ptr && !type_is_pkt_pointer(reg->type)) ||
 	    !equation_xreg_bounds(env, st, xreg_eq))
 		return;
 	/* the sym cannot show it if the product wraps */
@@ -1029,6 +1030,34 @@ static bool same_packet(const struct bpf_reg_state *a, const struct bpf_reg_stat
 	       (a->type == PTR_TO_PACKET_END && b->type == PTR_TO_PACKET);
 }
 
+/*
+ * A pointer that is at or before data_end is in the packet. A loop can test one pointer and
+ * load with another, then no access lowers the range of the first:
+ *	for (q = p, p += 4; p <= data_end; q = p, p += 4) *(u32 *)q
+ * If it tests p + 4 instead, p gets its limit from there.
+ */
+static void refine_ptr_by_pkt_end(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
+				  const struct bpf_insn *insn, u8 op)
+{
+	struct bpf_reg_state *regs = st->frame[st->curframe]->regs;
+	struct bpf_reg_state *dst = &regs[insn->dst_reg], *src = &regs[insn->src_reg];
+	struct scalar bounds;
+	u32 regno = insn->dst_reg;
+
+	if (dst->type == PTR_TO_PACKET_END) {
+		swap(dst, src);
+		regno = insn->src_reg;
+		op = bpf_flip_opcode(op);
+	}
+	if (src->type != PTR_TO_PACKET_END || (op != BPF_JEQ && op != BPF_JSLT && op != BPF_JSLE))
+		return;
+	scalar_set_unknown(&bounds);
+	bounds.r64 = cnum64_from_srange(S64_MIN, MAX_PKT_LEN);
+	scalar_bounds_sync(&bounds);
+	if (refine_ptr(env, st, scalar_of(dst), &bounds))
+		bpf_equations_refine_by_reg(env, st, regno);
+}
+
 /* The jump compares two numbers, or the offsets of two pointers into one object */
 static bool compares_numbers(const struct bpf_verifier_state *st, const struct bpf_insn *insn)
 {
@@ -1116,6 +1145,8 @@ void bpf_equations_jump(struct bpf_verifier_env *env, struct bpf_verifier_state
 		jmp32 = false;
 	}
 	refine_diff(env, st, &a, &b, op, jmp32);
+	if (same_packet(dst, src))
+		refine_ptr_by_pkt_end(env, st, insn, op);
 	if (op == BPF_JNE && !jmp32) {
 		refine_carry(env, st, a, b, src);
 		refine_carry(env, st, b, a, dst);
@@ -2889,8 +2920,18 @@ static void join_trip_index(struct bpf_verifier_env *env, struct bpf_verifier_st
 			if (!threshold || threshold < cnum64_umax(e->trip_index.r64))
 				continue;
 			e->trip_widened = true;
+			/*
+			 * If no jump limits the trip index k, the loop can still be one over the
+			 * packet:
+			 *	for (p = data; p + 8 <= data_end; p += 8)
+			 * A trip takes at least one byte, so the threshold of k is MAX_PKT_LEN.
+			 * With it 8 * k does not wrap, and the jump lowers k.
+			 */
 			if (threshold != S64_MAX)
 				e->loop->exit_trip = max(e->loop->exit_trip, threshold + 1);
+			else if (cnum64_umax(e->trip_index.r64) <= MAX_PKT_LEN &&
+				 bpf_find_xreg_equation(&dst->equations, BPF_XREG_PKT_LEN))
+				threshold = MAX_PKT_LEN;
 			scalar_set_unknown(&old);
 			old.r64 = cnum64_from_urange(cnum64_umin(e->trip_index.r64), threshold);
 			scalar_bounds_sync(&old);
diff --git a/kernel/bpf/flow.c b/kernel/bpf/flow.c
index 4ccd538680..687aa1757f 100644
--- a/kernel/bpf/flow.c
+++ b/kernel/bpf/flow.c
@@ -29,6 +29,7 @@
 #include <linux/slab.h>
 
 #include "diagnostics.h"
+#include "equation.h"
 
 #define verbose(env, fmt, args...) bpf_verifier_log_write(env, fmt, ##args)
 
@@ -60,6 +61,7 @@ struct flow_state {
 	bool returned;			/* FLOW_FUNC_EXIT: the calls have a part of it */
 	bool late_exit_reaches;		/* a late exit state can get to it */
 	bool from_apart;		/* it comes from a state that was not alone */
+	bool no_pkt_bytes;		/* not in @hash, see flow_prune_with_pkt_len() */
 	/* it is kept until the states leave this loop, see flow_loop_is_left() */
 	u8 kept_frameno, kept_depth;
 	/* the order of pending states, see flow_set_pending() */
@@ -895,7 +897,7 @@ static struct flow_state *flow_find(struct bpf_verifier_env *env, struct flow_st
 				    s->kind == FLOW_PEELED);
 	/* the arguments are joined, else calls do not share an instance */
 	if (s->kind != FLOW_FUNC_ENTRY && s->kind != FLOW_JOINED_CALLS)
-		hash = bpf_hash_live_types(env, &s->st, hash);
+		hash = bpf_hash_live_types(env, &s->st, hash, !s->no_pkt_bytes);
 	if (s->kind == FLOW_FUNC_ENTRY && (!e || e->peeled))
 		hash = bpf_hash_args(env, &s->st, hash);
 	if (s->kind == FLOW_AT ? !aux->loop && !aux->callback_loop :
@@ -1191,6 +1193,32 @@ static bool flow_is_stale(const struct flow_state *t, const struct flow_state *s
 	return false;
 }
 
+/*
+ * @s came around a loop and is about to become one more state of the header. The header state
+ * that has settled can subsume it, and they do not meet: that one lost the checked bytes of a
+ * packet pointer when it was widened, @s has some, see bpf_hash_live_types(). The length of the
+ * packet proves the accesses instead. Without this, @s goes on trip by trip.
+ */
+static bool flow_prune_with_pkt_len(struct bpf_verifier_env *env, struct flow_state *s)
+{
+	struct flow_state *t, *tn;
+
+	if (!bpf_find_xreg_equation(&s->st.equations, BPF_XREG_PKT_LEN))
+		return false;
+	s->no_pkt_bytes = true;
+	flow_for_each_near(env, s, t, tn) {
+		if (!flow_same_join_key(env, t, s) || !bpf_state_subsumes(env, &t->st, &s->st))
+			continue;
+		if (env->log.level & BPF_LOG_LEVEL2)
+			verbose(env, "from %d to %d: pruned\n", s->prev_insn_idx, s->st.insn_idx);
+		flow_check_trip_counts(env, t, s);
+		return true;
+	}
+	s->no_pkt_bytes = false;
+	flow_find(env, s);
+	return false;
+}
+
 /*
  * All states arrive here. @s is
  * - pruned, if a state subsumes it,
@@ -1267,6 +1295,10 @@ static int flow_prune_or_join(struct bpf_verifier_env *env, struct flow_state *s
 		goto again;
 	}
 
+	if (loop && !enters && !flow_loop_entry(&s->st, loop)->peeled &&
+	    flow_prune_with_pkt_len(env, s))
+		goto free;
+
 	/*
 	 * The state is printed when its turn comes. That says enough about a state that
 	 * is new, and about a state that goes on to the next insn.
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index 8c388cd556..6c4b66682b 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -58,6 +58,10 @@ static void join_range(struct join *j, struct bpf_reg_state *dst, const struct b
 		if (dst->type != SCALAR_VALUE) {
 			if (reg_smax(dst) < BPF_MAX_VAR_OFF)
 				max_threshold = BPF_MAX_VAR_OFF - 1;
+			/* data_end stops a loop when the pointer is a step behind it, not before */
+			else if (type_is_pkt_pointer(dst->type) &&
+				 reg_smax(dst) <= MAX_PKT_PTR_OFF - MAX_PACKET_OFF)
+				max_threshold = MAX_PKT_PTR_OFF - MAX_PACKET_OFF;
 			if (reg_smin(dst) > -BPF_MAX_VAR_OFF)
 				min_threshold = -BPF_MAX_VAR_OFF + 1;
 		}
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index afd04c7741..40cfadbeae 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -159,9 +159,10 @@ static u64 hash_type(const struct bpf_reg_state *reg, u64 hash)
  *
  * N such xregs can give 1 << N states. If a pass is over the budget, it joins from there on,
  * and so do the next passes. Then an error selects the xregs, see add_deps().
+ * @pkt_bytes: with the checked bytes, see flow_prune_with_pkt_len()
  */
 u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
-			u64 hash)
+			u64 hash, bool pkt_bytes)
 {
 	struct bpf_precision *prec = env->precision;
 	const struct bpf_insn_aux_data *aux;
@@ -194,8 +195,8 @@ u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_
 				continue;
 			}
 			hash = hash_type(reg, hash);
-			if (type_is_pkt_pointer(reg->type) && pkt_has_bytes_left(reg) &&
-			    pkt_bytes_left(reg) > 0)
+			if (pkt_bytes && type_is_pkt_pointer(reg->type) &&
+			    pkt_has_bytes_left(reg) && pkt_bytes_left(reg) > 0)
 				hash = ~hash;
 		}
 	}
