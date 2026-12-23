Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002720;
	b=U94FXNZeWhNdPBPGPYJdAfoAzMtmMeP4f3iPVYmqkPwN5mMn6TxIVuT9/27hXyGN3FYV
	 rHzfRa3NC7f9gTF7C1oXp126tTlFtByVvucjWhyNi2th2o7Ny13m0xHe7h6NAKaIsyLBj
	 K2HbaU5tHYHMBn2EzzHGrTLwk5vXUvTit2i3U8Nip/IoSNzKaCOgCnEcRCgrGnxzciKZo
	 BpQY2qtDYcc5jHvguUSvTJgTdvDM9WJTO94OlDUf57JGIaK9a7fy2NP8sHkCdpBJtdhrj
	 zaR4wRqapv3MD9Rh23pAwjig7LTYCRoLXtOA3rn3UWJDITEgW/oOER+rUrIBg7PE3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Y5eD+8rXVTcfhYkscbLrP85NuABOPjl507ZIGfmL+4=;
	b=ssV1QOSIH0G6SBTqMOiCfE9pPsA5D4ydCzLSSr/J/OHgQ2YbZaa29f8QgpZc44n/og/Y
	 hJg/i0RynrHY+jaIDhBdAoFgh6In5utrQYmsWToZQXmA+SrO+gsfWzUwdLvXQkstxJOWo
	 6HT6hn5z+oJdBtkar1gAKWEjARLdf5YgzqC6tWCH3g+t8Ilquk9ns9wcmGDJEXNXvuF89
	 x4cNEVogiE68EzWzF/vu4blPGd0yVhPGnZwx/x+k7qaBtemfYZwGyO6lO+hXB7NpGe5x6
	 rk218qalUDo4drQs0Gj15mUk/+2qABeW9o7ETpJNkx3+JRPv9d3SvH7DLJVuXIDhupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7tLzeNy;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4218C606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4218C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7tLzeNy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso1074740f8f.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002719; x=1798607519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Y5eD+8rXVTcfhYkscbLrP85NuABOPjl507ZIGfmL+4=;
        b=D7tLzeNyXaEumeCHvyGIc4pJF6NQftBuKLfR/2fQeiKg9sDXwafAPA03EExXcaSxNO
         7c9mdOm/XiNzHdwrwJoEc8nG+BmuVUEiUooNC58gxheT6yeu20xdhy9SJXbC3BBif2ax
         ALHheUNwWOxoPx4JLaCv+qtrl/L+7c0rQlwdSfyC/vqQZ8itKf7S/EaA8E3erIqyovdR
         r8thWMbXenwtJZMwcwSIu1UcMzbm9cwtvxsbAngUiXClerbqzmPVtxgzMQKN8PkqZuC5
         EPKL84eI2awFDS6Pciwtbirh9oqBy5b29t8AXnYnBFtfpGMoGynpi0L91xmHMrorn+EU
         0Z9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002719; x=1798607519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Y5eD+8rXVTcfhYkscbLrP85NuABOPjl507ZIGfmL+4=;
        b=bolxrYriXvIVLBaq0eGTK/zjJPwg7v9o5Mx0pXMetE9zPO08RtFc/Qia0cFlMhplmm
         3QIryScGQk99rCEEwIaYeAZosgcvfp2qpdFKEnCFQFi9MlRCnItio2suflERWt/fOxnt
         Hx4LQ+/VVkMdifZwZ3vnGJbq8iZ9uwwy3ph+O/N3Sq7HfuS0MoeHBJKnQyvlE4HCP0xp
         ueg3q31Z0wnujlcNbxmgxIbc988nEBATW9Bw+ubclV1wsrt+7W72SB16sOzoZNIkH9zv
         WtuumLxC3uALaro6pDWSqpjfGOTOWtW93i3OYE8uPcS5VI2WvpaiGFA0L+/iIl3kXhsH
         LC7Q==
X-Gm-Message-State: AB4q+uGUwtJ0HfdzYovMHF4WraaXa7i0DZ2PN7kSd7ZhMtLVCb4Ppvbu
	QutQrC8PEeuRMkBxJJsPvNbw1kXIPVKm3H8EJWuS1AMAsWjQonrAtwN/apzFf/tqDAM=
