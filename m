Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551637;
	b=LwuVceS/7WRekYrDgYFhk/MlUx0jS6EqNDaMlLiFf1rnVrkLhTTIM+hGd5WGXw0zRMSN
	 ytDoXrhVtNXgOTlmVMISyWpAE7Ey0kH58debYgznaY+EK4CUNdq3bZYlwUh/tUvajcm7O
	 iU0xZCkWLyjnsRT3NC/ZstRkFXQggjBURdjVCGr/9zzjegFzar3QsU4KtfXtLZc/0Sjld
	 haZ5S1g7/sxwD8atfEMiS6BmFJUoMkgxHlYUNumqN9UD2cGA3WiCuzNridjDmAF2RhUcD
	 uCDVCf4gNWOMCT1+NCy5XzSdwB1oT7+bfV4x3OMMzcphtzS67xIt9Rkh+TQN/vlPuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L6CpCzVIUp096BnyFxCXOba0lz8I8Px6dOB4tat+U1c=;
	b=Yp+aKCfRV6X4ysKt9kmmQMmsNNTRCk2YYSFDkb59dAcreEdT7K1j1ktjRetWWIygA9hb
	 Yjb9rEusmmOFNGQX+EEJhjkmgT9mQ1YXgGKX684ek8iA7UsjIhRJDGHd3eI+sVSugddwr
	 Q7iffMX2Grxww9S2/ifIDfT1Wwh4Ow4VJKUn/1b8fpYU1PYR9eUZBrZWeYxJdYeMWzxqP
	 i5EIlczvLmxEd2lTaaKz4bYZikLQehOSi8UNVj8tRsAEyz9zPg2LDplt8u0Vtm0PhtV3b
	 1MbyqQddcmdwewjWjEwCxdZ6qGHJ685vqzNKpAHZDmZSumrweCNqhUauZNOy9GyyLNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsHDdb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C4E606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsHDdb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB7F1F000D9;
	Thu, 17 Dec 2026 23:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551637;
	bh=L6CpCzVIUp096BnyFxCXOba0lz8I8Px6dOB4tat+U1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GqsHDdb3gTsAu1tKFZaaglSO6xdCTw3yentw989S4wChWaMYQIpg2wWzFps0AC/JU
	 pfUMCZpolCISgU33Yi0nZLQJrcSZYzsnF7ax4uPzY3w2PqC56No0Sw/CbCow7R6frf
	 DhSlnfwFmvSi8VizO8ICNSYspoKZBiA9JncmJz9Zvl23HDocEmV3PIOUyRp0h3NuLU
	 aEKzWC1jJ0fCrgtdHKvHgg84SFkl1KY8SvfTNB40fuuxGhJnWjUuBZ3VHE5JYdgqNi
	 2jbESCC3kqSKueOTwsG7dJu0C04L8DMNKIo9uGbUf006I6u0DS+6t4VbFAPNszxqJk
	 fMbDcOREZwyCw==
Message-ID: <sashiko-outbox-276427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 23/36] bpf, preload, oomd: add generated
 lskel headers for threshold policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <53726c8d67d68f49e0ce213a6dd90062da3f6039.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:53:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: oomd_threshold lskel resolves vmstat globals via BTF
  instead of kallsyms
- [Medium] bpf: reclaim_wq_cb() non-atomic queued_gen load allows
  duplicate work runs
- [Low] bpf: commit message misdescribes oomd_reactive lskel header diff
--

commit ffe91a028757012f937cfb2b07b5037cd7e59309
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add generated lskel headers for threshold policy

This commit adds the precompiled big-endian and little-endian light
skeleton headers for oomd_threshold.bpf.c and refreshes the reactive
policy light skeleton headers.

> Add precompiled little-endian and big-endian light skeleton headers
> generated from kernel/bpf/preload/oomd/oomd_threshold.bpf.c via
> `bpftool gen skeleton -L`, and refresh the reactive light skeleton
> headers to include proactive_min_priority and skipped_min_priority.

[Severity: Low]
Does this commit actually add proactive_min_priority and
skipped_min_priority to the reactive light skeleton headers?

