Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968257;
	b=EKr47y7s+PQeexzgIwMS63uyji4dPAYY2kVEVWtNLO+Ig3vEeQrr6eOZpKfE0AJfiFHl
	 iK3bgKAW9uvqGvCDN4p1Jhf3uaUWPqSODNcHvUtjHEr7i4T5TCdZCmUiqzTSvV+iDIQYH
	 84UAoCAbXdi9YOd2U3leRXYVLxThQtAJGlZ68Gysrb8Nide4fkBVVi85SpGWCjUr8NYwD
	 jfhtjkLxMMZsggmvtLxIVlKJaQIXhXV00OchVSvRdo3Kpz6HP/qwSmxWL72rNhScnIy6k
	 5K6fOv49N2Jg+cyjgT7UHKLq5UqDOAne6KRW3hsqZ5bTrCNz1TCqV8CmxNJ8Lldw0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Mg/EgKsmkSqcgF8Z8jNcvvOz6cqowkN6pUQINFOywHQ=;
	b=VCWZl5BED4XFcMSkU05id7nRuyHLdHQN0YLw89MDhpNIiEXRYrFu5kpR/Gk5iP/yQdSI
	 q+mO0c+v7XE0FtVi547i8poD36qadgB4xc0FrmbXcIQWSwDQ3z9KaPpmPcs0O2m6+/pdc
	 P7HEM9ywnmCogYM7HaTeUOBFPAn2f0to5bIAaOctGxBJfyYl3CKCR5dWSy3IcdChRz/RD
	 rbdUJiyWc8Vcg88EIh0A2KtAxLy/JENGMSqXUNl9xDO3yH/tyfHmDq7j+8Sh9bs03AzYO
	 jQMCDI7vNTFkcB3eQTqLtQ9zXGRTxm0U5G/sQoGQlPjnQz2xa0DEk/2r4OnEPWaOskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZ852nep;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC974606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC974606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZ852nep
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so240490eaf.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968256; x=1797573056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg/EgKsmkSqcgF8Z8jNcvvOz6cqowkN6pUQINFOywHQ=;
        b=nZ852nepGsCH37IY4grQaiqJzGNq0SUfUeOidnTM4hxnRgKrycxdjgrY+xuTkj6lX0
         Gkp9rel2sfyIOGKyO7VhasqwfwBtB6VuWoOgLOq4VlD7CKP7bEGGqwKsmq/J2l5ZxMyp
         5JAOH/Dqha9iCakZlLrV1sIcCkHNe9YZX/3iLXpbguO7NQEFVkyY+atiD3S9+NeG7KPl
         lgk1o2lDyNsQY37jw0ngXWqRCpOwAn0PSugAz/tNhp9A6cFCYD3yWsm4Uu0sjO1+HtwM
         e3ZbgHSaaimkPus6Mr5Wjddw58FwXZZbU4/zgsfSvOZ7IGC5LqX25A0f6ezT0tY+LBS+
         FTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968256; x=1797573056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mg/EgKsmkSqcgF8Z8jNcvvOz6cqowkN6pUQINFOywHQ=;
        b=bkdz2lW+25lYHAM/Nb15ld37AioQo9m2m1PCCEzAE9nKeZLRauoA6FTzOTreUgKpZN
         lbff5UQMpzM7gmEU8fWzaGt6+ydzL1++F44XLl3X4PouZ5LLwYe4Y2Y2PzTF/xbdrwu8
         dCETuR020P5JISGiPgl6F8PKDqPgwhkFWIrqV0t9BPSRQBsAA69OsdLE9IWyntSu18BX
         DjlJTwfCqXK4u1Q2FAZo5EJhl+Fr10QWkVXw97WqXIE+2Jpptka33otDAxuREJHKnkwE
         PLI/0VpCn4xvsZGJeg0wSI1ZYBbx37Hns9CKgUPBiJpHzSp25t3mjwkYP+bLDZ3Qxrkw
         BLPQ==
X-Gm-Message-State: APuU4Z+PMPtsXTKjK/O6BdlS7dQTK2YrRAKyVi+iKNRjR0+zkoQ9u6uy
	RNWss0GdbR+qyCb51o4/KkIO4a8vyo7/4CgtR/TGY1qE9/H7sxHGnyfz9B6rp8SJ+TM=
X-Gm-Gg: AZFdTZe+dxnkf8DohW0NCCGS4fE5hLlrSqXCin8ZoNN0T/pe4V6ReWoAVwiAzO6CwXR
	eIHsu5PuAyZd1hiX6+laaMigz0+rryr3iuefhXrCQXuSkzklD0higUJ5OlN8u187TL76q9iMEhd
	CoKGP0kQAhWAPoor/6AAJZRzoSjmkHXRVgfmaesDt3Ia4CeqSbaKkX7ZAcpOrLodwqMb4egeuwY
	OZJQgjX00qxX/46vFCXXqVPrqrniXrww6TJgfxH/oDUrQ7pdlYeJSKCTa4SEh/NlyDc8fq4w6Ft
	2I6x3F8BSRIvxWgoTD3V8x5QFdBU1Z+jBqUh0ESTm+UvGa2YIjD4UhJcz6RYZP1Rw3pTxvwD1T1
	DuFIzUuuVtFYfVaQmoZPZBSYPJ2hGkn8lv696zax/V2f/iVqs8M3nXiL3HUxaNcaj99HqA4IpVa
	xOsCYiaaKH6Vd/wyZ/JmWru1mE7eK2UxzqdMPsxUrgGhjh7Npke5zsSpUbvpw2xPIeG6NEO214Z
	OPbQu9n+RgYC0VK/L8C3ldnPV3S55JjNxsZSCxlqY+y+ZM75jwLPvfKsJIYBIroaxNXHSjVioSz
	5yFpCASQzGVhMLxMxm6t+xPBBnJOQ9Ujg/XnaUcFdWpiJe7nEL+jQdVY86GfP5wlexNLGD0x2el
	ZOGELvt89O+1/g0+dJqzNqMj1MvVkAzEJaBnDSExg+O5JAtK0VsnNHZwRqf8=
