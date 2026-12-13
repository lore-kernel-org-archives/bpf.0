Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198727;
	b=QrmdK5Ni/Mtygjw0wuwTH783oO7lQaruGajLB64qCTa0mnCXEturrKjKDXRrAx2nycuE
	 6rJUYV/4y/1M2hKB4kT+IkPvK+yLixlfiBwD67re7Asur86BBPXQjywTwMz8RnNdhQ3lq
	 Az+S9qujWXTqube9dFluSqwvZYQ4ppJVjUi6ma/PztBRJul8Fu9pbu4ydDuqpEFw6g7Ne
	 wns9pWwdai8JoUi6IIR/6Qr7DrJIMEmtbMjmzmFH0HcjNLXBYk5v10NOCS5x652InDNhw
	 hrmwMtT9pItMfRZb5fLB0Eme4FUf0mq2ELb2vcufGRTmAhy8lwEyeBHfyITUxl9gtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198727;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=vpGukVmVOMpCSiTaCAgcxsxi6jYnRRz9saQE+EEEo3Q=;
	b=URaHJnKbRSaxQlfxRBrokCg3NHSg0CdR/igNwINitEhHJ1GNFqesZMLFbYQlVWkprmYa
	 07LKcH15D6pPWsX3GwWZh2gfnL5WcTDkAljdiPgovV3xD8f/9zyIqsBglFYOUtqFiZz+Q
	 JJVNhilnh2GkVeaVUuBKe+JXIHVa9R9Q6GvMy2pUenm/ljYpAgVcuKp9SEf5LE0YbAFpM
	 HjAZfVkBemmBANzpQHcV/8lPygPGvxX4sNkMkmS9RZUHTkxtm9SKDDmUrylTsYfyU8eVR
	 mqT9bqxmsd9wlb9APK7x59dGZmhB66y3R4AIHG+Bvp7yDepwhkSX+Gcq3BdQJdVXTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZHukSbY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60B1606A31D;
	Sun, 13 Dec 2026 21:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZHukSbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D8B1F00936;
	Sun, 13 Dec 2026 21:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198727;
	bh=vpGukVmVOMpCSiTaCAgcxsxi6jYnRRz9saQE+EEEo3Q=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NZHukSbYJfLFL9LU4kq+Vr7rtZpguFYevLuxaA8q8/cG9+dIwcnv2JYvgmGXa1srX
	 MGejxM3X1W+KYzfFQ6wLLrY5hmKaOUBTO0hsWv7YzvQKquhMqsibY3F33flwiMyTjF
	 yEn51F0EnXGKgtgLd+YIrQBjqO4dZGbR36uDKCw8RDgq+FmyTePFbmLu0fcsXb9oPJ
	 0NdCDGsithYfJ8+AuQWOIV3zzmRD1rEBPNmW5amI8FcSPSjU669O2mz5YBqNjxouST
	 T2fX39vooIO72HZxyXq+TTmYH75F013DsOkgsASvEDzMSYXBu4pO0DF8nYrfATvEN0
	 ISKsc/rUJnAtQ==
Content-Type: multipart/mixed; boundary="===============4327906877944915133=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e0e059a8477800650fac632cebd41cfb392a2539902e6902cdee6f6d431d8cfc@mail.kernel.org>
In-Reply-To: <20261213211334.3483437-5-razor@blackwall.org>
References: <20261213211334.3483437-5-razor@blackwall.org>
Subject: Re: [PATCH bpf-next v2 04/12] net: declare the XDP attach helpers in dev.h
From: bot+bpf-ci@kernel.org
To: razor@blackwall.org,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,memxor@gmail.com,mykolal@meta.com,willemb@google.com,pabeni@redhat.com,netdev@vger.kernel.org,razor@blackwall.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 21:52:05 +0000 (UTC)

--===============4327906877944915133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: declare the XDP attach helpers in dev.h

TL;DR: Nit only, no bug: the new dev_xdp_setup() just forwards its arguments
to dev_xdp_install(), so it is a redundant second name. Consider exporting
dev_xdp_install() or having the wrapper look up bpf_op itself.

> diff --git a/net/core/dev.c b/net/core/dev.c
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> +int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
> +		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
> +{
> +	return dev_xdp_install(dev, mode, NULL, extack, 0, prog);
> +}
> +
> +int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
> +		  bpf_op_t bpf_op, struct netlink_ext_ack *extack,
> +		  u32 flags, struct bpf_prog *prog)
> +{
> +	return dev_xdp_install(dev, mode, bpf_op, extack, flags, prog);
> +}

This isn't a bug, but dev_xdp_setup() takes exactly the same arguments as
dev_xdp_install() and only forwards them, so it is a second name for the
same function.

Unlike dev_xdp_validate(), which fixes bpf_op to NULL and flags to 0, it
fixes nothing.  The callers added later in the series (xdp_mprog_install(),
xdp_mprog_uninstall() and xdp_mprog_reinstall()) all pass
dev_xdp_bpf_op(dev, mode) as bpf_op.

Could dev_xdp_install() be made non-static, or could dev_xdp_setup() look up
bpf_op itself through dev_xdp_bpf_op(dev, mode)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49166308205
--===============4327906877944915133==--
