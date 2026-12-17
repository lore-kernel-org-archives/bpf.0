Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517958;
	b=FWCpD57ayMKtukmIiozXLrC7GK2BAMDhKM+j/8gLUm7NdlDC+IxPyUBSRZv0PJSaZTXR
	 aqVhOGOph9t+yzQdpOyp2QPgGB2MRkKRbI60y0/BSv8gQJ8EzhVqUbIFE5irsx9fpLbRv
	 FXV4r6zYeYTXjMHD2WCk2pIBcGr79q0d4OQgISggF2DSbuFPw9VpP6tXQKNL01wdfQ0pC
	 7sMYp4yaSpaPABlaka7jZGdC1P3XQGGUyw0Vds76GDOZQ/lT8JXiSqAFMfX++gAPKgq2z
	 5/pb7FAWYB6j8N30XzOBVX0NrR5VZNqDALS1aUtMiDGcaXmsxXzDxMSoAxx19Zib4KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517958;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=b9mg1dUqNtSAFBSqMlIBw0Rvd3K9Kdw+qYArKvAsaLQ=;
	b=mxHikzgop+Yv4BzX+AiARkRRT18q6MK7s2OuBDs5qOhoOdyIpIzN2DkOhslzfEIPZLAV
	 lE0a6WCjFYWviHw6Fn0gUUEh6L6s490vOA2FCKyxt+cWLtGQcThVqItmCA57sIrsIGLfE
	 sT6/sw8NB8BgkiX1tY0hEyHTI7WCLIiTQfN+JlNgC5sFIYgD3U669EKIUGhvxLEYBwMp2
	 +U3T3OzRKqRlqQw5WsE4sJugn0y0e2fwAHzGWrWM2TAJ1Ysx/FCMwcQhQXMr0p1Tu6CJY
	 zwDe9nw4PzJ0Q1wNmtTlVvXuu8gPYDJWiVATipKN51T0oxjszw1XOD3toz1pFBJstdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEDPOeqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974BB606A323;
	Thu, 17 Dec 2026 14:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEDPOeqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC8F1F01564;
	Thu, 17 Dec 2026 14:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517958;
	bh=b9mg1dUqNtSAFBSqMlIBw0Rvd3K9Kdw+qYArKvAsaLQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=UEDPOeqx0L6ZuBWBEzOu6UiLjYl+Iq2hSDMMFTZG+vbp9zp8/DCDVcXhUviaFYnIE
	 12sY6jWc8uyPWLXZe9Zelp437YjftGiBGkZcy+6/qXyUoU1CDQARE4AOCef7JuwC54
	 zOcPtkm3ijZjqm+u2suSJ8of4KYFTCAt7LPtxXsMTCEeAXi9mHC88B5ZlekTqtbk9E
	 WseFq641QIMa7hxs+lnlR93v7wZozD/mN+ccyRWXWGmtGihxBZ/IO0uoJNEB0PKJNa
	 +KhlIwOPk6RQnt300aPu4fT3Aju0PqQNxO7GoD3FnGSiNfradNlkmz9Sw2vqsLsTvU
	 Qo+9n1zXEmX2w==
Content-Type: multipart/mixed; boundary="===============1324109954777677679=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <9552ebe7dfb03f4cecc93061e46d058dc2f5b7847dd627a5c90bd7e79d5a3b06@mail.kernel.org>
In-Reply-To: <20261217134102.1002987-6-razor@blackwall.org>
References: <20261217134102.1002987-6-razor@blackwall.org>
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
From: bot+bpf-ci@kernel.org
To: razor@blackwall.org,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,memxor@gmail.com,mykolal@meta.com,willemb@google.com,pabeni@redhat.com,horms@kernel.org,netdev@vger.kernel.org,razor@blackwall.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 14:32:36 +0000 (UTC)

--===============1324109954777677679==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> net: support XDP multi links

TL;DR: In generic (SKB) mode the XDP multi-link wrapper is always marked
single-buffer, so attaching may fail with -EBUSY on tcp-data-split devices,
and header split may be refused, even with frags-capable programs. Behaviour
question.

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> new file mode 100644
> --- /dev/null
> +++ b/net/core/xdp_mprog.c

[ ... ]

> +static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
> +			     struct xdp_mprog *chain, struct bpf_prog *prog,
> +			     struct netlink_ext_ack *extack)
> +{
> +	u32 flags = dev_xdp_mode_flags(mode);
> +	int err;
> +
> +	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
> +					    prog->aux->xdp_has_frags;
> +	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
> +			    flags, chain->wrapper);

In SKB (generic) mode the wrapper is always marked single-buffer, so can a
generic multi link be attached to a device that has tcp-data-split enabled,
even when the member program supports frags?  A legacy generic attach of
the same program succeeds.

The path is:

xdp_mprog_attach_link()
  xdp_mprog_validate() -> dev_xdp_validate(dev, XDP_MODE_SKB, extack, prog)
    dev_xdp_install(..., bpf_op = NULL, prog): the hds check passes because
    prog->aux->xdp_has_frags is true
  xdp_mprog_install()
    chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV && ...
    dev_xdp_setup() -> dev_xdp_install(..., prog = wrapper):

	if (dev->cfg->hds_config == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
	    prog && !prog->aux->xdp_has_frags) {
		NL_SET_ERR_MSG(extack, "unable to install XDP to device using tcp-data-split");
		return -EBUSY;
	}

The attach fails with -EBUSY through out_free, and the extack message
refers to a requirement that the user's program already meets.

The same cause also works in the other direction.  dev_xdp_sb_prog_count()
uses dev_xdp_installed(), which returns the SKB-mode wrapper, and counts it
as a single-buffer program.  As a result, the tcp-data-split check in
net/ethtool/rings.c refuses to enable header split while any SKB-mode chain
is attached, even if every member is frags-capable.  Legacy generic XDP has
no such restriction for frags programs.

Forcing the SKB wrapper to non-frags makes netif_skb_check_for_xdp()
linearize for all members, which is safe because SKB-mode members may have
mixed frags support.  The side effect on the hds checks is not mentioned in
the commit message or comments, and the code later in the series
(06ace1944a45, 2b2c1214690d, b5d336f18131) does not change it.

Should the hds checks ignore the generic-mode wrapper, or should the commit
message document this limitation?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50071085727
--===============1324109954777677679==--
