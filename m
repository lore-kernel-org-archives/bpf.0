Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854925;
	b=vsmc3wNIAGl4Rz+C7NLYzpowNUBB6yG68yg2rEwvqhPQVajWLuXmarIToztG8xZQDvbN
	 6jpKHnLXeIzdjB+9ObrnXr/Fnn1IQyLpgQHSCjpqaLr2pXPp/3All8aFlutzRHwalDwgi
	 YWu+hTdVQIGvlFapsf4peoleywi0ElJ5MOiPApZxbwAi0C7AJ2QdRnu0ofU5mPvO74tn+
	 6uhI2PkkICM3dPXG+VCYWK7qxGWQMZEDPwbtrJMIM/XtuAq2FhROLaAcraPk+XaApnf/I
	 8/LqXmVuG7+8VK9Dobq+JZUifBVeBU0wsB1KRzVk45p7QO/7xlU4h4Lp8bTH3A6X5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
	b=wBNaqPzYthhr4xMb8A77NHk2Q8ZZeCXFslX85C0fLvzqe3qrdpziShpNziXC2o3c+reR
	 6wZbKiE3ne2c01KPXlG6IB5JhdkteZ2nuspvZEIA2OcAzE+wBwTlaWiVH3+08k5L/wZ9i
	 Jz2P/NRebtiFae52UPhxHJzqEBkVNs7iLpS4sPzYPzM7YQArRIdvgKg2WnoVYuGrBZWun
	 KCBMCrbOJ748S2iJEjshF3HSN/FFGSWAqc26UguKpPgjIcOLlhxLlxY1VWrDIixv+8QdQ
	 pkn3ZbCzEiz5DrPeRhYDLCBUeVj8FCEuhgwcxAPrm4mqv7DvuiilpechHHz46tfJ1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqAICe24;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04062606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 01:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04062606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqAICe24
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso22604325ad.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 17:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854924; x=1799459724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
        b=AqAICe24rjGmCd+GO3b9JIZEpMcke9tYwP8hlIrNETWmWyDEjvonC9rpZGCeY/FZjM
         KXpdIYPe8KQm2+tYArUCSsuqsjRmEhdJpluHk5xxQBApipAMNOQL9+FbqN0h1yhd1QBi
         bf8XKI7pGgKHa/WUbNlAuTyFU0LDrA4T6wKo+XofGlpgF2LpE2CWD2cQGEu63LhSpKiI
         5NiqesdKmnby+aoL/UoGf9ejnv/Vpn+jCgkk0TN7GIDbw0YxyO6ka8dq64MOb5JrjFsd
         g2Ry4XMnsfZOql7JIGXOE4UgQoSL+WnpG+VzgXeJcgQ3MYuuoWoj/xq39xW2BoSJWPzG
         oGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854924; x=1799459724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
        b=wrAW7RLZ1cz9yxYtpbYmI5ebdms4UjQyVhVHLBENSB0AvSlP7f52PpyS+UN3ya8iS5
         GFOju2V2I+E2wW9corIr4l1Mc4OLarrSTNdTugQCl+8sse67AmCBA48On+l3Hg6ldLIR
         CGPSWmQnirkMqS5VoBISvbLMivcdDzQVnRgtXdlZYbOcS2e/4YhnsiHJexfozUDSkHqg
         ayMQ+mjBN3aECH73+u/jlOYgL6Q2bTVOF+710BtpNivG+gDeqkY1/H1VbkhSmhxJTA+k
         Lpd4hxIvVREng2/92UrAy9B6V7Ciatv9IUPwogY03B4NL1xdkKpD2bMMM5k2DLrSjZY2
         sKzA==
X-Gm-Message-State: AB4q+uEAGus3o/KrCTxgmN8PRS7Puzi2pKLvo2u7nPfdN6xegxkyt0FM
	Y06vbixik0MskfLE1lFO/2SxkvShPt/D/lFDdOxz6Us3QnMzLsdCx3Y5yx9SnwexMh5c6g==
