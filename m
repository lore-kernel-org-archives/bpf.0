Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968251;
	b=3P2IdQnNOuyxLxnWEEKOP3zWDwHlpchp26aCkIYVkr0KFZBhTVLI4/uUoo1jVdbP0TQp
	 otTKQoWYXrUICWeabwD2/f8rXgBVlta59SeV/wFhqDvvFNFI5MaU5S1x4VRKGRo1hqCEB
	 7ZbreO+kpRrIxwYNmSS694UanjHR8miKgpqQChn4Zp3TiTXC90y640o9R23IYTJ0r8KRb
	 4JcURsA/y7DQsPmVsQhP8tGMdzEzVWahhplzoEWDYHJqV4eCwtKbdHyJiII1yIORbzh+L
	 K7H1rV4ujx5qmiym4FanSNpDgSXb8XQW0eR/VoBxfOE6u5ZSx37uXdEkc9oykhbAHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=cPMkCNXf4g4F4BstfP7nnWI1BQndAgjZxDeyfnpy0tU=;
	b=moL4hC2aEyRzmEUdogn0bToEnZH6+PjpRUMu+d9UMLNnuX47t+Ia67dUdHSKChyIE6Aa
	 HWINDSMIrihw9a/EizbuM3FW14Ud+AaAfVinfV0FeAvwnO5n7DT6Gnafo+0v0qR6M57dO
	 SsaNrxlharTVbfWICGK0mg6jz4urfF01SSdQEJjb3eZtOV7NYaYnORWHEEGkqeVy2WswJ
	 HvTxkZJDjHWY2YLst9nIuXFnr/W9z0lSX0tqXrgnl9oABoNL//78d9sIDjQeKn2GLtLkw
	 1YKNI+W0XtDFsWBteknpbOwQqyfTwg8/Hs2Ct1g1ME72btwtUAe/EZ/pybOUHmguW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4c0NGNt;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DBD606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4c0NGNt
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-8644b2e5a2cso199873a34.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968250; x=1797573050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPMkCNXf4g4F4BstfP7nnWI1BQndAgjZxDeyfnpy0tU=;
        b=T4c0NGNtyI+BFO0fJ5FgFg87G+HmB2eQphSxhtGj/0tKN747E7n9sNGh+L7WUt3CM4
         43SAtp+DGCBUFAG66JLGzLSyUuDXMxAnZO4eVvMCBMSL51BgDw6IIoWObDgi+ckgC7Rr
         9StKzItNEpiLxRWb/nVdn3TvIUSVlxNa+a8Z65aa9FftkixaR0S1A8uDQaw37F4NGkzf
         W9r0Y/aBHf1YX6WUPiuYTpYPtJb/E2ZWUt/kfyp57T9hWJPoRXNln6KiJQnFH/YlCscf
         s60uthjCKb2EVV4ZX2wwVq5wUwECcwoP+OufCarQFGOoXb7Re3m/DW991W2boiACkpei
         JwrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968250; x=1797573050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPMkCNXf4g4F4BstfP7nnWI1BQndAgjZxDeyfnpy0tU=;
        b=n40MNLldz7dWXIAGJ7KSTWmjBkcn13GhhtyalXCTKUlYr9DnExx5h8RkyCoDNYPzAY
         jgNmpIxsY3zFByhH2ZHWEe3gjqIKt9r43t6fNZgO0VSKyV/A/eu89lFsNvoljbVl0xfx
         8ycNVVFK7+wynbELjAziWps0xQFPE+F0utHysKnstvp8RQHEZK5wLsaZkO9cGu/9aqle
         KEIX7oFpWnnI/5TVrvQIPQoHVs3cYL/z1IsubhjJinoYypmgC3URVnO7OaI8euttNHc6
         508tevsZ43b0mvcn4RhNno6m/RNaNYwuH9g1oR1Vj0iT+2v8cGGtLN7OQcLm9PY5wxzu
         zFnw==
X-Gm-Message-State: APuU4Z+GpyMbYdKeFmpr8r+jfrsi/aLldJQ2ABgIxn9qXHJZIQOfyug/
	7RtiGHuS41zTuERvrOQl8wRcvhbaMN2IGvySRRgESUy5TtE98yz+4ZEUoSPxTJRdJaU=
