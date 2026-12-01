Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100151;
	b=eoURM/8DNI8B6EVrkOhL28/kGk5OG3R4a23b3dlWlQDhuFNHV426b8qIHCqzAiGcql5t
	 zQy9YV1cFtqyUkKt0MN6U1hw4IT9LcvPun+unpjy49DrPJ2Tj60qE50PyfZIAtYJ4b1ue
	 jfbvjMwz4By52qMVMPO9xRImYZmHZF7hoYBNcNDgx5gv+KSfOtbVF7XXjXOUmLK2hcWTB
	 vgVEDbEP/z9wBZvyO4xQHnPqD2h8CTH6z4ppXgp1ZJmZ+R+qGv3gBi+M2uR5dt7CMOw9u
	 Yfq+OmZDMCMhKg+lig0HevEslvmyGcT54aZpdYdM/vGmp1LTXbA7PXx0F+slQsndJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=sap+92hwEfCmH4aaJAhT2/XJGuAQyvev+6YFOlT1BPc=;
	b=ly84gJQh/gWKAQrF5AMTz/Y3C3hg2De1q+Dd6MX490MZ9hwjXoIERb7xdwSu2tPrWb2D
	 O1U9Wkj3I9dc1p5tGwiE0XDmIgOQNwjvsOK/UmPVq/QFB8wYMnXfpk77JSum47cb9KwXx
	 Lcb7Ec9nHPXaVuH/HUx6exGRzPwCooMrK3UyEWiE8VKWy3GsSQrWlozTD92kg0bXIVqBE
	 6hgY/CVz5xzjWBD0+zztHoUf5aJeizI4VmlkhY9x+chNhcI9ALRTe35ti7GDxNvvyJV0o
	 l8eAfoCTQIRqFJ4R7ek8HFYkujxOX00iWAoC0oJYsVFiTKeJBFF55KbhfKPMYYmEF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTw+CWP;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C347606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C347606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoTw+CWP
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-8459f7bc7c0so3949398a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100150; x=1796704950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sap+92hwEfCmH4aaJAhT2/XJGuAQyvev+6YFOlT1BPc=;
        b=DoTw+CWPfwqtOlMMiIpNccMQbsCHfI5QVxiuMYX/OfoDW/ZR1RLeqIqXzFZPqDMW4K
         H6k3Qb56Bkr3YF2VWAf+8R8EDlM9Bggm3vWDx41dTq0KHZuKQ8PMl8kqTVGkVv8JPJLw
         MSZoAoEXGLD2VNC8BOixDz72dOrWDmxLEzJVF4vIhA41J0ZQxnBTUzeL3Z5GDcKDgt2n
         ibrEZGp+VAOqfbZ9fRnjPnEY/2Q6e/56QXNY3FsO8IjxEC55rMdkjCT4zBczLS/O6iC3
         XYSjhfm3Bxu31lCObwfYyRHKHYGNx7vtocQsXV/gLxu8yXDeclVoLTkRbA7LFIU4UzVM
         mh1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100150; x=1796704950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sap+92hwEfCmH4aaJAhT2/XJGuAQyvev+6YFOlT1BPc=;
        b=TV9njfz5h9a2IiCz7LJ6zcWRBOcwpOUTtNElg0gZ9EoA4vS5PZ1rkCZScHLUElZHGr
         pl4yZR/pcmz6lcYARtiiwwuc446IrhX55EUeX29NfCmHU1QdQQ9sSrm9SHPw0L1kfIov
         Pa3IzRdYCimSsA4ZFtGKjUXPsdcove9dqj3hQv0tRNH/7gEbQXb3NJ7RdOOwWHIdEhsi
         2ghnVPoX6EnIFg4WPrqUuJmajZh7pCvWejUhmCc1OWITRxQ9h0bLRm863xr2oSJcdX91
         sRCnQ7gFk6FezXYAGta5cuJPiG64hiDww/Rl9EXBmDE2Ce/GZ0oEsBypoGaroAlAZ1Cx
         jk1g==
