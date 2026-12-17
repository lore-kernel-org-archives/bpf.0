Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550348;
	b=kabifvil/7r4Sbu3Ca4QAY57Ws7toebPN1jHq31T11cJQuirRde8Z2nvSxEvt7agFf0a
	 2cnku3gmK2N+iw5pIzzHnR9vW82EjVwFdxlE8Wf9xMC6OVZzmFtttnLhDEJ5a3FxqmQbP
	 gncgiJAPIFrd6CmqVPL9+qqqqS5B48X0eqeoeQoi3g74kL+lG4SobVMBVl7FK2Sb1CzIS
	 W82bKH24iJSw9otql5nfuZklEUWjJ1wPgqIKL28yr6MGkPqJpYqrq/ORjOtLTD/jTGYMW
	 3j77UyHBm+nkIh0NMBwbBEj9eW9GvHlL7AUQS7jRyUzaF+44xOePYUS48X9LxFlmZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
	b=qB1VSfRVhBFQgE7uCcalxmnuztZuk/JhPo03IQOf9thHJ9u//EoQUKJCnarqZrGAwGHJ
	 Ydb47xyiihik9UI5hQwHWo4PWz/+qVWy0nyjVXjF3RH7eXqyvVaU5qvGFDqnQ48uvXrff
	 ld/limoYQBF3C36ehY057Bjy5kBXf1l0YZCgOAD+lCXDgcfLskj+vHSyrByyyJicrYcit
	 Dvx8PM+oHOEu1nbyDV6GuOlNDXD0q07r7A4+T8gn0+7PdKMs/kHG5TA3ZmSoh6eQpWJ44
	 jih6QIc4IayzWpgTpR0Opskr0MHyfCG4T95P92ZqUFSiVmfPE7SUJfDWN+P4Vch4CRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hvq7YH5X;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAC5606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hvq7YH5X
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-466d41a1d9aso1898026fac.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550346; x=1798155146; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=Hvq7YH5XJCcdlQ0OHH2/yynFii110g7Ak7vgesuGT1YjWQuDyNhXkadvhR2JUjYMUh
         pKmDPbaatB5mJp5OXVyrQhG0dX2kgMIay0Knp2gsvUy6Rhj0zW3mvVxBiRn7k9LuLeDW
         aV5b6VgPrNymhbCX7wM7nM0scfTa19k6S3F/Tyu6/GfCwzL7oQFzRc90u0Jjl0igQUMD
         kagoBh1kkDCyyKIbq25yxUSLA/hYO6a9REpVEKODSx+6Wd8KQBe4051Wo86AuQ8PTzjt
         Vln8RCj8ZiVDpO8pmaJxCxh5Ww4WqNMaIx54m8UIanKtbboXc3gHB5HVFZ0XVGUvq8GV
         Werg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550346; x=1798155146;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=z1slJtZlY4VUV2eW+2AS2RpNAz94hZEP3WQCRyQCeRSo4PB//qrOdE0ysUwvNlPFQy
         DqtIuP9S244uNyAOQd4D6H6lb4/lYgJLyPZsjEi9VvRBzQ9bqICekTTnz7oLXOuqikG9
         LKkLLghTFwwOe+I9UCTLbKOz+2Trd45dg9siW5e1+Cfxj4s4OGij6+HoS+o4bgXJC1hr
         4JPOuJpinLWPSRdwI2ItQwAsrxfMA6/bmDsHeEO32qEzwhBKpBLPDh8mIX0fNLvW2dW2
         KMOP2OLrt+juf3JO1zljIKfw07JRr9qzjonFW9H2pbm2YMsKslWD2s5bByBmIf4G2Dx/
         hPOQ==
X-Forwarded-Encrypted: i=1; AL+hErEJRfJxBnFFd1yzhvnFyujBpr02udUw7mLho35bkTFixJnEgone8kIr87SWn9ovj5BIY7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrer8eJmHv8z7O6mDykBIDC25UIh3f7+UxYuw3+EHfheRKh5nG
	klTqZ/MAydX3MioDvkxBb4H4FfY99LA8ZTT1/7cyl0QIW6UqjETAh+8SIkcmmrFLSZASwronogO
	IrkwKaLlzwA==
X-Received: from oigs27-n1.prod.google.com ([2002:a05:6808:68db:10b0:4f3:479c:2cd8])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6713:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-582716db06amr3074877b6e.29.1797550346502; Thu, 17
 Dec 2026 15:32:26 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:33 -0800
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
Message-ID: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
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

Allow BPF css_task iterators to pass CSS_TASK_ITER_WITH_DEAD. Policies,
such as BPF OOM handlers, can observe PF_EXITING tasks with
signal->live == 0, when checking whether a cgroup already has an
exiting OOM victim in exit_mm(). This matches mem_cgroup_scan_tasks().
Also reorganize the flag validation to make the additional flag handling
a bit easier to understand.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch allowing CSS_TASK_ITER_WITH_DEAD in
  bpf_iter_css_task_new() and simplifying flag validation.
---
 kernel/bpf/task_iter.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 89661d74df92..ccd2f08efd97 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_task_kern) !=
 					__alignof__(struct bpf_iter_css_task));
 	kit->css_it = NULL;
-	switch (flags) {
-	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
-	case CSS_TASK_ITER_PROCS:
-	case 0:
-		break;
-	default:
+	/* Check only valid flags were passed */
+	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
+		      CSS_TASK_ITER_WITH_DEAD))
+		return -EINVAL;
+
+	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
+	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
 		return -EINVAL;
-	}
 
 	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_task_iter));
 	if (!kit->css_it)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

