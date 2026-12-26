Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291321;
	b=mImabDGoz9VBiAuzSutmZmFErcgUPyzH5qi62VKVGWJ52d8dFB8+gviBS3BeEoa0GAFw
	 X/Er3k9QOszNtGCz+lCO/KhENAP3XyUgItxJvxBIbKkBq08mnMTVFxVn4UvWFgI3OmSDG
	 hlcBLX/ku4QfbA+sMxHMFXfHwaYsdA6AUrAhJGchyvIVqChBWGMYVjCKuMPFggZ7aQpRN
	 aY2572FDLj83AqyVaAGsOutiW4u6X0JH+fdnBH4VEreDNzvzN2AW4UT2KKv0+7WKFu25s
	 bEREoRk+VBeVEnh3hvTGVZXbsnr+tHCiPzXGcRf5EHA17iZ5ADKgwB+nt7SR/6s5+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b04zjz4dG6/8SacEGO7sXiwOciGSNvoyfcIm7omYcHA=;
	b=RcbrGLNs+iF+a0wWlRQnbUisje0Bd/iaFee5E/sU2Oe1V8G4MmJieOyyZd2Uk+OilF5p
	 HVbp/InOQXai9qsj0uLx0mZ96n0jK0+ewxIKjYhIgpCaFa5Err81HDOvk8B0Z4INC7E+H
	 b8fear+68SQgpeVXxxa/azxhPJvoPZg+pkXmIu12mYKQgzuZiYhBxBJjx+4aKSkWfrix/
	 z15aefTWJcRIBIMN+Mhpc+LpNedKEqhz/cCC/9VExW41Fal7FlnoMJG9klLDsUPei6AmM
	 z49OnC0Bi2MXPLVbGl6LrtOSltVUWOmTPO5bpfg2wg/xkGyd0j7ilzBZTPevtTv7H9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Q2AbijLA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989BB606A320
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Q2AbijLA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2600695f8f.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291319; x=1798896119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b04zjz4dG6/8SacEGO7sXiwOciGSNvoyfcIm7omYcHA=;
        b=Q2AbijLAnVgNapAigAISAHhgyy3wkGl79jUJXZDB4IBH3NeISMSOWIEy4CEG062QUT
         bHC51p+QFNEWi12a/jQoRi58R3aaQ8VI6R6XNF40e3XdfSUfkX6m6shtjYGRJvyIJgPW
         pL8S7vQiDPDH8fHsVQkfiIgMmDTNIdF6TULxbF/eSjLMvTHDuKjMY3CM2H+/6mkCGTXg
         R4rVLgyHOhRrz2ji86xe3C+UssL47FzkrAffTesPTWHDsXsCtYF5YOPEgF1credb9vQA
         6WOSj/C4T+UNjQdL1+fF7KxD4TOS9cR1veaobvnBONHEm2ib4J5qBOMpc8CzhvXgZRd4
         lwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291319; x=1798896119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b04zjz4dG6/8SacEGO7sXiwOciGSNvoyfcIm7omYcHA=;
        b=0mJSW1NRe9hMnbhhwix26I8hB+rCCyikbKJ80FunFtxR/wyGp5g3afwjaPg7J2BCDF
         CzITJdAGTvn13evVAnR1YOd/qbf0DngKy3wxH6Ume+/S/xhd3Kiokecelm1o5yR3sNDM
         tE0QxjKWdQ5wVTxim5lxThTIa2YCsKWjnRj0fdWnAkXLWjhypLXTPyvTdeBtejE5yxDX
         b31q6FQ8IV0NhyjvKMjbc9w2yO3AEvU9iWoLWoE2edtOG7Ov0PsqjjAL1Oxi5kf03lrV
         s/zpNLUtyKqIoio6stzyCHmLcxOQwaA5E5Sd9OFYbdYgeDTZou4t12bW/b7v9bVixMjr
         2hUQ==
X-Gm-Message-State: AB4q+uGYuFja9iBX5ZiKTYqC2FRlVixXfLqsxSbz5/HAB+/v8m2NFSId
	sraF2AB1mSOq3W4E+i8mVADCIgSDDK/eHo45+w58QzPDE57qCODBtAQa5nnH9aYMdOg/T3cgWZ3
	iVsCCe9XKa1M=
