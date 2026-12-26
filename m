Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291326;
	b=evsh/+35Qv8NNEz9d+kYya3zCmXwtf+9ah3x82ZLrNG88B+d3Gy0Z2xWRisnSmX4naYB
	 uCu8aDzgA0oH63HNSA0GA8jD9KWXsicyyoCoxaYozIWzrV5Ztcw5Af/PjH+05maY5M5ko
	 zy2XLdvx8e9SYGgB+XI2D9+iK7NMaj05ila+Q0c3JTSo5eJH7VXkAB/yOxoC9o92V4mSW
	 8YkGo1X1HNPZDENVEtN5a68KtFkecwpWPdDNJN8P9QIApEFgpmBSZJHIaHyDPsbfpA6t1
	 X1HhgFwhirFL8YovIU0LktzWZOSJEF+WtSeW4kf7Wxlkv2DrGDXFwaBZQpIZJ9YrIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J07WyAiYCh6bbDWwk60j13CBp3sXrVAY/L4q2kELgCk=;
	b=KDCgJq1QYeKB83ycoAeIyMgsINTQla/Ae26jjvnb3cPRf6A8fOJuZpoYlk1N5yIBNQK8
	 zAim+7sJzF9POFOgw7YSSfU3JAI9BoR+TMTBREOJydtmL1YMHJemY3MVfWBpVrbA5qUie
	 vcp1FOceVow3NpfwFkPr46a/K5BRuL1UXQ9PnlLUI3KqqrUGt0TIa4RN2QlSDM4wu/f+C
	 gI+Q4BlFSxYeikuiVIIQU1dOgOYrks9dH0p0c7OZ/TuvmJmK+5L+kIpw5hqEpLFpkThj6
	 nlrbZnfpvd2eWLW6/T0tq8sLM4Rsgr1Xsc+aaMfiRdVLcO3Rmid+fB/78Btupsy9BvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=dXD+hYos;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795E0606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=dXD+hYos
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so28316895e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291324; x=1798896124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J07WyAiYCh6bbDWwk60j13CBp3sXrVAY/L4q2kELgCk=;
        b=dXD+hYosQMA4OGGgnThyD5NrX7+PUv3F3y0g/ibavrpDipBL11zPXLOOa2NllEgmNw
         +lXQcU3Q4HwrAQXkvVCsbbfFoz6OVELlQdyPDKb5vwqCCSO9jlGpYPKovf0LfFd39r1U
         45bbH/hEYXnAxvTVmEuwwYJWFknz6fzuDgni6SBn4DifyY+PaSw+ZpEXbeD5zBhpklwP
         R+AaZIc/uIHKouCMDBe7i4VVZkRUJo/Vwg3SKJgZu24acUPSILmFKMPAseShG1ATK1Xi
         SWlPZAmdWX0kUHFLLrTrK+VCSpPlTywf+g/9XXA3nI/HDQx0Sy6NNUaBOMFvMWFWr7rd
         na4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291324; x=1798896124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J07WyAiYCh6bbDWwk60j13CBp3sXrVAY/L4q2kELgCk=;
        b=egOQXYoPBgXLXX2E7xqrFqhYDX+DSolH9cQMLdz760HJcr2LHB4bPevt4qicPtofFp
         qhTEekDQY5azwi6Au5GSzhuSthI8pR/BmmfpVl7qSBE449Gt6sr/zRow7WLe5nwbBMW/
         OnISlTnliQLv8Iv4WOBUblv7OfV4dF2gGQ5BCWg8KdFV8l+3ghgSTmPXuYAi5q6QADHe
         6rJ17WZtWX+EUdAN438RMmGdPRvQMOsUvaWF/muHiKpXLYAkWbP7wz4uD0oTg3Q5TObc
         6wSSGt1GBRDgSvX+rVpaZs+Goijn62DDLpEzMdL6+DYZAFUVeggDin+c0ytg37Zo3jWZ
         01JQ==
