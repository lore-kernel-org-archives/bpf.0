Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246129;
	b=XBhj1puvpOl78XHZ9OUThbgd/qHg9sIf7zky2UJASiVuYn/lX0aGL8kjNVIqqt3FIpmk
	 YI7A3ctacHEunec17rgJq1z98R0ILb/vtoDvXVvlqRIW97dDrMonMuEgl3edpRanwarAD
	 rVJw6OlZdAz7I/iA2akwXgDMmdBQz/rzUZhp/PK7bHoP8YTuhqGQ2YGy/6fPdMCIZQlNi
	 lPneT9MAbBgiDmOhuP8+QE2BiBlV+1n6ozXHjxxoPHuqRD6cWjEwnkb+LGpE4UbaJp6gP
	 FIJMYeptv6iHsD0VhoUnIufxRSrz8rDxtY3OfTYlEHotf4PmJ09kL4KbBtkK/I4bsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=guHUrxAbtGIH4nRmqakoUcT3St9SFRk6Cfa4YXT7juM=;
	b=uYTmpMRIHBJPRL+C29qKF3u5O5fG7kU2V/jKhTHgbLNpXt/2c6SNrKYxi0EBwKMDQkYS
	 Is9yhkDvBPkKZrJc1/CkPnVWhATRyLYcf4duTTrQMYEzwIcVh9j9ZKvVtl5HLZ3vAG7Dy
	 f5jhVrcRdrXr8j5F6kg5tqJbmkqnUkiIIEG8xm2W6+ZKOxqQVDPfo2GZC+j4fu+6w0tZk
	 VTtfQxLq7o58VXE9mm5TXgB0pYwPRm5dDqENZVQ+qbKsIxga98FvXuffMH6/0wwZQiikE
	 v5j+duNaWDuJP59TKieMY0ewRLXkFykIqGVQJWu90qIUz2MNTsy33NytLzLjh1fVxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kekW6qwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32730606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kekW6qwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C401F000C1;
	Wed,  2 Dec 2026 21:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246128;
	bh=guHUrxAbtGIH4nRmqakoUcT3St9SFRk6Cfa4YXT7juM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kekW6qwMcT3lsyveTCUskaYX0PQ9edmk9D2J9LoW9KAgVgPQKVz0NEgaP+YI9q8Od
	 cWG6+j3MgWb/l3EU0j2/J87tyGnDd6o3zvulJ0Xd8FRFMqVEKFdA6FB+PukabgZn00
	 XrIpWDlKxguiTjH87CuUZV09nguaU/CSZgL6FYaaATRDZ6QOL0efSBib4D0ZlPito5
	 LS62/aOkTAchXALiBqMoBjdTGK1gr7hUSFU6i+PbDWrteNDgJhc9wNT7LezS26Tcpt
	 5afyZvYOpWOA1WMXCIqZnYPxNAk1IDNmfthMRdpyjuQ8+qptqMk1K2kdzWJTIqhRza
	 dnUB/owrlG6bQ==
Message-ID: <sashiko-outbox-246633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and
 verifier tests for BPF OOM kfuncs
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
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Shuah
 Khan" <shuah@kernel.org>, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-15-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-15-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:15:27 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: duplicate harness in serial_test_oom_kfunc_neg()
--

commit 4efe5c8fa9501edb24e804de6187524dc373a747
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs

This commit adds BPF selftests covering verifier context restrictions and
runtime checks for BPF OOM kfuncs.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c =
b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> new file mode 100644
> index 0000000000000..8cfe9e3e85bbc
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> @@ -0,0 +1,79 @@
[ ... ]
> +void serial_test_oom_kfunc_neg(void)
> +{
> +	struct test_oom_proactive_kill *skel =3D NULL;
> +	struct proactive_kill_args args =3D {};
> +	struct memory_holder worker;
> +	int prog_fd, status =3D 0;
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		.ctx_in =3D &args,
> +		.ctx_size_in =3D sizeof(args),
> +	);
> +
> +	memory_holder_init(&worker);
> +
> +	/* Verifier rejection checks for kfunc context restrictions */
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_ops_oom);
> +	RUN_TESTS(test_oom_fail_ops_proactive);
> +
> +	skel =3D test_oom_proactive_kill__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "open_and_load"))
> +		return;

[Severity: Low]
Could these test cases be folded into serial_test_oom_proactive_kill() in
tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c and
wrapped in test__start_subtest()?

serial_test_oom_proactive_kill() already loads test_oom_proactive_kill and
sets up the memory_holder and bpf_prog_test_run_opts() harness to test
proactive_kill_prog.  Also, because RUN_TESTS() registers subtests while
the runtime checks below run at the top level outside
test__start_subtest(), running test_progs -t oom_kfunc_neg/<subtest> still
executes the runtime checks and invokes the global OOM killer under
oom_lock, and those runtime checks cannot be selected or skipped
individually.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D14
