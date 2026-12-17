Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517393;
	b=tKrHWBJABcNuKem5OmXB+RYeTGtUPd1ff+s+ktvufoxBPSLlX85Dvf0dhE3y1PdCTfAu
	 wtWk5K0Nk2zmqOEeuTf84v5vKI71yu66UTyK4VaImw5OiostoxoSYJgaX55Im4OEV/If5
	 3zyFYmGQtYn3ZkQxyWVw+rfLf225fkuJdsZH10u3tymZhznNoA8leVzOxKoYe+I5rELya
	 1zYCOqcyioxGPvvVGneyneh9PJ1Qx5vXkkDuyY6eXXzNHU32EZRbnb25J7pJEQLtMPUSk
	 qOEZ4VRyuwJ8mrzvGTyk14eaoxb+ndQW7rHB2Tk0pPF6/4OuxIxBfldt4v0TdgHTLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GIHn4KSj8oDqov9brYeKuSCFhqwQKEctMTp0ETLlRmk=;
	b=erud6R3rBoNp0MBp4/TXIvrV+H6feX2yIKEGZx/EIVcrKwXQBqaFsUBiA8Jl3jX82c67
	 J0GTzRb01P3LUUyaH0+RqNs5XMqP2NyAFTYcxFDQ825o+wnVy1yjxY01r0iTiPvMam//K
	 H0KfTh5MhWu/frVJ1Lk+sXsxwdUEKi0/JR/aVC8yYfb0WU89KZxbF7yS2VspVy+sCTdDZ
	 i+FKzMim0eO2MJMPg5PxS9NAIAHZ9VQyKQpMblCKCN5+gwrwwTxmXLdns13hvA75n52yn
	 ui/ZcnSCePSFRct1FuHaWBG8rfXcNZ2r/OZjfQIhIZJ/9bhzZg4U6rd2H/qDrDTLqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIiKx67Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128EC606A33A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIiKx67Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D155F1F01564;
	Thu, 17 Dec 2026 14:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517392;
	bh=GIHn4KSj8oDqov9brYeKuSCFhqwQKEctMTp0ETLlRmk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KIiKx67Qlu9Kkq6+Yh3yuj0pOr0utYv/O8So6nf31BNO7zbx/U8x2bEiaMYie56H4
	 zPGMslo7T+HGdZZMVNk5a+IbKBhap9CSTo3wvBYMPtwUFcSrMXmbWTn5Jd4hXWTtVq
	 1PErkblgqHPE8ur/MT1HKvJyXi1bqInWE+2pNea5N4rzjGgpkq7giBVlcrGbsaNuFr
	 3L8NqaBGAr/Eb7dlUnt2yQZ/98nxgRGZepuxKbaeKKv0Rn/UXnR9AkR62t//U44PCg
	 DJx0g+g2SCNqMho+XHqh8en9QI6tNcIZo4VQ9Hj1Dp5ypI1NvrL1F1vA8rOGYH/K17
	 b9IwvH5deOOBA==
Message-ID: <sashiko-outbox-275481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261217134102.1002987-6-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-6-razor@blackwall.org>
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
Date: Thu, 17 Dec 2026 14:23:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: bpf_xdp_link_update() rejects compatible
  expected_attach_type updates
- [Medium] bpf: BPF_XDP_INGRESS bypasses BPF token delegate_attachs
  check
- [Medium] net: shared xdp_mprog_anchor dispatcher starvation and
  premature eviction
--

commit f24b118b4125eaa0c57d3b284eef498778be3987
Author: Nikolay Aleksandrov <razor@blackwall.org>

net: support XDP multi links

This commit adds support for attaching multiple XDP programs per mode to a
netdevice via BPF_XDP_INGRESS links backed by bpf_mprog and a wrapper progr=
am
that runs the chain through the XDP dispatcher.

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index d6ba137eccb48..250e7a9cf6020 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -4772,6 +4772,7 @@ attach_type_to_prog_type(enum bpf_attach_type attac=
h_type)
>  	case BPF_SK_LOOKUP:
>  		return BPF_PROG_TYPE_SK_LOOKUP;
>  	case BPF_XDP:
> +	case BPF_XDP_INGRESS:
>  		return BPF_PROG_TYPE_XDP;
>  	case BPF_LSM_CGROUP:
>  		return BPF_PROG_TYPE_LSM;

