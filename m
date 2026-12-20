Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783548;
	b=JNmM+NMZCQyMGJB+ahqmCTI9U+fWtL+N8sNft1ccjCHGtWW7GSmgqnquBrSSiWUFJVOA
	 VRhV+7UbJsIvPYl+18xk+SXV5mMiIQ0VoxjlJRg6Rpn0xALfrJ7TianfX9b9ba4ATSsEI
	 TldKO4sJOfQmk73BBjXVmkQd/PPXc08KpFsqidOZDq8KE6CIQiwpTf+zlhTOA35nMMMrz
	 2xCJznNvL+gTQuTWjU5eO13UPSOVaBFXEL5X/csvq038BgCNUrowoMAI2NNZ63XheX6a7
	 AqmNGE3IiH0Mx24kfGfIu/iJFPaI2tFTheL12zMdhGbsS+ebKjajIEoqOgeShWUBJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7coXRuiAwtT1KA7tnsv9nyRYqcaGkhhAZZ5FVEKdvE4=;
	b=vonpWADNQpVJsmCVMHYR1iHNiPjqkGPSHi9fFWIM75IPCtVJ0Bbi24HXsR+uP9AQCNiL
	 /SElGVNFsujPLg59mYLgBkVLTPjfe4qgTx5YMaHLeOqVHmpizZUZ3VKBxjNzyxzmNGK80
	 rg5BYdmDEVaWT+tVRL9jE8WpOsqC0TfNYmJ1i8TszIsBd4N+R/z0TQBctdmy+4bp0L8VD
	 nnhq9X6hGE9tOuytnN9KGpy7IJywZNfE+jdhZ/EkzVPjmZ99EhH5xZzzJgkx4awYlib4D
	 ZpyHgGYEneHriQElziO6K3X1tkZX6jAZ6x6J35UTi6ZSL6v7+ej6dMinCMINMd+Xj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTrK9r8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC428606A31A;
	Sun, 20 Dec 2026 16:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTrK9r8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8431E1F000D9;
	Sun, 20 Dec 2026 16:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783548;
	bh=7coXRuiAwtT1KA7tnsv9nyRYqcaGkhhAZZ5FVEKdvE4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cTrK9r8pyPM3uJQPLwf/Zy2e3bN403MUjHnGix2PWzFub5RtQLUYDeMfCgIG6eJmj
	 DY2uFTVdQwv+eOdCqMqPFCgFnrVOwff0Du0RSjpK40gwWTXH+Ytkgh8mfAZaPLNRQj
	 Qh+dHWKNFz/hRjeF1NweNADsxObMZLdS3ARALS4qw+S0+ZUceNi0/5PsuezdjdKIcb
	 p8h6g0pFb5DfjYcFz3rPoxIlt2RGvQrFsvl5ZJ/QOy+NqT+FmQgmQYKUYAuBM2nZWz
	 WAhM6EChZtvHNx27HA6iS75vDf2AyzrJpFl4ZCcbt54Rp2eOqYUkQoOJdZovcDQj+O
	 JWh3WG1grUxdg==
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
Subject: Re: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
In-Reply-To: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:19:05 +0100
Message-ID: <87mrq0ncw6.fsf@all.your.base.are.belong.to.us>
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

> xdp_return_buff() always releases the fragments and the head with
> napi_direct =3D true, which is only valid when the caller runs in the NAPI
> context that owns the page pool. Drivers also need to release an
> xdp_buff while tearing down or resetting a queue, where NAPI is not
> running and direct recycling must be disabled.
>
> Split the implementation into __xdp_return_buff(), which takes the
> napi_direct argument and is exported for drivers, and keep
> xdp_return_buff() as an inline wrapper that passes true, preserving the
> behavior of the existing callers.
>
> This lets stmmac use the common helper with napi_direct =3D false on the
> teardown paths.
>
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
