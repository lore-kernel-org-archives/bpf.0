Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583453;
	b=Q9nD/EBy2MoaLKYx3NuBB3jDxT3JySwwZgWPF7tVEdJ18zHlledH1UIOZ/IxNHExVqpp
	 h7bH9rnnE+KMueeGFE8mKzGxAm6/857OAHnDtcOwgNlVK6eqbeKAUMxssyPwZ5vCSmIFo
	 0YFWDjhIzA5UVU1qn6/T7C2xJXKLr7bhOfezwbiuTKqdSCVROOtEr3igxSMi1sOpW3coo
	 silAJInit0jvsb2IQo3C6DXGmLGBNe9XF5pE+wqu8/s6AOeYE/MgLPMrtzHas4BlcdhBY
	 MuP8ygum+K+SzrjfYS4TcX/L9hpfLhBnQtIpXuxF2k5O8MUePfVPWJ9KOTDczqDrStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pHHpeiXN9hc4zUsJa8ciKsDRc7WZMDWvOWF7EWxAeow=;
	b=qPReRiRViMYKkImtClmPrIhlhxxn2QyTx3oFfl1wkHKnqQUIQfQwCwpuCpYanmlh25Fh
	 IKEiZEhrs5O6hOgGIAHTvvfvcDRfIkcMxzFFJSIvmP106oT2FPaXVgM+58yM1RT+clRK6
	 ctUvxUo85J8rj45ywCCd6hOYg70wgXmmivwdbPZ+fsFVNpkSZdsQ1OK14b3IbBfVea9E4
	 ooXwPEv/GSe0zo6rSFdMm2359F39RGGUWPM9AjSzdTpemd2rXbCqzeBLLJOdXzoncGTEt
	 J07V0T6UHvKxE7w8g9cz2hLBE9axLDLTxztYCQRrYmP9js2xYSysnnpITDjy0gT6XVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hr/ZuFjs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3453606A335;
	Tue, 29 Dec 2026 22:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hr/ZuFjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78151F000DB;
	Tue, 29 Dec 2026 22:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583453;
	bh=pHHpeiXN9hc4zUsJa8ciKsDRc7WZMDWvOWF7EWxAeow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Hr/ZuFjsRD5qnxLxPDCf+HNtlm5l12PMj2A8r5CmYb3MykjkHZLzSG1bETxCwovOU
	 jYrq3pWHvTAY4wmp3TCftPalXn4D7VAl+qNRWQU1NTi1o0phKA1lS/hEoGQEQlrBGQ
	 25ae4XSCkeCEEUd+Pfmj6XzD2XJyBJE1zYdkEZ2sBraSd5di+XMxPeYZ7iNSsiPCZw
	 gZVZsj8MFWmxxVd0qYkUGqPnc9jxnHzoktS0uh9Rd8QiI2qz9u5z5uyJnwtycjzdXs
	 IFeuqgDhJDxFs5nXU1RGy8odyuJqvTUsZF1IN7LKyBpCMLEMwQDxlOVtBT8+RSIi8B
	 rx3B8I0krvMow==
Date: Tue, 29 Dec 2026 14:30:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, daniel@iogearbox.net,
 razor@blackwall.org, idosch@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 bpf@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 xmei5@asu.edu, stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
Message-ID: <20261229143052.0b8fee2e@kernel.org>
In-Reply-To: <CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
References: <20261227092827.19088-2-bestswngs@gmail.com>
	<179855814569.2435140.6550107355122681933@kernel.org>
	<CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 01:18:19 +0800 Weiming Shi wrote:
> > - [Low] The commit message says an unbounded tailroom "forces up to 64
> >   KiB of tailroom reservation on every locally generated skb".
> > - [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
> >   IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not=
=E2=80=A6
> > =20
>=20
> Daniel, Nikolay, and Ido, would you prefer the rt-link.yaml
> "checks: max:" update in a separate net-next patch, since this targets
> net with Cc: stable?

No need to update rt-link.yaml for this
We don't auto-generate the polices for rtnetlink and the checks:
are only used for kernel-side policies.
