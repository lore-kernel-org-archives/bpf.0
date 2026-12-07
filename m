Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648953;
	b=tWDR4jF4w6uyuI6nsaaA/MpGMmocpXN6jQCqKm+pte+4OVkPRkHZqX3/CxpMAVcxEqHQ
	 YCT0J2VqukbtzfOo1nzHfZt6H5odYlORmlCMxKCwflQpQ219ANy1s6vXM2egrNvspGxOx
	 1uzWFT0RJPighBZSu93TQfQyelN6zGFiYzKLSOjZGYCxeADHhNd0QmvxVCHcUaqVxKfma
	 /bU9Ihq++g9BCCmzWQ0r2hEpTxUzLBA8RobsCvFTnO2ZD1Vy+2NXXEgZkOGupdUexFAn5
	 4OKJ/EriMUPDoaXw9J4ca+7hJBXH2s8NqQiCDsutyIoLd2KIEJV3xZfuiQmk8BK5KBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D90HG4hpUGJZaTF6Xh5rLdENboGFc6vvzDU+/1QnGak=;
	b=DWJk9845t+2UUXQUdhu9el9cLWaBQDtu/lJQSDRxodTwH004uXcBQMwuiL+NW99ntU1g
	 2VQeAH+P79ToZ6Lj/qMawRaoTo/y/LU5Jel1MSV33VdI+GXJTkKLr1EpCIWToWsm28dlv
	 bJwSUUEyCmlFMVh2B2jRoOl26uDEd//biCH2d+yZHEtaux4PMeBOaQhDDyjgPn9qOMM2S
	 FgZKq0qtecYsYYr439Tq6qotQcHIAVEZ4LKlxSDj3ZsMxS9nt1rbdMuTP225z4uSbVp+W
	 Cnfe4G1waK2Ql59BUmMLrcGGbWdaGjffEmlRLlP6a6TQcf5c7pXswviDmEcnUxkK8qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cIBi/2+c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D763606A31D;
	Mon,  7 Dec 2026 13:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIBi/2+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F8B1F0093B;
	Mon,  7 Dec 2026 13:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648953;
	bh=D90HG4hpUGJZaTF6Xh5rLdENboGFc6vvzDU+/1QnGak=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cIBi/2+c285WM8srLhbPHrZM+Or2nauppof65fOkoDiYQzldFJDO+Ig+BkSaXalxA
	 LtwcjU64Dzkec4EgPxMPmEnKurWyLPdiGEdcSOlWrkcFQw6j+NWDBEogoDl9uq6REv
	 /jq0uQH4HVdJdr4kkYtFRiiFDJcHP2tmxEEwb3pG8Fn2ePmPKqDL25BNoetKjhzF3G
	 lPBPW1aToAWbh5mDiynwQ7uPl506aSJJ7eET6v963pjiXZZuLQX84WoIOXinIDc1wK
	 ZdTBmSwCghkBDe0y4uNmB1DAx+dtPCLERe8v+nbsRaBjy9e3oDoUOnfQXZZxRVA9GA
	 2vJKdzw3rhJ/g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 magnus.karlsson@intel.com, sdf@fomichev.me, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 jtollet@cisco.com, willemb@google.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com
Cc: bpf@vger.kernel.org, kerneljasonxing@gmail.com, marcin.knap@vecima.com,
 joshwash@google.com, hramamurthy@google.com, sgoutham@marvell.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 toke@redhat.com, hangbin.liu@linux.dev
Subject: Re: [PATCH net v6 2/2] xdp: Do not free ZC buffer when a frame
 redirect fails
In-Reply-To: <20261204193929.1168874-3-maciej.fijalkowski@intel.com>
References: <20261204193929.1168874-1-maciej.fijalkowski@intel.com>
 <20261204193929.1168874-3-maciej.fijalkowski@intel.com>
Date: Mon, 07 Dec 2026 14:09:09 +0100
Message-ID: <87v755xmoa.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:

