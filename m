Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245462;
	b=ZFvwr/BfwbFHnr90Q6VJ5hYK5lGjt2kjJ3FFp/ehC+EwwAB51NeN45UJnIp2YDgGhsKO
	 XkOG09jvYiqZF1rG/FVx9QP93vT5XwgIQWK6aS+dyfTzKubLtUKe36xkM1j0OaijRSxNG
	 X1q0lVDJcZdxDsgoJPFqVrO5z5zCIzP9zBfBSY+6zyiP9Bhd2qWtNUOitdgSzW1YbbY9L
	 OfCyUSkGhTSQ2+nXvWAZKcR9Pmc0JBYfP6AEtnDwfpf1uOpx0MJMkfvZgE2U0ixMQjLsK
	 05aUPLzxkU2zVQNEBbCslcCV5WVor63DWWG5APcNrt1ZmiEoBQpCi6VzC8wzqodwzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
	b=f/ZSO0DHzvPd8SkIP5gW+Q893EU4JM/N6g2cu1Pvmui1dOU3qeNdPHC7I9MvjFJdUjUC
	 +iWy7F/feRvXE8xvvH1Iq4Jpm6SYJli3w4kge9ACm0pZddBgHsWZBZY7bvkxvQ4jPRFPS
	 Iws5At+qMwmcwDHZgTrBn1LebLSVPElKj0hw9FMTJBfl6fXmfzorzM1w8c4ADXvS5rY8+
	 lPgltYYihLb1jlQqfr61DsJ+3l89q7giYPwcZMGwprnxz6j8mq3GzDVh3gczjiV1UxomW
	 1S81WSoewxfS1kW8/c7SWgstIYf6/U83Dzbu2CVqZxiUwbMTtp5lym6c9PaiBr6KLvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6egDkJ6;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3098606A680
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3098606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f6egDkJ6
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b37620eb73so17466410b6e.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245461; x=1796850261; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=f6egDkJ6Nr524Emwr51oG2D3Ay+cuNlm8q9DU4t746gFeDvrHQKbF0F9hRl8KhCuQZ
         39RTzCW0WU+e0sWGzfDTDRJ2Ih7FBPhHjovgEgdHLrm9XUukcwFpyVv2VTuh92JohN2R
         xeMfT+UEEFw1yShI3PRr2OxsR7a8qHv05LttMmPs7OwbAArbRXlSv5Himw5HAzwCa5wM
         GRWREndS6IzLkqE9Rqoy5gqt3d0cJPqFaNFPTA8C9h8FpxPQy7TyVoQOr7AQ5lWD9PE1
         Y3vvRdjWY892SBEQB5E+YuP1NJlqHUstzaqu7PdpuSG/is3y8V3rPRrZf5wOSUqGS4TB
         JSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245461; x=1796850261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMFqbOOnPSVuUlnaOnHNHEtaVKM/qlxvAWuGIUPQzS4=;
        b=gny9nnAQ7Rgi3b9pvoIBD99vu3gBy4pmYtGsvN8ZSJM7GCAtP2gNm1mXUI5LnTZY+2
         4GCZHchI0D/2kSenK52+QfYus333aZZ66Eu1hPiwi6sr5PXHeLzUxtkcqAIt2SQfSNNk
         maKPzZ1AYaC+4F8UJ1pCqvxcNiaTPky13gbnDUl3dIB2duGnhL168xIn7owar2jceI6q
         YraHrfpOOBPCmVXKns7E7frvMmRA1pBYlsHEFsjaF22gIPsaFp0vVJ50Z4AWfbotZfRs
         M6DCcUC7E1Oy85se6Qfq3bvwaxrXdIZyfULc0iPFkMvPUGksv6qFWPNMcRI+sg61xWnk
         UcbA==
X-Forwarded-Encrypted: i=1; AL+hErEW+roBDBJB3wa5fzmUlxkhZOWNsT25nx7NWtoq0/5PPsxhrcpupG84uX0LyfWNwRPsO9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WqhZtCdlFYrSLrhosHZWIzuVkklkM6pV0qttiAEqxCw09ZUbi
	jalzvkLisY3jeXrwNERxcbnl24aziZSB9NEOCyn7YmCiI89YMw0rMjSpWxqQ68Xfdmcv+9Klo+g
	5T900lTHflQ==
X-Received: from jagd4-n2.prod.google.com ([2002:a05:6639:4:20b0:61c:bc1d:7f6c])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:244e:b0:4f5:aa1c:d934
 with SMTP id 5614622812f47-57a0a71998fmr47771334b6e.38.1796245460319; Wed, 02
 Dec 2026 13:04:20 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:51 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-2-bgardon@google.com>
Subject: [PATCH bpf-next v4 01/17] bpf: mark struct oom_control's memcg field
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
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, John Fastabend <john.fastabend@gmail.com>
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
2.56.1.911.g883d8bcb20-goog

