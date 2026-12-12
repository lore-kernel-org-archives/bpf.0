Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034213;
	b=nYvKCO/6ahQqE2K4FMxEZfosOfVg5W2gec+QGW7avc/VQ95CeTOhIvtwQaMJ3y1b+5L4
	 tcnuD2aQTJAS164PvTtRzcO7k7b+0yoB24Pyw6/UBFood7RDOvvZjExVhly4MzJphECSk
	 MsZVFw7FeHBxKqUljm4xbOb+Krr6RW8Qe9AeTB38HjrOOLBEDnNJMU656Y992GQ9RKmnn
	 O2gL8OxqC5Q9CdZApeOVuO0jVYG7bRj16dMTF5QsoJIj/q8aEJN0MyWqwJOmCJj+HBekN
	 poxJJK2dYX3HWgkSgTyCBj/e7Y+35qfcLZMxITcmoMIWKLH2PMrbD60paQvOmH923mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=5bJIc7bB4Kp74o7Rh2rap+CaF8EQ4eVWavMmUZwtAjA=;
	b=j5sdquyle66kBwI29mT83qmWnXvmLcOHMCNykmTvwHG/ONb9jDfptnt4f0gWbiDKgWr2
	 XMH8OUoWqnz+utgUxmDifG7rru1l94MrvP5DpRgY1DDeSNvAySJYlrJj+TyAUtItNXytQ
	 rml9NAyvTcISlffm/ZXo0xS+xMHQFQcRQvkXTpiO3O+Z9ZQ2rS2I8VhL1p9mwG8Tip5dt
	 BLq3EeCG/XYvZk8/LvFECh0L3N3EX1LXfeliKdDb4cZu36kU7qW2LgD224ZApU1vpUAsq
	 v/q/eJpxoHa5HOPTgZLuDeRAxBE0SqnnCFP0PjCK0HQ6bcwjgraqXeAFa4IqG8y5XxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1CPOqiW;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1FE606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1CPOqiW
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5734e8b3f03so180559b6e.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034212; x=1797639012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bJIc7bB4Kp74o7Rh2rap+CaF8EQ4eVWavMmUZwtAjA=;
        b=C1CPOqiWMjlZMQqyWWDQ9WZd9kT6rnzMMq44VvdEvBypdtpnVyHHsoZ1dTi3SK5N8Q
         KgVcfjQVhGmQg4lJ47o4Ao2xPMWkBLqBvZMP/UEgOAQJm8UBM81F/lO0970hdmwRvqIr
         Ic5A42wE5oJKmHVcMM9krO9EdrRaq1vzxTQri9lcBxjzil3ANt9C5eFRuN3QLjczgFDj
         MPm2pLL8O9jZflhYGZkFQb8ivZILw5MHsow2oezZSEMbSaC2Y/6Vx2vK+ib33LGC3eiA
         bGTxm0Npjnr4fOHXENl5EPs8WOdlTyqeDHsD7ojBexzLSpFZ8PBDWivAr+18G/RSiz0Y
         c0Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034212; x=1797639012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5bJIc7bB4Kp74o7Rh2rap+CaF8EQ4eVWavMmUZwtAjA=;
        b=b+vtcPSGXBDS/utNE+gxoUxQ7bVg40hIpYKMFIcgUotF2OOhTMvi9Ci2bQ9myjh6Sb
         wsRd0IcqdyNNbtUeM61B5/9EWcgIet4Gg5TX3heqryMLBUi+0kkPnZNTSsaY5E9zxaBy
         dBo2Z248JoN1C5X3hP1ZHQHRUz/jvLVPmJzfYVvPXGon5la9EF5j/oOB6WgoYg+UfwbV
         SJuXc4/HnhZdzR2/vD9+LHo0jb2Db5xXUv/kjduH8lW+T6oa7kr3xQnisdNWSh3IVj6m
         s9dkY2FlKA/PV/sZl9zmKskOpQOKbGbghiBD1gaJkNc874VeVOnRC9vWBJI6Lc5ZzC8G
         //tQ==
X-Gm-Message-State: AB4q+uFkQO/SyJqylVrD/6gc496Gie2WI8fW3j1jPB1M9ectu/rxb/B2
	8PT45/TLRvNM/9VQfEy9/XBB4f8V1A6M6ZR/XemZ2XRzFCD16tVj4OnjPBUAVh5ISs0=
X-Gm-Gg: AZFdTZfRByP11aJkWPG595r5BBGY82MOKWFBTAkMUNfNQAvN7qdCg6nmSrn3KVktUYy
	k1nmspiTq1JByIdV6C1WrutAEbE/uA4O5N8jSPSYHZXY78xoSOO+J9Nzkf2vmLpoalvU8kndDuU
	+C0eg7dhyXguKFT3RT9HC1pGBniBYfEJpbSdsigkHuppjKM2EBccPZL7mxZo2thu3YPIX85z9PI
	LJf81gr4lZQfFpM7d2Q805CxcYEcsR+WJf4Zk7EeKvrQQZes0pS9Ur2PMPOnXHWGqHX/0u1+qYW
	/yscTQznc9cwVaaxebrRsS71JYD7stcrPgsfn6XMCg7lGSSms0rqBtkTjZBStsmMAN0Bcnb+id7
	nw+3OzqFMT1eWU9yRcnG1HLysoa5gFGrZCjloBO5+J9wmRUBX7RpmcHqWHm/JGZZYcvT914mvbo
	YIWh55VxC5cQwQo+4OTQcy+Ocsy54OM6d9JJ35RunfbXtxZcY579MIHGkOMRYoms4Z9stvdTp4L
	4prX3hnsgjxuZHz/wqExyUEawodH6sy6U3gFZ/faEdsSUIQre2cwtPotoiZIdr0d7ejlR+SILSd
	ujgQ+1beoQlF9wk9lbNIGBRDNjyvblqd3Qr0WeuuFYv4jW/bYp8fbM/URHjH8hmAfI7ubNi9i2y
	9UcceOrsNkzX0QXasBn5Z1Ad6yYA49+eVHWERuQQz37IL53ubxLyjGD3I
X-Received: by 2002:a05:6870:8a0d:b0:4f6:1499:1ae4 with SMTP id 586e51a60fabf-4fdb456addbmr571499fac.21.1797034211966;
        Fri, 11 Dec 2026 16:10:11 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:7::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddbdd9desm3304259fac.8.2026.12.11.16.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:10 -0800 (PST)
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
Subject: [PATCH bpf-next v3 08/12] bpf: Drop the unused state argument of sub_no_slots()
Date: Sat, 12 Dec 2026 01:09:42 +0100
Message-ID: <ef55c62eb3c1223f7e800aeb50a47c7b3e42ffd5.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3723; h=from:subject:message-id; bh=2/zNNK1fs+/+09KNuldBtjoGGHiLMdKytnptBnXr2hI=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumTzTWsTs7TE+w5rnPPTd5/bry7FV5mssFX4uKnnbZFaR/ e3FHKQuDGBeDrJgiS8n/fUzGJyp/B9ou44aZw8oEMoSBi1MAJlLDzvBXuNhd4w3jLNeENfsnpJjVNC cd0DkltUL06cb7E315Nh6ZyvA/tIBX8MKvF69yBN/fO1xoeTnm7d07hp83HQ9+zKcee6iMHQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

sub_no_slots() takes the verifier state that made a subprog lose its
hidden slots, but never uses it. It only sets the groups in no_slots of
the subprog. Remove the argument, and the part of the comment that
describes it.

No functional change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 2068f1f76009..6bdbf542c6b9 100644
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