X-Gm-Message-State: AB4q+uHUlVytD0AT16rWFVJS5lng6UmbKdiL7853x1HyqlJQAClMM2CD
	WXAzyZO5CbXn1EBey5ifu1kKGahZydsW2spo7UYm4xIsFyl2+ZhwLdbRzQJQEWU5SCq64lDEMEH
	+T04eQBJUjuA=
X-Gm-Gg: AZFdTZcVgV93NH31e/RQjbExR01ERevBaccTL3x/bEMnf6P/FjOdqITa50cch6d9+La
	OBHf6P6ZCpv1Jz8xC9eDd1lcx5l2giByKJYFsLwE3UK0Fq4BYq+GhclXa7+hoP0IwP2fCNDmOdI
	mRThI1BYXuPX1yMhkTPVZR64192d/CwOHXvYuctyQxLEmDKFUKsrjWIpCwJpS54dcsNHWbKpnLg
	iUoT+x5BZ9wcW6DNqYXnQCy8+Z6l9vYTR0CfnpI1jcy9JNqBzfFA0yvlg+zb7zaASapmPl63ZpS
	pTRLYtFqTPvCjp/OOHcRcrq7HkF/0Oy3BS6koW6M0348UqQ+kHQfiHP0TkmtPYTAY/u5AkFRfxw
	NFvkGN/ffaR0CA53XBOVgnVFvePM+qfCJ4cUBjg574CSP8wDHa0PMbJjgnS0XazwYgUsUoS3Y2k
	cGv1ygigXw9CKzE+ngObOgX2is9KSXmjc4e/xa4wK549+g8ka5dyZhERdUbcHrfFBh5/MKUOuPw
	5kI7/yoGixL03Gg3DrUteJg0YHnfD40/KJlaw/NQuG1st690TMUD6uyNAaN6Sh1+0YZXdaQt2cV
	EWMrqk8aQWexiF9+Wf+Bbh3C09zxC8u0YeHLsQmflbJtRroOO0IXM25vclEpaaIf2xXdvE3Fh2g
	Sx6ylXSsOd5kxdrctY27B6XrMHeRiXDOuzgwpoxsSV0XMTR8M2Nfxxal9H8Mq8PtIX7NFoerpVJ
	ke90TDUZKd8MHpj7nPE88WTU2MK6N0Shj7iDz/JCHDpIhIZ4sdctHqF9J5DuRe56eE5oYl/P8Mw
	cusasuvMXzcWFgmR8jv7XWx3CGidhbI82Og2z2Eph1IWahVFNc4XGLabVqHCg0Ja+Q59w==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr253275655e9.1.1798291323834;
        Sat, 26 Dec 2026 05:22:03 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.22.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:22:02 -0800 (PST)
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
Subject: [PATCH bpf-next v2 13/15] bpf: Bound the pointers of a loop that only data_end stops
Date: Sat, 26 Dec 2026 14:21:24 +0100
Message-ID: <20261226132126.95296-14-sebastian@sebastiandrazsky.com>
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

Two bounds are missing for such loops: one for a pointer that gets a step
behind the packet, and a trip count. And the states of a loop with a branch
on the data do not meet.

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
the length. So the next join finds nothing new. The loop needs 363 insns.
On LoongArch no such offset is compared, and there is no second threshold.
Metadata and programs without CAP_PERFMON have no length, so they get none
either.

A loop that has the pointer at or before data_end at the header does not
need this. This one can be compiled that way:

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

Some loops load only with this threshold. One kind tests one register and
loads with another that is a trip behind. clang makes this when it puts the
test at the end:

  loop:
	r4 = r1
	r0 = *(u32 *)(r3 + 0)
	r1 += 4
	r3 = r4
	if r1 <= data_end goto loop

An access lowers the range of its pointer, but there is none with r1. The
jump gives r1 no limit if 4 * k can wrap. This loop is refused after 387626
insns today and after 3.8 million with the patch before this one. Now it
needs 109. The selftest test_another_pointer needs both thresholds. Without
one of them it is refused after 2.2 million insns, with both it takes 38.

