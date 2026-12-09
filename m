Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842210;
	b=A9iMtoC5VwVR8yzttW06tF6jcMYLcyCKOWrdoGo+s41KQGZ5wHYZqgoQMj+bVpzjgVO6
	 H/zR4kjycqGV4ItjwXdEIUf9cPf1Yqx+lQ4OYrm9OzIWYjT0pqVfCT989qtmhOp1GtxAy
	 vCN4F0o3fFDlrkceRoE9pB+eQce4+YbeaPrOB1su+ARggyconu+YhNNrI1iRhrFM6Wrcf
	 LQ1J6LWuCGfWw/OWXn5vajSz42dnL8KlVlgbetShDlZsrp2Sj750foQ2Ot8DgaATF/pIg
	 XquyrtnxZTcywfS6MBC2OrdvD63RnAqhyi/a7m8GnnZaCR3izk7Jpz7PdCQ92Qdgr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cu9jeUClIz8f17ANT+fCB7kQTT13l38VQDMKIP/hlXo=;
	b=e/7jjiu2ga++kPuteoWE0OpSaW5PXMUSDFqRxHq2TW//TVHtjgl2aqEOBEBo+HDrxsk6
	 vKPLmqdRIQ3sRc+efsXrdV+7liF56y0hBiTImrErCBcAobzttG0tz2/m+/yIJOOvgBx9f
	 eqk6ik8UANlnC+5ekZ6NYN/dC/EiPWlIdqg4mkwx5nWG5RbmoBaDzVq1o4pDOLEp93Ob+
	 jPmA2xIq8qIQ8V80q7tuw1b2/WlF8m8C9lKyzixlNkeyM9rBJIihf/VvEqKH0wnNpnKhn
	 9Z24FGI42eNQnSQzwRhsORxOVcB+6fpUtCHeplFFLZM6kx+mV3IJwd92ic8aISFhOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eldmrq/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8959E606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eldmrq/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A00A1F00A07;
	Wed,  9 Dec 2026 18:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842210;
	bh=cu9jeUClIz8f17ANT+fCB7kQTT13l38VQDMKIP/hlXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eldmrq/5RT1Bqsrvm5CgGAiKQJpfYw2xosMIK2rbnuGrO35cnr8yZ+62hU2dyqtos
	 ZpMcaqNNZbqnQrkqiGNAujU6brOH1u9pqxweMMQuo5Eirmorv6JSstd/UxiQFSCxV7
	 HOaIygMjTkH83BunwNpZnIR125fQZ1omLkR+udTlTTE3+mUVsR86FbbDDB1oFw2Uwt
	 hj4PZXfuPYS8ChcrYJbvGNIpmVw5r1OZuSYDk019kTgSkWVzGAoYQADYGWlzeJjjdG
	 wNdpvnh4RM0x1QqwQKhI9SMEiKH7zC1SAclqyywxntMxdkCQBLoiNXKw87wthCrmEN
	 h9DMRMHJTj0/Q==
Message-ID: <sashiko-outbox-259390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 06/13] selftests/bpf: Add BPF OOM struct ops
 test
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
In-Reply-To: <20261209183232.2129429-7-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-7-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:50:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: ASSERT_OK_PTR(strstr(...)) in
  serial_test_oom() misuses errno
- [Medium] selftests/bpf: serial_test_oom() does not verify hierarchical
  OOM delegation
--

commit ae707ffe0e29d0b619f619e4d8507d7562b48aa6
Author: Roman Gushchin <roman.gushchin@linux.dev>

selftests/bpf: Add BPF OOM struct ops test

This commit adds a BPF kselftest that attaches a struct_ops OOM policy to
both a memory cgroup subtree root and the root cgroup, triggers an OOM in
the largest eligible leaf cgroup, and verifies that the expected worker is
killed.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom.c b/tools/te=
sting/selftests/bpf/prog_tests/test_oom.c
> new file mode 100644
> index 0000000000000..6b44ba4a234de
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c

[ ... ]

> +		if (!ASSERT_OK_PTR(strstr(buf, "oom_kill 1"),
> +				   "oom_kill count check"))
> +			goto cleanup;

[Severity: Medium]
Can ASSERT_OK_PTR(strstr(...)) silently pass when "oom_kill 1" is missing?

ASSERT_OK_PTR() checks libbpf_get_error(ptr) =3D=3D 0, which returns -errno
for NULL.  Because strstr() does not set errno, this passes when errno is
0 and reports a stale unrelated errno otherwise.

In addition, strstr(buf, "oom_kill 1") matches multi-digit counts such as
"oom_kill 10".  Using ASSERT_HAS_SUBSTR(buf, "oom_kill 1\n",
"oom_kill count check") avoids errno and matches the exact count.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing=
/selftests/bpf/progs/test_oom.c
> new file mode 100644
> index 0000000000000..a752d332f8b77
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c

[ ... ]

> +	css =3D &root_memcg->css;
> +	if (css && css->cgroup =3D=3D cgrp)
> +		goto exit;

[Severity: Medium]
Does serial_test_oom() actually verify hierarchical delegation between the
/oom_test and root attachments?

test_out_of_memory() records no counters or state in this delegation
branch or on the kill path, and serial_test_oom() only checks that cg4 is
killed and the other workers survive.  A kernel regression that skips the
/oom_test attachment or lets it handle the OOM directly would still pass.

Recording separate invocation counters for the return-0 delegation path
and the kill path and asserting them in serial_test_oom() would verify
that delegation actually took place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D6
