Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327914;
	b=CGTgU7iljcExTJyhOPzgCHPM0QQWrBRFIJ11VO+nGNxirHYKitzuVV1fdY5pT4MCt5Ii
	 NsV+cs65K+Uvl2XD37atjyJpe992+tKLMRh187gkarkMvc0wDpqn36p8vQUj9ZT6luSOh
	 cea7JQjGmKodfkofFiEZXY5nDF9yQ0JYlGfyGd8oF39+cSg5khCaQVD4Kdk94MZotj31E
	 Aqp+WsoktYqyIlHexZuCQ3jEOPsYrrU9zzsuZofjzIy4Zob/C0JkdMP/UYvEhQ8HxTS+N
	 uIzuygCnbYHeX2EOn3oa4vmV0iVENBhqvAswCUe82o0gbWoJ53FY3Uia6zIEjtG0o3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkGs704nzZQEeAigazPzTut63gd7ThhiOQWUiywSy5k=;
	b=V7W0PMuMh7U2Ha3GwOUxxAVjFQ1RyP6/Oh3kaKtaEpYtVaoGSVsCS0SgAXueM+9p+LH0
	 pTK6oVNrFV6IPwAe7wUiHZsuLNIfAxbtbC5neQ13XkJmSQzSIhjnb1iAyuiF6ib+/DXvv
	 b4lNuecx5tj1xktKwWmlDrn68U/0IWDDdVEemVLmURrcQjkhUKqE5dIG2bwwrNuadiSaW
	 9VkwpHN8QElLoU9szgcTqaFHJ3HxV2ta0uUGjXKVn/ygA0uwoevpQ9cStt1GwJIGXl9UP
	 UvWyi3CzJAut3oBEOBHQMnwuodjUsSBAhvg9M8vpDy4oaLUv4EKG7tmRT4SU7+/AGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fICkMrlE;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF13606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 19:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fICkMrlE
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so161931b3a.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 11:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327913; x=1796932713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkGs704nzZQEeAigazPzTut63gd7ThhiOQWUiywSy5k=;
        b=fICkMrlElOpQYYUgqyNAv5IgFGvr+fzi3RUVWK/zYE5NPIx8OY46pcRrIC+XmKq4tD
         odjPaOeRz6ODwOaKMrsCwqtTVvYOCi9Ur7WylR5ZGgY6h7fPjyLR88xigD97zGo8mZ5O
         ZGBDQqiJ0npMdibz2NYWc4QsvNB+8/xxVd4vjB/+gi4/NNbX27Q22xMpx4w2goq0QqvP
         41TKhMxifIIJj/PdrSTAT+LSxn39ZhLDgCUpIHYV2B8xBbzZmmGSlJu7I4EMhTiwho7n
         E9nuhvlHZRgagM7WU9FLE5fcB5RJ86FD9GIHldbjc3MvKIkIH4k+tGY+GKdThvGQlx6O
         FHew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327913; x=1796932713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkGs704nzZQEeAigazPzTut63gd7ThhiOQWUiywSy5k=;
        b=m24OpFnynZaZb3mnJlY3uMH2TWjfSU+iBIJFJW/czl2VvDHriRTKqmQgTWHFEOMpe2
         0VHEJiPMZ5u/WcqAn8hILVtyOTIN47wqUFJ15f7YEzsCcIHUxEECQI5jzeZNcnbHqd+q
         CsP0RUUbLAvaIee+yA5ODuLyY8NAboSxWpZ1qpSgdWLpXOsWOVID0MX6FtdFEB2/bRvS
         EEFpTShFqD0GwURUeDLuVKJV3k9CH2ys+SlP3GmpsixT6xbGPh4Fx4FoTHAg8Px6D/tE
         b7dAs8G27ugZXSpByraWNKrW3BYpVWDl0jdz7Xxo74ErL6Gm9GyZRNbR7E7lIe2uipgv
         Qugg==
X-Gm-Message-State: APuU4Z8OqH4dxPt/1dgNP5+JE67C2dqr+mXIPYwVp65QAP4gfTUycyXo
	dOgFzix2FTGYQCsa79I1VRtycOlRDZ2yiS5fYds8KwgZWaduwCx9O2sqZBvkfw==
