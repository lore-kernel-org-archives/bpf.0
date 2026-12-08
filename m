Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740146;
	b=iWGFAXQp3lZQyFTZ652UISldHIyj+hHwEsEvhnBdp7iiet/cBHhbfgdGzuWy/5N9IZHt
	 EaoHB3oU8bGkepM1oNM1yV1zBDR2PeBqVjKF+uGleNH2uG/+DB9PCODLLo60CXOqiFi/r
	 Fi9Yw7dnLwPwKAayT5EPz/rpqp30cZUn1uNb7cyMbU6yec3VKXLU1DQeXxrPAERBBL0Ob
	 ijckNumuXcOVcyRPF2UciRj8W9bpZorPB1mcOfPHZhhHQPNrM8pp4kFEvfoOnwrc2snLU
	 EvIclUYj1WvCYIFi4FKlGivTgVGsopSQchuaeTluKGKZySXUEcWBj8HMU3juhIIWbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740146;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=cESyg4f/Fzo7oc5nqksJsftXDTE6iZA87LuLLu1X6G0=;
	b=VSQWVwiBRGCVvu7Yt5zLbJQ1i93LhLPWzqReJdbvNpjke1QaG+ctNbadrUuxJJhrjVLd
	 V2vL9pmQoYSO8WIOOSRWKRcqx5QWN/tCkpqLvdq84b9LvZcMDLOE8DSY6x3mDzYTyBtDK
	 jGLZyP0KjzXDD9yyE3DE93yLZUfLP7X9l8d5MYayrzX2OjYKT8zXQDNnkicQhe4PAnV4O
	 Kp6cu5MuClaNByvT3Zk7kG5cZAi69Kqa9ySEmOMFQXc8j/7mPs/Un2nIAAqiHe2VO9q1J
	 Bqt/tvlOL55INGjrcEzqTBBFP1m17XWUsF/hpxnc29XYxrjDICHCF6XS5DUjiO41cSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAjIsXbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D24606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAjIsXbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F921F0092B;
	Tue,  8 Dec 2026 14:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740146;
	bh=cESyg4f/Fzo7oc5nqksJsftXDTE6iZA87LuLLu1X6G0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=fAjIsXboK042glxGLW5xrGWzYvrMLV6pxAIr0PXqQLQ86VjmjdG1cpl3Sb8cFlEcd
	 6/WMmFxNljJvpINqLoPxK7e5Vs9qUnYyv/9+BLd7qcM75p4SxxleD2B8mLpmItG4/T
	 pAe7QJIbDqPPgq35S2AMBheGLjPAPyCSD2hhHmSvfdtvMGJmQ6Vizc0trgepo6VCYA
	 JZq4ZYUWG8vybbif8APF2W7uhYPAuZrbwwkdpxUis3GvFFEhpLv+f66qxLja7ozG17
	 aDcL9vuVej+QKE/BxIEpdRtZsQWgvZ0oqwvVzcqMGV/ou9g9yKIlee6R2mjC+B65ki
	 d5mnsR7e3TVhg==
Content-Type: multipart/mixed; boundary="===============7441209645917554419=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <00295a2ce5284d4a2981c4b19966bd10f85a1936b4193aecd61dc30f62e71c0f@mail.kernel.org>
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
Subject: Re: [PATCH bpf-next v6 3/6] libbpf: Call bpf_object_prepare_token() when setting attach target
From: bot+bpf-ci@kernel.org
To: toke@toke.dk,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com
Cc: bpf@vger.kernel.org,toke@toke.dk,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 14:29:05 +0000 (UTC)

--===============7441209645917554419==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Call bpf_object_prepare_token() when setting attach target

TL;DR: This patch likely breaks the selftest
token/obj_priv_freplace_prog_fail, since set_attach_target() now succeeds with
a token. The fix comes later in the series. Should it be folded in or
reordered?

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -16092,6 +16097,10 @@ int bpf_program__set_attach_target(struct bpf_program *prog,
>  		return 0;
>  	}
>  
> +	err = bpf_object_prepare_token(prog->obj);
> +	if (err)
> +		return err;
> +
>  	if (attach_prog_fd) {
>  		btf_id = libbpf_find_prog_btf_id(attach_func_name,
>  						 attach_prog_fd, prog->obj->token_fd);

With this change the token is created while the object is still in
OBJ_OPEN.  The selftest token/obj_priv_freplace_prog_fail opens the freplace
object with opts.bpf_token_path set to the delegated bpffs and then expects
set_attach_target() to fail:

    err = bpf_program__set_attach_target(fr_skel->progs.new_xdp_prog2,
                                         tgt_fd, "xdp_prog1");
    if (ASSERT_ERR(err, "attach fails"))
            err = 0;
    else
            err = -EINVAL;

Now that bpf_object_prepare_token() creates the token here,
libbpf_find_prog_btf_id() passes it to btf_load_from_kernel(), which sets
BPF_F_TOKEN_FD for BPF_BTF_GET_FD_BY_ID.  That command is delegated, so
the call succeeds (as it does in obj_priv_freplace_prog after prepare),
set_attach_target() returns 0, and ASSERT_ERR fails.

The test is fixed later in the series by commit 6ec3962d0fc0 ("selftests/bpf:
Explicitly disable token in token/obj_priv_freplace_prog_fail test"), which
sets opts.bpf_token_path = "" for the failing variant.

Should that test change be folded into this commit, or ordered before it, so
that test_progs -t token passes at every commit in the series?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48078041034
--===============7441209645917554419==--