X-Gm-Gg: AZFdTZf83KeeFRKvDerHLFtBQ9eK+WQYRO+uQ06UNdDpPNZKxBJh8qI5sWe2P9UvLkF
	4kZjD/Ek6q+pqvhS2HKmknXBnDzUHUzDx6I0AAnKxrC9CBqtRVNGbA97tLCMiNoVRw/12ud2XFx
	Zp6XRXPAvpO6OB0L43aQHyjRpzoye9GyYTKGaSuZ+qmxIgpW3+GQMGgGeAE2jKftWLdzYd5eD0Y
	cvVvABI3cBEyrSTpwkLSa3gkyhPbDyPsiTaEUbhFLRO4FELBmoSpqtszK8uBDPYumwCV1f0/IY8
	HRmmWn9YybFkBaBLQB4Ub4R4PhIwn31U/071HTBhlbU2qLewjepGp3mS2righ6I6vweo169o1el
	0NyrVoCAMdeL/sdW5lqI/lEnLIZXC4KNg9FBhW1L9siOnOCaf3JV1niTZLX8ekmGRjyuTKe6UUC
	alTYl1Hmvq8dwqtlkeFU9X3Uaek5K03ugex7HuUHtGU0Jtodp0DKUG/DE4qAIqIF2dlvV9sW5BP
	Ta0866DhCl4MoFYdwaUymtxn1IVfa/0+mhognUwlIUfb4EjttWU7gI+jYwyaJEPB7/uxQ9UKEl5
	xwCE7Lo494e0OPAZijZxgjAXh9/35HZpvpoxutA1Bz6yPoZFpmzkF1NdL2Fu3V0DV7q5ygNeL3V
	JSY1PF7HkzyAAZRlN6pmuIO7ovkv15qcd+seB
X-Received: by 2002:a05:6830:348a:b0:864:3d56:9f46 with SMTP id 46e09a7af769-8645be14866mr1963168a34.3.1796968249813;
        Thu, 10 Dec 2026 21:50:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4c::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f4c9sm650076a34.11.2026.12.10.21.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:48 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 06/12] bpf: Keep the checked unwind labels of helpers for the whole load
Date: Fri, 11 Dec 2026 06:50:21 +0100
Message-ID: <a865eb26a72f0afb197c4e4c60dd73d8410802dd.1796968068.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2417; h=from:subject:message-id; bh=vj+AH6pgagP+BtvuFs8+89HqaM86o9pAzdhaxNqurVQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r7V4xcq0VX80eHia217d17my9tv/E5/4q+sWx9zRFnpo WK/QUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgInsyGf4p3ayYUPLkpmiKl4v+360uW 9/+mCv4bqZUQ1tVV7TGL04GxgZ2kRespw62X7+XO5dR/tzex9bCnGbanivq4m5wKb4Q3UFHwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

check_cb_pad() checks that a helper or kfunc which is listed as having an
unwind label really has one: it walks the exception table for an entry of
bpf_call_cb() in that function. It notes the functions that passed in
cb_pads[] of the verifier env, and its comment says that each function is
checked once per load.

The two fields of the cache are in the group of the env that a pass
writes, and check_funcs() restores that group from the first snapshot
before every pass. So each pass starts with an empty cache and walks the
table again. A program that calls bpf_loop() and takes four passes walks
it four times.

The answer depends only on the code of the kernel, or of a module that
the load holds, so it stays valid for all passes. Move the two fields out
of the per-pass group.

Fixes: 6e2b51cb4ccf ("bpf: Check that a helper whose callback may unwind has an unwind label")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 682114eec65b..95190c5a5cdf 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1955,6 +1955,9 @@ struct bpf_verifier_env {
 	bool aborted;			/* a thaw does not take it back */
 	bool no_mem;			/* a table cannot grow, see bpf_check_limits() */
 	u32 pad_skip_gen;		/* see 'skip_gen' of struct bpf_subprog_info */
+	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
+	unsigned long cb_pads[8];
+	u8 cb_pad_cnt;
 	/* What a pass writes. Each pass starts from the snapshot. */
 	struct_group_tagged(bpf_env_per_pass, per_pass,
 	int err;			/* the first error */
@@ -1966,9 +1969,6 @@ struct bpf_verifier_env {
 	bool run_over_budget;		/* in one of its functions, see find_failing_path() */
 	bool restart;			/* see bpf_flow_next_is_no_bound() */
 	bool guards_late;		/* see bpf_flow_needs_guard() */
-	/* the helpers and kfuncs whose unwind label was found, see check_cb_pad() */
-	unsigned long cb_pads[8];
-	u8 cb_pad_cnt;
 	bool pads_late;			/* a global subprog unwinds: see settle_late_unwinds() */
 	bool faults_late;		/* a site is not what it seemed: see check_arena_site() */
 	bool pad_releases;		/* see release_frame_resources() */
-- 
2.53.1-Meta

