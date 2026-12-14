Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215772;
	b=3bnG/QB317Pg3E9CV54IH9OMtT59mj3vjb9tu6ze8c/8+hIv32lOPVhmi0Thl9hYUHiY
	 fFIf4N4c9uqVTrH+uKYRcGnYvarLJ3v60VqicAUl7Hbm7i8mQ6PEgoTZGDUcJl1BZ3aCi
	 t4w9h3HlCwipytFGITH4OHTQecuS/CQ6gZ7/Pr+xFN3oQjlwBeg18wTOnViJafQ6+nbvi
	 XKBlzFWB7r9sf9Q1/nifvax75NtfFzsDlKkCxtV74bKGl00+wxFaGjzvRQx603KFFxYC0
	 sDtKhtewc9W7GJSoT76xgBNNie8bp/swsbpmhh/COVv+Jw9lkXKLw2QlOygOgbLmYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zZ0qDcafxXEVJ0arhJi0Xe46Pz2TyfdLSBgbjF38WEQ=;
	b=PWqXYPwOLUW9Ey2aewKg1QQYzTmItdCLstYLd0IliTgwe39Fd9YNRVpTB3VcHLjgkzZ4
	 //toGyq5PiYzQysKAxXVv92VdJ/HSS+Dm2Fi6jlpxL3kUfhQP3nRqTp7GCFD4A+hAl3wU
	 /WJiT8lSI42eUXFWPz7rBgDz0OHrqxbHc2SwAohkNP52IuN4FI0H5TSOLyydOZ54geGpc
	 7qyCg0bd/Yg7yhDg2nGFFadU0YKD+IuY/Uha9YbiFtv2uac9IOcEqdrS9u+1kmhec0g/Y
	 7HuRXAWTRCGjmlS35SelRxDT6oKnWoZ9a8d26Q4eyO0p7VlteSasNmjzegAaWIbAVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRtrN4lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36303606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRtrN4lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82F11F00936;
	Mon, 14 Dec 2026 02:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215771;
	bh=zZ0qDcafxXEVJ0arhJi0Xe46Pz2TyfdLSBgbjF38WEQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hRtrN4ljk3Xt2duzgcXR4BbmAvUrRF6qQH+Fm0q6b8zP/fMrmDONEyL98r+P8IIN1
	 4gq5Cp+LS6jxoqS4lmtsmltjlSCWg74065YA/gM80JNsok/vnk6Rit9FIZEy3aJIhv
	 RWnsJiquW12EVNbIZDG+fN5I0V48ziyh678b93hvE66gQ+ZxdnkIeZfgJ3FFdFhQjN
	 m7QF+tTygbhYHqgPneNOX8SHrZV1H8KP03vpf2VavZQ6HZ6j0a1Ld0s9GeJA6jrV2g
	 7piTzp8kwFw0xS9lOPcNqdVQZ+pGBEG+2lAD6VjXjpP7rAIKDvlxPG+2dWDvyH+R5K
	 lQSL4p7b1Wp8A==
Message-ID: <sashiko-outbox-267672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v1] bpf: unexport sk_attach_filter() and
 sk_detach_filter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rongguang Wei" <clementwei90@163.com>, bpf@vger.kernel.org
In-Reply-To: <20261214023106.57225-1-clementwei90@163.com>
References: <20261214023106.57225-1-clementwei90@163.com>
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
Date: Mon, 14 Dec 2026 02:36:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: unexporting sk_attach_filter() and sk_detach_filter()
  breaks tun.ko
--

commit 6a83caa385eb1d506b43ce5fdb365ad45bc9d316
Author: Rongguang Wei <weirongguang@kylinos.cn>

bpf: unexport sk_attach_filter() and sk_detach_filter()

This commit removes EXPORT_SYMBOL_GPL() for sk_attach_filter() and
sk_detach_filter() in net/core/filter.c.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index b87e99ec74411..21c230428a499 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -1566,7 +1566,6 @@ int sk_attach_filter(struct sock_fprog *fprog, stru=
ct sock *sk)
> =20
>  	return 0;
>  }
> -EXPORT_SYMBOL_GPL(sk_attach_filter);
> =20
>  int sk_reuseport_attach_filter(struct sock_fprog *fprog, struct sock *sk)
>  {
> @@ -11797,7 +11796,6 @@ int sk_detach_filter(struct sock *sk)
> =20
>  	return ret;
>  }
> -EXPORT_SYMBOL_GPL(sk_detach_filter);

[Severity: High]
Does removing these exports break modular builds of drivers/net/tun.ko?

Commit 615814dda475 ("tun: keep the socket filter on the device") is not
in this branch's history, so drivers/net/tun.c still calls
sk_attach_filter() in tun_attach() and tun_attach_filter(), and
sk_detach_filter() in tun_detach_filter().  With CONFIG_TUN=3Dm, modpost
fails with undefined symbols for tun.ko.

This cleanup needs to wait until 615814dda475 ("tun: keep the socket
filter on the device") is merged into this tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214023106.5722=
5-1-clementwei90@163.com?part=3D1
