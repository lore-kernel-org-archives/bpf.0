Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039637;
	b=BWdBM2CbFYSeNWUgb+b0gRflcawow6iapr7B2tP6ye6qs8rTCBVpBnrOb+zOaF2w6bdv
	 vILyGlJwu2Wpr2KWj68gm5j7FKPy4qQKYH5zuc/lmQrkfJ38Ru2SLgwLpUmEK0cHXQNMJ
	 or/z0Sv/QINRqOEJQG6uWd5+ogA53g8laVJB6T0uzHLZDJUfxttMDhtAbr22LE3mZsAVB
	 YIfPLeC7ee4pJbtW1fTnveuj8VGQ3AaY/lUnYTQ13FyNvFFFlNo+vr+lPDgHTDmZ/VYEy
	 C65bCYDkr0NQEI4OaJK4Gaag7+NyQhEmBx/wU0x0l1k1SyHp8Ugmfr3ZvcAzUx4O54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ukTFnsPuZPYCE3kP850wvpFrODli1sJeZh7bRjU6bWg=;
	b=Jv6uMqqE7nAajAFQnD/NbRie99U4xtQvpz4vxyAlWRWRwdYvFeob2eOuvvaC+NSCwYfy
	 6FwxMpRe9V4dPjVQMT7mvu3Vf1i03p/b/6A2hhMytRTh3tMYpj087Mau1lya0BrmBLAjA
	 iLpOftIn9A6gJzzdarn3K+LZA9HDIBbuJrtYIElZAjpJ+1nP3EvBhzDZZnNCDw7uL8oFu
	 5X1y3gP0va6DDOpdYB3rVXm3Aq9DtPuFCcHO/QRQXDvQSZE19SafKHEnPtmiQkCTsOS+w
	 +WjZw4pkpnLTiLU8QYL8OGFeMy6e6qJ/UVQKtgM9pRTk7fc8HGV92IlKEwwoomIn1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxU8Vnwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F0F606A332;
	Mon, 30 Nov 2026 11:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxU8Vnwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B08B1F00925;
	Mon, 30 Nov 2026 11:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039637;
	bh=ukTFnsPuZPYCE3kP850wvpFrODli1sJeZh7bRjU6bWg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bxU8VnwoVUgBVZ9nFNPxhR3UsKso6pk4WycGOBViJtVLFOdf/KeiortoPorcm7Y7V
	 KhY9Uhw2xbKGPMIRIb5FvGHdaG7w2CMKMxyuiLKxirSEC3dZ02/omUuW0xkpgxlhX6
	 +VLM3BDWudm2CPGa8awAwXIizVGACqu8t6vDNSs06YNVLOftkk0GIF5wShW51trbAm
	 bLbBRiMU+OVIbGw/KNg5eD1Zq/P9bw+cWk1H92sB0C5vBnoZhguNYjysBxB1BUzocO
	 cTmJ3FhYLalVeksuCefI/nRK+O4rxrAeGOG/7DOkhBlmSitAHAFI2SVN/mTcicI2XT
	 ydq9jEdnu/dPA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sinfo@kernel.org
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, Stanislav Fomichev
 <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Larysa Zaremba
 <larysa.zaremba@intel.com>, Tushar Vyavahare <tushar.vyavahare@intel.com>,
 Jason Xing <kerneljasonxing@gmail.com>, Bastien Curutchet
 <bastien.curutchet@bootlin.com>, Colin Ian King <colin.i.king@gmail.com>,
 intel-wired-lan@lists.osuosl.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/3] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
In-Reply-To: <179578945993.3294.13218544631013207467@kernel.org>
References: <20261127142131.3527737-1-bjorn@kernel.org>
 <179578945993.3294.13218544631013207467@kernel.org>
Date: Mon, 30 Nov 2026 12:53:53 +0100
Message-ID: <87mrqq1qni.fsf@all.your.base.are.belong.to.us>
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

netdev-bot+sinfo@kernel.org writes:

> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was not triggered. Sashiko found it in its review of another series
of mine. None of my hosts receives multi-buffer packets in zero copy,
which is what i40e, ice and idpf do, so I have no reproducer. v2 says
this in each commit message.


Bj=C3=B6rn
