Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197292;
	b=na2wrarVcg/FI9Ao19Al+l5eCPvSJnx2R9gC2LoFthJdtvcAvqP5J9P4IZA81z9QL13m
	 z4sny5UVwjZkisKj/EmSoOg4YvEEVP29RfPwX4w8VwVjtLj/bkn20dNhP2vvK6Q5OncYr
	 O1Tdb61gqtx5/6Y6Q0EnyliFWM+2eLZEQrgrhUw3lLHUZ+JIIgKb0wgW0TRYm8ZAUagtm
	 22VTc07XrEFpl/yt9C9LTFmmKjnoluwTcUCohe5tamYrBWbLt+y0YG+xlHb+G78WelV/A
	 cicIBOsrUZlGf6gLNngJ5T9g0lDK3EBXPcil5RTbw9ooMYLB0NrCu78HOAlsGpRUJzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1fw0jJopZLbPZjjLKVveggZzI7ATVJz1FbAkaiP8IuE=;
	b=CA/m6NJjm/HD0Uv/IOY0tqyzQEyh8yuxTuSDrEZXo4e61iEgB2riup2xvPWHoY5sIvOi
	 s9qtBR7KvLgTfVY9rJMRc5coXB7O26s6TfJ+gn0TjKQ71dT4ozcNnZ1uaoQu9OvylAXPN
	 iZa8fbxL7SsPjq+RdNiAthLci9y+Azb4N7m1vMfrO76+ic2Hew9taMHbjkyR4X9RzH5XE
	 +WHv2MWXVd/VfXtYY+3muVjK/ZSbSRihlFRC3DRmGB6DUHOr17g17isQR1E2qsknORCqq
	 2TsVOOtv2dNYHYd3syEuk0YxyRqkXfDaPyReCTquvGZ1/gh+iC1dxSlLD0LT6w+aDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuPZ65ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F130606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuPZ65ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DE71F00936;
	Sun, 13 Dec 2026 21:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197292;
	bh=1fw0jJopZLbPZjjLKVveggZzI7ATVJz1FbAkaiP8IuE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IuPZ65ke7Sq5NwfsdpGVq/TjLj/kTUkUqCNIAbATholZ3eclYBhUQgjmJ8H/ZEpG3
	 Tr21azB/nzj7iVwU8V1vJx9NPzn0iaZLSig1xpgAcfevDmpgORq51uSaCnBzfwKy6n
	 FXwzrJWV+SP9lL3n6RE2/8Druh0FshG5nuhs3rlPlKI9R645OvwpPNQJUn825KO5dz
	 m8TqEzxgM/MRXUaA/iVemOMuzjzzXW1+7elvOCTqiURoENjPMbRavDWodaXl0ovvFL
	 qu+7MsKI6APKrtKqkaM37Hy89rBlSUY7fWU9qbuDMGegHXxTYPlh5qA5Xx9GVqLw0d
	 vRs+KizRB/Bsg==
Message-ID: <sashiko-outbox-267287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 06/12] net: run the legacy XDP program after
 multi links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261213211334.3483437-7-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
 <20261213211334.3483437-7-razor@blackwall.org>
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
Date: Sun, 13 Dec 2026 21:28:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: premature XDP dispatcher eviction of legacy prog in
  xdp_mprog_install()
- [Medium] net: XDP dispatcher eviction and slot starvation in
  xdp_mprog_reinstall()
--

commit e0b7ff71d96b3da746e758515e1376e3ebe4156c
Author: Nikolay Aleksandrov <razor@blackwall.org>

net: run the legacy XDP program after multi links

This commit allows a legacy XDP program attached via netlink or a BPF_XDP
link to coexist with XDP multi links in the same mode by running the legacy
program from an RCU tail pointer after the chain members, and reinstalling
it directly when the last multi link detaches.

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> index e29683196dce7..99dc494b5e267 100644
> --- a/net/core/xdp_mprog.c
> +++ b/net/core/xdp_mprog.c

[ ... ]

> @@ -115,10 +128,12 @@ static int xdp_mprog_install(struct net_device *dev=
, enum bpf_xdp_mode mode,
> =20
>  	chain->wrapper->aux->xdp_has_frags =3D mode =3D=3D XDP_MODE_DRV &&
>  					    prog->aux->xdp_has_frags;
> +	RCU_INIT_POINTER(chain->legacy, legacy);
>  	err =3D dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
>  			    flags, chain->wrapper);
>  	if (err)
>  		return err;
> +	bpf_prog_change_xdp(NULL, legacy);
>  	dev->xdp_state[mode].mprog =3D chain;
>  	return 0;
>  }

[Severity: Medium]
Does calling bpf_prog_change_xdp(NULL, legacy) after dev_xdp_setup()
prematurely evict legacy from bpf_dispatcher_xdp?

Inside dev_xdp_setup() -> dev_xdp_install(), old resolves to legacy, so
bpf_prog_change_xdp(legacy, chain->wrapper) removes legacy from the
dispatcher before adding the wrapper anchor.  That triggers an extra
dispatcher rebuild (text-poke IPI and synchronize_rcu()) while live RX
traffic falls back to indirect calls for legacy, and if the dispatcher is
at BPF_DISPATCHER_MAX the anchor steals legacy's slot and permanently
evicts it.

Calling bpf_prog_change_xdp(NULL, legacy) before dev_xdp_setup() and
rolling it back on error would keep legacy's dispatcher entry pinned across
the swap.

[ ... ]

> @@ -256,11 +278,30 @@ int xdp_mprog_attach_link(struct net_device *dev, s=
truct bpf_xdp_link *link,
>  	return err;
>  }
> =20
> +static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode=
 mode,
> +			       struct xdp_mprog *chain, struct bpf_prog *prog,
> +			       struct netlink_ext_ack *extack)
> +{
> +	u32 flags =3D mode =3D=3D XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
> +					   XDP_FLAGS_DRV_MODE;
> +	int err;
> +
> +	err =3D dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack, fla=
gs,
> +			    prog);
> +	if (err)
> +		return err;
> +	bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL);
> +	xdp_mprog_free(dev, mode, chain);
> +	return 0;
> +}

[Severity: Medium]
Can calling bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL)
after dev_xdp_setup() evict the newly reinstalled legacy program from
bpf_dispatcher_xdp?

When xdp_mprog_detach_link() detaches the last multi link
(prog =3D=3D chain->legacy) and legacy previously had no dispatcher slot,
dev_xdp_setup() inserts legacy with users =3D=3D 1 into a freed slot and the
following bpf_prog_change_xdp() immediately drops users to 0 and removes
it.  The standalone legacy program is left demoted to indirect calls
despite an available slot, after two dispatcher rebuilds.

When xdp_mprog_set_legacy() replaces an old legacy program on an empty
chain, keeping the old tail in the dispatcher until after dev_xdp_setup()
also causes two dispatcher rebuilds and can starve the new program of a
slot at BPF_DISPATCHER_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213211334.3483=
437-1-razor@blackwall.org?part=3D6
