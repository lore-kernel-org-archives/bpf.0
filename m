Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491270;
	b=MeziIyJ9QrQOHIupmvbNUoh3d5uV4X9cy523/LWDpnS1vRDBXrb9xJMt/t4DYk0U0y6A
	 6i9igzmUH9LHsE4fyBRlA5Qg+KFf928i6omS7jkkIJIV67l87vCsjdYqLYXBTwcJGfsSk
	 DQqZTh2V1+zOBp5sfdeNqDcW6nlmaq2WK8E2TlveQm47u7mqTn6EU8h/8hdggY4l2WK6b
	 zu4/5G1VGl+pLncKTLcupoX2+Ml1EyNT2+7a1Z2Fri5KW0whEsbZJVuDJo1xyVK1cQ4Bj
	 1HN7qhFaeaOmrxVxSQu0dUcBq8imtRuXauBxkNcCLfD7hL2jTRhiKDQslJI7pfpU38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1d4PYJ3j0nhIX9YRguhD/oqIbNpzkWdQRhllIA7SO6U=;
	b=Q61OuV5nlo4+YLePwHxg5vLccocbJ09fK8aE7vSSEAQDvhk8T0Tx77JuRuU8Z/ldaB7h
	 +EuZnsvNCCPdJa6z1WlgtwxMJ5SNsVXZ61JVIYQDPhUPQ5k1rgXcO5qm9F46pUviO+b7U
	 j55R39fICCnKOjhlqcsL5UHcIjuw8HGu/KILxTrJSKRA3bxUwEnc2ZWOeZWG40Y+fF/tj
	 PG7e2PKJP5YQEov9/rqdSojZc0Ip78qbH27AlTSXzUn6KJprmkn5KfYJw+V1UYNItoiq3
	 lWOMas7aKGcwG7ucR4y5lz4A8PqkEBUWN1jHREa6uKRn06T0byubcYcr7HwYjqHTATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvYb9A3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7509606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvYb9A3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66FDB1F00936;
	Thu, 17 Dec 2026 07:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491270;
	bh=1d4PYJ3j0nhIX9YRguhD/oqIbNpzkWdQRhllIA7SO6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nvYb9A3y/woNYcpDyjwbTRnAMtsxIcYxAUMnAXObv3HNuiSJnY4s3f64xmWqbSYtQ
	 aLmh8MQHadKmkA0pBoimgbBLYysRFCXx319YnSbzGavvPfWcYA5NnhR7Tq3bTGuVi6
	 tDghbxwsN4PmfyWabzj9KvOLk5D4xVCjLdCxplf83Ubtl/o1/0pvCLOcnNna6ZAJKC
	 hV5Z1Thswl8V2AfAzPOOSFS6y8rmMtc4q78+bot7l13BRB5J7p+eM+it2k55gClXbk
	 ngTSZBzdrZdsAqKfDDyBws3X4SrUc08zzorntUARl+oL+aJW92BfIls5ubEh9LEyve
	 nIl4qYJ3GKhyA==
Message-ID: <sashiko-outbox-274659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 6/6] selftests/bpf: Add bpf_memcg_ops
 protection test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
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
Date: Thu, 17 Dec 2026 07:07:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: trigger_reclaim() omits swappiness=3D0 and fails
  with swap
- [Low] selftests/bpf: commit message contradicts Phase 0 in
  memcg_ops_protection
- [Low] selftests/bpf: multi-line comment above set_request() breaks BPF
  style
- [Low] selftests/bpf: false .bss frozen comment and unnecessary cfg
  array map
--

commit 42174f1fc4c50f1c5678f012d65875077288e988
Author: Hui Zhu <zhuhui@kylinos.cn>

selftests/bpf: Add bpf_memcg_ops protection test

This commit adds a BPF selftest exercising bpf_memcg_ops low_request
arbitration across a three-level cgroup tree by triggering memory.reclaim
against varying parent memory.low budgets.

> The same 8M request stays 0 with no budget, is capped to 2M (reclaim
> still enters the victim) with a 2M budget, and is granted in full
> (reclaim skips the victim) with a 16M budget.

[Severity: Low]
Does this match what Phase 0 actually tests?  In
test_memcg_ops_protection(), Phase 0 calls both set_budget(0) and
set_request(skel, 0), so an active 8M request against a zero memory.low
budget is never exercised.  Either enable the request in Phase 0 (or add
a phase for it) or update the commit message to reflect that the request
is off.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.=
c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> new file mode 100644
> index 0000000000000..b60c573fc4802
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> @@ -0,0 +1,297 @@

[ ... ]

> +/* .bss is frozen once the skeleton is loaded, so the phase switch that =
the
> + * policy reads lives in a map rather than in a global.
> + */

[Severity: Low]
BPF selftests use the modern kernel multi-line comment style with the
opening /* on its own line rather than text on the same line.

[ ... ]

> +/* One triggered reclaim walk.  EAGAIN is as good a scan as success. */
> +static int trigger_reclaim(int pfd)
> +{
> +	ssize_t n;
> +	int rfd, err;
> +
> +	rfd =3D openat(pfd, "memory.reclaim", O_RDWR);
> +	if (rfd < 0) {
> +		log_err("open memory.reclaim");
> +		return -1;
> +	}
> +	n =3D write(rfd, RECLAIM_SZ, sizeof(RECLAIM_SZ) - 1);
> +	err =3D n < 0 ? -errno : 0;
> +	close(rfd);
> +	if (err && err !=3D -EAGAIN) {
> +		log_err("write memory.reclaim");
> +		return -1;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can trigger_reclaim() fail assertions when the host has swap enabled?

Writing RECLAIM_SZ ("1M") to memory.reclaim without swappiness=3D0 leaves
user_proactive_reclaim() with MEMCG_RECLAIM_MAY_SWAP and default
swappiness, so anonymous pages in the victim cgroup can be swapped out.

Because bpf_memcg_low_request() reads ctx.threshold from the previous
pass's elow, a Phase 1 call that reclaims 1M in a single pass (such as
one 2M THP) exits with seen_threshold still 0 and fails
capped_threshold_nonzero.  In Phase 2, swapping during the
memcg_low_reclaim retry can also lower usage below the prior elow and
fail granted_threshold.

Passing "1M swappiness=3D0" in RECLAIM_SZ avoids anonymous swapout even
when swap is enabled.

> diff --git a/tools/testing/selftests/bpf/progs/memcg_ops_protection.c b/t=
ools/testing/selftests/bpf/progs/memcg_ops_protection.c
> new file mode 100644
> index 0000000000000..47318a82d0125
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/memcg_ops_protection.c
> @@ -0,0 +1,82 @@

[ ... ]

> +/*
> + * Toggled by the runner between phases, before each trigger.  A map rat=
her
> + * than a global: .bss is frozen once the skeleton is loaded, so the run=
ner
> + * can only read it from here on.
> + */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u32);
> +} cfg SEC(".maps");

[Severity: Low]
Is the cfg map needed here?  In bpf_object__init_internal_map(), libbpf
only freezes .rodata and .kconfig maps after load; .bss remains writable
from userspace via skel->bss.  Toggling a .bss global directly would drop
the cfg map, set_request(), and the inaccurate comments in both files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D6
