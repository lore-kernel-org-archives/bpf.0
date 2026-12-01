Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100110;
	b=fuZ0ny6SWC2MGZnqPNoF3xV4iX0iR88Y5bNsq2txBZjfZs8UKuqUIA68LZV9/nFYSu/R
	 xV6JlKBy0c0MrZ/2e9ENHIdRes/Feqy6Zf4hL3V55fbOKy1BhJbeWF5jQY3EgfXm173Ix
	 NHgivXdRNPRtLpr6/00s2+iWHi20zM0VQedcOZiCp7tTM2Dw2llmXJbm7xoexFOuB5xWn
	 yKjvD24vBPrdWc2o89vFaEqdhWdiCz9U8jYNZ9psmNaJEaIqTdB44Eq2sAPCZgl3sq4/t
	 yyYcEZW78H3mWcWVq2bUHfWxgFpJ3U1uF6ANC6STPNTrICgZTE0euZCgR0IkoQWgn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=nGNmeSJzHUzEygB8GKbe3TfzGIOjxCI2kqGeqtmHjRM=;
	b=O9dIPkOl3w8ekfFPo0RTmXK6jIutVUQJbLPQSHPqqEJFxtrBh7Z1jIGa5RuZVMvIT593
	 0Vr3AECWz2/fcSVuw02LsBf2wRZZG/mIOCq911DIwSBUjA+rCHWgH+NfQXvaNE2U58eEf
	 XqFJ+Sf71bJdumPpeZMALLg+3CJHxCnvjFVIh7DsTNqMvPHuNP5AucC6+/1e61++xCzrk
	 p3vIiWykRd8UHo9ChAaJtf6eeXg3bNT9yhsFCvppd64lmPgXiOA7iPsvHGCS0APNdZMNB
	 geJJuDB0mBD/arAllkCmMSa5GGEn7v/VceMIHCaj0gux0qQuHVTHo/ZKoLEzLREKLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cp4mrlaW;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819BE606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cp4mrlaW
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-4a86da07919so3959537fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100109; x=1796704909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGNmeSJzHUzEygB8GKbe3TfzGIOjxCI2kqGeqtmHjRM=;
        b=Cp4mrlaW15lHp6hVXzAxsdwDgvPHjf6WXH+VdEfz0xP6Mc4gb0sjhMZATP0mCRIb+k
         dYuaIaSvNTIXYg8ITx3zLTnmleXstL6oDYxOQ26QWZvMUHo0i7snGdMWtL1TWvyqUh63
         YHEaxk+4NUqalE9yo36+Ouq7g6s7IW2mYvYtE1yb6Kr15A9y5Xsuv6dTzdB0+HzrXYWP
         SmJ7MwlCWgLeDs8x9KHFqzha/qPEJyackZGiOUGaTl0kxyEXnOa7hPHeKUwhAS/+RYux
         lwNLUDG7AQjQYAEXDF80zzy0eZ4DFukUGGHXSw3iSn2NJyoYfX/1Md5ylB1gRZbaS0EN
         ct2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100109; x=1796704909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGNmeSJzHUzEygB8GKbe3TfzGIOjxCI2kqGeqtmHjRM=;
        b=1+g/Xnta4H2TRydQB1/R+2LutTJhSUPQBHYVFeMIsl0BrBYqxsPpMrMrTBKccOJhn1
         FyX7ryxrXU0WnnjSzx9JsUJBp1Gm6XzgAGmEQxuah28qmO1VSTA+uzWiOHv0SDo3S6OJ
         l+gKxYhwYKnsiEQrug+RM20g+UhSSsqhbOQ9Xi6yPaag3jOXEDXlQUUnols+S4H3Xaoc
         4spIEJXPq0neVtmifMZzFeMu28DtDBtcdd9ITnLdwqLncvM8ANd+mugtpJeySIgU2pBD
         ygg9IYpCNl6Q2CxhgQRzYZquI5vYOkM6xA7ogIPB/YE51KoWD9FV0cZgydNbLL9acmBa
         uaZQ==
X-Gm-Message-State: APuU4Z/aJZauky7FNB8EmwyQmFiAGNkChPOJAR5PNQ4WkxY7tcEK8Vd3
	InKHfrCOFyfjS3bIeZIc6Qw0GD18PRf+gv1qN4ePMB6MuPg3jHXiRmdeZ6etElHmbfY=
