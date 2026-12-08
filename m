Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743703;
	b=cxzbfMc2TAvgXg/REsVl8y8wq2aQZuZw/6BleXeeck2GP/kWPYzRyjXex214utEdgDNb
	 ikurtkljHb7Olx0Y22AC+IWlpNbjFAUlndsf/I+DxTDjsHCac5T+/ocT47iFqI0MtJHk2
	 rZMlv11HNc9Zi6Gnz5d6QgUjxGmxhe+LynPdkhaLfQQMxaW/I2M/Ssw50FdsMtDQq8zU+
	 dkQo3yRCtGc6fsuf3oWjj33eqGgYC9UvNlfSyAPlS2Tx402nNvIkyQ5ZudcZZkjtx4nXM
	 zJtBluW/1+1tm9aLntTLGzb+9dq8YWtYZSNQShDoolMcXcm5rb1rW0/filIk9nOdddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vPszy8OqR84++wihkhVACP4boFX/HxHEGi8zhcch38I=;
	b=ufFgtYWxhTGcsJEpOlURAN6h3bj3pPMy9FS7ws/4Ez38VlMb9nKKFo4YO4NPze0IoQjP
	 zfX6B4RMVhA2nvdw0VqZCyO5zAY7irfDgdjKprtZVcOZ7lAPBX/p5mSETYen6WeJaEYHj
	 RWSkJStLiGTmu90rffZl6Zs1seAwtwsw1YmKSv01Vffx5ES00oyrSlcXqUflvS5ykKDDT
	 9iFq5z17tHkxO4wP5PTWEvVuO7iPq7SkFzgqMYXvobMCtESUmlSJ++0VqvoDZreMnwunY
	 LHERSXqTECg8EI8bXvjuTbTcME3kps+KAZb8X4wDI4p0QfpsjEI+kmI7zEs+LboBFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQEo73Ra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7D6606A32D;
	Tue,  8 Dec 2026 15:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQEo73Ra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362291F0092B;
	Tue,  8 Dec 2026 15:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743702;
	bh=vPszy8OqR84++wihkhVACP4boFX/HxHEGi8zhcch38I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQEo73RaTflpdy2K09CjdeeS6jG5nrVCq8esEf+Zm2r2II+ZIantFC/WgT2MxmMYN
	 fiOd43Z4W5OrCoY5NkzpJrGd8QNBBld6d2GCc9d449wBjrYhVKvwAwhrjCMEjBvSpJ
	 4o0WOOOErRZhCX6FkbRZh9cnTM4nRzuM7JtFf0ty7Aa4JGGXSzKy37lxYsgXslBJao
	 yEoCD/Hg755T3WM4PY6IUpHNPmTyx9Yg/gEYuMZbOm3PK2dl27UD4Fa8h3Nb32ct8h
	 V7qQK04NkFzrDRz3uoLzKPRL4qlmCke15jBuYkEwM2DuY+UesEQwnLlkYkh94pw5ep
	 d9iBqZCaJHTZA==
Message-ID: <sashiko-outbox-256897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 28/30] selftests/runfd: A model-based kselftest
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-29-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-29-jarkko@kernel.org>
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
Date: Tue, 08 Dec 2026 15:28:19 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] selftests/runfd: -Wextra warnings in member_main(),
  member_check(), and main()
- [Low] selftests/runfd: missing .gitignore for generated runfd_test
  binary
- [Low] selftests/runfd: bare return KSFT_FAIL and mid-plan break in
  main()
- [Low] selftests/runfd: unstable KTAP test names in main()
- [Low] selftests/runfd: undocumented magic seeds and libc-dependent
  rand_r()
- [Low] selftests/runfd: missing EINTR retry on blocking poll() calls
--

commit f6aa5f5ecc9f1a8f78779df97612f9934166a7e7
Author: Jarkko Sakkinen <jarkko@kernel.org>

selftests/runfd: A model-based kselftest

This commit adds a model-based kselftest under tools/testing/selftests/runfd
that runs seeded container lifecycle state-machine walks and a RUNFD_AUTOKI=
LL
check.

> diff --git a/tools/testing/selftests/runfd/Makefile b/tools/testing/selft=
ests/runfd/Makefile
> new file mode 100644
> index 0000000000000..391811fe5285f
> --- /dev/null
> +++ b/tools/testing/selftests/runfd/Makefile
> @@ -0,0 +1,5 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +CFLAGS +=3D -Wall -Wextra $(KHDR_INCLUDES)
> +TEST_GEN_PROGS :=3D runfd_test

[Severity: Low]
Should this also add a tools/testing/selftests/runfd/.gitignore entry for
runfd_test?  Without one, in-tree selftest builds leave the generated binary
untracked in git status.

> diff --git a/tools/testing/selftests/runfd/runfd_test.c b/tools/testing/s=
elftests/runfd/runfd_test.c
> new file mode 100644
> index 0000000000000..786bfce78408b
> --- /dev/null
> +++ b/tools/testing/selftests/runfd/runfd_test.c

[ ... ]

