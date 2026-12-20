Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783371;
	b=Ce5fs5HRYXrIEREqbl9uyuj+zT4mDsEKDFotoS+J1IblLtnSB2AwDF6KeaYhxkPr1xA8
	 C0zYc8WZjpVqkZrhWUyy99gw3zL7ZxdF6cbNE/DMGxd15776m4FVwvs+9iLIRsPcDy6sS
	 0SwfWjiQLVfGtL20aIammZOQpECN6V6+j0OXWI4dvCgwyx067Hz/tOsEoMZHiiNTlOsQi
	 VMobF8+g5f4hvA3MvN/nOLkMxgE8UsebiuknDr+cEkRGmwYJeH8fa2DwYPgT0sXzhp2q5
	 G/wMrLv8yMpPqpBBg6P7sy0sbG1SG+mhNMaViV4z0pCpCPr2zpekd26MfFq+Ct+nwag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y+Uatqn+RsG0QaOoumaatroIu3lXhwzVgNG2FP7PR+8=;
	b=Sb6b82ChZvaZG+czQJsEyzMRK+e28Vutdv5LEyOEL4VnVmDdO/AgArbknJpYduSx2u9v
	 nMLG+BubBUQ5wIbSEiJ4tWkzBfMbw7uIvhmXrWl6MeY8Gyg/F2hEs/B+vRJhX33g5vocb
	 /YhXDnfIBtqpuwWLjnuXcP+AgPRmnctOwU/pJ6iN+ZybR4ItXETX24ZYXs2uZg3UGzI4l
	 TCF+GWIqun5MvvieHLPgEkC4JH64scz3sAKftAkViIZ8SSNsS3ql2aB7qAjqJ/F1k1fsg
	 5p50WOlYefWqmjVAj96IGbSVuWSNuY8zQgykjXznZ98xvGmMDmIF9bujfwlhceSk5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7zYMKel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDF7606A32F;
	Sun, 20 Dec 2026 16:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7zYMKel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9B71F000DE;
	Sun, 20 Dec 2026 16:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783370;
	bh=Y+Uatqn+RsG0QaOoumaatroIu3lXhwzVgNG2FP7PR+8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B7zYMKel9pH+rdG+bcGJt5FbyKHI1e0iBqFBOowPUnt0pL29zdKNisWdI/SIHdoLh
	 rczbuXVnEgY+iY7lU8RkidIExs+9SJOIy9tgKbAdrllboWW/1vko12Gu1vmM9W+sH9
	 VkU7CA6+TBLGshIAHsW9rI6K1yoTrSkBA5JHCR+lQSEEiTIabALpf3cLox3vd2uWS6
	 vyBK4IwoGzGRh2zKIaRMFMmHL7ShxBJeM3TWfNxWC0FgRTVg2n4RYebL3CjjvKeoTI
	 IMCRCXhPkBMRFbbREeFd1n4P4Y+eTgulAx2c5IpHDHL6OxVjW8jrUF/tzUp3aJdpxj
	 CMUQJYYrk2/Dw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard
 Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu
 <Jose.Abreu@synopsys.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Matthew Gerlach <matthew.gerlach@altera.com>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org, Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: Re: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
In-Reply-To: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:16:07 +0100
Message-ID: <87sdzsnd14.fsf@all.your.base.are.belong.to.us>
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

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com> writes:

> Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
> net/core/xdp.c so it can be shared with drivers. The frag helpers
> (bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
> bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
> xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
> xdp_frags_shrink_tail().
>
> Add xdp_buff_shrink_tail(), which handles the linear case too and is
> exported with EXPORT_SYMBOL_GPL() for driver use.

Makes sense to share this with the drivers!

I do agree with Sashiko here... some kdoc would be good here. I'd
mention that the helper can free entire frags, and that the driver must
account for that when recycling its buffers. Say, if the last frag only
contains the FCS, stripping the FCS will release that frag. A driver
that keeps track of the original RX buffers needs to account for that,
or it might end up releasing the same frag again.

We recently fixed a couple of bugs in mlx5 [1,2], where the driver
dropped references to pages that XDP had already released.

Not a blocker though.

Acked-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

[1] https://git.kernel.org/netdev/net-next/c/4f7b3d64ca10
[2] https://git.kernel.org/netdev/net-next/c/93f42aab9212
