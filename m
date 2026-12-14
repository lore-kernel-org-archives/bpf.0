Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289035;
	b=HVkz+I5F0nBYKqNJWu8AJi/NyzbW+rGOt4mOHRRczE8kLUOyBc4C9sWZbXT0PoqhN31P
	 BYoJfJzF7WfJuFP+xBI4hdGCNcHE9sWeDgu0pmePAHTRz62k0A58bO1QEY8bbcgIAeXgk
	 Z8NmdHkkTpk/Qncp7U/v50ykDnK4erxR9KtzDeGvKKu0pypBIXIcVHw+7nc2+on0yO+m8
	 CjSkxy/pYdpNM0PHX2H5du6MFsKZdQKmzN1wvkjcTTZLk/UwPn5VZuYbBU71brz4fFFQH
	 5RF6DkHTJOQ8qFB3scvwnyP4KuEIMiz2W8ltaPwgh+qn1QggaKTqFeohQqKk3iX9Asw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TCrzWnAyhC5HoqTxqjR7vQJHUnycMZNIjl0NMJBgxVE=;
	b=H9ZuH/5GJgFqV2+YyrYc+lsBVmGLp27KbtZf9FqTTPWWDT28cecv3VkB97xeR2ZIqwJG
	 furiV/N/Y1W9CHrNwWo+49Rxg+9qn101hL7AYFjjoLjiW7Uh7c6tPTXJ1+QkS5cYz9U8I
	 S3rDk7Z+sOClQPLivap8o0ImYwVaUihkptrNNQjZQUL/pn7YFAlX5yvlWTyMX7KCr1dtx
	 cYzxVUBcE0jI8gKrrHXQa6c9vrYcyD2sOBGbtTe7VVNbWZiMhHaoTo2KC/rCZQnOmU3io
	 DcOY2nb7S2yM0DH7YXzFB0a+/69CbGzSP6wjrA+0vjXzoWNpvP4klUzw2c2CsdSXomQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9prNVYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6664606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9prNVYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA181F01567;
	Mon, 14 Dec 2026 22:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289035;
	bh=TCrzWnAyhC5HoqTxqjR7vQJHUnycMZNIjl0NMJBgxVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9prNVYqd4yEi7l8PjCsb8iKJYRdpXvoVqwgETi9loZf4jPA+MER4Tzt7MzOZIfvZ
	 GnHEkXIBJXw5Dn/PXaaByOxAKoWWYZKZkGz3k6i5tfjkoCDhjmB9J9tU6sQ6tFlWwF
	 uOQa4btDtHcEX67js3LWRvBgdfIwz6C+vIH7YGBDqycydjYiYWPCOO8A3rRVyqncpr
	 IYxHwgqRpgpy3XaRU8Tra2xYRrlU6xZJX/+JKP/gWAdbyscQM83Q/9j85kgST5GuNp
	 FxG98quu17VgoGCO4RKEMjV5QmV7+zxyPrF5J1LifKAuCAfTM3rvQ0XaIMi82dU/Uz
	 FsCDyMuD/Uymg==
Message-ID: <sashiko-outbox-269593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 2/3] bpf: Limit stack depth on JITs without
 subprog tail calls
Reply-To: sashiko-reviews@lists.linux.dev
To: langston@galois.com
Cc: bpf@vger.kernel.org
In-Reply-To: <20261214224538.483666-3-langston@galois.com>
References: <20261214224538.483666-1-langston@galois.com>
 <20261214224538.483666-3-langston@galois.com>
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
Date: Mon, 14 Dec 2026 22:57:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: selftest stack_check_size_512_with_may_goto_jit() fails
  on limited JITs
--

commit 29aa43e37ada37da707757558bff8dfb939f4f3a
Author: Langston Barrett <langston@galois.com>

bpf: Limit stack depth on JITs without subprog tail calls

This commit tightens the post-fixup stack depth check in
bpf_do_misc_fixups() so that programs exceeding MAX_BPF_STACK are
rejected not only for the interpreter, but also on JITs that do not
support subprog tail calls.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 15c48bb84cdc5..6b9ef8c1217ba 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c
> @@ -4004,7 +4004,13 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *en=
v)
>  			subprogs[cur_subprog].stack_extra =3D stack_depth_extra;
> =20
>  			stack_depth =3D subprogs[cur_subprog].stack_depth;
> -			if (stack_depth > MAX_BPF_STACK && !prog->jit_requested) {
> +			/*
> +			 * The interpreter can't run a deeper frame, and a JIT
> +			 * without subprog tail calls runs a tail call target in
> +			 * its caller's MAX_BPF_STACK frame.
> +			 */
> +			if (stack_depth > MAX_BPF_STACK &&
> +			    !bpf_allow_tail_call_in_subprogs(env)) {
>  				verbose(env, "stack size %d(extra %d) is too large\n",
>  					stack_depth, stack_depth_extra);
>  				return -EINVAL;

[Severity: Medium]
Does this break the stack_check_size_512_with_may_goto_jit() selftest in
tools/testing/selftests/bpf/progs/verifier_stack_ptr.c on JITs without
subprog tail calls?

That test uses a 512-byte stack with may_goto, bringing stack_depth to
520, and expects __success __retval(42) whenever __load_if_JITed() holds.
In test_loader.c, run_subtest() gates __load_if_JITed() only on
is_jit_enabled(), which checks /proc/sys/net/core/bpf_jit_enable without
checking subprog tailcall support.

As a result, verifier_stack_ptr fails with -EINVAL on JIT-enabled kernels
such as x86_32 and arm32 where bpf_jit_supports_subprog_tailcalls() is
false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214224538.4836=
66-1-langston@galois.com?part=3D2
