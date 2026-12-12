Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108166;
	b=oqrFYQxO9BTw/QBmHDhDdaIt+HQsJTkl75NlCx1kd7+s7Pr+cYJxDCNBV+nBGz4OKL79
	 yDUBxYKO4ncFFoFN1YXmkI3+94QY3rxUf+9aUvQGYsWl3VXth476es/j30eCbNMcxFS/R
	 4EDpypQZDIU9We4r4c5hfihWxupkcGAh2vXp+LszqbFKddkfZpi/hY4tzYAcKa4j616Zq
	 NRmeCICmoW7MehSAQdSxuIalGBExHGWlP9fQpY0jflB0DZLBZvUqZ2ZzMvpIjkV5L7uYf
	 r7ZmPRNWlfH8jLN4RZuOaVUqIXOyYNqW+jIfBXbIlL2wjPMLiTseCYlFtSFszLCFG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fmDKhVTI+v8GlFh68YGaQNZ9MXKCrxpjCdMAoTY1Hys=;
	b=0fB9RGzsoaclmxtFF/P4YybZsH8KaV1FGgDX7EsTiiLg6cS7iL8Dl94tNs3/7lVG33GP
	 76L9ylv7z9w7+ni8csp79HVq5YEBElFq3NP1uFqLUHpQ4suoLpJARtFvKI+yXIIabp9zI
	 5NGl//roSl3maxMjdl/xO4sIdESiC1pxnP79rlETMBuyrQvrqpIlmUYbDL5/LflcRbxas
	 dL7n2hxiXzIlIb0JFu8F9DouKD3e/e+N7CHABagxxF1WEOLjCutv+3G+bw6JE/dOpu+bj
	 du5oQg1l9/fZMNy6KKjuHLsESNhJFwcm9xrmcfCb3Q9AkW2QKsRzUdTaKCFs1yg7ZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpGnEv9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACF3606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 20:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpGnEv9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BC41F00936;
	Sat, 12 Dec 2026 20:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108165;
	bh=fmDKhVTI+v8GlFh68YGaQNZ9MXKCrxpjCdMAoTY1Hys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LpGnEv9u+B9m+G6mcNcsmkbcsHLh2uNWHV1a73MKTwgcNhAyA8g9iLHdmUZWQ2A6J
	 u4F5owG/GZDHJ/TUSvNmXgAh/XGs4v3NoE7MBViv7GRCAopFDwOKYnB4xwPsa9Inxd
	 VuW4SND16keuufOCpDsplgXi7oQE2i0UWjx1XNRfG1LEcN7LJ1no08WfTJT/qET/9c
	 GyLtHOzLMYCXVoolDDbxdlz+oZdEj8tgiXQmlRaPhmLfNe/ZfbCm5shMB7f9ZSDhm4
	 4iS0iQbsOn2wrLsLuOHYKnyhBlHRnm8530Qt+G7Yweucf9Xmc+YjMs4HGqYe9hnmKP
	 Zkewcd2W/vsuA==
Message-ID: <sashiko-outbox-265999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/sched: act_mirred: orphan a prefetched socket
 before redirect
Reply-To: sashiko-reviews@lists.linux.dev
To: shirzady1934 <shirzady.1934@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261211204225.478672-1-shirzady.1934@gmail.com>
References: <20261211204225.478672-1-shirzady.1934@gmail.com>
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
Date: Sat, 12 Dec 2026 20:42:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/sched: act_mirred: comment and commit message contradict
  dont_clone path
--

commit 2ebe8330d0cb969e983b6268fc66ea437b529976
Author: shirzady1934 <shirzady.1934@gmail.com>

net/sched: act_mirred: orphan a prefetched socket before redirect

This commit orphans an skb with a prefetched socket in tcf_mirred_to_dev()
when the original skb is reinserted without cloning before forwarding.

> diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
> index 1c98e4d81ebe6..2505967334761 100644
> --- a/net/sched/act_mirred.c
> +++ b/net/sched/act_mirred.c

[ ... ]

> @@ -297,6 +298,16 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, st=
ruct tcf_mirred *m,
>  			goto err_cant_do;
>  	}
> =20
> +	/* When the original skb is reinserted (dont_clone), a redirect can
> +	 * queue it (dev_queue_xmit(), or netif_rx() for egress -> ingress) and
> +	 * outlive the RCU protection of a socket prefetched via bpf_sk_assign()
> +	 * at ingress, which may be an RCU-borrowed listener held without a
> +	 * refcount. Orphan it before forwarding, as skb_do_redirect() does.
> +	 * A clone never carries a socket.
> +	 */

[Severity: Low]
Is the mention of netif_rx() for egress -> ingress accurate here and in the
commit message?

In tcf_mirred_to_dev(), dont_clone requires skb_at_tc_ingress(skb), so an
egress -> ingress redirect always clones the skb and never reaches netif_rx=
()
with the reinserted original.

On the reachable ingress -> ingress dont_clone path, tcf_mirred_forward()
calls netif_receive_skb(), where netif_receive_skb_internal() can still def=
er
or enqueue the skb via skb_defer_rx_timestamp() or enqueue_to_backlog().
Should the comment and commit message cite that path instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211204225.4786=
72-1-shirzady.1934@gmail.com?part=3D1
