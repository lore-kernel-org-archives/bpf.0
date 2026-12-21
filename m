Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882716;
	b=bnsNYhr/6zbdx2pW03ZlMeGut5wtyG1qgJvQyfilB9CtzfN7FkwxYVvhbtjQ0jsHNOXa
	 g4MCHUuKuHJ9CbDjkK5wmjAGr1iep3ZKyBVgb2HGNJoBbvP5WEXACFMvFuqb2PxEfwSGY
	 Tawsaczi4wfIjvNjh3dDwvdjvlanD6yNYvByoKFkfWoyPzZHCqcP+nhH4PfFoJQBMtdD4
	 cmYGyv7HoUsEywsBdOOIAWjV4gc2Rro5T/0WCb1WUbnlw40iV2En6AFaotOuaGwEoeRRN
	 QU19dKHWWYT1Rcxlh0ItAfk964IiUiPyvSW/pA/cTNdKg1+1lwhDP0gP3uBlrPUxvdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xNmqbhSl5oqPznRJogzGKDpo4CIm/vRVsl8YXVJCYDc=;
	b=L+jOgLzG3q6v9nMuEEn7MWSBk8kL5UGxQqSdZB3qnTVJHLrZLkqFVQ1wWmTbXRVHMj6B
	 akfZnfKU7ICnAsbdOxv7xC+oh6peIZugCxpN03OG9IL9RfStt1y76UodkgVAa92vSwj8x
	 HU9Qoyg0DSTCICleUUa8R3VjSBAJywK0N2nwoLsrZMvzxxs5zPvrhhLHkiBDyF/BfishL
	 hLIHR5Y/YplY1Mpkc0XCtPtudvqPqhc4G2gurqYinEMs6X2gq3FbWgUXSz5XxPpZ2ZdhL
	 ypKiRYOyvcjMG5Km052xJu3Pb92mFk5Bq/+k9/ylop6fpAV843BnkFWAbrSlb17usbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0EIN8Lr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F832606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 19:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0EIN8Lr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DEE1F000D9;
	Mon, 21 Dec 2026 19:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882716;
	bh=xNmqbhSl5oqPznRJogzGKDpo4CIm/vRVsl8YXVJCYDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0EIN8LrsFM2Qk8j5fEMzjUknSap4RBW5G4ov9L/RrZhwLaPU0Zml6xUuUlVDZ1Oq
	 DBnklkDSjHwwBTWo5sJ9WvY3THAoqNgb7NLYH7vXxdjLCjPfSWW+eKHc8+QXHEFlx+
	 Sn/OJaQj1uOXNOpOK1XCtrgGF4asrcnIKPmm48528N30IHeRzb9tP4S90ElwgEhmEl
	 ykU5mscBM7UMbUAKeruH+eyafJTBP9AefJ5YiuRKIk5HXPMtsRxbJqkh6hQmN9hHWx
	 Y+nGTHl39Nt9+BGgxQjJAu3yimBW+/3flx8ZGQHfvuAPjegAbtygx6XmZYjFJFS2I+
	 KOkDqDyC3ODHQ==
Message-ID: <sashiko-outbox-283048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, sockmap: Restrict iter-context
 sockmap updates to iter/sockmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1027-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1027-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:51:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: missing backport prerequisites allow bypassing
  may_update_sockmap()
- [Medium] bpf: omitted companion selftest update breaks bpf_iter/unix
  selftest
--

commit e9c02625a93942d0e52b746df52f165cedd0cec9
Author: Michal Luczaj <mhal@rbox.co>

bpf, sockmap: Restrict iter-context sockmap updates to iter/sockmap

This backport restricts sockmap and sockhash updates and deletes from
BPF_TRACE_ITER tracing programs to iter/sockmap targets only.

Link: https://patch.msgid.link/20261107-sockmap-update-limit-iter-v3-2-7c0b=
ad1ad036@rbox.co

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 5f874979b8d75..8aaea7f236ac9 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -8969,6 +8969,7 @@ static bool may_update_sockmap(struct bpf_verifier_=
env *env, int func_id)
>  {
>  	enum bpf_attach_type eatype =3D env->prog->expected_attach_type;
>  	enum bpf_prog_type type =3D resolve_prog_type(env->prog);
> +	const char *afname =3D env->prog->aux->attach_func_name;
> =20
>  	if (func_id !=3D BPF_FUNC_map_update_elem &&
>  	    func_id !=3D BPF_FUNC_map_delete_elem)
> @@ -8979,7 +8980,8 @@ static bool may_update_sockmap(struct bpf_verifier_=
env *env, int func_id)
>  	 */
>  	switch (type) {
>  	case BPF_PROG_TYPE_TRACING:
> -		if (eatype =3D=3D BPF_TRACE_ITER)
> +		if (eatype =3D=3D BPF_TRACE_ITER &&
> +		    !strcmp(afname + strlen(BPF_ITER_FUNC_PREFIX), "sockmap"))
>  			return true;
>  		break;
>  	case BPF_PROG_TYPE_SOCK_OPS:

[Severity: High]
Can a BPF_PROG_TYPE_EXT program bypass this check because the prerequisite
commits rejecting target-program iterators are missing from this tree?

In this tree, bpf_iter_prog_supported() accepts prog->aux->dst_prog and
bpf_check_attach_target() lets BPF_PROG_TYPE_EXT extend BPF_TRACE_ITER.
Targeting a bpf_iter_sockmap subprog in iter/task_file or iter/unix makes
check_attach_btf_id() inherit BPF_TRACE_ITER and BPF_PROG_TYPE_TRACING.

That lets the extension pass may_update_sockmap() and mutate sockmaps or
sockhashes without safe socket locking, while also clobbering the sockmap
iterator target's cached btf_id via cache_btf_id().

Upstream commits 7cc639dc45c5 ("bpf: Don't take an extension for an
iterator program") and b83bacf2161d ("bpf: Don't take a program with a
target program for an iterator") need to be backported ahead of this
patch.

[Severity: Medium]
Does this break the in-tree bpf_iter/unix selftest?

dump_unix() in tools/testing/selftests/bpf/progs/bpf_iter_unix.c calls
bpf_map_update_elem() on a sockmap from an iter/unix program, and
test_unix() in tools/testing/selftests/bpf/prog_tests/bpf_iter.c asserts
that it loads.

Upstream companion commit 271e7fdce958 ("selftests/bpf: Remove sockmap
update from bpf_iter_unix") needs to be backported alongside this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1027-sashal@kernel.org?part=3D1
