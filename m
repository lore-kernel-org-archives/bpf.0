Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550374;
	b=L+gFeZN6oHeJ9zcgRWigZDxdU6q/kVYkliKzttXcCsLgNlgHMf4X/MfL8UPqdD+SUO1r
	 MLVOnQ7kcEUGLxEmCKVQkA2L3cS1zJZdBEl2f1rUlEJ/DQE8AhsifG6rrATSLughTah21
	 oT4VT9vX9V9JfFduvgXPbBy6VJ+rn1rorxMoOeARJTH753mj22y0FHW1nGfSm81HXiHOx
	 BwfnvFLt7D8UCXlo4QOOK7OyldTGHToPqt6jQJz7iQsucuWoHCYLaLmL2Rs3YF8LZb2Ag
	 2T+3fNMnnqNUJniwJVuH50FnEGhpY/3xCEGrsrF32sc9Y1R3lEmrvdSRIf3jQqk+tsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
	b=sgAd84K7z4VNJMbXEo69DeOhy+Je9tXiI3GixhsH9VC4YB/q3ZU7rAJa2CgfrpqGdHsP
	 OambIFPVTjyp2CnJDxPAD8WuMzZQI0dfKJlq6yhsPhgnPCNgIl4i2OhRZbhjMNvzCNzj9
	 b4BfE7/PRZP7RUyLYu+mRK0U+7Zouix2yYff2jBVLZ0QMJgUyoqQsdITiKlMZ6jy57Eig
	 aS5QOKl4VhcllPFUlMCHuL9vJlqZgOvsoZlfBhxXkNPQhpm9Yyebuj9YJRYkhQ3lvHV+Q
	 I4+fJFggOj11p8UEWWXi/ecMr2rj1rkkzSJ85NCjYMfwYfHiYXtxl8sSEHtK8Lww8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VAKY9q3j;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2356076C01
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2356076C01
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VAKY9q3j
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a543c4bcso1511442a34.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550373; x=1798155173; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
        b=VAKY9q3jrpxG63VSun8RMcHgvs+QAJU2CumwN+vlVPjnISGZqXmxc9tD4g9y6iPH1P
         PYkSfHo/PIBRjIprFFWyCSIidmZsPKhuYkWJ8HfRNcoP3+LXoyM1qA/z+BxYzq291Qt5
         XBY1NZ6BMPl3TvWDcCzXVO1fTqGxg4Pe4vcs+OBfIMHx+rThKdfZ3ak2ePbNlikcMYGa
         Pej2aAGSukVFw6Fjy0rsrwJl0uysDjCd7CASY1nhbxXnzxA6FLi4+/enYbfzcUbn9RB1
         u8ag9SBJHMzP73I0W9eGAzbUeoqoGAocbeT0+3cHcDBoDhyB/wFCDnYepM7hVWrGnTOL
         F0EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550373; x=1798155173;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mbdqrryT7LlG8lG0K6yY1g6XF4RqCbuKxTXnB0iEX4=;
        b=q/2uii34v3+uqr1hg61JLi6yfzG4S0zh9aFhhhwAAUZqr6uRXqm19shNOafwVK68SQ
         yoQmth6kt9b7dI3EnDR5H4wqGHQso2b1/6lvudBFtwsrLwSMzNalZ2sxEcjD3wFw+Sja
         6GtuHNjlv81Jti7aUHqxYJkRc4cqSU3MsgDZbZIfy2IOw+qRN86ekQ7oxOlZDmt8s3Tt
         ngFor8B3NMTFwVUnldKuwEabjf5VPwB6Q7aTqNyOO35krP027W1PRdpGGxZnKEri8EJ0
         iAuECJ0o8ZcyTlPEGOYLmAZXR4h9y/WWnGt6d2r8rMRg4aKPULcj7wAxBCmbYRBWxO4X
         9/kQ==