Both were already added to oomd_reactive.lskel-{big,little}-endian.h in
commit "bpf, preload, oomd: add proactive_min_priority to reactive
policy".  Here the diff to the reactive headers only shifts BTF
line_info line numbers for oomd_common.bpf.h after commit "bpf, preload,
oomd: add free memory threshold policy" added lines to it.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h b/=
kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h
> new file mode 100644
> index 0000000000000..970d943e69054
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h
> @@ -0,0 +1,1577 @@

[ ... ]

> +\x79\x63\0\x20\0\0\0\0\x15\x60\x02\x01\0\0\0\0\x18\x16\0\0\0\0\0\x03\0\0=
\0\0\0\0\
> +\0\0\x08\x79\x11\0\0\0\0\0\0\x5d\x16\x01\xfd\0\0\0\0\x7b\xa3\xff\xd8\0\0=
\0\0\

[Severity: Medium]
Can the plain load of elem->queued_gen in reclaim_wq_cb() (embedded in
both oomd_threshold.lskel-{big,little}-endian.h) allow two back-to-back
executions of reclaim_wq_cb() for the same generation?

bpf_wq_work() runs in preemptible kworker context after the workqueue
core has cleared WORK_STRUCT_PENDING, and reclaim_wq_cb() reads
elem->queued_gen with a volatile load without clearing it:

kworker (gen 1)                   CPU1
bpf_wq_work()
  /* WORK_STRUCT_PENDING clear */
  /* preempted before reading */
                                  stop() -> start() /* active_gen =3D 2 */
                                  timer_cb()
                                    elem->queued_gen =3D 2
                                    bpf_wq_start(&elem->wq, 0)
  reclaim_wq_cb()
    gen =3D elem->queued_gen /* 2 */
    bpf_out_of_memory(...)
    bpf_timer_start(...)
                                  bpf_wq_work() /* 2nd queued run */
                                    reclaim_wq_cb()
                                      gen =3D elem->queued_gen /* 2 */
                                      bpf_out_of_memory(...) <-- duplicate

Because the first worker leaves elem->queued_gen set to 2, the second
queued work item also matches current_gen() and runs bpf_out_of_memory()
again concurrently with the newly armed polling timer.

Atomically consuming elem->queued_gen via
__sync_lock_test_and_set(&elem->queued_gen, 0) in oomd_threshold.bpf.c
and regenerating both lskel headers would ensure a redundant work
invocation exits immediately.

[ ... ]

> +\0\0\0\0\0\0\0\x29\xc0\x18\x16\0\0\0\0\0\0\0\0\0\0\0\0\x61\xb0\xb7\x20\0=
\0\0\0\
> +\0\x0d\xb7\x30\0\0\0\0\0\x0e\xb7\x40\0\0\0\0\0\0\x85\0\0\0\0\0\0\xa7\xbf=
\x70\0\

[Severity: High]
Does the generated loader bytecode in both
oomd_threshold.lskel-{big,little}-endian.h resolve vm_zone_stat and
vm_node_stat via BPF_FUNC_btf_find_by_name_kind (0xa7) with
BTF_KIND_VAR (0x0e) instead of BPF_FUNC_kallsyms_lookup_name?

In oomd_threshold.bpf.c, both symbols are declared as extern const char
rather than extern const void:

kernel/bpf/preload/oomd/oomd_threshold.bpf.c:
  extern const char vm_zone_stat __ksym __weak;
  extern const char vm_node_stat __ksym __weak;

Because const char has a non-zero BTF type_id, bpftool emits typed BTF
variable lookups.  However, vm_zone_stat and vm_node_stat in mm/vmstat.c
are non-percpu global arrays, which pahole omits from vmlinux BTF on
standard kernel builds (scripts/Makefile.btf does not enable
global_var).

Since both externs are __weak, the loader silently zeroes them on
-ENOENT, so bpf_ksym_exists() always returns false.  As a result,
base_free_bytes() always returns -ENOENT in host-wide mode
(base_cgid =3D=3D 0) and on uncapped memcgs, preventing oomd_threshold from
ever triggering proactive OOM.

Declaring both symbols as extern const void __ksym __weak in
oomd_threshold.bpf.c and regenerating both lskel headers would switch
the loader to kallsyms lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D23