X-Gm-Gg: AZFdTZepzuIqIr9RpLjIqB8aKySCIjTf8GMrLnFKAWTIoGETyEwrdXa3Xdy7V2D844Q
	ScPpgN4x8XjZt+JlMSireMii6bzdd86613Jlq3zD6/jOfbbVQgkZ2RM1FIWotCr1GGuse2NjNuE
	Bq0cHj/YFjn2zsx7RA6V1eg220tTObPCub24DRoxUH5ZkZCwPvODxzsHX0WjkH2RiD2itUdOaiy
	D4MhOXw4oG1UXFCW2KBG/kB1ksAVwiHr24TG6N5xFcoqV9KJRAE2372Nh+WO3QY4qh/7DiBuSOC
	2Raac+mnbrDnf99iMBb/W+TbhBAHBYOZJfKbTlKkbYOHokPGdZzg+mEjA96tt8fN4PKCYu1Fn8M
	K2i+MPZxoa7LDecM8w3vKSqXVV2PZ//L3XkhMPhAAU7Gi31P3kZxy/sFptF3L/MYky0oKZtW8Yz
	GlbQvjbXjXkbXNuF3pLaq1VIJW6zgucrVlDRC3cMjWQwbt9HuNQ+FrG2s42eP/e/YFiK8S55+/n
	dm3QaDzkEcuXqR0fvPamFIjPERMngDANag1OJ9gfooUfE5IsX77xXhORdMQUBsGUiG/xA0ovKTW
	nXv9x2eQyuloxc9U438x8BuBhz5uOtJJhrjTdjKiAMjRQQ9Yq9qQl99LMUM2IaeFjtiB5wJpg8O
	9ar6uOzbODqSp2OA1vZGr98obM8UfxdkR5stG9n4mo1uKYtiM4ZJ2Va+g/lzgolSbOAJCuUNkKQ
	==
X-Received: by 2002:a17:90b:2416:b0:3b4:a6ab:b841 with SMTP id 98e67ed59e1d1-3b4a6abb92dmr25976210a91.32.1796327912682;
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm256098a91.11.2026.12.03.11.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/4] bpf: Keep the lowest offset of a stack pointer that moves up
Date: Thu,  3 Dec 2026 19:58:20 +0000
Message-ID: <20261203195823.4058490-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
References: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

LLVM walks an array on the stack with a pointer:

     r8 = fp - 32
  1: r7 = *(u64 *)(r8 - 8)
     ..
     r8 += 16
     if .. goto 1b

After four offsets the liveness of the stack forgets them, and the load
can fill a register from any slot of the frame. So pointers that the
compiler spilled and nothing fills any more stay pointers, and states
with and without such a pointer stay apart. The number of these spills
depends on the allocation of registers. That is why wprof costs more
with 0 than with a variable.

Add one level to the lattice: offset V or more. It becomes unknown if the
pointer moves down. The main pass can widen a range below V, so the bound
limits only the fills. The bytes of the frame stay live.
A fill at or above the frame pointer reads no slot.

wprof_task_switch, zero / 0: 174164 / 241778 -> 127680 / 128858 insns.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 kernel/bpf/liveness.c | 73 +++++++++++++++++++++++++++++--------------
 1 file changed, 50 insertions(+), 23 deletions(-)

diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 93f8d1686496..628f6f2d407e 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -828,10 +828,12 @@ static int print_instances(struct bpf_verifier_env *env)
  * Tracks which frame's FP a value is derived from
  * and the byte offset from that frame's FP.
  *
- * The .frame field forms a lattice with three levels of precision:
+ * The .frame field forms a lattice with four levels of precision:
  *
  *   precise {frame=N, off=V}      -- known absolute frame index and byte offset
  *        |
+ *   lower bound {frame=N, off=V, cnt=-1}
+ *        |                        -- V or more
  *   offset-imprecise {frame=N, cnt=0}
  *        |                        -- known frame identity, unknown offset
  *   fully-imprecise {frame=ARG_IMPRECISE, mask=bitmask}
@@ -841,12 +843,13 @@ static int print_instances(struct bpf_verifier_env *env)
  *
  * At CFG merge points, arg_track_join() moves down the lattice:
  *   - same frame + same offset  -> precise
- *   - same frame + different offset -> offset-imprecise
+ *   - same frame + more than 4 offsets -> lower bound, offset-imprecise if it moves down
  *   - different frames          -> fully-imprecise (bitmask OR)
  *
  * At memory access sites (LDX/STX/ST), offset-imprecise marks the known
  * frame as fully read, while fully-imprecise iterates bits in the bitmask