[Severity: Medium]
Can a BPF token with delegate_attachs restricted to BPF_XDP bypass the
delegation policy and attach a BPF_XDP_INGRESS link?

bpf_prog_alloc_attr() checks bpf_token_allow_prog_type() only against
expected_attach_type at load time, so a user can load a BPF_PROG_TYPE_XDP
program with expected_attach_type set to BPF_XDP.

At BPF_LINK_CREATE with attach_type BPF_XDP_INGRESS,
bpf_prog_attach_check_attach_type() hits its default branch and accepts the
program without checking bpf_token_allow_prog_type() against attach_type.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 1c19fe78b0ff6..62f58b4f36c89 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10986,8 +10998,11 @@ static int bpf_xdp_link_update(struct bpf_link *=
link, struct bpf_prog *new_prog,
> =20
>  	netdev_lock_ops(xdp_link->dev);
>  	mode =3D dev_xdp_mode(xdp_link->dev, xdp_link->flags);
> -	err =3D dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
> -				     xdp_link->flags, new_prog);
> +	if (bpf_xdp_link_is_multi(link))
> +		err =3D xdp_mprog_update_link(xdp_link->dev, xdp_link, new_prog);
> +	else
> +		err =3D dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
> +					     xdp_link->flags, new_prog);
>  	if (!err)
>  		old_prog =3D xchg(&link->prog, new_prog);
>  	netdev_unlock_ops(xdp_link->dev);

[Severity: Medium]
Should bpf_xdp_link_update() allow updating between compatible
expected_attach_type values on a BPF_XDP_INGRESS link?

Just above this hunk, bpf_xdp_link_update() rejects the update with -EINVAL
whenever old_prog->expected_attach_type !=3D new_prog->expected_attach_type.
At attach time, however, BPF_XDP_INGRESS links accept BPF_PROG_TYPE_XDP
programs loaded with 0, BPF_XDP, or BPF_XDP_INGRESS.

Because dev_xdp_install() already rejects BPF_XDP_DEVMAP and BPF_XDP_CPUMAP,
this extra check spuriously breaks BPF_LINK_UPDATE when replacing a program
loaded with BPF_XDP (or 0) with one loaded with BPF_XDP_INGRESS, or vice
versa.

[ ... ]

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> new file mode 100644
> index 0000000000000..8eb7c52cfa5d3
> --- /dev/null
> +++ b/net/core/xdp_mprog.c
> @@ -0,0 +1,317 @@

[ ... ]

> +struct bpf_prog *xdp_mprog_dispatcher_prog(struct bpf_prog *prog)
> +{
> +	if (prog && prog->bpf_func =3D=3D xdp_mprog_run)
> +		return &xdp_mprog_anchor;
> +	return prog;
> +}

[ ... ]

> +	xdp_mprog_commit(chain, entry, entry_new);
> +	bpf_prog_change_xdp(NULL, prog);
> +	if (new_chain) {
> +		err =3D xdp_mprog_install(dev, mode, chain, prog, extack);
> +		if (err)
> +			goto out_free;
> +	}

[Severity: Medium]
Can the shared xdp_mprog_anchor entry be starved or prematurely evicted from
bpf_dispatcher_xdp when the 48 dispatcher slots are full?

In xdp_mprog_attach_link(), bpf_prog_change_xdp(NULL, prog) registers the
first member before xdp_mprog_install() registers chain->wrapper.  If 47
slots are already in use, that single member takes slot 48 and
bpf_dispatcher_add_prog() silently drops &xdp_mprog_anchor.

Because every wrapper aliases to &xdp_mprog_anchor without tracking whether
it was counted in entry->users, a chain that missed registration while the
table was full will later decrement another chain's user count on detach,
dropping users to 0 and evicting &xdp_mprog_anchor.

All remaining active multi-link chains across the host then fall back to
indirect calls on every RX packet until another new chain is attached.
Installing the wrapper before registering the member and tracking anchor
users in xdp_mprog would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217134102.1002=
987-1-razor@blackwall.org?part=3D5
