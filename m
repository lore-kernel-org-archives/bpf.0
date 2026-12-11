Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005039;
	b=OMikmlH7hBIOR4p+zP3HTKgGPigUYjXi1GE8MAx1ZH/u5uUw0Zg1NAd094b4k4C887+b
	 WHzP84F7LBbzBKTZmvinQcYq4KM7zJ8+c6dsFHajZ4b5sSt7Ddcn5gzPJrX+Hn6koFq3W
	 RjUf7KW9E4b6IPkv6rED2j/VBPFZLc22xYx8wARRkJ9CsgXgWJh4uRvc4OCwsXlSkIeTZ
	 QIjraghyZzbf91qGz6L3TiBTrhsmRKATOxLh9i3GHT1uujF3WM+KCCVfH+4uFtqhayLRR
	 yds2FzPDUSrFIpLTe9EmOOR8jtIcc3q5UQlGgZmxbRK1irvPZaSv1uRQE0VY8T2K/9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ajvczopenu559f3ls7U7uawyivFSoE/2xToPGApg954=;
	b=lwUK4JvS8PPjLhJ30Z6El2tG9O4dX9/Evpr66VYdCBlPhk8Y79sv/a24QknFqO1tVl6D
	 r83X3hbiZ8hLMXqSngRboGOPxSnE04fK3qRV6HFMB/35nVlgPmrWxE5oBCZxFRR79DYtA
	 oUUaLifjWb3qGWbWIj98S3LwvI9THvfox/A/EECaskTV1uRXylxLzFC02nHYPGyZN1RoG
	 12RX9W8m3TNPw9twska/GnovEpKFIRmnhLqWuSMjSUOGXNxjasBSzvvFiMyksyJAX5r/g
	 ZVuqBmcwJSgKRAwI77fkHJcbqOvXGmtI4pbL/Upuez/nrx+05SS/mEhZnHm3bxPng7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAEo2H6r;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827AF606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAEo2H6r
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso289169a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005038; x=1797609838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajvczopenu559f3ls7U7uawyivFSoE/2xToPGApg954=;
        b=aAEo2H6rwGgZcWzUSmyw698JjS1+iH46Yhht1oqO1T5fhy/eYQbrPODBcH4EU9Xptc
         /0b8l1k1DuxwxAA4huC2yQaB8LdySbiioKUcVV5lG0UWV1b5kKBb6lXOEjgcGIKXJ9zA
         RhmpRVWuCScQhOxvxr4pTobhOqvzBmfmfnaUipjrQRzNCItwsTIzRlct0hY053oFFyHI
         UR7AN2GlCtqNwHBWb2btB7h8sjk8nDv5yxMUZAKJGHT1381nOTotGLWEPgVDmvQIs6pC
         6XwUeK/xm4/DaqZfRwY8g+R18U3RBUnWH0PoLA7SVElubNXgEBd6ZMbMJJ7CenPWUdlO
         woDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005038; x=1797609838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ajvczopenu559f3ls7U7uawyivFSoE/2xToPGApg954=;
        b=PH6jhdHxuDFvvqWuh5FdRUxEp7GFNUy4Y5hlaS8M6N4HVhcBJ2gkJjPyQA4hoqm7L7
         dFFKpGII5BBVROLllfK9n8Vu2jHDnGTN0zA6y2skXK/yk3Gq23sfP/e7ZEBmlLJ3yTXm
         /6tzg9syKRFcPbknib1V2CJIorw+VcoHHG8ei+4qmYcF9UO9Tiw7Jw+BKKnxkrUQClAt
         I8vW1b3vzbqy6vuAbP3vuETgwzBBbJZgsleTtYW/yt2GynPhCAbykqvDku/kEaGXEPJO
         uhl80tcjn/7F1NfjiX188D1hw6ev9diYK2D18g7/0eQnA6plGpHw+uH6maA8O1QVDnRY
         lAxw==
