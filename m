Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245473;
	b=AWJt62Oj+MtdNNGmEazeYfiBCIJQvWDOto6Hl9Ch4a8ooxYZqV380qZrJNxp9DA3L5Ca
	 ZoDTnTPgLRlIVpmA7Q1UrScdbM7ImH7zXs+40sZlAl26ygGkz7NWi9O1byWPyBY+W3V37
	 FMESiR0VDxuWKLhDUzA2LiOLsw+sK3+aZFs97x55zZyUdu9Ug0iFq8cC5DxDgSUv5eq2e
	 kfc4jjr0hPGxcUW6VzaRHo45roE12xkMpFGE+0PC/IU1Ttiyt36DZgfD3xefvniomB0qO
	 cds93xg7+FrmdmH1pdhxuOghte3VzPnnXPxWdxzx8QRUamGy7Hyb2JUD4gsO/rPGNFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
	b=WQjQFj0Rq8NNKegdxWT8GeQ71V3aeXhHyDOZ0tF2HD5+R5w+vI3YXyBaRnSaDNOmsBTk
	 DYoju0bTBFk4+UWD1d+8Y2JHD+yjvMZVKEQsQJict+HPz6rnQBAg7JNJRVttIatuF/Hca
	 nAAk3i+bmyANJ09LVMnj6pxsq7yVEKRHJyHWlwIDHnIpk93k2CrNeYZTkJL6s5xzlWLaY
	 6hjYRuCRsDJ/NIGhpB+TMrw1Yt6W38KqjW/pSykOjP0LemjvPBnSlxi2EYqiQiuoENHND
	 +32YJJ8I6tOrCG/5fgwkGGXddKBnVib9/L19+6RFgaLh/4KNfETfvkEdFdeFddnHZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ms+NOXZd;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5667606A696
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5667606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ms+NOXZd
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so15657937b6e.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245472; x=1796850272; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=Ms+NOXZdFPrBcTpMhH5aKBVVm0pAz4X1SUCJa3ozAGhOT2m4iJKf/uV5HQb3B1NAlw
         +Y/wQkSnx9RXmXNbtC/EjC3+Bi8UorQkTTpExd9EbSpZaeKW8WFNOF3lyJg49PVQfttC
         7x7AJd8c3JFeUjIlDysQ9JgdOBALWths7ZG5L/2LmiZk8b2imEmV8pRAezTJEY/WZS26
         kHbTpccQ85oL5fcnbZn2TasijN+uGY5DnuW/e9wVESxaUmEY9j9w/BdXUP7+Fe27LriR
         39L+bOCF/nAV6ZSwZ6I5YADcXq6KMXkk90TVL43INoaEruOxvzYxrdGPmqNkXlvd0G38
         yOyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245472; x=1796850272;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wA+pC8+ZH17Demo/cYJtJkF4FMeewR/IZ3shJvcAk30=;
        b=w1h8zMekUZJPlmmw86QGLvqoJjsIUj1Xa5w+e2pm2cf2VxCXu+5yGIJ8rXi2yV7IbZ
         PMasbOTVF5kTi7dlW/8iy8o64UN8XEmreE4yg8TbOC3nsMYWa+2b7vbPhUcwhrHZhspi
         gZG63DGgCfpEYes8MonJuX7rEit4TpHeNtoHleZ6f9OI40xMvxuDkw4w6B/vvYJ+lyRp
         MTATRkN7hlHF7AJHCweV6EYJJeI19EI8XFTadT4CboyncmtAdG4HAh/m5yKEqwiUH8vj
         TThRLIpNJqp0zhlltbfAdYLNX8WsY/ImLjaL+/jDOQmnhMyuoNgsrKLGvIO7B9VA8FTW
         vpeg==
X-Forwarded-Encrypted: i=1; AL+hErEMF54OYXhZphi7/5aVk+yTuEdnwYehzmSviewMKATXMw1I95jlXXqISk+S2jOlTXGNeVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EZHDmAfjoAUZLQ4wallAHyymh2wgcVI7Rz5Zwn0SxIQD3n9ou
	MJIR0eIDVLXiL0E36E5tPvwktAQWbqGGabccVrD3UCx8S4r1bZKSjhZnBqC7i0zFmBzVjAclPs3
	LkgmkWS5Naw==
X-Received: from oifn11-n2.prod.google.com ([2002:a05:6808:884b:20b0:567:f1d2:6cb9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f50:b0:574:9463:551d
 with SMTP id 5614622812f47-57a0c1a707amr47586315b6e.45.1796245471108; Wed, 02
 Dec 2026 13:04:31 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:57 -0800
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
Message-ID: <20261202210415.517651-8-bgardon@google.com>
Subject: [PATCH bpf-next v4 07/17] sched/psi: add cgroup_id field to psi_group structure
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
	Ben Gardon <bgardon@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Allow a BPF program attached to a PSI tracepoint to identify the associated
memory cgroup, store cgroup_id inside struct psi_group.

Note that the root cgroup aliases psi_system and keeps cgroup_id == 0.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Guard cgroup_id with #ifdef CONFIG_CGROUPS and note root/psi_system
  aliasing (cgroup_id == 0).

v3: https://lore.kernel.org/all/20260127024421.494929-15-roman.gushchin@linux.dev/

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
2.56.1.911.g883d8bcb20-goog

