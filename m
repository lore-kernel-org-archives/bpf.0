Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551329;
	b=S4SlO3EJbmINuZoFHP4yE79c1ifF3FRsymbOwqYqredtpzbOFZf60l3ZjzTz4wXPUGIW
	 fYtOIRleJbeDIaUaKwPut7lpj1V+qPmqeI/Tpo0RJGV0ALEqosRCO5y3jWbi5OJ/pwYNI
	 Svi3MDI2N/LgcR0zHyWNLDLMd4XxrqKZUcT/YsRZVuzFiA1Dq0MdVEZUDcuzlthSYjOpD
	 c4RlMbc6JchQipjve01nAiBVwjzHS2mzgl3LTXDBgWiVW93RIC4Eri00+0AC+GGfi+tNI
	 Szi+d39mYanoIZPUGZnB13bZXNADp0XF0OdH+GhSCI1vtYEZUyU1U8ULmBnNA3T/MjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e7Hp9Md01zSINigJovOqscp8coFK7sAXHcMPaMwlwWg=;
	b=4jvuCefKsbk7I/Ww183wBXAEZD0zE+ocoB9sCIAPoDaaWk7zRMzxI7C3u/u++FS9z62P
	 NOEWrtYAp/YN0phzi3WhhtDJ1xE+SEeUgWNWIKUTn6Z89ua3y3A4cy6TJtuNi9cfCK6Z7
	 Er6JGEkKENkVuAXlvfN5LU1MJTLk8bWVd03OeJC9KlgbU3wfziugmA2lpV4ZxSwXe30NC
	 LnQoXESHIyNr4MdyMX7LjtpAUyDqz5rMrdcsDDIh1XjsCr/MnxZ992VZxq2MdgYICSLv5
	 qMevapxljXfFKAFcq4h74S0iEsZ0qUdfR5+fALVhbFOSENYnlL69cDDOaG8TPhQKf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn71U32U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5697C606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mn71U32U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A1E1F000D9;
	Thu, 17 Dec 2026 23:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551329;
	bh=e7Hp9Md01zSINigJovOqscp8coFK7sAXHcMPaMwlwWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mn71U32UoF3dvZamxWCv7zeK//e+L9PI4LJQmkd3sFh3/fIHJU8LHyDNgLTdSRX1D
	 f1PCoGNxRgt12oztfGsawAH9ps8t9+8zd65dt0hHqgMccZ39j1nmVfP63KE9V2oLlV
	 UrGdyE82brecehbP3ECKLGMG4KhRsY082oaBJPWuBcxaaErrWsUivcG9B1+6WyzBG/
	 D5EOQOTABHXI3qNGlOXJWu6F0g83V+4J5KtTs8XyeoIEtdTJnc+ms3JVrU5I5xsUkb
	 PnSEdSCmd01LLqoMM+ix9gVNzMx6lpFWeA5BK7ynlhJwaYCBKcAlOo9cNIxqMDwpWN
	 yySvNN4JF+jIg==
Message-ID: <sashiko-outbox-276408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 13/36] bpf, preload, oomd: generalize oomd
 xattrs to OOM_SCORE_ADJ scale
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
In-Reply-To: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:48:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: oomd_select_victim_memcg() skips depth-capped delegated
  cgroups
--

commit 65941b27d20a240b48c736f5ed51e53e226b474e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale

This commit maps root-owned cgroup OOM xattrs (user.oomd_omit,
user.oomd_avoid, and a new user.oomd_priority) onto the [-1000, 1000]
oom_score_adj scale and adds a min_priority filter to
oomd_select_victim_memcg().

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel=
/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> index 9148f94e8e2d4..0fa14611a1e49 100644
> --- a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h

[ ... ]

> @@ -435,9 +438,10 @@ oomd_select_victim_memcg(struct mem_cgroup *base_mem=
cg,
>  		}
> =20
>  		/* Terminal candidate (oom.group or leaf within depth cap): select if =
eligible. */
> -		if (is_oom_group ||
> -		    (!is_depth_cap && !best.has_child &&
> -		     !(depth =3D=3D 0 && opts->skip_base))) {
> +		if ((is_oom_group ||
> +		     (!is_depth_cap && !best.has_child &&
> +		      !(depth =3D=3D 0 && opts->skip_base))) &&
> +		    cur_prio >=3D opts->min_priority) {

[Severity: High]
Does requiring !is_depth_cap here let an unprivileged user exempt a
delegated cgroup subtree from OOMd selection by nesting it to depth 31?

When depth reaches OOMD_MAX_DFS_DEPTH - 1, is_depth_cap becomes true and
oomd_select_best_child() is skipped.  With memory.oom.group at its default
of 0, this check also rejects cur as a terminal candidate, so DFS marks it
visited and backtracks out of the subtree even when cur is a leaf.

Because cgroup max_depth defaults to INT_MAX and memory.oom.group is
delegatable, an unprivileged user can evade root-only user.oomd_priority
enforcement and force OOMd to kill another user's cgroup or a
lower-priority service instead.

Dropping !is_depth_cap here would treat a depth-capped cgroup as a
terminal candidate, letting oomd_mem_cgroup_has_eligible_task() and
oomd_terminate_memcg() handle it and its descendants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D13