X-Gm-Gg: AZFdTZfUt1/+jvXTPRjCJJvnH/oq7Y3TZh4F8dvS4QH+arZPAAItOyIFSQuSrfRhrkE
	maQwCMRqCz7wLnGEearDEHTD4FnUs5F/vbwkAY4V7nI/wEjk2WG2bNzaCbGurxZYMYl8rsHYhpy
	10ykXi/xdmhvjIxPfsQSRJ9Nv9ShN5ElC8bxbBs6a/WnqLMf2spu9+1apAKBXdwKL3o6Kv3J1Di
	o8TRs5leZ38VXuh/YjcedrFYKWCWQnU4OVRoazIlTWKLVilXVJEOSLrXd650jMAtyLBG1WKDkA+
	iFpR+dSNouwdKJgv71kom97jMP866JlqAFutrVK3Pxfc4qPGNgj4QRN5E7QRajaBLUwE6IfqiTn
	QQCUuXcOm6BW1Dx8W2HyI8fjhY1j4xrdMQ0jJH82/Z0gQn0Eto043pns9/XKAs0uPsdndMhHng+
	HnLrY6/4LbCNIzZw5hlfvLCLzUczJxWSAw2zbMCcPIaozTbopz0qNeR8tGFm0xQbQ3VodbvhQ6f
	b1lS67sNI4ngb6vkqMMAD3m7Gkx2f2RGD9eEMrCoOIQ9t3qS+3isKtmWPcfbmGU/YS13EgX81i0
	N8YgAfGSUoZe2dOEym/i8CPfzc260DxpJt9WvAJw7HtdRaq+ngnoyyWR44AjU0wSKgaTyMcostp
	mWw995yGrwt1sJ66K3HbJdKkC0rYyt0E4hNDdSpBgK4JFIFCng9EaeVirejVHnoNeDPqM6E4WKA
	fhAYNGv1HwWeh+DQcB3IQzL10AXBS23F54Rsn1J7eDWvOiUo/K/a5i6PIX89NmIrh3wh8hT4omA
	3062Yx9GfH19TWa5WA7DwAScfyFIF1iqGvTxmn0oqkPkhG/FRh2USOlAZkQ2HYpC7OY+E+kl2BI
	iarRQpb5DA==
X-Received: by 2002:a5d:5f86:0:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eff7c2179fmr10479961f8f.20.1798002718431;
        Tue, 22 Dec 2026 21:11:58 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:11:57 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 2/6] bpf: Reuse sealed images across verifier rewrites
Date: Wed, 23 Dec 2026 07:10:27 +0200
Message-ID: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

Compute branch targets and the final layout before emitting a
replacement image. Keep the old image intact until allocation and
copying succeed. Transfer the auxiliary data and statistics at
installation.

