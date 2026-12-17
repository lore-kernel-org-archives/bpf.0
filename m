Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551383;
	b=pJ63fIMEd4tKEFefdKV97wm2pX/pUe7kGpRf1+9Lhiui2AwWUldZa1Admm78q+yoZM5R
	 nlHZuUsL3i5xD07irXtulzs1G38o/kTN/wwFogOoUGZe2o5VUdHd5KxR1XdAaIdx06CYW
	 3uywHkziBq3M2m+gPAYHMC4mNGBS4Et792Jinffa7A5j/X5QDsUDGOAvMAsF4zkoSfJS9
	 o/FIVhGR2AUMwTGRMPQpZZg45X1naZWwDdCBWF/EYAAI7+XfLWXt2bwDPdhKo1X1aTXIc
	 KpK4D2De7yN77EHTbAnfU0MdbVZrBBzwNLPPgS4BeD4U7wIPCv4Of+sZ4LqMa5nteIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cL6xDHA5tzXRIOK9owJO2MzJspuVvbgT+81gG1hoXaQ=;
	b=BtxON06CioX68fIjHolEiqWYx2dzgx9wS5Z5k0Zz/yP2M8estM++Ka53OM1S6gw3UEL+
	 2j46WDi1mC7/tNO2oWgDpYBiN0YJvWGYQX2e52cCTrDd/3ele0qOJc7ExvVv/U+xJpCA8
	 TKDwfBcrWbPMPrJUckovE/mRo9bh/CiligtvYbGgR+zMHdoneSJ80XCrxS3DXPPXLa+AS
	 VkweY+9ZlKJPNByAEOFjLHUj69LPb/sZCCTc+SHWDl3d53DG4od+raZN1BAXHi17yNAg3
	 teJMxPHiqsLZ9kt/5oqcyl6TMziPilpDK0GknfZxhi697Ca6yDVJWo5Jyo2Q9xxMX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aNwnhzB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFA1606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNwnhzB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D201F000DA;
	Thu, 17 Dec 2026 23:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551383;
	bh=cL6xDHA5tzXRIOK9owJO2MzJspuVvbgT+81gG1hoXaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNwnhzB/h6Lu54eSitpEGOrLT4ZQHUiapb4lK5B2H32F6PysYXy7ksgi/dn85fg09
	 2jvNrOrBQQIy3SzcNo/eyxlvobi89v2rzkiGQT9o8abmwjBpQfkt6KbV4COJBq8qWi
	 MOY5/nkV49TfuABIRSTJLH5YmXAypSAhTuxmwXJVu9cbGo4pbNUdsTcA8pylt7kimF
	 Pr41cfMm4Nc7j7KI9W74RgjX0ruw9KCdELpAA/I9icVpDGQ5W5x+rHb6UoHoxxpEvE
	 B8It+7gmczT/KqssPvIVZpf+RMDthjDm6luwIFf+H0eUIVYnwnS4fC7SIll2ZWL0yn
	 2bTwM7mAswJaA==
Message-ID: <sashiko-outbox-276413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 14/36] bpf, preload, oomd: add generated
 lskel headers for reactive policy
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
In-Reply-To: <dd1106fb3be264f3bb2eb7201bb3ba6130c5c867.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <dd1106fb3be264f3bb2eb7201bb3ba6130c5c867.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:49:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: oomd_reactive skips depth-31 cgroups enabling OOM evasion
--

commit 4ce23cc5b38f12616accb80126bd526f949b797e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add generated lskel headers for reactive policy

This commit adds the precompiled big-endian and little-endian light skeleton
headers generated from oomd_reactive.bpf.c so kernels can embed the reactive
BPF OOM policy without clang or kernel sources on target machines.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h b/k=
ernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h
> new file mode 100644
> index 0000000000000..993ccfc364a6c
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h
> @@ -0,0 +1,2837 @@

[ ... ]

> +static inline int
> +oomd_reactive_bpf__load(struct oomd_reactive_bpf *skel)
> +{
> +	struct bpf_load_and_run_opts opts =3D {};
> +	int err;
> +	static const char opts_data[] __attribute__((__aligned__(8))) =3D "\

[Severity: High]
Can the bytecode embedded in both generated lskel headers allow cgroups at
depth 31 or deeper to evade OOM victim selection?

In oomd_select_victim_memcg(), reaching depth 31 (OOMD_MAX_DFS_DEPTH is 32)
sets is_depth_cap to true.  When memory.oom.group is not enabled on that
cgroup, child traversal is skipped and !is_depth_cap also excludes the
cgroup from terminal selection:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		is_oom_group =3D !(depth =3D=3D 0 && opts->skip_base) &&
			       BPF_CORE_READ(cur, oom_group);
		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;

		/* If oom.group is not set and the depth cap not reached, traverse down a=
 level. */
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		/* Terminal candidate (oom.group or leaf within depth cap): select if eli=
gible. */
		if ((is_oom_group ||
		     (!is_depth_cap && !best.has_child &&
		      !(depth =3D=3D 0 && opts->skip_base))) &&
		    cur_prio >=3D opts->min_priority) {
	...
}

The depth-31 cgroup is then marked visited and DFS backtracks.  Because
oomd_select_best_child() sets best->has_child =3D true before checking
visited_map, every ancestor up to depth 0 is also skipped, causing the
policy to kill unrelated sibling cgroups instead.

Since init_cgroup_housekeeping() initializes max_depth to INT_MAX by
default, an unprivileged user in a memory-delegated cgroup subtree can nest
cgroups to depth 31 to evade kills and repeatedly trigger OOM kills in other
users' or system cgroups.

Treating a depth-capped cgroup as a selectable subtree unit rather than
excluding it via !is_depth_cap, and regenerating both lskel headers, would
allow oomd_terminate_memcg() to terminate its descendants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D14
