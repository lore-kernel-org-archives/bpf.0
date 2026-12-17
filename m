Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551381;
	b=ZAldAVHVGXFztIGXqvO/JEkRN5AgjeNpeISx6QZUW3K9vHHDvXKMVI4HcmqNk/znvngY
	 D3gdjTX20GdASatWXDS93KX5JBMqBhWXoBW7aknDunJcqqYcP4H27ANpFSYes+DAd8V4X
	 SPbCorEprYrQ0/n/7Zr07qDcddZFZuoq610YuuYQQ2RiaOS+eMtdMHe2LiJcZ5yhlfiXr
	 063w5znZYeeb+Fg1iud4gMUB1Uy2kRMlKxObBeC1tGABQQIyrk0T0BcOJdwOW/6HKg7Rr
	 SrREpB5/DcJLknIrIc+Ini2jPEkcHLTeln05rhWjX8Q1hFztyW9mZZqEeGaRtDzcg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K6iQHbF3A3ZsUoR6JJp4aZHnWTmqSj99JZcz/iNbaEA=;
	b=GaCwtxnE3pMkOHsX3klKfMRAmcjj3JqGaa6Y+FenBtgIZpTuSniOdmkK/TVW+ri/yFYT
	 4wd+adSk1gnNpzrg9RwLG0acQwRAs/IGeC0l9R8/SIJ1fgHJcK7VHYuR49aXBpqBNmXNF
	 THurnSwUInKuRgeiY2aHlatl30F56bQIyBn6sZbHlgOc81YiJC3ygfDYrUfQgVsJRV5Gf
	 QIhuzPKbDbwcp/OPAUqbVaF2eMJU1jQDNsLYMIkL/OKp3/dnu8wdCylHPIQg7PP2UcpCZ
	 o7WDxozb/L5sdI1K/SDFFv5XK0gBOJ4s/0pwZNdchOAYjyaEO3l1DpvQ7E6oJdUGVLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bK/9q4gv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C094D606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bK/9q4gv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E5C1F000D9;
	Thu, 17 Dec 2026 23:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551381;
	bh=K6iQHbF3A3ZsUoR6JJp4aZHnWTmqSj99JZcz/iNbaEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bK/9q4gvMfGsES46OAaXLLhPcfzk5T4g6GTkuy3K9lHrY/LYUE8fH2OMKF5EeT03E
	 wOXbIp2Jjwn6FKVhwNU/n2WT5chRrYRaYAEjiH1s0jWZT0jix4ImREpi+KJK3oFu93
	 yso2po2c3ukX6fuJvNUA27bNGbbz2CuQIxtrqlj2mwI7Edas+fbfxMuxWZh1paZ688
	 Ng5YrX/3snlOsHAYE6Waz6Z/eD/5Q9yTxfM6bLPxcvxovbolbPO0bPFKz6cNMtmy7b
	 RNbb6uYOLxttvsPy8pbbXrEqUfL3Pk7vJ7PTxHhK3EvcJEwz4T+cLUtQATfiocDAJY
	 qJyWEucsJa/8A==
Message-ID: <sashiko-outbox-276412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 07/36] selftests/bpf: Add BPF OOM struct ops
 test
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
In-Reply-To: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:49:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: test_oom fails instead of skipping without memcg
- [Low] selftests/bpf: unreachable global OOM branch in
  test_out_of_memory()
--

commit 39d7c65563d154e2a930452bd7961ff79386725d
Author: Roman Gushchin <roman.gushchin@linux.dev>

selftests/bpf: Add BPF OOM struct ops test

This commit adds a BPF selftest exercising bpf_oom_ops attachment,
hierarchical delegation between a subtree and the root cgroup, and
bpf_oom_kill_process() victim selection.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom.c b/tools/te=
sting/selftests/bpf/prog_tests/test_oom.c
> new file mode 100644
> index 0000000000000..477b8c9abd865
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom.c
> @@ -0,0 +1,226 @@

[ ... ]

> +static int setup_environment(void)
> +{
> +	int i, err;
> +
> +	reset_cgroups();
> +
> +	err =3D setup_cgroup_environment();
> +	if (!ASSERT_OK(err, "setup_cgroup_environment"))
> +		return -1;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(cgroups); i++) {
> +		char buf[64];
> +
> +		cgroups[i].fd =3D create_and_get_cgroup(cgroups[i].path);
> +		if (!ASSERT_GE(cgroups[i].fd, 0, "create_and_get_cgroup"))
> +			return -1;
> +
> +		if (cgroups[i].target =3D=3D 0) {
> +			err =3D write_cgroup_file(cgroups[i].path,
> +						"cgroup.subtree_control",
> +						"+memory");
> +			if (!ASSERT_OK(err, "enable memory controller"))
> +				return -1;
> +		}

[Severity: Low]
Should setup_environment() skip the test with test__skip() and a reason
string when the cgroup v2 memory controller is unavailable, rather than
failing on ASSERT_OK()?

setup_cgroup_environment() succeeds even without a cgroup v2 memory
controller (for example with cgroup_disable=3Dmemory), so writing "+memory"
to cgroup.subtree_control fails and turns a missing prerequisite into a
test failure.

Other BPF memcg selftests such as serial_test_arena_memcg() check for the
memory controller and call test__skip() with a reason message.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing=
/selftests/bpf/progs/test_oom.c
> new file mode 100644
> index 0000000000000..5c61251a61149
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c
> @@ -0,0 +1,154 @@

[ ... ]

> +SEC("struct_ops.s/handle_out_of_memory")
> +int BPF_PROG(test_out_of_memory, struct oom_control *oc, struct cgroup *=
cgrp)
> +{
> +	struct task_struct *task;
> +	struct mem_cgroup *root_memcg =3D oc->memcg;
> +	struct mem_cgroup *memcg, *chosen =3D NULL;
> +	struct cgroup_subsys_state *css_pos, *css;
> +	unsigned long usage, max_usage =3D 0;
> +	unsigned long pagecache =3D 0;
> +	int ret =3D 0;
> +
> +	if (root_memcg)
> +		root_memcg =3D bpf_get_mem_cgroup(&root_memcg->css);
> +	else
> +		root_memcg =3D bpf_get_root_mem_cgroup();
> +
> +	if (!root_memcg)
> +		return 0;
> +
> +	css =3D &root_memcg->css;
> +	if (css && css->cgroup =3D=3D cgrp) {
> +		delegated_calls++;
> +		goto exit;
> +	}

[Severity: Low]
Can the bpf_get_root_mem_cgroup() branch ever reach the victim-selection
loop on a global OOM?

On cgroup v2, bpf_oom_cgroup(NULL) returns &cgrp_dfl_root.cgrp, which is
also root_mem_cgroup->css.cgroup.  When oc->memcg is NULL, the
css->cgroup =3D=3D cgrp check is always true, so the handler returns 0 early
and increments delegated_calls even though root has no parent.

If global OOMs should be ignored, returning 0 early when !oc->memcg avoids
the spurious increment; if they should be handled, the delegation check
can be gated on oc->memcg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D7