- * and routes each frame to its target.
+ * and routes each frame to its target. A lower bound marks the whole frame too,
+ * but it fills registers from V and up only.
  */
 #define MAX_ARG_OFFSETS 4
 
@@ -856,7 +859,7 @@ struct arg_track {
 		u64 mask;	/* arg bitmask if ARG_IMPRECISE. As wide as off[] for memcmp() */
 	};
 	s8 frame;	/* absolute frame index, or enum arg_track_state */
-	s8 off_cnt;	/* 0 = offset-imprecise, 1-4 = # of precise offsets */
+	s8 off_cnt;	/* 0 = offset-imprecise, 1-4 = # of precise offsets, -1 = lower bound */
 } __packed __aligned(2);
 
 enum arg_track_state {
@@ -912,6 +915,8 @@ static void verbose_arg_track(struct bpf_verifier_env *env, struct arg_track *at
 		/* frame >= 0: absolute frame index */
 		if (at->off_cnt == 0) {
 			verbose(env, "fp%d ?", at->frame);
+		} else if (at->off_cnt < 0) {
+			verbose(env, "fp%d%+d..", at->frame, at->off[0]);
 		} else {
 			for (i = 0; i < at->off_cnt; i++) {
 				if (i)
@@ -935,7 +940,7 @@ static bool arg_track_eq(const struct arg_track *a, const struct arg_track *b)
 		return true;
 	if (a->off_cnt != b->off_cnt)
 		return false;
-	for (i = 0; i < a->off_cnt; i++)
+	for (i = 0; i < abs(a->off_cnt); i++)
 		if (a->off[i] != b->off[i])
 			return false;
 	return true;
@@ -953,15 +958,22 @@ static struct arg_track arg_single(s8 arg, s16 off)
 
 /*
  * Merge two sorted offset arrays, deduplicate.
- * Returns off_cnt=0 if the result exceeds MAX_ARG_OFFSETS.
- * Both args must have the same frame and off_cnt > 0.
+ * Returns the lower bound if the result exceeds MAX_ARG_OFFSETS.
+ * Both args must have the same frame and off_cnt != 0. @a is the old value.
  */
 static struct arg_track arg_merge_offsets(struct arg_track a, struct arg_track b)
 {
 	struct arg_track result = { .frame = a.frame };
-	struct arg_track imp = { .frame = a.frame };
+	struct arg_track lower = arg_single(a.frame, min(a.off[0], b.off[0]));
 	int i = 0, j = 0, k = 0;
 
+	lower.off_cnt = -1;
+	/* a pointer that moves up in a loop keeps its lowest offset */
+	if (a.off_cnt < 0)
+		return a.off[0] <= b.off[0] ? a : (struct arg_track){ .frame = a.frame };
+	if (b.off_cnt < 0)
+		return lower;
+
 	while (i < a.off_cnt && j < b.off_cnt) {
 		s16 v;
 
@@ -975,17 +987,17 @@ static struct arg_track arg_merge_offsets(struct arg_track a, struct arg_track b
 		if (k > 0 && result.off[k - 1] == v)
 			continue;
 		if (k >= MAX_ARG_OFFSETS)
-			return imp;
+			return lower;
 		result.off[k++] = v;
 	}
 	while (i < a.off_cnt) {
 		if (k >= MAX_ARG_OFFSETS)
-			return imp;
+			return lower;
 		result.off[k++] = a.off[i++];
 	}
 	while (j < b.off_cnt) {
 		if (k >= MAX_ARG_OFFSETS)
-			return imp;
+			return lower;
 		result.off[k++] = b.off[j++];
 	}
 	result.off_cnt = k;
@@ -1039,7 +1051,7 @@ static struct arg_track __arg_track_join(struct arg_track a, struct arg_track b)
 		/* Both offset-imprecise: stay imprecise */
 		if (a.off_cnt == 0 || b.off_cnt == 0)
 			return (struct arg_track){ .frame = a.frame };
-		/* Merge offset sets; falls back to off_cnt=0 if >4 */
+		/* Merge offset sets; falls back to a lower bound if >4 */
 		return arg_merge_offsets(a, b);
 	}
 
@@ -1168,7 +1180,7 @@ static void arg_padd(struct arg_track *at, s64 delta)
 
 	if (at->off_cnt == 0)
 		return;
-	for (i = 0; i < at->off_cnt; i++) {
+	for (i = 0; i < abs(at->off_cnt); i++) {
 		s16 new_off;
 
 		if (arg_add(at->off[i], delta, &new_off)) {
@@ -1260,12 +1272,23 @@ static struct arg_track fill_from_stack(struct bpf_insn *insn,
 	cnt = at_out[reg].off_cnt;
 	if (cnt == 0)
 		return imp;
+	if (cnt < 0) {
+		i = at_out[reg].off[0] + insn->off;
+		if (i < -(int)(nslots * 8))
+			return imp;
+		for (i = DIV_ROUND_UP(-i, 8) - 1; i >= 0; i--)
+			result = __arg_track_join(result, at_stack_out[i]);
+		return result;
+	}
 
 	for (i = 0; i < cnt; i++) {
 		s16 fp_off, slot;
 
 		if (arg_add(at_out[reg].off[i], insn->off, &fp_off))
 			return imp;
+		/* out of the frame, see record_stack_access_off() */
+		if (fp_off >= 0)
+			continue;
 		slot = fp_off_to_slot(fp_off, nslots);
 		if (slot < 0)
 			return imp;
@@ -1296,7 +1319,7 @@ static void spill_to_stack(struct bpf_insn *insn, struct arg_track *at_out,
 		return;
 	}
 	cnt = at_out[reg].off_cnt;
-	if (cnt == 0) {
+	if (cnt <= 0) {
 		for (int slot = 0; slot < nslots; slot++)
 			at_stack_out[slot] = __arg_track_join(at_stack_out[slot], new_val);
 		return;
@@ -1358,8 +1381,8 @@ static void clear_stack_for_all_offs(struct bpf_insn *insn,
 		return;
 	}
 	cnt = at_out[reg].off_cnt;
-	if (cnt == 0) {
-		clear_overlapping_stack_slots(at_stack_out, nslots, 0, sz, cnt);
+	if (cnt <= 0) {
+		clear_overlapping_stack_slots(at_stack_out, nslots, 0, sz, 0);
 		return;
 	}
 	for (i = 0; i < cnt; i++) {
@@ -1682,9 +1705,10 @@ static int record_stack_access(struct bpf_verifier_env *env,
 
 	if (!info.size)
 		return 0;
-	if (arg->off_cnt == 0) {
+	if (arg->off_cnt <= 0) {
 		if (info.may_read) {
-			err = mark_stack_read_all(env, instance, frame, insn_idx, !info.bytes_only);
+			err = mark_stack_read_all(env, instance, frame, insn_idx,
+						  !info.bytes_only && !arg->off_cnt);
 			if (err)
 				return err;
 		}
@@ -1693,9 +1717,12 @@ static int record_stack_access(struct bpf_verifier_env *env,
 			if (err)
 				return err;
 		}
-		return 0;
+		if (!arg->off_cnt)
+			return 0;
+		/* The main pass can widen the range below the bound. It finds bytes there. */
+		info.size = U32_MAX;
 	}
-	for (i = 0; i < arg->off_cnt; i++) {
+	for (i = 0; i < abs(arg->off_cnt); i++) {
 		err = record_stack_access_off(instance, arg, i, info, frame, insn_idx);
 		if (err)
 			return err;
@@ -1793,10 +1820,10 @@ static int record_load_store_access(struct bpf_verifier_env *env,
 	}
 
 	/* Resolve offsets: fold insn->off into arg_track */
-	if (ptr->off_cnt > 0) {
+	if (ptr->off_cnt) {
 		resolved.off_cnt = ptr->off_cnt;
 		resolved.frame = ptr->frame;
-		for (oi = 0; oi < ptr->off_cnt; oi++) {
+		for (oi = 0; oi < abs(ptr->off_cnt); oi++) {
 			if (arg_add(ptr->off[oi], insn->off, &resolved.off[oi])) {
 				resolved.off_cnt = 0;
 				break;
@@ -1809,7 +1836,7 @@ static int record_load_store_access(struct bpf_verifier_env *env,
 	info.may_write = write;
 	info.must_write = write;
 	info.size = bpf_size_to_bytes(BPF_SIZE(insn->code));
-	info.bytes_only = class == BPF_LDX && info.size < BPF_REG_SIZE && !ptr->off_cnt;
+	info.bytes_only = class == BPF_LDX && info.size < BPF_REG_SIZE && ptr->off_cnt <= 0;
 	if (ptr->frame >= 0 && ptr->frame <= depth)
 		return record_stack_access(env, instance, ptr, info, ptr->frame, insn_idx);
 	if (ptr->frame == ARG_IMPRECISE)
-- 
2.55.0