X-Gm-Message-State: APuU4Z8z+ceBd1K+GdwcjGNpJExlUi2ddYqiPhSSaxkmYbwcAEhwcRt+
	l6zIMLIfPLLx3tSqIiTXMz97A7Vl4KBCn+CRetbrOLzCXdDpDxb+wrn3P5qutk/g3sc=
X-Gm-Gg: AZFdTZdX5gjJtsyxWyjSlQyWDIQcWDzwc0MY0rzp8ozL3dmpxHHQoreC510pDVeYL87
	VxiqpGonVV+RVw7y1Ra4U7CQd94f5BFhpXcpAi6+EdY28pJk7uCjrV+mcqnCYN3A3EIaNdw5pFu
	RJvSJ0nIa5aItyg7fqaxI0CaTSPmuw6klqQHqzdNWQjGEu5GrZJFsyFgpJCwaziXmrdI6p9VDL5
	eA9DUtpUnKnms74jWeD14d7wn37KYRvk/h8IE1ZKa+5ReQ+CpHlKM1E8LcBQ8HWZKXNi7b9VCFf
	9rbNIIwchX9rag/oBT72B+/hKID6i8Stg11hz2zAEJo5xfhiJ9NfNokFJCzctZdTUFND2xt8Nnw
	xYUMw3r5jtpv/giQfaiG0tJTD+C4yaq01l14w2Lu/+wa2C60d1WqgkR8Rk9S0/NPPQI1dIEC+Vz
	/cj1SEijpx2QDuEz53pdWtM/Mhpx7E1XUEtKand6U3b9TngArspvBXsLiYoLEjmnrMPKiLhsIKP
	GhG+dz8NPfnfJsxmOawg0TfFxOK7FJKSH+ZjT9+U5eLnnz0Je+ex8hn6zh0VC5gv/snMFTdVOSO
	IRgRYZ3u6hyWdjF42lHBMzMYSejxfGnxR+EdJ/QoItNt+MOBI0FzeBEz9pSjkn8kHr4TtIVzD6I
	nlk6mBHjSbCfFRSJtHhIJsXX3+4Zvf3i37nUW
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr20224629a34.27.1796100150605;
        Mon, 30 Nov 2026 20:42:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f3964sm24982046a34.14.2026.11.30.20.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:29 -0800 (PST)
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
Subject: [PATCH bpf-next v1 48/73] bpf: Find at a site that a frame holds more than a landing pad releases
Date: Tue,  1 Dec 2026 05:39:15 +0100
Message-ID: <6cfcc9682569a0a297a8b65a8a858d8757cf6c97.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4889; h=from:subject:message-id; bh=50iM9SzhZQ+ITyDrvwlGfVd9kuwoslEUHjn07YTWiws=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb+GXaEUL6b4P6nfWvH7bGbs3gMFCXezWXctvD8IdF10S quLpKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEQqtzEy/BNbt+4h3xKTvJA7MQdUdo jM2n2i7pP1Wo7Y3sS2Z/JfjjAyPIqvN/g7S9P//XuXTQ1aek25BtsTuezM3thF2jj/7TXnBgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad has at most eight releases apart from the sections that it
leaves (BPF_PAD_MAX_ENTS). Each reference or lock that a frame holds needs
one, and so does a pointer in a hidden slot. A frame that holds more gets
no landing pad, wherever the pointers are.

Currently the verifier finds that late. When a state reaches a site,
visit_refs() reports "too much is held" only if a reference that has a
location would need a ninth release. A pointer without a location waits
for the hidden slots, and whether those fit is decided when the pass is
over. That is too late for a loop that acquires a reference in each trip
and has no exit but a site:

    for (;;)
            p = bpf_ringbuf_reserve(&rb, 8, 0);