X-Gm-Message-State: APuU4Z/MbMp+CgK1p3EODmxjjPUE+orgKfflxnsVIN0GQxFzzpgBbDh1
	CdSLg3h8Sl/LwGrQgGVmCkFivD0cDBGVp3RN5fEpUGCQy/DZHUZstHzPm/HbsUCDysc=
X-Gm-Gg: AZFdTZdykAMYTUfUlFuXZkz1GaorRAOsURfrjPSjNd8eZsm4KcWS+FtvKKEdn0CPFBO
	NlA+dXGoRTySHYU+ejtbqCS4iGOZZxttLrKmScym/nqq9RrvMgZx6GRS/WhwnfrK2YuqOARcidV
	OY0Ln8w4PMzB5GqFnhQonNz5fCU1E6D9Afl9/2XESAxQAywB4Bh4mLiVL2sX/DZq/mfu17YA7a9
	/yt/N9j9NrA2BheMDcw3gSEFfh9gjxeGZ7aKpZ1Jo7lzDCPaSyMudV2SCwsY89192DVDAOimVH3
	zskdQJL+voaj+2ZIqAsY3CZ0UccajVYC6qRnOCH1zlweZWqV19X+h9/87bWPy8lsg3bjBJFN5d0
	NpWrsRRRmSCtO+ZGgOUkJBNg1i2+fvtSg0Y8NmjccAQr7OCasASwj/yB/xWZNa8SKAxQ6QEgbot
	UTqiC2QEppDZg4RrdQaolqDxNYJyVqzVFMxv8OlNVxjRsdWRx+m9ogHxyEXEiPnG65uHLa4a/eI
	w00QlKCplmNzf6MJYuc+Sfz2/EXqU0XAT7gB142fQ36N3db/gKNkxiFJ6XdjAcLT4Ad8UueFIRt
	FewXN0biddKnF7dkLVeFwMZBUKkIAJRW85pt35PtTjrj1qo7bC9u6EnhinxcP7XartKhI4KJWLd
	6nNt3qVxppNmE2mXU3NN4Ksdfvadss0yWDRyY
X-Received: by 2002:a05:6830:2406:b0:864:4f17:868b with SMTP id 46e09a7af769-8645be03439mr3288298a34.1.1797005038379;
        Fri, 11 Dec 2026 08:03:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460cd2f99sm1891762a34.4.2026.12.11.08.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:03:58 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v2 01/11] bpf: Try a hand-over when a frame holds more than a pad can release
Date: Fri, 11 Dec 2026 17:03:44 +0100
Message-ID: <086d9f0ac7fd62035340cf7f54a6b76fcb0ad661.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5038; h=from:subject:message-id; bh=/UXNHmxAyHt9A9kUC3RTNUfxzjdEMIkUKTAi9OZrEpg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6cQHvRaVqxVUKi+x0OM4/5PO0P2Z5pi98YdlO68aPZX9X fHvTUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIkkr2P4n3i8h+lswIFPOxnT3wlMUF 9dyq772JujbruclOukm2ftLjIy9Boe0tpyY83Om9aR/xR6ns64pB3pLz/tYmWn3d+J7w/+YQYA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A landing pad can release at most BPF_PAD_MAX_ENTS (8) resources. If a
frame holds more than that at a site, visit_refs() gives up with
BPF_CONFLICT_TOO_MUCH and the program is rejected:

    landing pad of call at 44: conflict: too much is held

This also happens when the callee releases one of the caller's
references and the caller keeps no copy of it:

    /* eight iterators live on the stack */
    t = bpf_task_from_pid(1);
    if (t)
            wait_and_release(t);    /* loops, then bpf_task_release(t) */

Such a call can hand the reference over to the callee. The landing pads
of the callee then release it, and the caller is left with eight
resources at the call, which fits. With seven iterators this already
works: the pad of the call has no location for t, so the next pass hands
t over. With eight, the conflict is BPF_CONFLICT_TOO_MUCH, which
conflict_of_ref() does not count as a conflict over a reference, so the
hand-over is never tried.