X-Gm-Gg: AZFdTZfB8SzeRDFPSOIE48RtXW+tEhxFVDRhU9qE05A0HmzkB9aTJHHLaoTFFmiDvZJ
	rc+58pYj5xwZpprBGcpNSOiu1xfydgAmWSo3UyC+eZLAFY7SAjeA/GiTZoJbilMbLTFU3LFRH1H
	B2I05UQOxHCt3TQixtsWkUPp2a29vOMjeoJoW+0MNiNKNg3gYHLZoX29AlijBj4dOWaq/Gz6cJ9
	tu5M7JTGP4PwCBCatL6j9aRngELweyQM13L4/MTQJm64VciBWxti6AhWuvEpAVygkHgdlq3hyni
	NRiONkQzN6GMvPkZHtfS4UGi6kQCcD2XtHtelDW7dxT3yNb+HYXNTNkWWzl3tVEedw59OemEs2G
	AlqxSpa9VyB+J4QcqfAkPej7WBwCquCkZkhL4CwOtBcYE9kiu31vw4fTzzlWHVhrZdd0GrG7VLs
	9BDeturCZR7XONH6DIAMofet+XCN03d2SzqDi5Wk+hiDoqjr3lmwt5Oph3r7kLtrHIczarPo7h6
	/odIx0SQ9/CTI5Y8O0hDysTHk9HzbHCqkeGsfBzhsMhsh1HFQv0AdALBTxuBNAQ53JKshIO8/rO
	U+X+UyVP8Il7asiRWaJYt8z1aElQoWTlfk6PE61Cht7H1FMr5+38/Q2LBEEF4IyKsj8x4j5jt7U
	hvILn7BE6hZlVOnPid+q00t1bkiWJPSE8mIJQdPQgWIaimQVYs6chNS7bEghR/me83aJ1wFkge0
	DmkXSpqb26PvR8gZe9mJ6OvzuvxG1v1EGchWz94TCTFQagbB3NpkNOJVrAij8qCmdQKsOPESPFu
	BwsiNQgIRxaV22m0yCpoGZXM6cSrDjIVc1+moczRh6aCfGc
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr224880725e9.3.1798291318447;
        Sat, 26 Dec 2026 05:21:58 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:57 -0800 (PST)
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
Subject: [PATCH bpf-next v2 11/15] bpf: Track the length of the packet in the equations
Date: Sat, 26 Dec 2026 14:21:22 +0100
Message-ID: <20261226132126.95296-12-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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
   KMALLOC_MAX_SIZE bytes, 2^29 with 64k pages. If ARCH_FORCE_MAX_ORDER
   makes that larger, the length is not tracked.
   The linear part of an skb, the header that a flow dissector program
   reads and an xdp frame have other data or room behind them there. The
   buffer of a sockopt program and an XSk frame have at most one page. The
   sk_msg helpers refuse 2^29 bytes since the patch before this one.
 - The length is not below 0. The patch before this one makes sure of that
   for the flow dissector. All other code that sets data and data_end does
   it, if a device never reports a frame that is shorter than what its XDP
   driver subtracts from it.
 - A jump that tests the order counts only if the offsets are in
   0..MAX_PKT_PTR_OFF, that is 2 * MAX_PKT_LEN, less than 1 GB. "==" and
   "!=" need no limit, and neither does a register that is compared with
   itself: the difference is 0 or it is not.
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
do not grow. Two rules limit the cost:

 - If no equation has the length, a jump shows nothing about an offset of
   1..MAX_PKT_LEN - 1: there are packets for both ways. So
   "if (data + 14 > data_end)" costs no more than today.
 - In "while (p + 8 <= data_end) p += p[1];" a trip can end behind
   data_end. The length proves nothing before the next test. So a peeled
   trip forgets it, if the first unproven insn is in no loop and no
   equation relates the length to a number other than a trip index, as
   after "n = data_end - p". Without this rule two_strides_bad needs twice
   the insns. With it find_newline_bad needs 3498 instead of 1691. Both
   must be refused. If a loop needs the length it stays. Else a loop over
   u32 with a loop over the last bytes behind it is refused after 1.5
   million insns.

A register keeps its bounds in every state. The length has no register:

 - The clean-up keeps its equation if the length has a lower or an upper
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
   2221 insns with it, 2872 without it and 2723 today.

These rules let more random programs load, but one program can cost more:

 - known length at the end of a trip, about 2600 loops: 19 more load, none
   less. One that is refused either way needs 4419906 insns for 10013.
 - join_pkt_dists(), about 10000 loops: 22 more load, none less. Those
   that load either way need 3.0 million insns together, 9.3 million
   without it. The worst one needs 30258 for 5159.
 - constant for a pointer, about 51000 programs: 3601 more load, 13 no
   longer do. Today these 13 are refused too. The worst that loads either
   way needs 3640471 insns for 1221.
 - bounds that the clean-up keeps: one of 41257 programs loads today, with
   1662 insns, and is refused now, after 529077. It has two nested loops
   over 32-bit numbers behind a test that the packet is empty. The length
   is 0 there, and the verifier follows the inner loop trip by trip.
   Four nested loops over numbers up to 15 that add
   t[(i * 16 + j) * 16 + k + l], with only the usual
   "if (data + 34 > data_end)" in front, need 50532 insns for 3749.

