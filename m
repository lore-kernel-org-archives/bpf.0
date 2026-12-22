Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964811;
	b=GjYgiT4J8VG9LKzkudjFlJ1KNVa1GB6zF6nNU72Nc4Ny77r3ErsEwC0PXrFma1iYpgIm
	 JbofCtRmvwwBUiM6oR0sL3L76v0ZnZfD0xLlg2h3iMkSuHwCs3CbtbUF48svkusm44iUX
	 lF50w1X5NVXFPqn0VJ1IhIkU0Q0WlA60W1SpERedHDzYFzQ3mQKwLkH08MCUFtDY+RFn6
	 kuUmxdzTb7Y1eqipsYDqoKJduMvfZtCADzRzCUw3ifOblZwrdpvv/lZFF/eD4ySw/pPo3
	 0N6AhitFr37od2QsBF0nxBGKpXkKtJjH2RoSKysgAdkd+JIBMtgcxvqKjltm+rkRd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JsYHIg46mufH+DfSo0sroWaAlbC89KEXlWxORvTJaTM=;
	b=QtpPvdvIGTAH06h2VsOiiPqatpDpaP2h7PNHvGXp9SzzycvnLCWuYXnzBCO3H5DMIEbP
	 SKuIUpCPYjtw1ih9zL/n26210D8u1bYE/RAWKBc/p8SkGuO4B208AzzbUe+WjMyqrrbLI
	 fJ7/73OJv5nXoYFnIxgmlJSLyZLl7y4WrwxeVq/TlI+ra0OHAxfGrkV3PU+dzw3PxIHgW
	 TPxhoFBhanPK+FNmZtsDBApySln5USXCX9jF3yE/jvQ2EbWMN31moSBtkQ/WkBtJ4NuAI
	 8fWAAX0T+5euK6jm8nvZaL8BdhkwfTiS+SuyItC9D/Jel4m3qCzKS4W4BrpzgMOqikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwcMk5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A19606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwcMk5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3A01F000D9;
	Tue, 22 Dec 2026 18:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964811;
	bh=JsYHIg46mufH+DfSo0sroWaAlbC89KEXlWxORvTJaTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxwcMk5YKk76V/oLL2o98s3AJJBAp/ZBIt1s939HPr2zwGoHQMw0n1MGrrAh31VLJ
	 om4aHc09NEk+0iYXdhjuuPvubi9bed6RHThzbu6z/ETIHfRw1uKf6q7+JyLfK8EjYf
	 gpkZB+CHuxIVCK+J4VzwU6bpBQ4dTCBikSZmWWEh61pOjpJnLw7ioBzj506QhHzDGm
	 jcCOWmIzB5j39cG47nBZVVarV/KSibHeETPx4Xl5id8AgkT/3OnEWhSaG3EsWWHSDK
	 7yHg72j6rHTDMp4aMNicKTxCnfByvWj1VS1YbH+Iv1Xf+UOnLIgx/NYdI51XGhqsDi
	 QhvEotyK23G2g==
Message-ID: <sashiko-outbox-284830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy
 when XSK zero-copy XDP_TX fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221183927.15351-19-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
 <20261221183927.15351-19-gsmecher@t0.technology>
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
Date: Tue, 22 Dec 2026 18:40:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: ti: icssg-prueth: missing kernel-doc for is_zc in
  emac_run_xdp()
--

commit 3f4581dc037653db82c0fc1931f758e398ab180d
Author: Graeme Smecher <gsmecher@t0.technology>

net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails

This commit adds an is_zc parameter to emac_run_xdp() so that when XDP_TX
fails to queue a frame in AF_XDP zero-copy mode, the copied xdp_frame is
freed with xdp_return_frame().

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/e=
thernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b1..b1ecdcd5d8227 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -801,7 +801,8 @@ EXPORT_SYMBOL_GPL(emac_xmit_xdp_frame);
>   *
>   * Return: XDP state
>   */
> -static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, =
u32 *len)
> +static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, =
u32 *len,
> +			bool is_zc)
>  {

[Severity: Low]
Should @is_zc be documented in the kernel-doc comment above emac_run_xdp()?
Adding the parameter without an @is_zc entry triggers a W=3D1 kernel-doc
warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221183927.1535=
1-11-gsmecher@t0.technology?part=3D8
