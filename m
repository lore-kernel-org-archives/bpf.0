Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025954;
	b=bn6uiRBPEyhai3/dTZrMEsq8gCxmAy9prMpSEKFRMjcEehcTsodGc1yXgvtD1XWQx0k8
	 VRPwWTibm4U7tXa+fq5JRVymphCIlj8MTRQsnIuR3Tiu+bWILLyBg9HVmMAAtzGxUCLhl
	 eBTgGsj0PpMC7yno74cjPfVjO7XQf4E0MQBgpfqwBeHW258tluCN+Kd6iij5i0YtYwqC5
	 ubBVUplFh31EAGLGQkksIKfB1tAfHwKwCfVaJXmPBg/c+bkWPYaOsVsKXQWWyQF9/7NPV
	 238+n9lQq9KBDCytoIyqakYrrNFAi6H9d37XyjmcdUQyGi1+faIEuEwjRM8uV0ox/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Uv96G2s51yzx3Le4x54PVoYGH8ZWsDNnudyw4CwSfk=;
	b=hlCjMQ365rRQALw4087zk084owcdM6lwDvR8CCrg+jsSNGj5xbwAVZO6yY6wyNA3KCdm
	 1HANyYeIHpEAMFS9u7qKGWiAvyuTAk+CVWwnHvU8uDFuX6Lkj2fLkpv9Xrw5+WBzeN0Wi
	 VuEWVCv/bYAQG5S1DYPukbSVEUf/bJ8q0t2hSX2bgWPRPa7vOBrNEkjg4ozuHzwlerLi6
	 3H9VfnZBQlsryAejfW5HqhjrRyOD2cpPW0TlKE8FoiHCJbrewUch882f/CxN774SUdO4t
	 ELq4LCmpF/3PwtbwfgPhj1/lwHRyAWOsgq5PjYa+3FyXkDz6JoSwIWDKhSjd9GtBVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8rLNE6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B021606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8rLNE6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA8E1F01562;
	Fri, 11 Dec 2026 21:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025953;
	bh=9Uv96G2s51yzx3Le4x54PVoYGH8ZWsDNnudyw4CwSfk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U8rLNE6K5+Wsetv3XOpf7QicTJ6wmm9n1KejBnZtW6Mgz2Q4BGf56wxsSUeQi4MmE
	 XBlRlUJARlq6uwrKQK1wmEE5F2EtEBasTg3SW1s26928dvh4fdnGsiYRMy6Z+dMiWv
	 zQnaTARtyUPAXR0jGucbwGC87i/oNMEzN7CafA0xFaiUWAEUNo7P0JfDHNszFxUI9/
	 cBS+2FbK4edVhax0v9U2ExtTuRLiA+2VbF4yvl7Hy2SGzRdpM7IomgZWsIaSjevVfk
	 9qrjpef9wckE46AMCcTK/xTBvfZKOTSRCuQN6ZOuYAgdIMlQQXz3oLaG64Drqx+cqx
	 MpoDu/4M6osjw==
Message-ID: <sashiko-outbox-264654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] selftests/bpf: Fix arena_htab segfault when
 the program fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghong Song" <yonghong.song@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261211214537.41110-1-yonghong.song@linux.dev>
References: <20261211214537.41110-1-yonghong.song@linux.dev>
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
Date: Fri, 11 Dec 2026 21:52:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing Fixes trailer for commit 8df839ae23b8
--

commit 87ea89fbe9202cb6d69603453343ff2417883e9f
Author: Yonghong Song <yonghong.song@linux.dev>

> selftests/bpf: Fix arena_htab segfault when the program fails
>
> When the program of arena_htab fails, test_progs crashes:
>
>   test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
>   test_arena_htab_llvm:PASS:ret 0 nsec
>   test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)
>   #7/1     arena_htab/arena_htab_llvm:FAIL
>   #7       arena_htab:FAIL
>   Caught signal #11!
>   Stack trace:
>   ./test_progs(crash_handler+0x1f)[0x559d940cd13f]
>   /usr/lib/libc.so.6(+0x3e710)[0x7f40b878b710]
>   ./test_progs(+0x546e4)[0x559d93b156e4]
>   ./test_progs(+0x540d5)[0x559d93b150d5]
>   ./test_progs(serial_test_arena_htab+0x1b)[0x559d93b14c9b]
>   ...
>   Segmentation fault (core dumped)
>
> Both subtests check the return value of bpf_prog_test_run_opts() and
> the retval of the program, but go on either way and walk the hash
> table at htab_for_user. The program sets htab_for_user only at its
> end, so after a failure it is still NULL, and test_arena_htab_common()
> dereferences it.
>
> Here the program fails because the kernel cancels it. Since
> commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its own ma=
y_goto is up"),
> a program whose may_goto runs out of its 250ms is cancelled instead of
> leaving the loop, and a cancelled syscall program returns -ECANCELED,
> the 4294967171 above. The first loop of arena_htab inserts 100000
> elements into an arena that is full after about 9000, and each failed
> insert still allocates and frees a page in bpf_arena_alloc_pages().
> The program runs for about 30ms normally and for about 160ms on a
> kernel with lock debugging (LOCKDEP, PROVE_LOCKING, LOCK_STAT and
> others). On a busy host it can then take longer than 250ms and be
> cancelled.
>
> Skip the walk when the run or the retval fails. The subtests then
> report the failure, and test_progs goes on with the other tests:
>
>   test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
>   test_arena_htab_llvm:PASS:ret 0 nsec
>   test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)
>   #7/1     arena_htab/arena_htab_llvm:FAIL
>   test_arena_htab_asm:PASS:arena_htab_asm__open_and_load 0 nsec
>   test_arena_htab_asm:PASS:ret 0 nsec
>   test_arena_htab_asm:FAIL:retval unexpected error: 4294967171 (errno 95)
>   #7/2     arena_htab/arena_htab_asm:FAIL
>
> Signed-off-by: Yonghong Song <yonghong.song@linux.dev>

[Severity: Low]
This fixes a segfault in test_arena_htab_llvm() and test_arena_htab_asm()
introduced when the arena_htab test was added without bailing out on failed
ASSERT_OK() checks.  Should this include:

  Fixes: 8df839ae23b8 ("selftests/bpf: Add bpf_arena_htab test.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211214537.4111=
0-1-yonghong.song@linux.dev?part=3D1
