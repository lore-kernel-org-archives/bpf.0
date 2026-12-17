Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551885;
	b=aCg0NiVxndnAqx+9OESy+hKmxEc2Z9pLWkWujPlbFixIt3CIUt6x0y98JIdFc0r9DEp6
	 9R1R7JNJ8UmE4jI/w9ER/oqUXWjJ59WO3i4cYNqgEBGGAoOuuBn7M4Wd5UDTc4Mu59gmt
	 AwzUK31P60x/MP+kM6Q6JjCY4iblUxWtFvKYkF3KzK0i5ErQMWAmWqoCcGHxrbHHkw17F
	 +iOLcs7ndv2IEyzGk+9qwUBbDkPdfZPAKgZl1n4ndIzT6/H9qrDNudqqpWNYNeMLirrc7
	 Rw9J4+/WpEc7ZjGVvfEFBbV4ohSYIgYih1u+XZtN/Gy0k0pNV7Fx+aZ8d5mX7/S4kpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rkaDyftioq2FrjWuFTJFgZ4Wr0hToG3UbCp5lXIvyC8=;
	b=VgqPgMGzHnzrdejhsLbYP1E5WC8rWerTPmQ/qYrGajt6ib7/XTcHLQxpKUW9mEuI2+UQ
	 sHVxj47O2cvo+EuK5PJzKtkCS33FTozKagtya1VQ0ezOHb0tx6tze82fZ0UHVSXzigx/u
	 1Q/Jwp2TR5NIA3q8LxyUSR32j7unX/pwVI4Xo7iGBCI7xZkAYCtV3z8lOS5JPBYN9DYi5
	 LDfMm+jbeTFQxessXwpFbvz8uzkCeLlYQOTLwwUA83HedrsYVLyYFl05qJvYSQDQyerex
	 fgLIL9N9bvtCttb0Z+uO7br4yWE87kPW+tyB4yUYHCTiR0Hx71fZdFZ/qRCM7XKgz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCuEF3iL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60695606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCuEF3iL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985781F000D9;
	Thu, 17 Dec 2026 23:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551885;
	bh=rkaDyftioq2FrjWuFTJFgZ4Wr0hToG3UbCp5lXIvyC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hCuEF3iLxoc8ZjQ/dYO8JohzIWU4crh9+T2TiSJckql+iylVy0VY2Vd476n9mgABO
	 WEDflkqO7yus6yR79HiizcoGHi/DiBTcIaAk4Y9zFPGNdUU/E9gCfB9K/MeU5HPvCA
	 aWpmAVk4/N07D/WBKWx7Yx+kZNfkU/CbfvGXNoy22emHhIrr+JZotpNxiNbMxzp5E8
	 Kb/uwHJRbbcvdsff3fzLGHRaHU/hFImmHgf8ag1vovo5mDrQaRdGJELmcYD8gREgmO
	 QtFL7NvXb/oplDm4FIke8p1jFFRZstjgeqCywodldahBLbUdOxrw3XL4g9+aM3EJ4i
	 yDZHuzYqLklRQ==
Message-ID: <sashiko-outbox-276438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to
 caller cgroup ns root for struct_ops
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
In-Reply-To: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:58:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: undisclosed and asymmetric CAP_SYS_ADMIN check for
  target_fd 0
--

commit 9b46a591e4922ae3f308f04837e68705ba357d61
Author: Ben Gardon <bgardon@google.com>

bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops

This commit updates cgroup_bpf_struct_ops_attach() so that passing
target_fd 0 attaches to the root of the caller's cgroup namespace via
cgroup_get_from_path("/") instead of treating 0 as a file descriptor,
provided the caller has CAP_SYS_ADMIN.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d3..7e0cb8390bdb0 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c
> @@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *m=
ap, const union bpf_attr *attr
>  		return err;
>  	}
> =20
> -	cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +	/* If no target_fd is given, use the root of the caller's cgroup namesp=
ace */
> +	if (attr->link_create.target_fd) {
> +		cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +	} else if (!capable(CAP_SYS_ADMIN)) {
> +		err =3D -EPERM;
> +		goto cleanup;
> +	} else {
> +		cgrp =3D cgroup_get_from_path("/");
> +	}

[Severity: Medium]
Should target_fd =3D=3D 0 require global CAP_SYS_ADMIN here?

Creating a struct_ops map in map_create_alloc() and loading its programs
in bpf_prog_alloc_attr() only require CAP_BPF and CAP_PERFMON (including
via a BPF token).  Attaching the same map with an explicit cgroup
target_fd checks no capability at all.

Because capable() checks init_user_ns, a CAP_BPF + CAP_PERFMON or
delegated BPF token caller gets -EPERM when attaching via target_fd =3D=3D 0
(e.g. bpf_map__attach_struct_ops()), even though cgroup_get_from_path("/")
already restricts the lookup to the caller's cgroup namespace root.

This CAP_SYS_ADMIN restriction is also not mentioned in the commit
message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D9