Return true from conflict_of_ref() for BPF_CONFLICT_TOO_MUCH. The same
value was also used for a frame that is inside more RCU or preempt
sections than a pad can leave, where a hand-over does not help. Give
that case its own value, BPF_CONFLICT_TOO_MANY_SECTIONS, and keep its
log message. A program that still holds too much after the hand-over is
rejected as before.

Fixes: 1ca549a0e11c ("bpf: Find at a site that a frame holds more than a landing pad releases")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 6 ++++--
 kernel/bpf/pads.c            | 8 ++++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index afb6fb2ba7ef..412087908d5c 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -505,6 +505,7 @@ enum bpf_pad_conflict {
 	BPF_NO_CONFLICT,
 	BPF_CONFLICT_SECTIONS_DIFFER,
 	BPF_CONFLICT_TOO_MUCH,		/* one state holds more than a pad releases */
+	BPF_CONFLICT_TOO_MANY_SECTIONS,	/* one state is in more sections than a pad leaves */
 	BPF_CONFLICT_PLAN_FULL,		/* the states together hold more different things */
 	BPF_CONFLICT_SLOTS_FULL,	/* the function has more hidden slots than a pad releases */
 	BPF_CONFLICT_NO_RELEASE,
@@ -1933,8 +1934,9 @@ struct bpf_verifier_env {
 	bool could_take_refs;
 	/*
 	 * The last pass with an error had a landing pad that has no location for a reference,
-	 * cannot tell whether it is held, or can call nothing that releases what the frame holds,
-	 * see bpf_pads_note_causes(). Only then has try_more() more to try than a hand-over.
+	 * cannot tell whether it is held, can call nothing that releases what the frame holds, or
+	 * has more to release than a pad can, see bpf_pads_note_causes(). Only then has try_more()
+	 * more to try than a hand-over.
 	 */
 	bool ref_conflict;
 	bool handed_back;		/* what was handed over was taken back, see try_more() */
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 25455fd508d8..78ee643ac2d1 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1469,7 +1469,7 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 		nr = frame_sections(st, class);
 		out = sleeps ? caller_sections(st, class) : 0;
 		if (abs(nr) + 2 * out > BPF_PAD_MAX_SECTIONS)
-			plan->conflict = BPF_CONFLICT_TOO_MUCH;
+			plan->conflict = BPF_CONFLICT_TOO_MANY_SECTIONS;
 		else if (plan->visited && plan->sections[class] != nr)
 			plan->sections_differ |= BIT(class);
 		/* no hidden slot tells how many sections of its callers a frame is in */
@@ -2751,13 +2751,16 @@ static u8 plan_needs_slots(struct bpf_verifier_env *env, const struct bpf_pad_pl
 /*
  * Is the pad of @plan impossible because of a reference, BPF_PAD_GROUP_REFS: no location holds the
  * pointer, or nothing tells whether it is held? 'no_place' is always about a pointer. Otherwise the
- * reason is that of the first release at which settle_plan() stopped.
+ * reason is that of the first release at which settle_plan() stopped. A frame that holds more than
+ * a pad releases counts too: it holds one reference less if its call hands a pointer over.
  */
 static bool conflict_of_ref(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
 	int i;
 
 	switch (plan->conflict) {
+	case BPF_CONFLICT_TOO_MUCH:
+		return true;
 	case BPF_CONFLICT_NO_PLACE:
 		return plan->no_place;
 	case BPF_CONFLICT_CALLER_SAVED:
@@ -3302,6 +3305,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
 		[BPF_CONFLICT_TOO_MUCH]		= "too much is held",
+		[BPF_CONFLICT_TOO_MANY_SECTIONS] = "too much is held",
 		[BPF_CONFLICT_PLAN_FULL]	=
 			"the paths to the site hold more different things than a pad releases",
 		[BPF_CONFLICT_SLOTS_FULL]	=
-- 
2.53.1-Meta