X-Received: by 2002:a05:6820:820:b0:716:bfdc:a07f with SMTP id 006d021491bc7-71c4cf1bd19mr1303006eaf.15.1796968255785;
        Thu, 10 Dec 2026 21:50:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:51::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f9cfsm603740a34.13.2026.12.10.21.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:54 -0800 (PST)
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
Subject: [PATCH bpf-next v1 08/12] bpf: Drop the unused state argument of sub_no_slots()
Date: Fri, 11 Dec 2026 06:50:23 +0100
Message-ID: <05073c58dd61acc874b327b4363cae72e5f96c2a.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3776; h=from:subject:message-id; bh=en0tZqZjvnZVzJd89BVZ8AfcV2PS/JSvc6JTznwx3X0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6ry3YTyNdfZte2qYdGs7bP+6u/fDjl5DI4ReTHO5+MNXg 69/ZUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgInsZ2f4p7b+6YG8548YOB0CusUyhe UUd+UaRxzy5+xW3Hfm+0WPrwz/60/KPLDMLKthE9nguZ/lY/okEdM9Hv1Ss1m0VpfNFdLmAgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

sub_no_slots() takes the state that made a subprog lose its hidden slots
and does nothing with it: it only sets the groups in no_slots of the
subprog. Drop the argument and the half of the comment that names it.

Fixes: 61b90f8c27ec ("bpf: Let hidden slots follow what a subprog does for its caller")
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index a348fcc26853..1646a2e79378 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1372,9 +1372,8 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	return 0;
 }
 
-/* @sub gets no hidden slots for @groups, for what @st did */
-static void sub_no_slots(struct bpf_subprog_info *sub, const struct bpf_verifier_state *st,
-			 u8 groups)
+/* @sub gets no hidden slots for @groups */
+static void sub_no_slots(struct bpf_subprog_info *sub, u8 groups)
 {
 	sub->no_slots |= groups;
 }
@@ -1391,7 +1390,7 @@ static void took_locks_no_slots(struct bpf_verifier_env *env, const struct bpf_v
 
 	for (f = 0; took; f++, took >>= 1)
 		if (took & 1)
-			sub_no_slots(&env->subprog_info[st->frame[f]->subprogno], st,
+			sub_no_slots(&env->subprog_info[st->frame[f]->subprogno],
 				     BIT(BPF_PAD_GROUP_LOCKS));
 }
 
@@ -1416,7 +1415,7 @@ void bpf_pad_states_meet(struct bpf_verifier_env *env, const struct bpf_verifier
 		fb = b->frame[j];
 		sub = &env->subprog_info[a->frame[j - 1]->subprogno];
 		if (fa->took_arg != fb->took_arg)
-			sub_no_slots(sub, a, BIT(BPF_PAD_GROUP_REFS));
+			sub_no_slots(sub, BIT(BPF_PAD_GROUP_REFS));
 		if (fa->args_off != fb->args_off ||
 		    memcmp(fa->arg_refs, fb->arg_refs, sizeof(fa->arg_refs)))
 			sub->arg_refs_differ = true;
@@ -1612,7 +1611,7 @@ static void left_of_caller(struct bpf_verifier_env *env, enum bpf_pad_class clas
 {
 	const struct bpf_verifier_state *st = env->cur_state;
 
-	sub_no_slots(&env->subprog_info[st->frame[st->curframe]->subprogno], st, BIT(class));
+	sub_no_slots(&env->subprog_info[st->frame[st->curframe]->subprogno], BIT(class));
 }
 
 /*
@@ -2127,13 +2126,13 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			sub->no_slots |= GENMASK(BPF_PAD_NR_GROUPS - 1, 0);
 		for (i = 0; i < BPF_PAD_NR_SECTIONS; i++)
 			if (frame_sections(st, i))
-				sub_no_slots(sub, st, BIT(i));
+				sub_no_slots(sub, BIT(i));
 		for (i = 0; i < nr; i++)
-			sub_no_slots(sub, st, BIT(class_group(ref_class(&ref[i]))));
+			sub_no_slots(sub, BIT(class_group(ref_class(&ref[i]))));
 		took_locks_no_slots(env, st, callee->took_locks & BIT(caller->frameno));
 		/* the same for a reference that the frame has released for the caller */
 		if (callee->took_arg)
-			sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_REFS));
+			sub_no_slots(sub, BIT(BPF_PAD_GROUP_REFS));
 		goto out;
 	}
 	for (i = 0; i < nr; i++) {
@@ -2161,7 +2160,7 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			section_ent(&ent, i);
 			note_acquire(env, sub, call_idx, &ent, 0, max(before, 0), true, true);
 		} else if (d) {
-			sub_no_slots(sub, st, BIT(i));
+			sub_no_slots(sub, BIT(i));
 		}
 	}
 
@@ -2174,7 +2173,7 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 			     count_refs(st, caller->entry_refs, callee->entry_refs,
 					BPF_PAD_GROUP_LOCKS), true, true);
 	} else if (nr_locks) {
-		sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_LOCKS));
+		sub_no_slots(sub, BIT(BPF_PAD_GROUP_LOCKS));
 	}
 	if (callee->took_locks & BIT(caller->frameno))
 		takes |= BIT(BPF_PAD_GROUP_LOCKS);
-- 
2.53.1-Meta

