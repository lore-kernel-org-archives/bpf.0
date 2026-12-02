Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245474;
	b=tNYLQgrGXbjluPF9+ZnPDAeDnfOrwXmFPRBi4ymgulfs+XkVDqnvSdlsnDofWqCLKwzQ
	 OHj9RuRONv69D5F2TazJSFrNYO1BXty3tfAt3s9SFS7+9WEtIWNrb4F/RqkWz+KgAsBUx
	 BYMzPJRyoR4Esh8zlafbIHnH8KV6kBSw1vK32oSH5xbcWi3OOPdfG/+Gjp3NhoI8BLNDB
	 8euGPHKHp7qk2Wc0B+uZXcsoCxytJdYoeQ+w8M76vg5G38UWztxQQJWZ+5vBmy82D350K
	 Vkw9oIC/EJ0SLivQmJ+XxNu+FHubZmWd3+LCUtCuw9TXhL7y3aTqBdPzHvvlBx3mZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
	b=4a2XWDd2++fGEGEa077tUo/XtlNg6xGj0EvpJ22em89JZuO3DhjphFzHXg8zhGKQttSD
	 6DSaM0a1jhM6Iz67OQr08UiKZPVahDhEWdiw+4gzr2zl+x666lKnzhzpYzIBM8LSwxCvw
	 tJsrVP+tnpHhVmXKAyibd+Y1GP14VC019ZMErJlXQW43qczpLOuY9X5vmaXwJk6AWFjm3
	 7QWGHkOsmWJmjtHc9JWjpWWCy4DQZxTBd33OoGllcH7VSvB1r72l3KrSBnObPz55ovkJn
	 gM86XJ8dVobNTuQG9I2DGz76fTApB6yjFQK3qs2b2GssqUhyNPsJMArqRRG/09eQBRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwCo6s0J;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF67606A69E
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF67606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwCo6s0J
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so15658007b6e.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245473; x=1796850273; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=pwCo6s0Ja0HLPNf3Gfpc207BJu32Rz4kWtSVrhjFHlgHfK2FuGIU5HOibP50yvUvO7
         nszSNdIPoUYv87vFF0zqPRssk8hyaNSmfrwzKEcNlDa1jwZszEcb0dGcnhz117jdMCuH
         sa503vJ6YdltISfpsppRkdRM/0VZH8AYhwn7LhCbQ0zFY6eUARPZ6Esv5FsO6X853oLn
         pz4pAMT/ZAEiV8QOAIJI3FK+wOaHrGZwx2vl4d0Wln6SNCeqnMDop1iHWATnCX7Cdtzo
         3y8cL40AWEsMFYOLjXK1rVUXn8SkratqW1RfPPLBPKxLzgc8SQJh2ldJG93m/AJMLyVc
         DPtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245473; x=1796850273;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=YNlvqj4xaaQgTtWrQANtMJbndCBZaE2ZMKGoADrwOUF281kB9Qy4tPsXvkJ3MgaOLS
         Fkyc1ykYfgscc4aG9UmMiszvU/2b6ilnP9e79L+Ixy325aq+mSWrNyPfwks9NvZFzbw0
         7ACdaRsAK3NxZ8CU3MHGe0n5FMiXvKqLfyLNadog/XNxo2X7NN0JvQ2YnVecyxiQHccB
         Z/5nNyJQSTQb79vS/79QifoVAPRr8coUo4s9G/Nc9jpE2FDnN5Yu8pnoeEszz6e4X3ia
         BpqKABUcsqhBexY80S5V0b8sK4A9FO+OpocRK30AhjijAfwGCMsu+kQhUb8ZPz6l0BeT
         xf4g==
X-Forwarded-Encrypted: i=1; AL+hErEX4umMxH2LgqfEqICSS9bH2UbUI6PUWQy3vw0HkVLkvgZM8XmdxqtH5vctmJKT1b8AEwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q8jxI/5PiEoYxT72UPC+o4Dm+7cCupEHgcOVu/TB7VEptE+y3
	ZYnxefHas0WBiP/8TCBeO5D1OteQ08TxjFhGZ1ZZg2/Cf/6MPO/RQmRl794cC6wbDqmTesZpAWi
	pzM/fp0hJwA==
X-Received: from iouw26.prod.google.com ([2002:a05:6602:35a:b0:9c7:75ad:5e83])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f2c:b0:4d6:90f4:48b4
 with SMTP id 5614622812f47-57a0cae5223mr43070255b6e.54.1796245472534; Wed, 02
 Dec 2026 13:04:32 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:58 -0800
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
Message-ID: <20261202210415.517651-9-bgardon@google.com>
Subject: [PATCH bpf-next v4 08/17] mm, bpf: allow calling bpf_out_of_memory()
 from a PSI tracepoint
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
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Register bpf_declare_oom_kfuncs on BPF_PROG_TYPE_TRACING with a
filter restricted to the btf_trace_psi_avgs_work_tp tracepoint.

psi_avgs_work() runs in workqueue context outside oom_lock, and because
bpf_out_of_memory() is KF_SLEEPABLE, tracepoint programs invoke it
asynchronously via a sleepable callback (such as bpf_task_work
or bpf_wq), avoiding any deadlock on oom_lock or avgs_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Registered directly on BPF_PROG_TYPE_TRACING with a tracing-only
  filter checking BPF_TRACE_RAW_TP and !prog->aux->dst_prog.
- Guarded with CONFIG_PSI && CONFIG_BPF_EVENTS and updated to
  btf_trace_psi_avgs_work_tp.

v3: https://lore.kernel.org/all/20260127024421.494929-16-roman.gushchin@linux.dev/

 mm/oom_kill.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 9b5df00f98ab..21b88332a46a 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1420,6 +1420,32 @@ static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
 	.set		= &bpf_declare_oom_kfuncs,
 };
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+BTF_ID_LIST_SINGLE(bpf_oom_trace_ids, typedef, btf_trace_psi_avgs_work_tp)
+
+static int bpf_declare_oom_tracing_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_declare_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (prog->type == BPF_PROG_TYPE_TRACING &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP &&
+	    !prog->aux->dst_prog &&
+	    bpf_oom_trace_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_oom_trace_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_declare_oom_tracing_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+	.filter		= bpf_declare_oom_tracing_filter,
+};
+#endif /* CONFIG_PSI && CONFIG_BPF_EVENTS */
+
 static int __init bpf_oom_init(void)
 {
 	int err;
@@ -1438,6 +1464,15 @@ static int __init bpf_oom_init(void)
 		return err;
 	}
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING,
+					&bpf_declare_oom_tracing_kfunc_set);
+	if (err) {
+		pr_warn("error while registering tracing bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+#endif
+
 	return 0;
 }
 late_initcall(bpf_oom_init);
-- 
2.56.1.911.g883d8bcb20-goog

