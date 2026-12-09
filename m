Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841184;
	b=BcKOH9bl+yZyWgNOou74CQ7XBlna5KK+/6khxW85yWrGeOBsEYC2rrn3LwlLhnf7DEzI
	 IxMGy8kQUTO+nSpKyCnN8EdTDckBOa8jwQ5o1tUQk6QM/nmt/e/8ohjCFnP9wtak2mGCf
	 eICbvGZZ29EbSpE83sfCvCjqJS/IXDwtsaW9OIMA/VdzX997byGV+HRJhtWRgWpPcu6D7
	 WjXhCV5wQGixnVNLs2ghAf2Gs0jewPqvoPBJ6RY+5WJWQswmthpZbH+Zad0FtTUBTu4+4
	 gZCZkHYU0aNnhnfpkGjaPUgI5cNR4Yw4D2s+PHEAOsQHqAP5EQOoDp4Mnop+Pq05D0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
	b=1GAz/X7yZNX4w1+/ldCOM/X0BqhOSvm8+DHwrlJIDzXUj8jgLDVWzjW1AVePUs62m5Ql
	 kAE6PEe5pG+p60v3A97Qas8tibIUXiJXO10a3xOza5B4Az16axpe3FxxVYL0BYwz1ipXb
	 9N7A5pG/0YDut+MoNEkfy25wJ2cVCc6EnIo0Y8dCUZYYBeAHOU4mdrZkV5zEfr8Rg3pJa
	 SU7GNb/SO7+8G5Ap4CCqlHHZWcFV+JgKFZwlFeBCmwQOerD4xMf/E9XjVGZS7DUREqLZo
	 76h8dAmy5/4vxZPFwB33F2aYxJV2K+YCeSa7gO70ECnlmKqTiqQEHNBGuAYr3479aMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=loVKrNq3;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D340606A6B9
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D340606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=loVKrNq3
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4fb73e868aaso1420852b6e.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841183; x=1797445983; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=loVKrNq3NJQJYgSJ7RPHGHdQqaXKk/E7UHV1RU7iFVaSKn1gP058HysYSSPrSTPN0C
         fI7fOseWoXCYHgBQhsbak1iOFX2rzj2HpGdll/xQIjkRufhnu63BchEeraPZDn7JRlLd
         4EPMqnXOdZg3HeYAQQapcBrK7EBeZ9FF9z0WhzWrqlbK8YoJx+6g56EvC3wJa1J0Mpl4
         4xazleYsuk/enCjfPrDb+C8OJXS76wMn/HIYyRS5j2rosVG6KaNpjC9RvOS8Cy3ytQRc
         XCwlxCbLcK8SEdbhAE4lAwOzR/KRd5Li9/JriOmJIuRiqPp3efvFL4tkUQsI/9ANsinf
         pjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841183; x=1797445983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=gsrsj4gHchdpIeAIAbyo0Rl6PBdVBfPv0ICHv0xHRuZZHvf+YbT3f3X+zPB49YuABz
         Sq7PsO0MJvn9z3qtNTo0b2Y8PpTXc3yfEF+X2z2dkxByrVG6ctxnZ9fsoVcA0501LM0N
         BpOHBRYDrDK0lXoybpyQLNv+RFWXQCycMBUCFzOMhlt5f9h6MlLADzaNtEZKQ0SUYeQ6
         VugzrZt1FOQGzrsJdbY7J3S6Z84PX7jnx4hzdwrNRCM841wPrS649l8a+8Xhn1H54z4H
         uce88q+i9/6+2OGK5yJU/dYeMwRPFob3iH0sV0XqL84OTXfRte3bnUKdV8eKGlIz0Cg1
         Xa+Q==
X-Forwarded-Encrypted: i=1; AL+hErFwY4Lg6ogtVUiWW2dHj1uK5KyuaMrhBM67VwNlVUH4MyTKJbyMJtChPiAfxXsRkcsNjI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErrjVEULs/B+Hag5d1cxGuFzh/bh5rhm+29sKSv4R9PRvhnWoI
	pjOKlqwoqCsN+8jPAoJScErghUmq0Tve+x2jKrSK8BUMM9gdC1WEbiLj7z4QHfjQFWAUbkZFgjU
	5xerO8+7XUA==
X-Received: from ilbdx13-n2.prod.google.com ([2002:a05:6e02:420d:20b0:522:f1fe:e456])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:191e:b0:572:82c4:55b5
 with SMTP id 5614622812f47-57f93e8ce86mr3021889b6e.33.1796841182875; Wed, 09
 Dec 2026 10:33:02 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:22 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-4-bgardon@google.com>
Subject: [PATCH bpf-next v5 03/13] bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Add an optional is_kfunc_allowed() callback to struct bpf_verifier_ops
and invoke it from bpf_fetch_kfunc_arg_meta() after standard BTF kfunc
checks pass.

For sleepable programs, mark dual-mode sleepable kfuncs
(bpf_dynptr_from_file, bpf_arena_alloc_pages, bpf_arena_free_pages)
with KF_SLEEPABLE in the flags passed to the callback so verifier ops
implementations restricting sleepable kfuncs cannot be bypassed by
dual-mode kfuncs.

This lets struct_ops program types with restrictive locking contexts
(such as bpf_oom_ops running under oom_lock with page faults disabled)
enforce an explicit sleepable kfunc allowlist.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/bpf.h   |  3 +++
 kernel/bpf/verifier.c | 23 +++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index b0efd2d4b3ea..496cdf356c53 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1255,6 +1255,9 @@ struct bpf_verifier_ops {
 	int (*btf_struct_access)(struct bpf_verifier_log *log,
 				 const struct bpf_reg_state *reg,
 				 int off, int size);
+	bool (*is_kfunc_allowed)(const struct bpf_prog *prog,
+				 const struct btf *btf, u32 kfunc_id,
+				 u32 kfunc_flags);
 };
 
 struct bpf_prog_offload_ops {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6e7c5a7b2018..7632f017573f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15929,6 +15929,16 @@ static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
 	}
 }
 
+static bool is_kfunc_dual_mode_sleepable(const struct btf *btf, u32 kfunc_id)
+{
+	if (btf_is_module(btf))
+		return false;
+
+	return kfunc_id == special_kfunc_list[KF_bpf_dynptr_from_file] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_alloc_pages] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_free_pages];
+}
+
 int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 			     s32 func_id,
 			     s16 offset,
@@ -15951,6 +15961,19 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 	if (!kfunc.flags || !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog))
 		return -EACCES;
 
+	if (env->ops->is_kfunc_allowed) {
+		u32 flags = *kfunc.flags;
+
+		if ((env->prog->sleepable ||
+		     (env->cur_state && in_sleepable(env))) &&
+		    is_kfunc_dual_mode_sleepable(kfunc.btf, kfunc.id))
+			flags |= KF_SLEEPABLE;
+
+		if (!env->ops->is_kfunc_allowed(env->prog, kfunc.btf, kfunc.id,
+						flags))
+			return -EACCES;
+	}
+
 	meta->kfunc_flags = *kfunc.flags;
 
 	/* Only support release referenced argument passed by register */
-- 
2.56.1.987.g2ec0ab4260-goog