In the selftest "pkt_ptr spill into caller stack 9" the caller has checked
8 bytes. The callee checks them again, and the branch for a shorter packet
is dead now. So the pointer has its range, and the read of 4 bytes is
accepted. The test had to fail, now it has to load.

Link: https://lore.kernel.org/bpf/20230913122827.91591-1-gerhorst@amazon.de/
Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h                 |  12 +
 kernel/bpf/equation.c                        | 291 +++++++++++++++++--
 kernel/bpf/equation.h                        |   1 +
 kernel/bpf/equation_join.c                   |  30 ++
 kernel/bpf/join.c                            |   2 +-
 kernel/bpf/verifier.c                        |   1 +
 tools/testing/selftests/bpf/verifier/calls.c |   4 +-
 7 files changed, 313 insertions(+), 28 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 3da8b7eebe..aff8e31ada 100644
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
 
@@ -3203,6 +3208,12 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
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
@@ -3308,6 +3319,7 @@ void bpf_equations_free(struct bpf_equations *eqs);
 void bpf_equations_clean(struct bpf_verifier_env *env, struct bpf_verifier_state *st);
 s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2, s64 enough);
 void bpf_equations_refine_ptr(struct bpf_verifier_env *env, int regno, s64 max);
+bool bpf_pkt_len_is_tracked(const struct bpf_verifier_env *env);
 void bpf_equations_before_insn(struct bpf_verifier_env *env);
 int bpf_equations_after_insn(struct bpf_verifier_env *env);
 void bpf_equations_forget_xreg(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 6784e27706..45df469715 100644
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
@@ -514,6 +516,27 @@ static bool ptr_off_is_tracked(struct bpf_verifier_env *env, const struct bpf_re
 	       !(reg->type & PTR_UNTRUSTED);
 }
 
+/*
+ * An allocation has other data than the packet too, or a sk_msg helper checks the length. With a
+ * larger ARCH_FORCE_MAX_ORDER a packet can be longer than MAX_PKT_LEN.
+ */
+bool bpf_pkt_len_is_tracked(const struct bpf_verifier_env *env)
+{
+	return env->bypass_spec_v1 && MAX_PKT_LEN >= KMALLOC_MAX_SIZE - 1;
+}
+
+/* No register has the length of the packet, so its range is made here. It is not inlined. */
+static noinline struct scalar *pkt_len_bounds(struct bpf_verifier_env *env)
+{
+	struct scalar *len = &env->eq_env->pkt_len;
+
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
@@ -525,6 +548,8 @@ struct scalar *bpf_find_var_bounds(struct bpf_verifier_env *env,
 	*is_ptr = false;
 	if (var_is_sym(var))
 		return &st->equations.syms[idx];
+	if (var == BPF_XREG_PKT_LEN)
+		return bpf_pkt_len_is_tracked(env) ? pkt_len_bounds(env) : NULL;
 	f = fr <= st->curframe ? st->frame[fr] : NULL;
 	if (!f)
 		return NULL;
@@ -545,6 +570,14 @@ u64 bpf_reg_to_xreg(const struct bpf_verifier_state *st, u32 regno)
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
@@ -573,6 +606,12 @@ bool bpf_xreg_expr(struct bpf_verifier_env *env, const struct bpf_verifier_state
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
 
@@ -989,6 +1028,14 @@ static void refine_carry(struct bpf_verifier_env *env, struct bpf_verifier_state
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
@@ -997,7 +1044,24 @@ static bool compares_numbers(const struct bpf_verifier_state *st, const struct b
 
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
@@ -1013,28 +1077,41 @@ void bpf_equations_jump(struct bpf_verifier_env *env, struct bpf_verifier_state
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
@@ -1400,15 +1477,103 @@ void bpf_equations_fill(struct bpf_verifier_env *env, struct bpf_func_state *fra
 	env->eq_env->fill_bits = size * BITS_PER_BYTE;
 }
 
+static bool is_number_of_program(const struct bpf_xreg_equation *xreg_eq,
+				 const struct bpf_xreg_equation *trip)
+{
+	return !xreg_eq->is_ptr && (u32)xreg_eq->xreg < BPF_XREG_TRIP &&
+	       !(trip && xreg_eq->sym == trip->sym);
+}
+
+/* An equation relates the length of the packet to a number that is not a trip index */
+static bool pkt_len_has_number(struct bpf_verifier_env *env)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_equations *eqs = &st->equations;
+	const struct bpf_xreg_equation *xreg_eq, *len, *trip;
+	const struct bpf_sym_equation *sym_eq;
+
+	len = bpf_find_xreg_equation(eqs, BPF_XREG_PKT_LEN);
+	trip = bpf_find_xreg_equation(eqs, bpf_xreg(st->curframe, BPF_XREG_TRIP +
+						    st->frame[st->curframe]->loop_stack_cnt - 1));
+	if (!len)
+		return false;
+	for_each_xreg_equation(env, eqs, xreg_eq)
+		if (xreg_eq->sym == len->sym && is_number_of_program(xreg_eq, trip))
+			return true;
+	for_each_sum(env, eqs, sym_eq) {
+		if (find_sym_pos(sym_eq, len->sym) == 3)
+			continue;
+		for_each_xreg_equation(env, eqs, xreg_eq)
+			if (find_sym_pos(sym_eq, xreg_eq->sym) < 3 &&
+			    is_number_of_program(xreg_eq, trip))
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
+	/* the other equations use a known length as a constant, the search would not find it */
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
@@ -1422,6 +1587,15 @@ void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_verifier_s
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
@@ -1481,13 +1655,18 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
 	const struct loop_stack_entry *e = bpf_top_loop(st->frame[st->curframe]);
 	bool has_rest = is_rest(st, insn->dst_reg) || is_rest(st, insn->src_reg);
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
@@ -1502,13 +1681,14 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
 	 * The loop does not write the numbers: all trips go the same way, and no copy needs it.
 	 * With rest = 64 - (a + b) there can be a and b and no copy.
 	 */
-	if (e && e->loop->kind == BPF_LOOP_JUMPS &&
+	if (!pkt && e && e->loop->kind == BPF_LOOP_JUMPS &&
 	    !(e->loop->def_regs & operands) && !has_rest &&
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
@@ -1523,6 +1703,7 @@ static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *
  *	for (i = 0..3; i != n; i++)		for (p = t + 0..3; p != t + n; p++)
  *	if (len > 64 - off) return; read(buf + off, len);
  *	if (off > len) return; read(buf + off, len - off);
+ *	if (p + len > data_end) return; read(p, len);
  * Give the difference a sym. bpf_equations_jump() refines it if it does not wrap.
  * For an iv and its bound the first trip makes the equation. The other trips find it.
  */
@@ -1537,14 +1718,15 @@ static void add_distance_equation(struct bpf_verifier_env *env, const struct bpf
 	bool is_ptr, is_eq = op == BPF_JEQ || op == BPF_JNE;
 	/* the first trip, or a trip that stands for all */
 	bool eq_in_loop = is_eq && e && !(e->peeled && e->trip);
+	bool pkt = same_packet(&cur_regs(env)[insn->dst_reg], &cur_regs(env)[insn->src_reg]);
 
-	if (op == BPF_JSET || !compares_numbers(st, insn))
+	if (op == BPF_JSET || !compares_numbers(st, insn) || (pkt && !env->bypass_spec_v1))
 		return;
-	if (!eq_in_loop && (is_eq || !needs_distance(env, insn)))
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
@@ -1582,13 +1764,17 @@ static bool subs_ptrs(struct bpf_verifier_env *env, const struct bpf_insn *insn)
 	dst = &cur_regs(env)[insn->dst_reg];
 	src = &cur_regs(env)[insn->src_reg];
 	if (dst->type == SCALAR_VALUE ||
-	    !ptr_off_is_tracked(env, dst) || !ptr_off_is_tracked(env, src) ||
-	    !bpf_same_memory_origin(dst, src))
+	    (dst->type != PTR_TO_PACKET_END && !ptr_off_is_tracked(env, dst)) ||
+	    (src->type != PTR_TO_PACKET_END && !ptr_off_is_tracked(env, src)) ||
+	    !(bpf_same_memory_origin(dst, src) || same_packet(dst, src)))
 		return false;
 	/* the insn writes r1, so before it r1 is needed only for the result */
 	if (env->path_sensitive ||
 	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg))
 		return true;
+	/* if (data_end - p < 8) */
+	if (same_packet(dst, src) && pkt_guard_is_needed(env, insn))
+		return true;
 	env->imprecise |= !env->err;
 	return false;
 }
@@ -1624,6 +1810,15 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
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
+			else	/* no memory, or the length is not tracked */
+				scalar_set_unknown(&eq_env->operand_bounds[i]);
 		} else if (r <= BPF_REG_FP && cur_regs(env)[r].type != NOT_INIT) {
 			eq_env->operand_bounds[i] = *scalar_of(&cur_regs(env)[r]);
 			eq_env->has_expr[i] =
@@ -1791,6 +1986,11 @@ static bool expr_low_bits(struct bpf_verifier_env *env, struct scalar *res,
 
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
@@ -2074,6 +2274,9 @@ int bpf_equations_after_insn(struct bpf_verifier_env *env)
 	eval_expr_nosync(env, st, &expr, &bounds);
 	if (!is_ptr)
 		refine_bounds(&st->equations, res, &bounds);
+	/* r1 = data + off; r2 = 64 - off; r1 += r2; Only the range can show the constant. */
+	else if (!expr.coef)
+		refine_ptr(env, st, res, &bounds);
 	bpf_set_xreg_equation(env, &st->equations, dst, &expr, is_ptr);
 out:
 	return env->no_mem ? -ENOMEM : 0;
@@ -2134,7 +2337,9 @@ static bool substitute_sym(struct bpf_verifier_env *env, struct bpf_equations *e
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
@@ -2286,6 +2491,17 @@ static bool equation_is_useless(struct bpf_verifier_env *env, struct bpf_verifie
 	return one_use_cnt >= sym_cnt - 1;
 }
 
+/* The bounds of the packet length are only in its equation, a register has its own */
+static bool pkt_len_is_bounded(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+			       const struct bpf_xreg_equation *len)
+{
+	struct expr expr = sym_expr(len->coef, len->sym, len->off);
+	struct scalar bounds;
+
+	bpf_eval_expr(env, st, &expr, &bounds);
+	return cnum64_smin(bounds.r64) > 0 || cnum64_smax(bounds.r64) < MAX_PKT_LEN;
+}
+
 static void forget_useless_equations(struct bpf_verifier_env *env, struct bpf_verifier_state *st)
 {
 	struct bpf_equations *eqs = &st->equations;
@@ -2308,7 +2524,9 @@ static void forget_useless_equations(struct bpf_verifier_env *env, struct bpf_ve
 	forget_sym_equations(env, eqs, S32_MIN);
 	next = eqs->xreg_equations;
 	for_each_xreg_equation(env, eqs, xreg_eq) {
-		if (xreg_eq->coef && !sym_has_one_use(scratch, xreg_eq->sym))
+		if (xreg_eq->coef && (!sym_has_one_use(scratch, xreg_eq->sym) ||
+				      (xreg_eq->xreg == BPF_XREG_PKT_LEN &&
+				       pkt_len_is_bounded(env, st, xreg_eq))))
 			*next++ = *xreg_eq;
 		else if (xreg_eq->coef)
 			scratch[xreg_eq->sym].use_cnt = 0;
@@ -2682,6 +2900,23 @@ static void join_trip_index(struct bpf_verifier_env *env, struct bpf_verifier_st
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
@@ -2701,6 +2936,7 @@ void bpf_equations_pre_join(struct bpf_verifier_env *env, struct bpf_verifier_st
 		if (enters && dst->equations.needs_refine)
 			bpf_equations_refine_all(env, dst);
 		bpf_guess_equations(env, dst, src, leftover_loop, widen);
+		join_known_pkt_len(env, dst, src, eqs);
 		normalize_equations(env, &env->eq_env->join_state);
 		while (!check_equations(env, eqs, dst, eqs) || !check_equations(env, eqs, src, eqs))
 			normalize_equations(env, &env->eq_env->join_state);
@@ -2762,6 +2998,11 @@ void bpf_equations_print(struct bpf_verifier_env *env, const struct bpf_verifier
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
index f98ad86a21..3dfbfe29e3 100644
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
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index 9b393c70e0..0c64330cdd 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -126,7 +126,7 @@ static s64 pkt_range_falls(struct join *j, const struct bpf_reg_state *old,
 	s64 left = pkt_bytes_left(src);
 
 	/* a join at the entry of a function has call_loop, that is not on the stack */
-	if (!j->env->bypass_spec_v1 || src->type != PTR_TO_PACKET || !top ||
+	if (!bpf_pkt_len_is_tracked(j->env) || src->type != PTR_TO_PACKET || !top ||
 	    top->loop != j->leftover_loop || !j->widen || old->range < 0 || src->range < 0 ||
 	    left >= pkt_bytes_left(old))
 		return 0;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cbb9f7fe0d..d0ad55ac1f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11505,6 +11505,7 @@ static void clear_all_pkt_pointers(struct bpf_verifier_env *env)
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
