Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550375;
	b=X55YOdhFD3HqaXNsq1ivhRPgKD+Vr7fNzoLWeXLWa0Hpj2KHEjiVFjuUSlhyQdrwNpuO
	 gANQ1/W9BxR20r7h4MtydK5/EiDzi+AvtDu3Ps7PYzv7RZ+7uwsW2i4wMHJhMQx/skU8m
	 WcI8q58EET72/tgEBUu/z3jF1lxkyg9/Aoy1an7B3/OxV5Qin8g/NQfL8fiwyXN7+kkqN
	 Uslltovzq3eeQymIoPHbz+IN58qrrMev6JpEA1Wr/DMGAXlWHbpKzIwyF9LFGhrHGaAhS
	 3XZhDzdUoETyek+rkhyBVbQp7LZP9aUBEyCftHMsMWvu2Vc27scV1rQIyEwzjx7tJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
	b=UqWFqMDtFaqNNSSMEeYR5jWEHbNF+M/z3eNohWMSBYdLTPC58Y1cCYrMrnpcCn3nOaVz
	 f+a31wnzSuFQQi7ZdxJ2caETmNzZFlil5YmczeWqG/TKOrDGEKkI4LJHaE7R+pJCy48va
	 YnNwGbg4zyC8sEHJsZ0R+8duDLLyhkrR+bNbJ5fa1+g6H5TPejhkpmmBEuhfi7aBIaW3d
	 wgaeTleP6LMfq0BW46uzFHR8qj96qekYvMRgC0ReK64+D6U8BVvgQZMOv0hw4oQu9KCAi
	 ZSwuOYbsjsjpHigs4ZQGsE2iCYISDByd8reom2E14zoxGlIHs1c1vApZF8zhqia0KDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GVV4aaBN;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BA46076C21
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BA46076C21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GVV4aaBN
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71f0c240aeeso1020610eaf.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550374; x=1798155174; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=GVV4aaBNrRmma8RcoQPPLxMOKOE8YaOEriaN6uu0GmpxgINLb+C504ax5RhFbes0ok
         unOtPphKzV3ASmf4rSH4j4rbd1e1I351KxyzY+Wt4X7p1uILSnRVpWFdBfIwXNKO/dSL
         VtdUFzADGvX8zeyikV8GchUcvgXFflF+/si7xQ5bOqWZQmAkb47b7oJkt6+AZeyufH/4
         5O8R/VxtAfaO7HJQfC1oOaltUT5zcQoz2PKFPRP9O3aDwkMAyFXrbXOQCnPgX+KHJlem
         qC3a8QkNbDdIiNxBx+Msqxp1paek+IRB+YAt5NBz/kG1PWB8lEnXJaToX2ITfv1lxLxz
         fiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550374; x=1798155174;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTnxnAdu3m3cyaZ0Hf7CeexjRYPygpZaxUm5oM+MD78=;
        b=C9th7g5dTigU2muKmtlp0SMISKWYpiBinC6v5DOIqvmh7Ceb6ILR6HVsHYr5Qst5Tc
         C15eBcFO0DSUzdzUlpipjcTCbkeBuIylCu860PFtSBTmFuYFJRW+AoRfvQV3PsOe5tix
         ESkv8xDldcTaW/MAVyuc3bFZHclZ5HDBQnny6PDTNNRKHm/pn+hN+/gPjT0txgFdI5y7
         cPEEmtFcWgFj4/7FEr2Ki4Uvla9mYw7B/l6183OLErSystzaR7vIU2Ws3Lxd8/P/m5d5
         dcUtmRtcHl3DDBTY0+akh3EJ22IBbgpHWoBPdgvrp6FkcFohR45VgYFRsnTT4PGqzJnD
         sKcw==
X-Forwarded-Encrypted: i=1; AL+hErEJFwWVib7Qusc14mwKVaSBceOJCWZknTSsH/dj8nRYLE0DZ0Jkv4dcrn/ALZhKum6ukgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQZdMiGrBKIXLWn845LM3M+xdDzfKvzLOiDQ6lKoi2yNnUg4yX
	uCPM/qLF2q9q+XwFrDCi2BKLrBfrjXloAR3GBz5vM/OJkm691BxftinbHcF/PdnTZulr+k/WAZo
	lSQZ2u92oNA==
X-Received: from iopp11.prod.google.com ([2002:a05:6602:a1eb:b0:9eb:6433:315])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c85:b0:71e:183:4d37
 with SMTP id 006d021491bc7-725cd414dffmr2486384eaf.2.1797550374152; Thu, 17
 Dec 2026 15:32:54 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:55 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <f7267acfaf71a5dd4b844cfb901e908b5333ddae.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 26/36] sched/psi: add cgroup_id field to psi_group structure
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Allow a BPF program attached to a PSI tracepoint to identify the associated
memory cgroup, store cgroup_id inside struct psi_group.

Note that the root cgroup aliases psi_system and keeps cgroup_id == 0.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/
---
 include/linux/psi_types.h | 6 ++++++
 kernel/sched/psi.c        | 1 +
 2 files changed, 7 insertions(+)

diff --git a/include/linux/psi_types.h b/include/linux/psi_types.h
index dd10c22299ab..597f6fabf688 100644
--- a/include/linux/psi_types.h
+++ b/include/linux/psi_types.h
@@ -159,6 +159,12 @@ struct psi_trigger {
 
 struct psi_group {
 	struct psi_group *parent;
+
+#ifdef CONFIG_CGROUPS
+	/* Cgroup id for non-root cgroups; 0 for root (aliases psi_system) */
+	u64 cgroup_id;
+#endif
+
 	bool enabled;
 
 	/* Protects data used by the aggregator */
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index d89c40902492..571266028a50 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -1119,6 +1119,7 @@ int psi_cgroup_alloc(struct cgroup *cgroup)
 	if (!cgroup->psi)
 		return -ENOMEM;
 
+	cgroup->psi->cgroup_id = cgroup_id(cgroup);
 	cgroup->psi->pcpu = alloc_percpu(struct psi_group_cpu);
 	if (!cgroup->psi->pcpu) {
 		kfree(cgroup->psi);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

