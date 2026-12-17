Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550363;
	b=az5UUY10x0bbhgjIwY6GdByAWRR/dpISD6XZjxRCe7BEn0JRVMKS6AY6kVrZ9UujLggg
	 rdZSpFkDkND/lMEyqZSduagvzET2JKSqkOQwyPD7Ion6TEY9tq0/9+10YI75eXtzeWcL+
	 kIyi3p81m0SqKsZDNyO4FzHXN8ZBCoNH2HclhgfZ52sfgDLq8Q6+WPEdGyV6B1nfGoyTi
	 OLiI5VdLulomhbjO8K8lPRWLB2NDVfEzTNh9sWQ5bY3bt9W7vrmwo87WHU3bi/vM8pAsP
	 DQFcOSHIi5/N6KaOOkFmVzsyzAA7SsL5xOJ830zV2vKv/OMF/dCl3jnObIoj9fZ1EWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
	b=f4SAhN7Ygjf1PkNEFwiK/aJOZRaU8dBaQKKVMkoqrhOd+MG1kz2Nkqxfqz5T0GS5owuj
	 vnWuiydtErDxxcxZqCduw92F5Ffg4u5GQRnhJRJKp/C/Y7Ehhcf64OJHsiS3qSlnGD+8x
	 I585LYbB5qBzzd6zgXhxMLDdiPbhYgsT2+86aLK59IUYe4KLVdwe1a6RZW6VVGY5ukFte
	 CtiIlXQQioTXE5Njq+y230APU/cOuREo1PEHrj6uFXc4rF1CWKkqGV26VidsZOhQrpBsc
	 kyGupGuK6H+5H70tSblb5AqiM8e9AQ3nksJB9xnsCdhopuqiWV2IHWhbf8MNfZgJ/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXUVZmJt;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD44760A5BC9
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD44760A5BC9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXUVZmJt
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8634b4bb1f7so1089856a34.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550362; x=1798155162; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=LXUVZmJtMToYPwLARzkxr+ZzgJNnGg7RcGNCegzjJR20zk5wTrJ9LTqxjm+ex5tqB7
         DrtZSLGvedACYnbzSMyzF3RO+Zu0XYYi/To9/q703Kz9+qDGVBnPxdxX7xe4vBRVTnE/
         m4FeTSFMjTnCvM0JNsNxpdAgXwm0tKaW+tjIEZoWcvgyr1ZKL79MTrdhCiwXsq76PFiV
         IVNsAtfgWOAe4/ZChOhSIFEPpvHGI7o8bNiqaXRRwKo7jjRPJ1imhQ96cboaLyP8cTW/
         JFqPnZ0ARBnWQOZwVOKJWbG+bbtblt1RSN4BEeSQ3C4MIOh8j458B0D9tR+O9jk9SoK9
         v7qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550362; x=1798155162;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=GisqxKpEG7qoe3aeGf7O2e2xpOVSqpqQhI0YLOTYeNiuCmQ3HcqG4x4Rtjo96xMFaZ
         4DA5SWdrEvfM8zkTAdt2RLny0gJRdOVgDfvw605wtRdEf2EN7KH1Jfny7MloaM2Fczxy
         gxIlLYXkYbt4rtUQe9AghXHY+iMbKGcsTLAa07XQKGlHp3KuR56z2pwh7LZjd9FEoj03
         db2gXi9Np91bfBX5z8sSWfC7WZfA97aMwApE94dBYHRwCAHP4SrEo2ODqxaKDumVJh5g
         QsojGvaAPU5Jns2d12tY0OYUochXYssNoMx6/cgzT6MTzG2RFkg7U1Qs2nFBlz/wCtrh
         Lc2Q==
X-Forwarded-Encrypted: i=1; AL+hErHyKJ38EeSnXYW4rC+QaLuqlRU++G3KpYilzgX5zIPyMrVyABEcnoc0nlZwd6dCt66HM2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnf+ppFIfWP9h85EGH5brd8xJEoSoVYqZnbs5LZ28GKUTvmURM
	+uu5A339BSAbvF4Ch9pWywzPtuMV3YGgqlzSVKMWdndWvti4anMfILQgMPmZbCSFIEcAITzT6P8
	3gl01GBynKw==
X-Received: from jajj17-n2.prod.google.com ([2002:a05:6639:191:20b0:622:24d6:7d27])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:640a:b0:581:4c78:292b
 with SMTP id 5614622812f47-58272dacb32mr2925029b6e.25.1797550361573; Thu, 17
 Dec 2026 15:32:41 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:45 -0800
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
Message-ID: <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 16/36] mm, oom: clamp oc->totalpages in constrained_alloc()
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

When out_of_memory() is invoked on a memcg whose memory.max is unlimited
(PAGE_COUNTER_MAX), mem_cgroup_get_max() returns LONG_MAX on 32-bit
kernels (which overflows signed long in oom_badness()'s
adj * (totalpages / 1000) calculation) and LONG_MAX / PAGE_SIZE on
64-bit kernels (which severely distorts oom_badness() scores and swamps
actual task memory usage).

Clamp oc->totalpages to totalram_pages() + total_swap_pages so proactive
BPF OOM invocations on unlimited memcgs compute valid badness scores.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series (split out from
  bpf_out_of_memory()).
---
 mm/oom_kill.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 438e440486be..a3075412a78b 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	int nid;
 
 	if (is_memcg_oom(oc)) {
-		oc->totalpages = mem_cgroup_get_max(oc->memcg) ?: 1;
+		unsigned long max = mem_cgroup_get_max(oc->memcg);
+
+		oc->totalpages = min(max, totalram_pages() + total_swap_pages) ?: 1;
 		return CONSTRAINT_MEMCG;
 	}
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

