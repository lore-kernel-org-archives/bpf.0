Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921787;
	b=WW7CJQKj4kOHrH4yA239pm1qeIGw/W4pGiIMfeaD/EOVAK0LdPyEUFRlgq2T7sRlFFki
	 8F8srB4azpe9FdTD9GUZVnkutVQ8fcZUp4gyUJzb8V2scw3FjAWhLmOpd+yVsuKFg6Hix
	 2C4nyht6QbQJ38M+AM9AicQrf2md/MQ3q79JnlwT1EU4oRDP7+NiMuroa1JI7wZV3Pdje
	 n6y7yAC4YozCg11tus5T17DblI+BXG9sniSLZeJS4qJy03qUoagUhJoPvqR8gImK2rtjl
	 WYYgZoZmyDsMvDJ7KPgGZid4WNtbZewFv+weDReuAuXs1zZn6cOMDMF2nBvpuh+Nlmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uh5MIHVGUNIoqa79xg5SuUpfQjvFlplgtRzDM1OIOcc=;
	b=DA0p9wX+A7/UMquXNa+JleShYRev7oJbUU0RncEp9Gnl6H6lPBn5DHIXKRrLMZHikLgn
	 VM1cPG+QcjiknucMRwFOMxwxSKNj7mSIwlOaNQ2RYc2VfkTG+2I9B+++urULgfqL3I1u4
	 +vLbW8N29fxsAQyw/vqwO6ZV7zSqe/70gTvFOL3JKBIo+WKeHZEn7DeKtwySya81rL9zr
	 cY4f0Skn6XpMCudKQwDsHlSidK6pW/ABKeRwVbgJmrC7fvp9if3Ea1OMnW56az8Kz2U4f
	 dzO2PL72Cdd3lCxEAL1L0lrgUeYPxShlRYes8dNRGxzfzFqrqfwZqgbAvGN+dWjiEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AonnaEzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6D6606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 06:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AonnaEzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45311F000D9;
	Tue, 22 Dec 2026 06:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921786;
	bh=uh5MIHVGUNIoqa79xg5SuUpfQjvFlplgtRzDM1OIOcc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AonnaEzYE7lUxXajHB9f94pJpxT4TuOv+zEBnSHgLyCPRdqW3jS3LOUrcvnNbVaMU
	 FzsiAzOlpw5FC8feNy99G78IMgS9C2WAWrbl1SVn4hD88Lr+M6UKE+nLGS2RTwdU/r
	 W8xrfrR/ReIj/d8dh5NuFQfpdi5tqI5FkgAWzMo+fcUfGlh2IUqZ12Daj7TL5nvJOW
	 ePGAYo1qsxVV2zc9ZPTr0XKH8swNDEg+aaRC/ei+yVmSNRktBk77Mq2jq21jjT2CRy
	 nTAf18+iARBij6i6Z5wNcqYz61P5oXgni9RKSDZ0iItStISjGfu0/EaVVTWq7K05Yp
	 L1phgNtzYL5ig==
Message-ID: <sashiko-outbox-283872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: check token permissions for attachment
 commands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, bpf@vger.kernel.org
In-Reply-To: <20261222062951.1681609-1-shawnq1@163.com>
References: <20261222062951.1681609-1-shawnq1@163.com>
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
Date: Tue, 22 Dec 2026 06:43:06 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] bpf: enforcing delegate_cmds on attach breaks UAPI and
  libbpf probes
- [High] bpf: unconditional token denial blocks privileged init_user_ns
  callers
- [Medium] bpf: struct_ops links bypass new token command checks in
  link_create/update
- [Medium] bpf: link_update() ignores link->prog->aux->token, allowing
  update bypass
- [Low] bpf: Fixes trailer cites wrong commit 6fe01d3cbb92 instead of
  caf8f28e036c
--

commit 4fb48964b0cbaf694b0e51631bb00fc1e2becc1d
Author: Shawn Shao <shawnq1@163.com>