X-Forwarded-Encrypted: i=1; AL+hErEhaRdMbMk5O45WGJDDsvL1gw1Q8f94XbbfuN0muyuHeqYCbkfTzij689y59dRpHkM5YSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu9240YJaOY4pTYmTKxEG4VJ+T/iat1cCm4bNj9cwnqmk8io5v
	W28h7YkLUlJlXICQzh8B4ebFxHz1mkZWMO3yq//DvUVrU/Q6za9vykG36Zvs5e5f0HYY9FmeErh
	K/IDV+hW6xg==
X-Received: from jaac17-n2.prod.google.com ([2002:a05:6638:c751:20b0:622:cefb:6bd5])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:179b:b0:580:4f2b:c46b
 with SMTP id 5614622812f47-5827244afe7mr2715913b6e.65.1797550373040; Thu, 17
 Dec 2026 15:32:53 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:54 -0800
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
Message-ID: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to psi_avgs_work()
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

Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
monitor memory pressure.

Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Switched from TRACE_EVENT() to bare DECLARE_TRACE() (psi_avgs_work_tp)
  so no pointer-only tracefs event ABI is exported.
- Added include/trace/events/psi.h to the PSI entry in MAINTAINERS.

v3: https://lore.kernel.org/all/20260127024421.494929-14-roman.gushchin@linux.dev/
---
 MAINTAINERS                |  1 +
 include/trace/events/psi.h | 19 +++++++++++++++++++
 kernel/cgroup/cgroup.c     |  8 +++++++-
 kernel/sched/psi.c         |  6 ++++++
 4 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 include/trace/events/psi.h

diff --git a/MAINTAINERS b/MAINTAINERS
index aed6a3f7f053..99f94a6b1648 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22398,6 +22398,7 @@ M:	Suren Baghdasaryan <surenb@google.com>
 R:	Peter Zijlstra <peterz@infradead.org>
 S:	Maintained
 F:	include/linux/psi*
+F:	include/trace/events/psi.h
 F:	kernel/sched/psi.c
 
 PROPELLER BUILD
diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
new file mode 100644
index 000000000000..838dc95c3401
--- /dev/null
+++ b/include/trace/events/psi.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM psi
+
+#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_PSI_H
+
+#include <linux/tracepoint.h>
+
+struct psi_group;
+
+DECLARE_TRACE(psi_avgs_work,
+	TP_PROTO(struct psi_group *group),
+	TP_ARGS(group));
+
+#endif /* _TRACE_PSI_H */
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index e5f92b92362a..b734af7fae10 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5768,6 +5768,13 @@ static void css_free_rwork_fn(struct work_struct *work)
 		bpf_cgrp_storage_free(cgrp);
 
 		if (cgroup_parent(cgrp)) {
+			/*
+			 * Cancel and free PSI before dropping the parent ref so
+			 * psi_avgs_work() cannot observe a freed parent->psi
+			 * via group->parent.
+			 */
+			psi_cgroup_free(cgrp);
+
 			/*
 			 * We get a ref to the parent, and put the ref when
 			 * this cgroup is being freed, so it's guaranteed
@@ -5776,7 +5783,6 @@ static void css_free_rwork_fn(struct work_struct *work)
 			 */
 			cgroup_put(cgroup_parent(cgrp));
 			kernfs_put(cgrp->kn);
-			psi_cgroup_free(cgrp);
 			kfree(cgrp);
 		} else {
 			/*
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..d89c40902492 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -141,6 +141,10 @@
 #include <linux/psi.h>
 #include "sched.h"
 
+#define CREATE_TRACE_POINTS
+#include <trace/events/psi.h>
+#undef CREATE_TRACE_POINTS
+
 static int psi_bug __read_mostly;
 
 DEFINE_STATIC_KEY_FALSE(psi_disabled);
@@ -607,6 +611,8 @@ static void psi_avgs_work(struct work_struct *work)
 				group->avg_next_update - now) + 1);
 	}
 
+	trace_psi_avgs_work_tp(group);
+
 	mutex_unlock(&group->avgs_lock);
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

