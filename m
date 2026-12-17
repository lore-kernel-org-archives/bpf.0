Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551522;
	b=tYlc7D9hekM4S+Hesfi77GomMh0krRCPttHlx3qxvs2mNtnWGq6mfp0URFWU8v/lqDZn
	 dyNYq5X2Bq9m4dw/iAyQdJNoGq+ZSyrDfCFVHB4mkO/ncDdHNGZBx3ckwndS+liU4F96U
	 ueCHQ9EEq2HcKM1BSTN6/v6DloP9BXwVivWqcVKx+v+VVQZmZcwgQuFXX/7899pcNaCNR
	 F4oT+lqpgEVOVNJk95HuVG9TBgn47840k4VAqC6VsIB+EmlnpqyrwzIEAEgWyFuaEu1+V
	 FTomhk1I6SD2QchpOt2QnjSritzkRRixJ9KpUt7ez0cICN6lpAb+2Nl/jo4onxgIUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g62uRgcih6C9IkbKzKwjfZ3PGWfCh8Vksb5s+YXuC14=;
	b=VjrG1r0akisUSNC8ju31rPnNjEKwwvdAFk00rBRb3jIu5nSoPW6w6KwG34ZSXUStJKoF
	 cZGXg418TsDeTAtKS0t6LJttqt5UAXiLHBQTMuEz78xTWVVnu1an0kYMyfNM0fX2OKfU2
	 oohygVKrf0EnzRdgB3GBajVIt2hQcbuZGLzz4fhuM8OLmCS+oMiS0u7XXWSQyNyPniFaU
	 ++THQkT6nH2eIQaPATwsMfmynqCVzN710gWG7xJgtrw2pZE8OwM5El0WI9rekqxCvDqH9
	 l+ktd8bm+xK3HL4QxEplri0rowYJvkfF3sjsQiC0a8CQA4mtHN0fIZAuvSqk6G7hQ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bNyO/fst";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC95606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNyO/fst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686AC1F000D9;
	Thu, 17 Dec 2026 23:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551521;
	bh=g62uRgcih6C9IkbKzKwjfZ3PGWfCh8Vksb5s+YXuC14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bNyO/fstyAI2e2DCUv61QUn+hnsnh2JkLDhXmflQsoMtp+y/QbpDjy4P7i8FhYrrl
	 huVUOFa2k2ux907hBbxK4frO3wrZLScAnJl4dxBUCL2o4R9kunP2wJ4DXEFI87riGk
	 MrXCWrWNlZEpFf6XomC62Ijt37M9ix/3rua02fOEYYC5WyDLwxnC897okbzJ5xZyKG
	 WSplwQgvoVwzW/A4aobEwbxuwqPR/oHliEXxKBY+03a1uDgfzRYJ+VSaLP5ugOog+c
	 DfDqz+wZTBqQTgUzptTp5dHbUrza2bHlbRQ/02Hfl5Mz3+7UFfCefN0INMp7CY3W4g
	 UrwOHlmAvJ1sg==
Message-ID: <sashiko-outbox-276422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to
 psi_avgs_work()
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
In-Reply-To: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:52:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/psi: commit message omits psi_cgroup_free() reordering in
  cgroup.c
--

commit 9869c791c0e7e618161b35de37265825a4fc2f5d
Author: Roman Gushchin <roman.gushchin@linux.dev>

> sched/psi: add a tracepoint to psi_avgs_work()
>
> Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
> monitor memory pressure.
>
> Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.
>
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Co-developed-by: Ben Gardon <bgardon@google.com>
> Signed-off-by: Ben Gardon <bgardon@google.com>

[Severity: Low]
Should the commit message mention the teardown reordering in
kernel/cgroup/cgroup.c?

css_free_rwork_fn() moves psi_cgroup_free(cgrp) before
cgroup_put(cgroup_parent(cgrp)) so psi_avgs_work() probes cannot see a
freed parent->psi via group->parent while the parent is freed on another
CPU.

Documenting this cgroup lifetime change in the commit message would help
reviewers and anyone bisecting or backporting the patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D25
