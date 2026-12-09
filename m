Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842222;
	b=LONT0WIx1uMLPmlZU0QdoDcFxn6CMO9MAJ8VJuWPfC4+3jvWjeTtR5+I7EtTGJARRcQ9
	 FKwaNouOp14dLxlT6i3eMs6SwKkxc/KUqWxYv0tUEPuviWclJQZ5q7VCRcAPPeY4pl7w0
	 /AzVit7SiBIoEmhD2FdOlug7O7jpjTGL+YPdtcGqb7FvLw5UuT+2JnM/lfGLdUROwN1Nt
	 4M9HdAfZYEkLphHYU8MGcygYJ6JVSoXPZVfBIPrKX0KkY1OMC7I9YIw9wtHexOtiv2unM
	 ipai177K8/mE75IT0BsrjB7XFZgMeMeTP+4ySMXALo6azHLrIrGfxCeJYq93A7D65sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eeUXb7XWSRkboCX3bFPxToPM/Xp1xwtcrTZw4wjWmkU=;
	b=zUCqkhiNKOMHp2cUqIDXEuovHOE403xoG/VtvtVE25PIwclGAzjPgChWL6LIhKYzh/8K
	 y9cQUlqoBieENN4Y99L5gLXWOvcz0L/NU5aWWYzeqLJHQELTQkXh3w9sOREakbwzMT+rS
	 2fwHI39cRmgiaEhrYIAnCK5WqVKEQwWg5vIEZL2wBd1hZFIykXUtjxAhNIMyoLQQ5ZiyS
	 qIj4IsQH6vGfPOhzm2L5ssUXIX6E6z6PJlbIAwQuZm43bXhQFnfKt58BvnGc+xs+EkB+8
	 YAt/CM/7+tBNt/2T7vKPpcWRB8D4gnyIc13fAeeeBjvTPHl+TQFq2Fkel+VeGDXpobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG0BEGqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39531606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RG0BEGqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964F91F0092B;
	Wed,  9 Dec 2026 18:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842221;
	bh=eeUXb7XWSRkboCX3bFPxToPM/Xp1xwtcrTZw4wjWmkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RG0BEGqbfUpYVGnXMRbECdtHdWVl0FmkltP8Yr1CSa81f5VGbdyfTPFZi4fz8ZdUU
	 86Kc4sE394ms2VQ2uht6cSWHvIIxlzMxc225S1erYan9dCytMBCBCydUeMnLtB6qLH
	 pQKFkZlmKehh/i4egjLjUNfkySiYCNk1nsUoZEr/o2OKQPyjjfVGhJmG1II97Ig51L
	 o+c1pO+H71J4KxsSl6pI1cCx2weLkSgtCFejegbb4gq0TanoQrFJwDBbdFqvnTVkbR
	 ob4XuD0LYAntWQXt0e/q3Pzo/oxMyD5kvV4mFIQ6oyD5bS4XotGeJboQbMaC+MTsV3
	 SeaIwp2/+vzQg==
Message-ID: <sashiko-outbox-259391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 07/13] selftests/bpf: Add verifier negative
 tests for BPF OOM ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-8-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-8-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:50:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: fold test_oom_neg() into existing
  prog_tests/test_oom.c
--

commit b7d5de416666d91541faedae11fbd5a08dd81073
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add verifier negative tests for BPF OOM ops

This commit adds verifier negative tests checking that
bpf_oom_kill_process() is rejected from SEC("syscall") and that
non-allowlisted sleepable and dual-mode kfuncs are rejected from
bpf_oom_ops handle_out_of_memory callbacks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tool=
s/testing/selftests/bpf/prog_tests/test_oom_neg.c
> new file mode 100644
> index 0000000000000..779c4dd0aa4d8
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <test_progs.h>
> +#include "test_oom_fail_syscall.skel.h"
> +#include "test_oom_fail_ops_sleepable.skel.h"
> +#include "test_oom_fail_ops_dual_mode.skel.h"
> +
> +void test_oom_neg(void)
> +{
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_ops_sleepable);
> +	RUN_TESTS(test_oom_fail_ops_dual_mode);
> +}

[Severity: Low]
Could test_oom_neg() live in the existing prog_tests/test_oom.c instead of
adding a new standalone file?

BPF selftests can define both parallel test_*() and serialized
serial_test_*() entry points in the same file (for example,
prog_tests/res_spin_lock.c and prog_tests/bpf_qdisc.c).  Folding
test_oom_neg() and its skeleton includes into prog_tests/test_oom.c
alongside serial_test_oom() keeps all BPF OOM test runners together while
still letting test_oom_neg() run in parallel under test_progs -j.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D7
