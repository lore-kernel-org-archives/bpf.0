Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448076;
	b=CNwei821y8ExkNEYRwHjceujx76ymHRb9IfyfuDc4HzPleScuGpjJb6yGqTHR91DVXlM
	 /i/6mmLrVyAJEgdpz6NNjAl6jCeNWiEZBPbk8BqM2kPdnULnVVBHPsR8/MxQkiQRirHQI
	 a1+cXxJIv8n1b8rj4zlWeh75t7WGtbZLeRqsw6q6rDWMHvWDZEXADVlV7QEHTd7hTCj36
	 /Luo8wKI9gX/14Q5fAcFXAl4ONhCTcSLATnCu0l5ZGhYzPydE4yCC/vUK0JMJrsxAcc2P
	 jK3UVw5fWbptpKJrjqOhzd09qayj1HgnXI8YyXjZUJNovmTpHyizUmlHR+GmQEAWdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+lyS04gyYKWodtOVWhhbuyrA9IMt9dYo1nV85SRpnA4=;
	b=Aed+Ptbe36b4eFiqVzklcDzB/v+ezoE3fU26Pb91o5sXY+ZTwxSpMDaPi7BaG3m19CgH
	 +re+L7Yj7b7aSBhyYt8E4l0kItHhRsNyW0Wi1uhufCpKcyQW1qBrV2zrZ8tKjvDWbsAtF
	 eYYjd4ZiIMktcUVxrupP++z7obXewMgbK+acJE1zRsyGf8XKOd+iOna6B0/XlO7/lUZ6n
	 MYESuPAHyr4NKveHj0K1rChZNtajPJAqRU1HnXu+4z6+8CMDn48UWzt1/RS8tRTwWk9vm
	 RG9MwmK+j8MHzSB1pjLGe2IVB/a4QxK7Q9juNlr3lpvgrCsCOWBuqbhtQ/bzRuTx1Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Es2ZJA/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18345606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es2ZJA/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A8D1F00936;
	Wed, 16 Dec 2026 19:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448075;
	bh=+lyS04gyYKWodtOVWhhbuyrA9IMt9dYo1nV85SRpnA4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Es2ZJA/OfL7tlhY3XLKoKMJGkShTUXpEXS3OJmVo/ohdZKrBjWkdH1hSfsrQsIWg1
	 NaNByA+E2vrjTrrtrUq8Kr+fvdN923l1DFVVxz14rE4naHjXRcX5nn6NpH0xRYx1iL
	 uv9qEGgHn/r2/yX5jM5gS9QXqn/jFgCIs0VF01g7Kq3O4Mzt8Z8UwPeGVJFXwZUJO+
	 A6qbWwsV4MiuTEBx5U6xpfYqhxr+TLJ09trxjVooRIyyqmJY7p7/Wo/1JSu6Z5Wn8+
	 7uBueGRZyXWNX5bnzRcl7b24xtKs37n0j+kXVy3uX+Lt45YEi/VbJQmgYGLtw2VRoZ
	 YyalvKUG9v6eQ==
Message-ID: <sashiko-outbox-273713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 7/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Graeme Smecher" <gsmecher@t0.technology>, bpf@vger.kernel.org
In-Reply-To: <20261216185622.5655-8-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <20261216185622.5655-8-gsmecher@t0.technology>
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
Date: Wed, 16 Dec 2026 19:07:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gve: rx->xsk_pool check in gve_xdp_tx_dqo() causes page_pool
  double free
--

commit 0dc94ce72699911cbd7e7d2c1cba630011baf19a
Author: Graeme Smecher <gsmecher@t0.technology>

gve: free the frame copy when XSK zero-copy XDP_TX fails

This commit frees the copied xdp_frame via xdp_return_frame() in
gve_xdp_tx_dqo() when gve_xdp_xmit_one_dqo() fails and rx->xsk_pool is
set.

> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..a2dce3f01e2ae 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>  	err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>  	spin_unlock(&tx->dqo_tx.xdp_lock);
> =20
> +	/* With zero-copy, xdpf is a copy and the XSK buff is already released =
*/
> +	if (unlikely(err) && rx->xsk_pool)
> +		xdp_return_frame(xdpf);
> +
>  	return err;
>  }

[Severity: Medium]
Can checking rx->xsk_pool here double free a page_pool buffer?

gve_xdp_tx_dqo() is shared by gve_xsk_done_dqo() and gve_xdp_done_dqo().
When enabling an AF_XDP zero-copy pool on a running DQO RDA queue,
gve_xsk_pool_enable() calls gve_reg_xsk_pool() to set rx->xsk_pool before
gve_configure_rings_xdp() stops NAPI, without synchronizing against RX:

CPU0                              CPU1 (NAPI softirq)
gve_xsk_pool_enable()             gve_xdp_done_dqo()
                                    gve_xdp_tx_dqo()
                                      xdp_convert_buff_to_frame(xdp)
  gve_reg_xsk_pool()
    rx->xsk_pool =3D pool
                                      gve_xdp_xmit_one_dqo() -> -EBUSY
                                      if (err && rx->xsk_pool)
                                        xdp_return_frame(xdpf)
                                    gve_free_buffer(rx, buf_state)
                                      <-- double free of page_pool netmem

Both xdp_return_frame() and gve_free_buffer() return the same netmem
buffer to the page_pool, corrupting page_pool accounting and page
refcounts.

Conversely, if gve_configure_rings_xdp() fails and gve_xsk_pool_enable()
clears rx->xsk_pool via gve_unreg_xsk_pool() while NAPI is still active,
a transmit failure on an XSK buffer skips xdp_return_frame() and leaks
the copied page.

Passing a flag from gve_xsk_done_dqo() vs gve_xdp_done_dqo() (or checking
xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0) would avoid reading the
unsynchronized rx->xsk_pool pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185622.5655=
-1-gsmecher@t0.technology?part=3D7