> bpf: check token permissions for attachment commands
>
> bpf: check token permissions for attachment commands
>
> BPF tokens use delegate_cmds to limit the commands available to token-bac=
ked
> programs. The command mask is checked when loading a program, but not for
> attachment operations. A program loaded through a token can therefore be
> attached or updated with commands that the token did not delegate.
>
> Check the token command mask for raw tracepoint opens, program attachment,
> link creation, and link updates. Add selftests for the denied commands.
>
> Fixes: 6fe01d3cbb92 ("bpf: Add BPF token delegation mount options to BPF =
FS")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

6fe01d3cbb92 ("bpf: Add BPF token delegation mount options to BPF FS") only
added the bpffs mount options and predates prog->aux->token.  If a Fixes tag
is appropriate here, caf8f28e036c ("bpf: Add BPF token support to
BPF_PROG_LOAD command") introduced prog->aux->token and attach-time checks.

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index 91d078bb13d2d..ebb4bb81a5aca 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -4462,6 +4462,11 @@ static int bpf_raw_tracepoint_open(const union bpf=
_attr *attr)
>  	prog =3D bpf_prog_get(attr->raw_tracepoint.prog_fd);
>  	if (IS_ERR(prog))
>  		return PTR_ERR(prog);
> +	if (prog->aux->token &&
> +	    !bpf_token_allow_cmd(prog->aux->token, BPF_RAW_TRACEPOINT_OPEN)) {
> +		bpf_prog_put(prog);
> +		return -EPERM;
> +	}
> =20
>  	tp_name =3D u64_to_user_ptr(attr->raw_tracepoint.name);
>  	cookie =3D attr->raw_tracepoint.cookie;

[Severity: Critical]
Won't enforcing delegate_cmds in bpf_raw_tracepoint_open(), bpf_prog_attach=
(),
link_create(), and link_update() break existing userspace and libbpf feature
probes?

Up to now, bpf_token_allow_cmd() only governed commands taking BPF_F_TOKEN_=
FD
in union bpf_attr (BPF_MAP_CREATE, BPF_PROG_LOAD, BPF_BTF_LOAD, and
BPF_BTF_GET_FD_BY_ID).  Existing bpffs mounts that only delegate those
commands will now fail attach and update calls with -EPERM.

This also regresses probe_perf_link() in tools/lib/bpf/features.c, which
loads a program with a token and calls bpf_link_create(prog_fd, -1, ...)
expecting -EBADF.  Returning -EPERM before fd validation causes libbpf to
misreport FEAT_PERF_LINK (and similarly FEAT_UPROBE_MULTI_LINK) as absent.

> @@ -4682,6 +4687,11 @@ static int bpf_prog_attach(const union bpf_attr *a=
ttr)
>  	prog =3D bpf_prog_get_type(attr->attach_bpf_fd, ptype);
>  	if (IS_ERR(prog))
>  		return PTR_ERR(prog);
> +	if (prog->aux->token &&
> +	    !bpf_token_allow_cmd(prog->aux->token, BPF_PROG_ATTACH)) {
> +		ret =3D -EPERM;
> +		goto out;
> +	}
> =20
>  	if (bpf_prog_attach_check_attach_type(prog, attr->attach_type)) {
>  		bpf_prog_put(prog);

[Severity: High]
Should a denied token check block privileged callers in init_user_ns?

In bpf_prog_load(), map_create(), bpf_btf_load(), and bpf_btf_get_fd_by_id(=
),
a BPF token is strictly additive: when bpf_token_allow_cmd() returns false,
the token is ignored and the kernel falls back to system-wide capability
checks.

Here and in the other three attachment commands, returning -EPERM directly
turns prog->aux->token into a permanent deny-list on the program.  Even root
in init_user_ns can no longer attach or update a program fd originally load=
ed
with a least-privilege token (for example, delegate_cmds=3Dprog_load).

> @@ -5895,6 +5905,11 @@ static int link_create(union bpf_attr *attr, bpfpt=
r_t uattr)
>  	prog =3D bpf_prog_get(attr->link_create.prog_fd);
>  	if (IS_ERR(prog))
>  		return PTR_ERR(prog);
> +	if (prog->aux->token &&
> +	    !bpf_token_allow_cmd(prog->aux->token, BPF_LINK_CREATE)) {
> +		ret =3D -EPERM;
> +		goto out;
> +	}
> =20
>  	ret =3D bpf_prog_attach_check_attach_type(prog,
>  						attr->link_create.attach_type);

[Severity: Medium]
Can BPF_STRUCT_OPS links bypass the new BPF_LINK_CREATE and BPF_LINK_UPDATE
checks?

Above this hunk, link_create() returns early to bpf_struct_ops_link_create(=
),
and link_update() dispatches map-backed links to link_update_map() before
checking the token.  Neither path calls bpf_token_allow_cmd(), so struct_ops
links can still be created and updated when those commands are not delegate=
d.

> @@ -6046,6 +6061,11 @@ static int link_update(union bpf_attr *attr)
>  		ret =3D PTR_ERR(new_prog);
>  		goto out_put_link;
>  	}
> +	if (new_prog->aux->token &&
> +	    !bpf_token_allow_cmd(new_prog->aux->token, BPF_LINK_UPDATE)) {
> +		ret =3D -EPERM;
> +		goto out_put_progs;
> +	}
> =20
>  	if (flags & BPF_F_REPLACE) {
>  		old_prog =3D bpf_prog_get(attr->link_update.old_prog_fd);

[Severity: Medium]
Does link_update() miss checking link->prog->aux->token?

When unprivileged_bpf_disabled is 0, an unprivileged caller can load a
tokenless BPF_PROG_TYPE_CGROUP_SKB program and pass it to BPF_LINK_UPDATE on
a cgroup link whose token withheld BPF_LINK_UPDATE.

Because only new_prog->aux->token is checked and __cgroup_bpf_replace() does
not re-check capabilities or tokens, the replacement succeeds.  The same
bypass applies if new_prog was loaded under a different token that allows
BPF_LINK_UPDATE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222062951.1681=
609-1-shawnq1@163.com?part=3D1