X-Gm-Gg: AZFdTZf5L7uJ/21v0YJP8jsoEqAISaoz6btbaXoJz/rnxLS9ewUN5Vt4S2yJLLLVN7a
	GGRHWAlOx/JQKqTcwFbxRTe9PR4sLoEu4oc1VyoUPfa9tQDW8Z4SLiS/LaRKQ0P2CFbLiMdXg/V
	Y3i+L5iGx+gmSgfuRV2grJUqYFSmYOzD6yKdi8ksFq1xf+tuKJ+VC3+1DoBrhwYJqbdqZmGIxhZ
	kNwh0L7iXUAb49hAFkbYGkt8aKjJKUkpJ0cR1el/BCk8StQqMSY/OW6jB18pV9yvJmjnvaTGPG9
	9cBO/SZBr6v3PrzH8Arh/eLr6suhvbZBJHKBo+maV27WS2gZObYeVDe2Wbz9tOHf9FY2HX4bl+6
	3aShq7+Pdj76WTSUDs4kviNVZlDv7xXv/lgGT5O5fxChqBpez6y1dc3ZdBsQpVlc1KOdXpSQzxB
	dHFIveRTnAkHTHHiuB4OcCEa1L0B7+SA3MlHy5s8rH4514DnS3SJjHFmZsDD3Z4j5A8hSlw4bFi
	0rP8wj+5ec3Or7VUoiFLwnSq3p1PsDuZpqUlECsUYtMbETE4A1XO4+RUPXRpJx5sKMsjLbxhryQ
	2V3V0SgcwBkoJWsRI6fAUGt7lOTp0/PDC/mgCNZdZBAC8zK4mJ9PLDh7cLg=
X-Received: by 2002:a17:903:244f:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f7722e8943mr267817925ad.9.1798854924281;
        Fri, 01 Jan 2027 17:55:24 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:23 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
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
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf: Scale the budget that removes a raised bound
Date: Sat,  2 Jan 2027 09:55:00 +0800
Message-ID: <20270102015502.4111122-3-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102015502.4111122-1-ewilde1311@gmail.com>
References: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

When a join raises a program requirement, e.g. the size of the context,
the verifier saves the successful pass and tries a finer partition. It
allows BPF_MIN_BUDGET for these retries, regardless of program size. If
that is too little for another pass, the verifier keeps the raised bound:

  (off, len) = (0, 64) or (56, 8)     requires 64 bytes
  the same after 20k other insns      requires 120 bytes

The program loads, but a test run with a context of 64 bytes fails with
-EINVAL. The same test run succeeds on v7.4.

Use bpf_precision_first_budget() when an imprecise state may have raised
a requirement. This is the larger of BPF_MIN_BUDGET and twice the
recorded pass cost. The limit on the total cost stays.

Keep the smaller budget for barriers and lost fastcall patterns. When I
increased it for all pessimized insns, some programs took 2.3 to 3.7
times as long to load without CAP_PERFMON, with no change in JITed size.

A test program with 900k insns and a raised bound loads in 2.03 s
instead of 1.77 s.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 09c84023b0b4 ("bpf: Verify in passes")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 include/linux/bpf_verifier.h |  1 +
 kernel/bpf/verifier.c        | 11 ++++++++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index b28bc97aa317..4a15d3568874 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1965,6 +1965,7 @@ struct bpf_verifier_env {
 	int err;			/* the first error */
 	u32 err_insn;
 	bool pessimized;		/* see bpf_partition_for_pessimized() */
+	bool raises_bound;		/* an imprecise state may have raised a requirement */
 	bool imprecise;			/* a state before the first error is imprecise */
 	bool over_limit;		/* see bpf_check_limits() */
 	bool too_deep;			/* see failing_path_trip() */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 4bbc1219ad54..fe01d0ac47af 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -23297,8 +23297,10 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 		new_requirements = get_prog_requirements(env);
 		/* a join adds values only to a range */
 		if ((ranges || stack_args || again) &&
-		    memcmp(&prog_requirements, &new_requirements, sizeof(new_requirements)))
+		    memcmp(&prog_requirements, &new_requirements, sizeof(new_requirements))) {
 			note_pessimized_insn(env, prev_insn_idx);
+			env->raises_bound |= env->imprecise;
+		}
 		/* a call or an exit gave the state to the flow, the error is from there */
 		if (err < 0 && !state->frame[0])
 			return err;
@@ -25440,7 +25442,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	struct bpf_snapshot *initial, *good_pass = NULL;
 	int ret, more, path_err = 0, err = 0;
 	bool guess = false, real;
-	u64 max_cost = 0, load_max_cost = env->max_cost;
+	u64 max_cost = 0, load_max_cost = env->max_cost, budget;
 
 	initial = save_snapshot(env, NULL);
 	if (!initial || bpf_precision_init(env)) {
@@ -25496,7 +25498,10 @@ static int do_check_all(struct bpf_verifier_env *env)
 				break;
 			max_cost = good_pass ? max_cost : env->max_cost;
 			if (!replayed && !env->for_log && bpf_partition_for_pessimized(env) > 0) {
-				env->max_cost = min(env->max_cost, env->cost + BPF_MIN_BUDGET);
+				/* A raised bound can keep a program from attaching or running. */
+				budget = env->raises_bound ? bpf_precision_first_budget(env) :
+							     BPF_MIN_BUDGET;
+				env->max_cost = min(env->max_cost, env->cost + budget);
 				good_pass = save_snapshot(env, good_pass);
 				if (good_pass) {
 					if (!offload)
-- 
2.53.0