If a trip calls a helper that can move the packet and then reads data and
data_end again, the verifier walks the loop trip by trip without this
threshold. One such loop needs 300 insns with it and 4387430 without it.
Today it is refused after 566444.

A loop with a trip count needs no may_goto, and an offloaded program can
have it. The for loop above still takes 108 insns. The threshold does not
say in which trip the loop ends, so it does not go to exit_trip, and the
verifier does not peel more trips.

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
over its budget. With p = data before the loop this needs 107374 insns. If
the loop ends with "p + 1 <= data_end", as in the selftest crc32, it is
refused after 614742 insns.

Before such a state becomes one more state of the header, look for a state
without checked bytes that subsumes it. Then the two loops need 3682 and
3514 insns. It can also have the same hash: the search before this one
leaves out a state that must not be joined with this one, even if it
subsumes it. The hash keeps the checked bytes: without them these states
would be joined, and the join has no checked bytes. So this only prunes, it
adds no join.

Of 1840 generated loops 13 load only with this search and none only without
it. Those that load on both need 2.5 million insns together, and 11.5
million without it. But some need more, because a later state no longer
finds this one to join with: the worst of them goes from 95037 to 528879.

A loop that reads only in front of its pointer, moves it only after 500000
trips and ends when its count of moves gets to 60 needs 2610 insns before
this patch and 4067020 with it.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |  2 +-
 kernel/bpf/equation.c        | 10 ++++++++++
 kernel/bpf/flow.c            | 36 +++++++++++++++++++++++++++++++++++-
 kernel/bpf/join.c            |  4 ++++
 kernel/bpf/precision.c       |  7 ++++---
 5 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 502738c77d..173fe7267f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -2379,7 +2379,7 @@ bool bpf_must_keep_apart(struct bpf_verifier_env *env, const struct bpf_verifier
 bool bpf_values_grew_in_deps(struct bpf_verifier_env *env, const struct bpf_verifier_state *old,
 			     const struct bpf_verifier_state *new);
 u64 bpf_hash_live_types(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
-			u64 hash);
+			u64 hash, bool pkt_bytes);
 bool bpf_live_types_go_over(struct bpf_verifier_env *env, u64 apart_cost);
 u64 bpf_hash_apart_xregs(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			 u64 hash, bool consts);
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 489a2c6d9a..9290e4f857 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -2914,8 +2914,18 @@ static void join_trip_index(struct bpf_verifier_env *env, struct bpf_verifier_st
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
index 4ccd538680..158ff4abda 100644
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
@@ -1191,6 +1193,34 @@ static bool flow_is_stale(const struct flow_state *t, const struct flow_state *s
 	return false;
 }
 
+/*
+ * @s came around a loop and is about to become one more state of the header. The header state
+ * that has settled can subsume it, and the search before this one did not use it. That one lost
+ * the checked bytes of a packet pointer when it was widened, @s has some, so they have different
+ * hashes, see bpf_hash_live_types(). The length of the packet proves the accesses instead. Or the
+ * hash is the same, and bpf_must_keep_apart() left it out, because the two must not be joined.
+ * Without this, @s goes on trip by trip.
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
@@ -1267,6 +1297,10 @@ static int flow_prune_or_join(struct bpf_verifier_env *env, struct flow_state *s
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
index 0c64330cdd..463cae0158 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -59,6 +59,10 @@ static void join_range(struct join *j, struct bpf_reg_state *dst, const struct b
 		if (dst->type != SCALAR_VALUE) {
 			if (reg_smax(dst) < BPF_MAX_VAR_OFF)
 				max_threshold = BPF_MAX_VAR_OFF - 1;
+			/* data_end stops a loop when the pointer is a step behind it, not before */
+			else if (dst->type == PTR_TO_PACKET && bpf_pkt_len_is_tracked(j->env) &&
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
