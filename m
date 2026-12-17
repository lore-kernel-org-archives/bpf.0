Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550354;
	b=F7jqrQYNv2UvqadKUXVL4oNv+hNbLLsRvuFi9bPdoiOQq7OvQr9mH/mdSNHOdVgSR86w
	 XIOVjG0MOTURHOc+qUkPrwXWPXiUQfH+QgAXzzvRVXk/qirugUBig6V4gAeanJY7vGOCP
	 NkmB5HkC+ett4vyz5N/yD0uPjtJ69JFUtvnIHWV97IdbD53Pqkv/AU26zGtuKwqm8sHeY
	 PbV0cibYVGX/VkDCaS1qVqzFOq1xiub0xysSs0LHHVYoN8TxSEzwdmb2ZtUZacG9oFjAs
	 JSBbW6XZayFvNpHhRUK+kg4sQV94maoW7y9Kd9YFW1nF0WjvXVgg2+uvUFKhdQ5xaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
	b=G/Q66Q2Rj9lrQVmyg3nREJaUFbDGtY7Pb1F6cZpfrwCts1RfkuU1LPKTRnmKpkGGej50
	 iSuBVcPbmYJAJDU29vZFD6gvTJIeGdhjUj0eRGMe4DF6rXCjq16LRkdCE37Jd/5Beo1HF
	 GsE3kAiTA838IRocCTxBPfJP6dzpEBWsTA5RbToUUNBK/DJckZ7CC9sOx9ry/v422gBaa
	 Mlv0LtS98R4JvV6OXb2XQ8TlZ8pua3dzM8EfQiKkLYVCVbW0NpGDUWBET2h5jSkhjEOBB
	 yChSumZtgqqKJ1iDYPsc7tqEtfDqWfpRhqPTWxtO3BaUmnNRV1JJ8V1AdZXYl6iqBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="G/B3ougR";
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E168960A2630
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E168960A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/B3ougR
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8628955a085so1643033a34.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550353; x=1798155153; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=G/B3ougRqh41NL2OhvU0iLW1kXSgXkM/A5SppNZwUhysvB3jQ3gQsm0SlUuweEylTO
         WjPSI7GI008+lFy79Y3aYI/9Ne8VgtEwbaoKqaz0DJDlcrBtkldJfo0W7oBo57jwH+FG
         htnnH6qDbL58qnaTIPp9yHPHZF8Werj8Trmqm+SLwAYDiy3ORYptKMCOuiOkhHkLUWZa
         PAXcQxM3nWyDRr816/eKccpF1H0hIUh5nlls8kIkWcD5utRhZ7BxWNzU7YI5OUX4rHOZ
         SxXImS0CnFHYUDBod8vZVtF5GtEKAYbs9DZlv3oe9OC4NYCb9RrImjvsDvDY0naa61rG
         UUSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550353; x=1798155153;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe90tAEuKXwhMYWbt53f55oSgxg3rhAS+NkCYLVWqxw=;
        b=MamN7gwuTnrMSjvINCIo7ECT8hKQak+s+ADrRB3r7lRgUmLl2+zIJXGP4/cjVfBY+w
         lfLFV3BY3XXDEP3Cfs6HIREj72JiYl+IwmgLwqLxKsXLLo+c956QSTdGz6vQAASvFxCK
         t0FpSs1HGfb9TopwFnHBKc0dT4LuejeNBaw0HoV9eX2pQ1XRUgGXevFpN+K1ZPr1tgul
         K3qC1o9ZrQxHlfe01upCEGlnhGKDiaUkaZ5/Ql5oLJjJqGsABNvTImoTHxn23E1taQd+
         GlUcc/Wj0g04+DCq4THZisWweafFUlhO575r8V2s8lgiscIRt+fAvkeoVRxderkDavPC
         XwjA==
X-Forwarded-Encrypted: i=1; AL+hErF1z0JfT+HjHTPAR/cJv45lXbLfQQXvif+gczkaSpMB9P5hPigAHbUSdk/uvB+48rBtw1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5UVONu/15End/oM9FDn7b8QhppwvpCV/6An+N9lU2A0QyfDX9
	rvO4If0p93H4F2+gO3a1JtdotwSYDe8m/BlZ0I9MkLDK8TlaKLzCnSN1ifocPpmCXHFuhUfA2Lx
	sEq9E+lLX5Q==
X-Received: from iobep22.prod.google.com ([2002:a05:6602:41d6:b0:9ea:3f2b:7a16])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a9:b0:57e:581f:f2df
 with SMTP id 5614622812f47-583bcc421famr414245b6e.3.1797550352545; Thu, 17
 Dec 2026 15:32:32 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:38 -0800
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
Message-ID: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to caller
 cgroup ns root for struct_ops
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

When a target fd is not provided (0) in cgroup_bpf_struct_ops_attach(),
use the root of the caller's cgroup namespace instead of interpreting
the 0 as an fd.

This lets bpftool's generated light-skeleton attach helper attach
preloaded cgroup struct_ops policies through the standard
BPF_LINK_CREATE path without needing to look up the fd of the root
cgroup.

Based on a prototype patch from Alexei Starovoitov.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced kernel-internal cgroup_bpf_struct_ops_attach_cgroup() helper
  with target_fd == 0 defaulting to cgroup_get_from_path("/").
---
 kernel/bpf/cgroup.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index dba22e99197d..7e0cb8390bdb 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}
 
-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* If no target_fd is given, use the root of the caller's cgroup namespace */
+	if (attr->link_create.target_fd) {
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	} else if (!capable(CAP_SYS_ADMIN)) {
+		err = -EPERM;
+		goto cleanup;
+	} else {
+		cgrp = cgroup_get_from_path("/");
+	}
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