A leaked reference is normally found at an exit, and no state of this loop
reaches one. Its states hold one more reference with each trip, and the
program is rejected only when the budget of the passes is used up.

Count what the frame holds when a state reaches a site, before anything
else. If it is more than a landing pad releases, the verifier cannot
generate a pad for that state, and a path-sensitive run finds the error
after a few trips:

    landing pad of may_goto at 12: conflict: too much is held

A lock taken with bpf_res_spin_lock_irqsave() is two references and one
release, so it counts once.

What visit_refs() reported until now is a different case. No single state
holds too much, but the states that reach the site hold different things,
and each needs a release. The log now says "the paths to the site hold
more different things than a pad releases" for it.

A may_goto of the program is about to become a site, and a loop whose only
exit is its may_goto is then such a loop.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  3 ++-
 kernel/bpf/pads.c            | 16 ++++++++++++++--
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 46cb7baa46bc..1d4860542c42 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -485,7 +485,8 @@ enum bpf_pad_class {
 enum bpf_pad_conflict {
 	BPF_NO_CONFLICT,
 	BPF_CONFLICT_SECTIONS_DIFFER,
-	BPF_CONFLICT_TOO_MUCH,
+	BPF_CONFLICT_TOO_MUCH,		/* one state holds more than a pad releases */
+	BPF_CONFLICT_PLAN_FULL,		/* the states together hold more different things */
 	BPF_CONFLICT_SLOTS_FULL,	/* the function has more hidden slots than a pad releases */
 	BPF_CONFLICT_NO_RELEASE,
 	BPF_CONFLICT_NOT_ALWAYS_HELD,
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 8f675995da71..57cbeae78edb 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1236,12 +1236,21 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	const struct bpf_reference_state *ref;
 	struct bpf_pad_ent new, *ent, *prev;
 	struct bpf_pad_nulls nulls;
-	int i, j, arg, pass, err;
+	int i, j, arg, pass, pos, err;
 
 	/* the pad of a call runs after it: its locations are what is live at the next insn */
 	insn_idx += plan->kind == BPF_SITE_CALL;
 	for (i = 0; i < plan->nr_ents; i++)
 		plan->ents[i].ref = -1;
+	/*
+	 * Each reference needs a release of its own, also a pointer without a location, which takes
+	 * a hidden slot. A loop that acquires in each trip and has no exit but this site is
+	 * rejected here: no state of it reaches an exit, where a leak is found.
+	 */
+	for (i = st->frame[st->curframe]->entry_refs, pos = 0; i < st->acquired_refs; i++)
+		pos += !i || st->refs[i - 1].type != REF_TYPE_RES_LOCK_IRQ;
+	if (pos > BPF_PAD_MAX_ENTS)
+		return BPF_CONFLICT_TOO_MUCH;
 	for (pass = 0; pass < 2; pass++) {
 		for (i = st->frame[st->curframe]->entry_refs; i < st->acquired_refs; i++) {
 			ref = &st->refs[i];
@@ -1269,8 +1278,9 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 			ent = match_ent(plan, &new, !pass);
 			if (!ent && !pass)
 				continue;
+			/* the states together need more releases than a pad has */
 			if (!ent && plan->nr_ents == BPF_PAD_MAX_ENTS)
-				return BPF_CONFLICT_TOO_MUCH;
+				return BPF_CONFLICT_PLAN_FULL;
 			if (!ent)
 				ent = add_ent(plan, &new, plan->nr_ents);
 			if (!ent)
@@ -3024,6 +3034,8 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
 		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+		[BPF_CONFLICT_PLAN_FULL]	=
+			"the paths to the site hold more different things than a pad releases",
 		[BPF_CONFLICT_SLOTS_FULL]	=
 			"the function has more hidden slots than a pad has entries",
 		[BPF_CONFLICT_NO_RELEASE]	= "the program can call nothing that releases a resource",
-- 
2.53.1-Meta