> When an XDP program redirects a zero-copy buffer to a devmap, a cpumap
> or map-less target, xdp_do_redirect() copies it into a new frame with
> xdp_convert_zc_to_xdp_frame(), which also frees the zero-copy buffer.
> The redirect of the copy can still fail after that, e.g. with
> -EOPNOTSUPP, -ENETDOWN or -EMSGSIZE from __xdp_enqueue(), -EINVAL for
> an unknown ifindex or -ENOMEM when dev_map_enqueue_multi() fails to
> clone the frame. Then:
>
> - Nothing frees the copied frame, so its page leaks. This happens with
>   every zero-copy driver.
> - The driver sees the error and frees the zero-copy buffer once more.
>   That is harmless when the driver frees it right away, as i40e, ice
>   and most others do: xp_free() ignores a buffer that is already on
>   the pool free list. It breaks when the driver does not give the
>   buffer back to the pool right away, the same way as on the XSKMAP
>   path: mlx5e releases it when the Rx WQE is refilled, by which time
>   it can be in use again, and dpaa2 recycles it into its hardware pool
>   while it is also on the pool free list.
>
> Add __xdp_convert_zc_to_xdp_frame(), which frees the zero-copy buffer
> after copying it only when asked to, and use it in xdp_do_redirect()
> to copy the buffer without freeing it. Free the buffer only once the
> copy has been redirected. If the redirect fails, free the copy and
> leave the zero-copy buffer to the caller, as for a failed redirect to
> an XSKMAP. Zero-copy drivers already free the buffer when
> xdp_do_redirect() fails, as they have to when the copy itself fails,
> so they need no changes.
>
> Other memory types are not copied: their frame is built in place in
> the buffer, which the caller already releases when xdp_do_redirect()
> fails, so that path is unchanged.
>
> xdp_convert_zc_to_xdp_frame() still frees the buffer on success, for
> the zero-copy XDP_TX paths that rely on it, such as those of i40e,
> mlx5e and stmmac.
>
> Fixes: e624d4ed4aa8 ("xdp: Extend xdp_redirect_map with broadcast support=
")
> Fixes: d53ad5d8b218 ("xdp: Move conversion to xdp_frame out of map functi=
ons")
> Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> ---
>  include/net/xdp.h |  2 ++
>  net/core/filter.c | 23 +++++++++++++++++++++--
>  net/core/xdp.c    | 19 +++++++++++++++++--
>  3 files changed, 40 insertions(+), 4 deletions(-)
>
> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f8..918867d6644f 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h
> @@ -381,6 +381,8 @@ void xdp_warn(const char *msg, const char *func, cons=
t int line);
>=20=20
>  struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp);
>  struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp);
> +struct xdp_frame *__xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp,
> +						bool release);
>  struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp);
>  struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
>  					   struct sk_buff *skb,
> diff --git a/net/core/filter.c b/net/core/filter.c
> index b7d38b075ef3..98484ee96ad8 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4775,12 +4775,31 @@ int xdp_do_redirect(struct net_device *dev, struc=
t xdp_buff *xdp,
>  {
>  	struct bpf_redirect_info *ri =3D bpf_net_ctx_get_ri();
>  	enum bpf_map_type map_type =3D ri->map_type;
> +	struct xdp_frame *xdpf;
> +	bool zc;
> +	int err;
>=20=20
>  	if (map_type =3D=3D BPF_MAP_TYPE_XSKMAP)
>  		return __xdp_do_redirect_xsk(ri, dev, xdp, xdp_prog);
>=20=20
> -	return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame(xdp),
> -				       xdp_prog);
> +	zc =3D xdp->rxq->mem.type =3D=3D MEM_TYPE_XSK_BUFF_POOL;
> +	if (unlikely(zc))
> +		xdpf =3D __xdp_convert_zc_to_xdp_frame(xdp, false);
> +	else
> +		xdpf =3D xdp_convert_buff_to_frame(xdp);
> +	err =3D __xdp_do_redirect_frame(ri, dev, xdpf, xdp_prog);
> +	if (unlikely(zc)) {
> +		/*
> +		 * On error, the XSk buffer is still owned and freed by the
> +		 * driver, only its copy has to be released here.
> +		 */
> +		if (!err)
> +			xsk_buff_free(xdp);
> +		else if (xdpf)
> +			xdp_return_frame(xdpf);
> +	}
> +
> +	return err;

Seems like an awful lot of XSK clutter/branching in the this function.
Can we do something like:

  | if (unlikely(xdp->rxq->mem.type =3D=3D MEM_TYPE_XSK_BUFF_POOL))
  | 	return xdp_do_redirect_zc(ri, dev, xdp, xdp_prog);


Bj=C3=B6rn