Retain the previous allocation for the next rewrite of the same size.
This lets a sequence of passes alternate between two sealed allocations.
Constant blinding keeps the original for fallback. Pending changes use
the verifier's existing scratch queue. A zero-growth edit at the
instruction limit can replace the last queued instruction.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 include/linux/bpf_verifier.h |  13 +-
 kernel/bpf/core.c            | 344 ++++++++++++++++++++++++-----------
 kernel/bpf/fixups.c          |   8 +-
 3 files changed, 254 insertions(+), 111 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index c8ad0261c8735764644100ec9707fbea590cf953..1f0016f84670e3bac664404cd1349c0d6ea63bb9 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1857,16 +1857,19 @@ struct bpf_insn_patch {
  * bpf_patch_list_commit() in O(prog->len + inserted insns).
  */
 struct bpf_patch_list {
+	struct bpf_prog *spare;		/* previous sealed image, owned by this load */
 	struct bpf_insn_patch *patches;
 	struct bpf_insn *insns;
 	u32 cnt;
 	u32 cap;
 	u32 insn_cnt;
 	u32 insn_cap;
+	bool keep_prog;		/* constant blinding needs the original for fallback */
 };
 
 /* the image of a program with the queued patches applied, see bpf_patch_list_build() */
 struct bpf_patch_image {
+	struct bpf_prog *replacement;
 	struct bpf_insn *insns;
 	u32 *new_off;
 	u32 *new_tgt;
@@ -1901,12 +1904,16 @@ int __bpf_patch_list_del(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 			    u32 off, const struct bpf_insn *insns, u32 cnt, bool behind);
 void bpf_patch_list_jump(struct bpf_patch_list *pl, const struct bpf_insn *insn, u32 to, u32 back);
+#if IS_ENABLED(CONFIG_KUNIT)
+int bpf_patch_list_reserve_insns(struct bpf_patch_list *pl, u32 cnt);
+#endif
+void bpf_patch_list_reset(struct bpf_patch_list *pl);
 void bpf_patch_list_release(struct bpf_patch_list *pl);
-int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog *prog,
+int bpf_patch_list_build(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 			 struct bpf_patch_image *img);
 void bpf_patch_image_free(struct bpf_patch_image *img);
-void bpf_patch_image_install(struct bpf_prog *prog, const struct bpf_patch_image *img);
-
+struct bpf_prog *bpf_patch_image_install(struct bpf_prog *prog, struct bpf_patch_image *img,
+					 struct bpf_patch_list *pl);
 int __must_check bpf_prog_seal_insns(struct bpf_prog *prog);
 int __must_check bpf_prog_replace_insns(struct bpf_prog *prog, u32 off,
 					const struct bpf_insn *insns, u32 cnt);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d9282998eb87953fccae9ca43d3ffc83eae093b8..1f3a9f503f3275e2424779ced6eca07ebc7d601a 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -45,6 +45,7 @@
 #include <linux/memcontrol.h>
 #include <linux/execmem.h>
 #include <crypto/sha2.h>
+#include <kunit/visibility.h>
 
 #include <asm/barrier.h>
 #include <linux/unaligned.h>
@@ -586,11 +587,15 @@ static int patch_list_reserve_patch(struct bpf_patch_list *pl)
 	return 0;
 }
 
-static int patch_list_reserve_insns(struct bpf_patch_list *pl, u32 cnt)
+/* Pending edits are verifier scratch. Only a built image becomes a program. */
+VISIBLE_IF_KUNIT int bpf_patch_list_reserve_insns(struct bpf_patch_list *pl, u32 cnt)
 {
 	struct bpf_insn *insns;
 	u32 cap;
 
+	/* Replacing the last queued insn can reserve zero at the limit. */
+	if (range_end_overflows(pl->insn_cnt, cnt, (u32)BPF_PROG_MAX_LEN))
+		return -E2BIG;
 	if (pl->insn_cnt + cnt <= pl->insn_cap)
 		return 0;
 
@@ -688,8 +693,8 @@ static int patch_insn_target(const struct bpf_patch_image *img, const struct bpf
  * Patching 'off' again replaces the last insn of its patch, and the insns in
  * front of it must not jump past it.
  *
- * Return the copy of the last insn of the patch, which stays valid until the
- * next call.
+ * The returned instruction identifies a jump until the next call. Finish all
+ * edits before queuing the patch.
  *
  * The caller sees to the order, to off < prog->len and to len > 0.
  */
@@ -704,7 +709,7 @@ struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
 		if (WARN_ON_ONCE(p->self != p->len - 1 ||
 				 patch_list_jumps_past(pl->insns + p->start, p->len)))
 			return ERR_PTR(-EFAULT);
-		err = patch_list_reserve_insns(pl, len - 1);
+		err = bpf_patch_list_reserve_insns(pl, len - 1);
 		if (err)
 			return ERR_PTR(err);
 		/* the last patch is at the end of pl->insns */
@@ -715,7 +720,7 @@ struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
 		return &pl->insns[p->start + p->len - 1];
 	}
 
-	err = patch_list_reserve_patch(pl) ?: patch_list_reserve_insns(pl, len);
+	err = patch_list_reserve_patch(pl) ?: bpf_patch_list_reserve_insns(pl, len);
 	if (err)
 		return ERR_PTR(err);
 
@@ -762,13 +767,13 @@ int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *pr
 	int err;
 
 	if (!p || off != p->off) {
-		insn = __bpf_patch_list_add(pl, prog, off, &prog->insnsi[off], 1);
-		if (IS_ERR(insn))
-			return PTR_ERR(insn);
+		err = PTR_ERR_OR_ZERO(__bpf_patch_list_add(pl, prog, off, &prog->insnsi[off], 1));
+		if (err)
+			return err;
 		p = &pl->patches[pl->cnt - 1];
 	}
 
-	err = patch_list_reserve_insns(pl, cnt);
+	err = bpf_patch_list_reserve_insns(pl, cnt);
 	if (err)
 		return err;
 
@@ -821,11 +826,20 @@ void bpf_patch_list_jump(struct bpf_patch_list *pl, const struct bpf_insn *insn,
 	p->jmp_back = back;
 }
 
-void bpf_patch_list_release(struct bpf_patch_list *pl)
+void bpf_patch_list_reset(struct bpf_patch_list *pl)
 {
 	kvfree(pl->patches);
 	kvfree(pl->insns);
-	memset(pl, 0, sizeof(*pl));
+	*pl = (struct bpf_patch_list){ .spare = pl->spare };
+}
+
+void bpf_patch_list_release(struct bpf_patch_list *pl)
+{
+	if (pl->spare) {
+		vfree(bpf_prog_base(pl->spare));
+		pl->spare = NULL;
+	}
+	bpf_patch_list_reset(pl);
 }
 
 /*
@@ -869,7 +883,18 @@ static bool is_short_jump(const struct bpf_insn *insn)
 }
 
 /*
- * Some jump is out of its 16-bit range. 'tgt' has the targets of all jumps.
+ * Keep only layout information while sizing an image. Instructions come
+ * from the old program or the patch list when we emit the final layout.
+ */
+struct patch_jump {
+	u32 target;
+	bool is_short;
+	bool is_ja;
+	bool far;
+};
+
+/*
+ * Some jump is out of its 16-bit range. The targets are still in the short layout.
  *
  *   goto far          ->  gotol far
  *
@@ -880,57 +905,34 @@ static bool is_short_jump(const struct bpf_insn *insn)
  * That moves the targets of other jumps away. One pass is enough: take each
  * jump for far that would be far with all jumps that it goes over relaxed.
  */
-static int patch_image_relax(struct bpf_patch_image *img, u32 *tgt)
+static int patch_image_relax(struct bpf_patch_image *img, struct patch_jump *jmp)
 {
-	u32 cnt = img->new_cnt, pos, to, lo, hi, n, *map;
-	unsigned long *far __free(kvfree) = NULL;
-	struct bpf_insn *insns = img->insns;
+	u32 cnt = img->new_cnt, pos, lo, hi, n, *map;
 
-	far = kvcalloc(BITS_TO_LONGS(cnt), sizeof(long), BPF_VERIFIER_GFP);
 	map = img->relaxed = kvmalloc_array(cnt + 1, sizeof(u32), BPF_VERIFIER_GFP);
-	if (!far || !map)
+	if (!map)
 		return -ENOMEM;
 
 	for (pos = 0, n = 0; pos <= cnt; pos++) {
 		map[pos] = pos + n;
-		n += pos < cnt && is_short_jump(&insns[pos]) ? 2 : 0;
+		n += pos < cnt && jmp[pos].is_short ? 2 : 0;
 	}
 	for (pos = 0; pos < cnt; pos++) {
-		if (!is_short_jump(&insns[pos]))
-			continue;
-		lo = min(pos, tgt[pos]);
-		hi = max(pos + 1, tgt[pos]);
-		if (map[hi] - map[lo] <= S16_MAX)
+		if (!jmp[pos].is_short)
 			continue;
-		if (insns[pos].code == (BPF_JMP | BPF_JA))
-			insns[pos] = BPF_JMP32_A(0);
-		else
-			__set_bit(pos, far);
+		lo = min(pos, jmp[pos].target);
+		hi = max(pos + 1, jmp[pos].target);
+		jmp[pos].far = map[hi] - map[lo] > S16_MAX;
 	}
 	for (pos = 0, n = 0; pos <= cnt; pos++) {
 		map[pos] = pos + n;
-		n += pos < cnt && test_bit(pos, far) ? 2 : 0;
+		n += pos < cnt && jmp[pos].far && !jmp[pos].is_ja ? 2 : 0;
 	}
 
-	/* like kvmalloc(): the size of a prog fits into 32 bits */
-	if (map[cnt] > INT_MAX / sizeof(*insns))
+	if (map[cnt] > INT_MAX / sizeof(struct bpf_insn))
 		return -ENOMEM;
 	if (map[cnt] > BPF_PROG_MAX_LEN)
 		return -E2BIG;
-	insns = kvrealloc(insns, array_size(map[cnt], sizeof(*insns)), BPF_VERIFIER_GFP);
-	if (!insns)
-		return -ENOMEM;
-	img->insns = insns;
-	for (pos = cnt; pos--;) {
-		to = map[pos];
-		insns[to] = insns[pos];
-		if (!test_bit(pos, far))
-			continue;
-		insns[to].off = 1;
-		insns[to + 1] = BPF_JMP_A(1);
-		insns[to + 2] = BPF_JMP32_A(map[tgt[pos]] - to - 3);
-		tgt[pos] = NO_JUMP;
-	}
 	for (pos = 0; pos <= img->cnt; pos++) {
 		img->new_off[pos] = map[img->new_off[pos]];
 		img->new_tgt[pos] = map[img->new_tgt[pos]];
@@ -940,6 +942,111 @@ static int patch_image_relax(struct bpf_patch_image *img, u32 *tgt)
 	return 0;
 }
 
+static int patch_image_alloc(const struct bpf_prog *prog, struct bpf_patch_image *img,
+			     struct bpf_patch_list *pl)
+{
+	unsigned int headroom = bpf_prog_headroom(prog);
+	struct bpf_prog *new;
+	u32 pages;
+
+	pages = bpf_prog_pages(bpf_prog_size(img->new_cnt), headroom);
+	if (!pages)
+		return -E2BIG;
+	if (!headroom && pages <= prog->pages) {
+		/* Keep the in-place install for small unprotected programs. */
+		img->insns = kvmalloc_array(img->new_cnt, sizeof(*img->insns), BPF_VERIFIER_GFP);
+		return img->insns ? 0 : -ENOMEM;
+	}
+
+	/* Alternate sealed images while successive passes need the same size. */
+	new = pl->spare;
+	pl->spare = NULL;
+	if (new && new->pages != pages) {
+		vfree(bpf_prog_base(new));
+		new = NULL;
+	}
+	if (!new) {
+		gfp_t flags = bpf_memcg_flags(GFP_USER | BPF_GFP_MAYFAIL);
+
+		new = bpf_prog_new_image(prog, pages, flags);
+		if (IS_ERR(new))
+			return PTR_ERR(new);
+	}
+	new->len = img->new_cnt;
+	img->replacement = new;
+	img->insns = new->insnsi;
+	return 0;
+}
+
+/*
+ * Emit directly into the replacement's sealed pages in bounded batches.
+ * Neither a complete writable image nor a permission change is needed at
+ * commit time. A conditional jump can expand to three instructions.
+ */
+static int patch_image_emit(const struct bpf_patch_list *pl, const struct bpf_prog *prog,
+			    struct bpf_patch_image *img, const struct patch_jump *jmp)
+{
+	struct bpf_insn *scratch __free(kvfree) = NULL;
+	u32 i, k, n, pos = 0, used = 0, written = 0;
+	struct bpf_insn *buf = img->insns;
+	const u32 *map = img->relaxed;
+	u32 batch = min_t(u32, BPF_INSN_BATCH_SIZE, max(img->new_cnt, 3U));
+	int err;
+
+	if (bpf_prog_headroom(prog)) {
+		scratch = kvmalloc_array(batch, sizeof(*scratch), BPF_VERIFIER_GFP);
+		if (!scratch)
+			return -ENOMEM;
+		buf = scratch;
+	}
+
+	for (i = 0, k = 0; i < prog->len; i++) {
+		const struct bpf_insn *src = &prog->insnsi[i];
+		u32 len = 1;
+
+		if (k < pl->cnt && pl->patches[k].off == i) {
+			const struct bpf_insn_patch *p = &pl->patches[k++];
+
+			len = p->len;
+			src = pl->insns + p->start;
+		}
+		for (n = 0; n < len; n++, pos++) {
+			const struct patch_jump *j = &jmp[pos];
+			struct bpf_insn insn = src[n];
+			s32 rel;
+
+			if (scratch && used + (j->far && !j->is_ja ? 3 : 1) > batch) {
+				err = bpf_prog_replace_insns(img->replacement, written, buf, used);
+				if (err)
+					return err;
+				written += used;
+				used = 0;
+			}
+			if (j->target != NO_JUMP) {
+				rel = (map ? map[j->target] : j->target) - written - used - 1;
+				if (j->far && !j->is_ja) {
+					insn.off = 1;
+					buf[used++] = insn;
+					buf[used++] = BPF_JMP_A(1);
+					insn = BPF_JMP32_A(rel - 2);
+				} else if (j->far) {
+					insn = BPF_JMP32_A(rel);
+				} else if (j->is_short) {
+					insn.off = rel;
+				} else {
+					insn.imm = rel;
+				}
+			}
+			buf[used++] = insn;
+		}
+	}
+	if (WARN_ON_ONCE(written + used != img->new_cnt))
+		return -EINVAL;
+	if (!scratch)
+		return 0;
+	return bpf_prog_replace_insns(img->replacement, written, buf, used);
+}
+
 /*
  * Build the image of 'prog' with the queued patches applied in img->insns,
  * without touching 'prog'. img->new_off[] maps each old insn to the start of
@@ -950,16 +1057,21 @@ static int patch_image_relax(struct bpf_patch_image *img, u32 *tgt)
  * BPF_PROG_MAX_LEN insns, and nothing of that size was allocated.
  * No list has both removed and inserted insns.
  */
-int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog *prog,
+int bpf_patch_list_build(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 			 struct bpf_patch_image *img)
 {
-	u32 cnt = prog->len, i, k, n, pos, *map;
-	u32 *tgt __free(kvfree) = NULL;
+	struct patch_jump *jmp __free(kvfree) = NULL;
+	u32 cnt = prog->len, i, k, n, pos;
 	bool far = false;
 	int err;
 	s64 rel;
 
 	memset(img, 0, sizeof(*img));
+	if (prog->insns_final)
+		return -EPERM;
+	/* The split layout always uses separate replacement storage. */
+	if (pl->keep_prog && !bpf_prog_headroom(prog))
+		return -EINVAL;
 	img->cnt = cnt;
 	img->new_off = kvmalloc_array(cnt + 1, sizeof(u32), BPF_VERIFIER_GFP);
 	img->new_tgt = kvmalloc_array(cnt + 1, sizeof(u32), BPF_VERIFIER_GFP);
@@ -985,9 +1097,8 @@ int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog
 			return err;
 	}
 
-	img->insns = kvmalloc_array(img->new_cnt, sizeof(*img->insns), BPF_VERIFIER_GFP);
-	tgt = kvmalloc_array(img->new_cnt, sizeof(*tgt), BPF_VERIFIER_GFP);
-	if (!img->insns || !tgt)
+	jmp = kvcalloc(img->new_cnt, sizeof(*jmp), BPF_VERIFIER_GFP);
+	if (!jmp)
 		return -ENOMEM;
 
 	for (i = 0, k = 0, pos = 0; i < cnt; i++) {
@@ -1001,37 +1112,35 @@ int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog
 		}
 
 		for (n = 0; n < p->len; n++, pos++) {
-			img->insns[pos] = src[n];
-			err = patch_insn_target(img, p, &src[n], n, &tgt[pos]);
+			err = patch_insn_target(img, p, &src[n], n, &jmp[pos].target);
 			if (err) {
 				img->bad = i;
 				return err;
 			}
-			rel = (s64)tgt[pos] - pos - 1;
-			far |= is_short_jump(&src[n]) && rel != (s16)rel;
+			jmp[pos].is_short = is_short_jump(&src[n]);
+			jmp[pos].is_ja = src[n].code == (BPF_JMP | BPF_JA);
+			rel = (s64)jmp[pos].target - pos - 1;
+			far |= jmp[pos].is_short && rel != (s16)rel;
 		}
 	}
 
-	err = far ? patch_image_relax(img, tgt) : 0;
+	if (far) {
+		err = patch_image_relax(img, jmp);
+		if (err)
+			return err;
+	}
+	err = patch_image_alloc(prog, img, pl);
 	if (err)
 		return err;
-
-	for (i = 0, map = img->relaxed; i < img->short_cnt; i++) {
-		if (tgt[i] == NO_JUMP)
-			continue;
-		pos = map ? map[i] : i;
-		rel = (s64)(map ? map[tgt[i]] : tgt[i]) - pos - 1;
-		if (is_short_jump(&img->insns[pos]))
-			img->insns[pos].off = rel;
-		else
-			img->insns[pos].imm = rel;
-	}
-	return 0;
+	return patch_image_emit(pl, prog, img, jmp);
 }
 
 void bpf_patch_image_free(struct bpf_patch_image *img)
 {
-	kvfree(img->insns);
+	if (img->replacement)
+		vfree(bpf_prog_base(img->replacement));
+	else
+		kvfree(img->insns);
 	kvfree(img->relaxed);
 	kvfree(img->new_linfo);
 	kvfree(img->new_tgt);
@@ -1041,10 +1150,11 @@ void bpf_patch_image_free(struct bpf_patch_image *img)
 
 /*
  * Move the poke descriptors and the line info of 'prog' along, then put the
- * new image in 'prog', which has room for it. The new value of an entry
+ * new image in place. The new value of an entry
  * depends on its old value and on the maps of 'img' only.
  */
-void bpf_patch_image_install(struct bpf_prog *prog, const struct bpf_patch_image *img)
+struct bpf_prog *bpf_patch_image_install(struct bpf_prog *prog, struct bpf_patch_image *img,
+					 struct bpf_patch_list *pl)
 {
 	struct bpf_line_info *linfo = prog->aux->linfo;
 	u32 i, j;
@@ -1063,8 +1173,27 @@ void bpf_patch_image_install(struct bpf_prog *prog, const struct bpf_patch_image
 	}
 	prog->aux->nr_linfo = j;
 
-	memcpy(prog->insnsi, img->insns, sizeof(*img->insns) * img->new_cnt);
+	if (img->replacement) {
+		struct bpf_prog *new = img->replacement;
+
+		bpf_prog_copy_header(new, prog);
+		new->len = img->new_cnt;
+		if (bpf_prog_headroom(prog) && !pl->keep_prog) {
+			/* Retain only the allocation. Ownership moved to new. */
+			bpf_prog_move(prog, new, true);
+			prog->aux = NULL;
+			prog->stats = NULL;
+			pl->spare = prog;
+		} else {
+			bpf_prog_move(prog, new, pl->keep_prog);
+		}
+		img->replacement = NULL;
+		img->insns = NULL;
+		return new;
+	}
 	prog->len = img->new_cnt;
+	memcpy(prog->insnsi, img->insns, bpf_prog_insn_size(prog));
+	return prog;
 }
 
 static void bpf_prog_kallsyms_del_subprogs(struct bpf_prog *fp)
@@ -2154,7 +2283,6 @@ void bpf_jit_prog_release_other(struct bpf_prog *fp, struct bpf_prog *fp_other)
 static struct bpf_prog *bpf_patch_list_apply(struct bpf_prog *prog, struct bpf_patch_list *pl)
 {
 	struct bpf_patch_image img;
-	struct bpf_prog *new;
 	int err;
 
 	if (!pl->cnt)
@@ -2163,15 +2291,8 @@ static struct bpf_prog *bpf_patch_list_apply(struct bpf_prog *prog, struct bpf_p
 	err = bpf_patch_list_build(pl, prog, &img);
 	if (!err && WARN_ON_ONCE(img.del))
 		err = -EINVAL;
-	if (!err) {
-		new = bpf_prog_realloc(prog, bpf_prog_size(img.new_cnt), GFP_USER);
-		if (new) {
-			prog = new;
-			bpf_patch_image_install(prog, &img);
-		} else {
-			err = -ENOMEM;
-		}
-	}
+	if (!err)
+		prog = bpf_patch_image_install(prog, &img, pl);
 
 	bpf_patch_image_free(&img);
 	bpf_patch_list_release(pl);
@@ -2184,10 +2305,12 @@ static struct bpf_prog *bpf_patch_list_apply(struct bpf_prog *prog, struct bpf_p
  */
 struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bpf_prog *prog)
 {
-	struct bpf_insn insn_buff[16], aux[2], *last;
+	struct bpf_insn insn_buff[16], aux[2];
+	const struct bpf_insn *last;
 	u32 *linfo_unblinded = NULL, nr_linfo;
-	struct bpf_patch_list pl = {};
-	struct bpf_prog *clone, *tmp;
+	struct bpf_patch_list pl = {}, *list = env ? &env->patch_list : &pl;
+	bool split_layout = bpf_prog_headroom(prog) != 0;
+	struct bpf_prog *source, *tmp;
 	struct bpf_insn *insn;
 	int i, insn_cnt, rewritten, err = 0;
 
@@ -2205,18 +2328,22 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bp
 			linfo_unblinded[i] = prog->aux->linfo[i].insn_off;
 	}
 
-	clone = bpf_prog_clone_create(prog, GFP_USER);
-	if (!clone) {
+	/*
+	 * With a split layout, commit installs a separate image.
+	 * Queue all blinding edits against the original and retain it
+	 * for interpreter fallback. Other images allow in-place edits,
+	 * so those still need a clone before the first change.
+	 */
+	source = split_layout ? prog : bpf_prog_clone_create(prog, GFP_USER);
+	if (!source) {
 		kvfree(linfo_unblinded);
 		return ERR_PTR(-ENOMEM);
 	}
-
-	/* make sure the patches go to the clone */
 	if (env)
-		env->prog = clone;
+		env->prog = source;
 
-	insn_cnt = clone->len;
-	insn = clone->insnsi;
+	insn_cnt = source->len;
+	insn = source->insnsi;
 
 	for (i = 0; i < insn_cnt; i++, insn++) {
 		if (bpf_pseudo_func(insn)) {
@@ -2238,23 +2365,39 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bp
 			memcpy(aux, insn, sizeof(aux));
 
 		rewritten = bpf_jit_blind_insn(insn, aux, insn_buff,
-						clone->aux->verifier_zext);
+						source->aux->verifier_zext);
 		if (!rewritten)
 			continue;
 
-		last = env ? bpf_patch_list_add(env, i, insn_buff, rewritten) :
-			     __bpf_patch_list_add(&pl, clone, i, insn_buff, rewritten);
+		/* Even a single replacement must leave the original intact. */
+		if (env && split_layout && bpf_must_abort()) {
+			err = -EINTR;
+			break;
+		}
+		if (env && !split_layout)
+			last = bpf_patch_list_add(env, i, insn_buff, rewritten);
+		else
+			last = __bpf_patch_list_add(list, source, i, insn_buff, rewritten);
 		if (IS_ERR(last)) {
 			err = PTR_ERR(last);
 			break;
 		}
 	}
 
-	if (!err && env) {
+	if (!err && split_layout && !list->cnt) {
+		/* The caller needs two distinct images even without edits. */
+		tmp = bpf_prog_clone_create(prog, GFP_USER);
+		if (!tmp)
+			err = -ENOMEM;
+		else if (env)
+			env->prog = tmp;
+	} else if (!err && env) {
+		list->keep_prog = split_layout;
 		err = bpf_patch_list_commit(env);
 		tmp = env->prog;
 	} else if (!err) {
-		tmp = bpf_patch_list_apply(clone, &pl);
+		pl.keep_prog = split_layout;
+		tmp = bpf_patch_list_apply(source, &pl);
 		err = PTR_ERR_OR_ZERO(tmp);
 	}
 
@@ -2265,11 +2408,8 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_verifier_env *env, struct bp
 			env->prog = prog;
 		}
 		bpf_patch_list_release(&pl);
-		/*
-		 * The clone is reallocated when nothing else can fail, so
-		 * 'clone' is still valid.
-		 */
-		bpf_jit_prog_release_other(prog, clone);
+		if (source != prog)
+			bpf_jit_prog_release_other(prog, source);
 		kvfree(linfo_unblinded);
 		if (env && fatal_signal_pending(current))
 			return ERR_PTR(-EINTR);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 77b157e63d9aa4d6e3533f35bb9a0f0ab9f04522..58c8cd02eb5049af39fe121a575519de6618cb56 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -552,10 +552,6 @@ int bpf_patch_list_commit(struct bpf_verifier_env *env)
 	if (!data)
 		goto out;
 
-	prog = bpf_prog_realloc(prog, bpf_prog_size(img.new_cnt), GFP_USER | BPF_GFP_MAYFAIL);
-	if (!prog)
-		goto out;
-	env->prog = prog;
 	err = 0;
 
 	if (img.del)
@@ -568,11 +564,11 @@ int bpf_patch_list_commit(struct bpf_verifier_env *env)
 		bpf_insn_array_remap(env->insn_array_maps[i], img.new_off,
 				     img.new_tgt, img.cnt, img.grow);
 
-	bpf_patch_image_install(prog, &img);
+	env->prog = bpf_patch_image_install(prog, &img, pl);
 out:
 	vfree(data);
 	bpf_patch_image_free(&img);
-	bpf_patch_list_release(pl);
+	bpf_patch_list_reset(pl);
 	return err;
 }
 