X-Gm-Gg: AZFdTZeV04c3w9iW/SpX+NRM7S0ePk8WFXhGZVkjURKdJxq+69TgWB/IlOxFqCDizLE
	2KIWHqOLNfjuQDweu0UD6ukjsKBi1BcE6vAjihg8hxAtARGm/SKPjrxVMiKhF2mI6rVH04cgQYg
	7jicg2Y7z79eTP+lTQi5yCOyskyll7uflVQKGOuusf5n5uDWk5LaDsed7rNU1S9xQt7htVuZEip
	OFlEbHKJ3qIBZjKiFALsJMgeHavh7bPSBK+iJzkv/cDbUe2IYk2xa4MrCBxI1YWLu9CnvVGWvXz
	8muiJW4n8fPY/pIhIaSvR8S7igKU3PvNszdE/Ivx0eI9rcR1BShzk4T7jEQjMYeT5sQHtgiSzln
	+0sVHctWmviNEp5pn3y1BJVu65uCHmydevW8MSkJRxEkLr56N+vyNH46dPZmR69upREDJ5lq6jk
	/wIbp1s1ymvPf2kz/O5o+PxmXoSFSHxCPSgQ4d1V6kSKEMEEjJpFAQ8XA37DWD4WKNrI+Fzg0Vb
	h/YRHuecU5Pk6OARRuRSCv6PYnr1qLRX4v3kxnNbwQeGleogQU/W+7TgGNecAwr0/6kAtWXKIYr
	MNFAO665ok7IbzBsEtMJNoGdnaUggCXD2uDw0tXAtsSXh0WVrUOD9ogH92H92lXrq2aQXl/pLNj
	hzA0u26TLjqyoYJy6qEaCXlaQI11zIkKP25Y=
X-Received: by 2002:a05:687c:43ce:20b0:4c6:8d1e:b299 with SMTP id 586e51a60fabf-4c68d1eb4f6mr16364625fac.36.1796100109519;
        Mon, 30 Nov 2026 20:41:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:e::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm32482308fac.11.2026.11.30.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:48 -0800 (PST)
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
Subject: [PATCH bpf-next v1 35/73] bpf: Let a register be the location of a lock in a global variable
Date: Tue,  1 Dec 2026 05:39:02 +0100
Message-ID: <a9ef564d41d3b17272dee886888db87213cb6b02.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2744; i=memxor@gmail.com; h=from:subject:message-id; bh=YLxRe5GJ0czbJFFKe874Zj/KGRAzBv1KrZZClASMiqw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb36ckMG+xDlxp6Y2WhwJvRg1S1jp0Nn3ojdPFGxvzymL rmXsKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQCfjIyvDmV5+D/XfRCssijz0xfvz wxnJf1Xi/oaEHPnai8d28zIhgZtt6/svvveR3+LtWUfQf0r12cpLfg1ZTwHSsbnff46S2QZAIA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a landing pad knows one location for a lock in a global
variable: the address of the variable, a constant. That fails where one
insn takes one of several such locks:

    lock = qa_q_lock(fifo->idx);    /* &qa_q_lock0 .. &qa_q_lock4 */
    if (!lock || qmap_spin_lock(lock))
            return;
    taskc->fifo = fifo;             /* arena */
    ..
    bpf_res_spin_unlock(lock);

scx_qmap has five such locks and one call that takes one of them. Five
states reach a site under the lock, each with another constant, and each
lock is held on some paths only. A constant is never NULL, so no test in
the landing pad tells which lock is held. The function gets hidden slots
then, which are stores on the normal path.

The program keeps the address for its own unlock, in R6-R9 or on the
stack. Let that register or stack slot be a location too, as it is for a
lock in a map value. All five states have it in common, so the landing pad
is 'r1 = r7; call bpf_res_spin_unlock' and needs no test.

The constant stays the first candidate, so where one lock is held on all
paths the landing pad is unchanged. Where a lock is held on some paths
only, a register that is 0 on the other paths now tells the landing pad
whether the lock is held, and no hidden slot is needed.

An access to arena like the store above is about to become a site.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 985369fbb57c..60de6a42c756 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -713,8 +713,9 @@ static int find_lock_cands(struct bpf_verifier_env *env, const struct bpf_verifi
 			   int insn_idx, const struct bpf_reference_state *ref,
 			   struct bpf_pad_place *cand)
 {
+	struct bpf_pad_place kept[BPF_PAD_MAX_CANDS];
 	const struct bpf_map *map;
-	int i, off, nr = 0;
+	int i, off, nr = 0, nr_kept;
 	u64 addr;
 
 	/* a lock in a global variable has no id: the only value of an array, a constant address */
@@ -727,7 +728,10 @@ static int find_lock_cands(struct bpf_verifier_env *env, const struct bpf_verifi
 		cand[nr++] = (struct bpf_pad_place){ .loc = BPF_PLACE_MAP_VALUE, .at = i,
 						     .delta = -off };
 	}
-	return ref->id ? find_cands(env, st, insn_idx, ref, NULL, cand) : nr;
+	/* one insn may take one of several such locks: the program keeps the address to unlock */
+	nr_kept = min(find_cands(env, st, insn_idx, ref, NULL, kept), BPF_PAD_MAX_CANDS - nr);
+	memcpy(&cand[nr], kept, nr_kept * sizeof(*cand));
+	return nr + nr_kept;
 }
 
 /*
-- 
2.53.1-Meta

