Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595783;
	b=qp8rR69HBp0TeDtJ6KL5WdI+eEoXIzr7L71e/sBr3Jvcvfh+xfYuvWqW/HxXN1yJ/WRI
	 Acr6hgr5ye5rCNUk/uT7lsCy5dgz8btecO0G1WCWPvbeYU5GKzdmEph95TDkd/LY3Qrim
	 qp19Tk9ZwAbqi5w3m4nnC430gMZM+G1ETcFFB8yKXVpWrusQjvLh6pmRe7B15ubY/gvZO
	 o1jOCdFXIkrHt5I6ICfwFc9rhW6AaEp0Q6bWPFGg2QTSYWMKInP6W4pNP57uKU8U5rZ8D
	 lf9N2hquEYStAp3rlPBgIUs0Qu2xjeIAst50hS6MAitbFpUmj6ikranUhtaq0V2dsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/fx9KxPMcTgEInOFqwcDlZLnxOq2roBOQBpz4cM7tqM=;
	b=tE36acQn6yMjNLizaGafzzpKrzfiPHKdCh0oIbnIAia4G9pCiO7R1cwKGUU9T+o/Gnxm
	 S6izY5NBxQ95ett2TYEpsW607gYEr1HtQVgq4hh+Qr3K9VEYtxTdxf4r4uODPe+bi9PAs
	 kI1WO1e0F9kOpOkM1c6/953NZqYwcCSIGVa92ZXPY8f7QfkwVp7ABDIgztYwsWHoxd26e
	 kVTfjfywZ8rBCjH7n0bGxn5OWZRQcqGg5tbsNpELKJLndI8w1Vy0Ufs2BNKbjCb5dLfI/
	 hB295r+4aD4luXu29a/bFrFl7IzHio2cK+KRbJrlgEi5GBWVgDvw/Jg6vOpQaVvXjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W94aOU1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2CF606A68B;
	Wed, 30 Dec 2026 01:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W94aOU1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A341F000DB;
	Wed, 30 Dec 2026 01:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595782;
	bh=/fx9KxPMcTgEInOFqwcDlZLnxOq2roBOQBpz4cM7tqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W94aOU1cOe/BC6Hu6ELAjobH5tOl1hcD3iet0tcgu8gT57wDwFFgwiVzo1B14KlXi
	 WAdylMUZhLDey8lR9+btpoaR4HZXI5d0cjX9QGf2bbyE2z4JHsm/1Jsg+jgQanh0TL
	 9psqCoa0UZHcr3bgbPZCjcOPqwQBzCBdXJIJ24rksL29atCZr4ySkh+l+JzidF38B3
	 jwGsQq31nOgBrezkhOXi9CfxchioFMVUkOGbvHv2FVcvIRJB72o3sbuGgQVw4ZnzbU
	 dRlGCE2Kkv2OGsBAkiljiN41Om1VgK6cuv4lUyT1kqe7Pa6OwPi20Ec8uw7cx6yOr+
	 s9lXXEu3AY+iw==
Message-ID: <sashiko-outbox-292243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 10/11] net: enetc: flip RX buffers before
 XDP_REDIRECT, not after
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, bpf@vger.kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261229020022.2017011-11-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
 <20261229020022.2017011-11-wei.fang@oss.nxp.com>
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
Date: Wed, 30 Dec 2026 01:56:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: enetc: Fixes tag cites 9d2b68cc108d instead of 628050ec952d
--

commit e44706a06fc6ad06d03b70e14c03e92fb3d21991
Author: Vladimir Oltean <vladimir.oltean@nxp.com>

> net: enetc: flip RX buffers before XDP_REDIRECT, not after
>
> The RX ring recycles half pages: when a buffer is passed up the stack or
> redirected, enetc_flip_rx_buff() checks whether the page refcount is 1,
> and if it is, takes another reference and puts the other half of the
> page back into the RX ring. A refcount of 1 is interpreted as: the only
> reference is the one now owned by the consumer of the current buffer,
> so nobody else is using the other half.
>
> On XDP_REDIRECT, the flip is done after xdp_do_redirect() returns. That
> interpretation is only valid while the redirect target still holds its
> reference, which is not always the case. Some targets consume the
> buffer synchronously:
>
> - AF_XDP sockets in copy mode: xsk_rcv() copies the data into the UMEM
>   and calls xdp_return_buff() right away.
> - devmap broadcast with no destination, for example when using
>   BPF_F_EXCLUDE_INGRESS and the map only contains the ingress port:
>   dev_map_enqueue_multi() calls xdp_return_frame_rx_napi() and returns
>   success.
>
> For MEM_TYPE_PAGE_SHARED, returning the buffer calls page_frag_free(),
> which drops the reference. So by the time enetc_bulk_flip_buff() runs,
> the refcount no longer means what the driver thinks it means:
>
> - If the other half of the page is held by the network stack, for
>   example by a previous XDP_PASS skb sitting in a socket queue, the
>   refcount is now 1, the page is considered reusable, and the half
>   owned by the skb is put back into the RX ring. The next frame
>   received by ENETC overwrites the skb's data. This is easy to
>   reproduce with an AF_XDP copy mode program which passes the
>   non-matching traffic to the stack.
>
> - If nobody else held the page, it has already been freed. The flip
>   reads the refcount of a free page and unmaps it. If the page has been
>   reallocated in the meantime with a refcount of 1, ENETC will DMA into
>   memory owned by somebody else.
>
> Flip the buffers before calling xdp_do_redirect(), like XDP_PASS
> already does before napi_gro_receive(). As a side effect, the DMA
> mapping of a non-reusable page is now also removed before the page is
> handed over, rather than after.
>
> On redirect failure, the buffers no longer belong to the RX ring, so
> release them with xdp_return_buff() instead of recycling them with
> enetc_xdp_drop().
>
> Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")
> Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Wei Fang <wei.fang@nxp.com>

[Severity: Low]
Should the Fixes tag point to 628050ec952d ("net: enetc: avoid buffer
leaks on xdp_do_redirect() failure") instead of 9d2b68cc108d ("net:
enetc: add support for XDP_REDIRECT")?

Commit 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT") flipped
the RX buffers before calling xdp_do_redirect().  It was 628050ec952d
("net: enetc: avoid buffer leaks on xdp_do_redirect() failure") that
moved the buffer flip into the post-redirect success path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229020022.2017=
011-1-wei.fang@oss.nxp.com?part=3D10
