Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507422;
	b=TTfwtILQkzMupQ35pAdqUxO8fadyctB+GpjWu2ch0W1/lvjczEND8XVwrml7X6ShaI1y
	 Iow2EpFS3ioSYBudK5tdqXyw1eQrpr75O9zYoYcPRR4/QPMfvoIkfqYiW8iGCWJvUVHDw
	 sCEnGGhrjSqCtijqxGGuJrtmMZ02ZB/IWZ2+VzA4Xa5tvm+JROmNeicKo0wD+3B8SWwwv
	 Lfwv/H+bK+JS/0qZ7jEtPUcDz2OChh6FwPvki6aUucVhdluII5uh50tlFJas94iomGGIn
	 Yke04YAAfgoZpTrdwU4NgWixq2YCrKYBsE8SHPsrZwxK51FDBJRT6+r1bTyNvOQZNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z5nSG+PdrPb4uzdD2OcQk56Fk+2wKZGwEIvBfEjCyw8=;
	b=LqZV+xhs2DLJtqcCl6IHQkV3wF6xSAAQHcwuywYKrW4XppZxAHECxaHVTAFg7sH0zqYw
	 oDrJ1YnaCM/4PMH1HrneruDW2FoysWY41fhOk+iGBvlMCSxDzchXwAC3cWQaSbjeiaOIk
	 pKhm/TnS3CxplfL0yDOWel03bF6Kr3xmQ8dFQZ2YPFBk8sdKa73mENnbwQZzDVNDcfXJI
	 xPnRCemBSmQvwSQAc6Piu3dFSGS8HcTLW6/ZBTEBtaU2gitIRDqgTgIRleNPdjVWR6Umz
	 hP0RY2XFMHpwT0cohjYXA4qFIQbzAhNcVz1hRb95rRrEyPt4wds1SLDauw1qcOet+Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTVcIr92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5704A606A31F;
	Tue, 29 Dec 2026 01:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTVcIr92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D3F1F000D9;
	Tue, 29 Dec 2026 01:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507422;
	bh=z5nSG+PdrPb4uzdD2OcQk56Fk+2wKZGwEIvBfEjCyw8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mTVcIr925X9gpvgAmIIK9G2qjeOeJ/sewoia0CXhuwFvVDXIoFDtUarZ84T4Rw8ul
	 G9OngJcki1G8/Zm7SqCtq14N5uKxXxOXWP/nIbSei+fayCsJMD4XDvg8zDxhtY2hqo
	 TvQxldmbYf8Q5oBtjO4oqJsL9xX0hHocETKxEaf9gzi1mT0KVOy/m1xUXxPRSYryM/
	 1JgOyK54eBAkb1AjUoMLj9oSLr6edLhLg2WdOdVco/NSiRbhQI263azwli8sQ5Ls3i
	 RaqjMHm+DgwPPmbXwzdYUPDcLrBL7sds0lSrmWGbbw4gwWXG5UYU4+Tu6fk0EDFZX0
	 uNuDYS0B1d5Fg==
Date: Mon, 28 Dec 2026 17:23:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Valentin D'Emmanuele <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Toshiaki
 Makita <makita.toshiaki@lab.ntt.co.jp>, Toshiaki Makita
 <toshiaki.makita1@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi
 Gao <tianyi@cloudflare.com>, Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan
 <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/4] veth: turn off the peer's checksum offload
 while XDP is attached
Message-ID: <20261228172340.5f6d3440@kernel.org>
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 23:41:03 +0100 Valentin D'Emmanuele wrote:
> This series was written and tested with the help of an AI coding
> assistant; I reviewed it.

As a rule of thumb please do not submit more patches at once (+1)
than you have gotten accepted upstream. 
