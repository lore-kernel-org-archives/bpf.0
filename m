Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841182;
	b=IEJWkJoRf5V9qBNvHeFrdu4DIv/fjWJQ0/MPnLGJwmx5slnGgi6X1e4Gmi99Xd91geSB
	 GtDRQlx+AKRye9IXM861UvCs8l2Bqk6kKyK24oFPUxHwdTaOjiyfie4xq7+6b8+X9uN6v
	 aARyhdHugKqTz18fXIdW86duRjpfKw9klfa8x5N8rRQqUuZcS69jQIhWH/7+hHsUmUNN2
	 6T6GP+Zn5V+yEdylmxW45LeQGick9caiKZBoN9hEzP/7qf1rVTZJ8RuC3S2IkkOVXJS4x
	 6pPEiB9AVsZguj48gIhjCuRygAXqO4jl1/2+4SB+DV5BM5cD81aTCT9IsYeSEYuGf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
	b=ZxeGWC+bv5VNNjBdDiX+y49uz+2ataaxgBkD7RiZdaInhSBdZtZPZ7GDg6SRdEgUjn0c
	 QppIfqPftBVbiB8nuvEnX1sQg0MST7rlOabVJe114yDPPITYZgLGTGitTVirFHNsy7uey
	 fxmTmuTE/+HVWPYQtRJZPTGLFWC+qaw4YlYpVDKbQp0jH6YJFS0ZUOLgWELDVEz6Ehi3W
	 /3cFiK/4XcetgbC6MYqYHqHhF3bRj0lscoNt+T6c99ak9phJxJFf5TVVjM2UYq/Lv8P1o
	 zPJpz6k+q0+k2jq/y+soa3SGBZAFOvIfgxshyJzOYa52xXGECK4HRA2Omo9JGVNdU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjQMxXzC;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8C3606A680
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8C3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjQMxXzC
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ab90cdf747so133587fac.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841181; x=1797445981; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=LjQMxXzCcy/i1tYVHO/RUFFb5j5EuJG0CepEqoSH7Qa/9yARdXxnQzdvJSPEKFCQfR
         fO7n0GpSDI9wCmgk+8udo495+LoKMQ2uhSJVT4eEvxwgyuLwji7pEGpYi+oNazVCACQP
         FDg6zSMQGaPjIhFSPpVQITOmOwhubvud25F4/Qh7Cg8omXkLF9VZlJ9+1AtLY6pk/oG1
         AXtu6bFHDlDSwN33ecZv8yhuIMX4gNtUtlEQf5GBIZt7xMIkIF9D5Eqmqg41rgEphJcc
         5wBJEroa2rs0+MC+7iCcicBelUV3UUj6thQw03JVbnEhFPuDktCIUG6lC+cloMWq9ycI
         6M/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841181; x=1797445981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=QMHnkrgyyMBC48xeqh/3d/sAigDywCw7afaFMsb6bYfoo+wpnlSOtMfaU0qUz2El7m
         MBVQt/zfIhdk4WfmJTLFXyIJ9NXz1Jq9GXlzvmDljWUmDZmYE7J2ZSi1EfWKbO2uE7C2
         udEoNXzlntfcDsEdf/UsTX/7PfcdkBZRGQrqY7NIIk59exuPUDxIOaF6KFfyj4+QTVcu
         ogzP6cCy09yuMM1Yc6k4jHwGYAasnCzIYrWFKkw2eGbpo4ww2DL5NEBkpVrQC1xYtZo2
         JNSrIHDSttFrSJ7izhmpskOyC82rTkLmzVa7FUTzOAi4mx07USz4B7P7U01eqr7jtEnm
         n0fg==
X-Forwarded-Encrypted: i=1; AL+hErHot44AAKt6exl72nSqSKmF14zQ4jPQlWjZkUZmMk2ik2k+hPERu5dAGJclfuzihcLgNZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIvZlcT9v+4d2hmDw/Bpq+VpPi6A9RNkwEIdC+SM/W9xn2Dtm6
	SuD0mXTy1TMEzZVj3MA0fMfHoH/AxKpraJ2TZQajBYIsrYOIjFItky2k+kb9W13L+UjS0IdYBOD
	eAvfXjGFVLw==
X-Received: from ioi21-n1.prod.google.com ([2002:a05:6602:c655:10b0:9cb:41b6:2064])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e88:b0:4b8:4703:db97
 with SMTP id 5614622812f47-57faafde764mr229168b6e.32.1796841180527; Wed, 09
 Dec 2026 10:33:00 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:20 -0800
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
Message-ID: <20261209183232.2129429-2-bgardon@google.com>
Subject: [PATCH bpf-next v5 01/13] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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
	linux-kernel@vger.kernel.org, Matt Bobrowski <mattbobrowski@google.com>, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Struct oom_control is used to describe the OOM context.
Its memcg field defines the scope of OOM: it's NULL for global
OOMs and a valid memcg pointer for memcg-scoped OOMs.
Teach bpf verifier to recognize it as trusted or NULL pointer.
It will provide the bpf OOM handler a trusted memcg pointer,
which for example is required for iterating the memcg's subtree.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Acked-by: Matt Bobrowski <mattbobrowski@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Fix commit message typo ("It's" -> "Its").

v3: https://lore.kernel.org/all/20260127024421.494929-6-roman.gushchin@linux.dev/
---
 kernel/bpf/verifier.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 8021afe783b6..6e7c5a7b2018 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6978,6 +6978,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7025,6 +7029,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.56.1.987.g2ec0ab4260-goog