> +static int member_main(int socket, bool init)
> +{
> +	struct member_view view =3D { .pid =3D getpid(), .uid =3D geteuid(), .g=
id =3D getegid() };
> +	char byte;
> +	ssize_t n;
> +
> +	if (access("/mnt/marker", F_OK) < 0)
> +		view.marker_error =3D errno;
> +	if (send(socket, &view, sizeof(view), MSG_NOSIGNAL) !=3D sizeof(view))

[Severity: Low]
Do these comparisons trigger -Wextra warnings because the Makefile adds
-Wextra to CFLAGS?  Here send() returns signed ssize_t and is compared with
unsigned size_t sizeof(view), triggering -Wsign-compare; member_check() has
the same issue with n !=3D sizeof(view).

In main(), seed > UINT_MAX on an unsigned long also triggers -Wtype-limits =
on
32-bit ILP32 targets where ULONG_MAX =3D=3D UINT_MAX.  These warnings break
builds with USERCFLAGS=3D-Werror.

[ ... ]

> +static int member_check(const struct member *m, bool init, bool mounted)
> +{
> +	struct pollfd pfd =3D { .fd =3D m->socket, .events =3D POLLIN };
> +	struct member_view view;
> +	ssize_t n;
> +	int ret;
> +
> +	ret =3D poll(&pfd, 1, TIMEOUT_MS);
> +	if (ret <=3D 0)
> +		return ret < 0 ? -errno : -ETIMEDOUT;

[Severity: Low]
Can a signal interruption cause member_check() or run_stop() to fail
spuriously with -EINTR?  Unlike member_reap(), the blocking poll() calls in
member_check() and run_stop() do not retry when errno is EINTR, and poll() =
is
not automatically restarted after a stop/continue or tracer signal.

[ ... ]

> +		/* Exercise every self-loop in random order before advancing. */
> +		while (nr_loops) {
> +			i =3D nr_loops > 1 ? rand_r(&loop_seed) % nr_loops : 0;
> +			ret =3D model_step(m, r, loops[i]);
> +			if (ret)
> +				return ret;
> +			loops[i] =3D loops[--nr_loops];
> +		}
> +		if (!nr_next)
> +			break;
> +		ret =3D model_step(m, r, next[rand_r(&m->seed) % nr_next]);

[Severity: Low]
Does relying on rand_r() make seed reproduction non-portable across C
libraries?  Because POSIX does not standardize the rand_r() algorithm, glibc
and musl produce different transition sequences for the same seed, including
the undocumented hardcoded seeds { 0, 4 } in main().

Since lifecycle[] has only 4 distinct phase paths, enumerating them directly
or using a small self-contained PRNG would guarantee full coverage and
consistent seed reproduction.

[ ... ]

> +	ksft_print_header();
> +	if (argc > 2) {
> +		ksft_print_msg("usage: %s [seed]\n", argv[0]);
> +		return KSFT_FAIL;
> +	}
> +
> +	if (argc =3D=3D 2) {
> +		unsigned long seed;
> +		char *end;
> +
> +		errno =3D 0;
> +		seed =3D strtoul(argv[1], &end, 0);
> +		if (errno || end =3D=3D argv[1] || *end || argv[1][0] =3D=3D '-' || se=
ed > UINT_MAX) {
> +			ksft_print_msg("invalid seed: %s\n", argv[1]);
> +			return KSFT_FAIL;
> +		}
> +		seeds[0] =3D seed;
> +		count =3D 1;
> +	} else {
> +		ssize_t bytes =3D sizeof(seeds) - 2 * sizeof(*seeds);
> +
> +		if (getrandom(&seeds[2], bytes, 0) !=3D bytes) {
> +			ksft_print_msg("could not read random seeds\n");
> +			return KSFT_FAIL;
> +		}

[Severity: Low]
Should these early error paths call ksft_exit_fail_msg() instead of returni=
ng
KSFT_FAIL directly after ksft_print_header()?  A bare return omits the KTAP
Bail out! line and totals footer.

Similarly, breaking out of the seed loop when cleanup fails leaves the
emitted ksft_set_plan() count unmatched when ksft_finished() runs; calling
ksft_exit_fail_msg() there would abort the plan cleanly.

[ ... ]

> +		ksft_test_result(!ret && !cleanup, "runfd seed %u\n", seeds[i]);
> +		if (cleanup)
> +			break;
> +	}
> +	if (i =3D=3D count) {
> +		autokill =3D run_check_autokill();
> +		ksft_test_result(!autokill, "RUNFD_AUTOKILL final close: %s\n",
> +				 strerror(-autokill));
> +	}

[Severity: Low]
Will interpolating random seeds and strerror(-autokill) into the
ksft_test_result() descriptions break KTAP regression tracking?  The test
names change on every run and between pass and fail, whereas the seed is
already logged via ksft_print_msg() and model_print_trace().

Using fixed test names (such as a run index and "RUNFD_AUTOKILL final close=
")
and logging any failure string with ksft_print_msg() keeps KTAP names stabl=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D28
