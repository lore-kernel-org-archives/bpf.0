Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551400;
	b=KEMn9/vxKN+FvxzQiK89pLnJ/mQPrqeQUXzsVhhTUzL9nc/IV2i2i3/YX3uSse8X5Ma9
	 03c+0AigBnfQLplYXtf+MKfVemFaNtaDZfQxXZmqNVR1KECpgt31GTD2mDzaIGkHQCs5Z
	 QtD5aZPjiOt4/c83vvyqS60SozdqJWlFddr7Z6Q3gVf2w8H+zUJ+K86fBOekSCx68LC9j
	 +ZhjoAqiMp6nUl/jOFUq7klYVXqyJ1mtf1Fobci+g1h6DcbqAmINQ4l+TLD1Ga5VtUaWq
	 EAGDXwg2K2fQa5fKej0tMqJEOgV5VMzFdj7V8m3NsuQveP48mjXFlPUhpRiHrscXk/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J4LsZdA0LHG0tY+CKjw2CSLwOnCaNZj5uM4IF7qaqyQ=;
	b=I9hZMX+UuVd2BrMwAbputM8aLjgxLjPubxfDuvL5qWWTHl4/mm5PIxRQjkCEgJhoX8Bo
	 F7EBY5iv8OQEzGY9ULBF+4qgHrSd1E3ikULDDQsRpJKMFhj3x5E4j+W9f7Ix1eD8ddKI7
	 HcQxtNJRsHQDouXWcTEcdpZ5Erl5W9BlZYlqVlvXWvAwRHmWnnEJOcE4i0PYgZFPGa+x0
	 zkpDkHCP+4HNaKShAMc04JofoJ0XLds0umfnLUomIZibJWdDcokLuv9Pydq4xhAd2HW15
	 C+p2yFpz59DzA1ap3JI9OJ7PhixpbHmSTaml8cYdDfwYNYysm6SN+jdJl+GB7l5EnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1TPQH3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD274606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1TPQH3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0D91F000D9;
	Thu, 17 Dec 2026 23:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551400;
	bh=J4LsZdA0LHG0tY+CKjw2CSLwOnCaNZj5uM4IF7qaqyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1TPQH3iCS8HgEMj37HGZ9hvD+iwt4/qDcsAzJHk7dTvVLHTIeT+XrOOd8qMxK5fy
	 yftkh+36GD9ZiB9McLOMt7+aqh7enAG4fKO4VTNe928E/PU4YBPSfJYpZxkH0QK28v
	 YuJt36MC7PaEgcZ5J8HHzlnHeDBISIeeU3LbrXxjRy0XVr58LHNmJYKwCB6UWGO7Rf
	 9repVF5iTaOP1RAMFgHMW17iwdm4zO7aIklLH0pn3Vbjk0ms+LSCkTWDxq5VxHGYrQ
	 zmUKd8J4SpXqJ3uUPDiUbqOhfa/arCHCahbg62lfFjjkEYMyI4I5qqxPzL6mfbtAta
	 EUKPUyJJ4CEgQ==
Message-ID: <sashiko-outbox-276415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 06/36] mm, bpf: introduce
 bpf_oom_kill_process() BPF kfunc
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
In-Reply-To: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:49:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm, bpf: bpf_oom_kill_process() remains sleepable under
  oom_lock
--

commit 7e12361fbc233bae6c2479733b6e7147e49837e5
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

This commit introduces the bpf_oom_kill_process() kfunc for bpf_oom_ops
programs to terminate a chosen task through oom_kill_process() after
enforcing kernel safety checks.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index fa9088c965b63..438e440486be7 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1258,3 +1258,115 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, uns=
igned int, flags)

[ ... ]

> +	oc->chosen =3D p;
> +	oom_kill_process(oc, message__str);
> +	oc->chosen =3D NULL;
> +
> +	return 0;
> +}
> +
> +__bpf_kfunc_end_defs();
> +
> +BTF_KFUNCS_START(bpf_oom_kfuncs)
> +BTF_ID_FLAGS(func, bpf_oom_kill_process, KF_SLEEPABLE)
> +BTF_KFUNCS_END(bpf_oom_kfuncs)

[Severity: Medium]
As reported by Shakeel Butt on v4 [1], should bpf_oom_kill_process() still
run synchronously as a KF_SLEEPABLE kfunc under oom_lock in the caller's
context?

Calling oom_kill_process() from the allocating task (which may be
low-priority or CPU-throttled) or from proactive bpf_wq and task_work
callbacks that must acquire oom_lock relies on contexts that get delayed
under heavy memory pressure, stalling OOM recovery.

The rest of this series still enters bpf_handle_oom() and
bpf_oom_kill_process() under oom_lock without a dedicated high-priority,
memory-reserved, non-blocking execution context for victim selection and
killing.

[1] https://lore.kernel.org/r/axXpDb8UmPWEXZAm@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D6
