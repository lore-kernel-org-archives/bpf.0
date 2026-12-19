Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712836;
	b=Y7saZkY5NWx4m59Qy1/qOFgSFnzqN2TS+JCysaAyBnlVhQm+VwUVK3UsAO1/J+FKRwYA
	 xVD/U9X8vcAl6Qr4PQB6DpEC7Y7s8KSGpKYN/YEXFwRfgN0mVdYfVxWFnRIrk1u0qn7jq
	 caf09YLZpbmQLl1mkmbmoV3FbTb8EluxgHA7yUP1/69GfO4PGtKswlVtUCGNgRELCgkEw
	 tmZ11U2ugsA7iBhByiWQiixXZNMc72mb1nyUwFdB1OaTXGnbzoZIs3FPMLLp9mY66JiRo
	 6/oFUdHTWCdCK6R7Hixo9hnS+2c6TRsEi0pdMP6XP80kEUQ71ZidSliTMXVZGtObOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sP15RWU2QMifh/QqelDw+fklqVMQ6NGsYFFRoGTyQ5U=;
	b=MivJIvQqGFUikLzu0DagU3VOejCm1g6cPp/Agk5HrynsvuBZ8xLEe5p+16310DtKnPoo
	 sc9rwb50QrR+KPEV78BhDGDuIS1kHiBVrK9WXVkcJ5+xVkB0+dvNZ6l64m+3DQfk2kF3q
	 wSC0m4FIt/kzhWWFzwe9xgNdiypayH1PJTwo+CL8TEb1r732SOzTpDMMl63p49UZaeYdj
	 PBdJpB/h03stXmKfMxr68KMBagD79BwnxQZ26Mxyp6q9GzfkW9CF2B/eOY4RINvJwd3Jx
	 OzQGlyVkcleIx6COzptOngM0DaU48ExnEf7mm2J1L8fg9hWwOq3XQkUG4C4MgpagT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwAecsGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03033606A32F;
	Sat, 19 Dec 2026 20:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwAecsGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77C61F000D9;
	Sat, 19 Dec 2026 20:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712835;
	bh=sP15RWU2QMifh/QqelDw+fklqVMQ6NGsYFFRoGTyQ5U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XwAecsGvTKvngR47X+709HpVUSOSiJlIohBFJDCQAIPRJtmyxZkbzcnP+P4ouoyA+
	 XpIaHR/VOVt2WKgynontuzIQt6XbZOVS7hnqKJvfZvfhPjGmdwcnfrc0lSVRY40+k7
	 4gs8nJdGZTyusjNLJu+o9WSHNSi1Riv8hUU1kBwQaH/lT6lf1bEVeW0vosWVP72x9S
	 M/+zds21HizITAdbz7mMsk71Cv4hld7UVw8h60VkHb52OOvYBFJOwzOiLSqCzaH83N
	 k0aaVzl36Q5iyy6sEjzrpSyLSHC/w18+2/kUqXFJ4vhefCeqQrS7KPz2eZ4KUHNGWW
	 6oM6f+8usE9mw==
Date: Sat, 19 Dec 2026 12:40:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: valentin <valentin@devling.xyz>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov
 <razor@blackwall.org>, Alexei Starovoitov <ast@kernel.org>,
 bpf@vger.kernel.org, netdev@vger.kernel.org, Andrii Nakryiko
 <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>, Jesper
 Dangaard Brouer <hawk@kernel.org>, Qi Wu <shijing.wuqi@linux.alibaba.com>
Subject: Re: [PATCH bpf-next 0/3] bpf: Fewer and shorter RCU waits for tcx
 and netkit
Message-ID: <20261219124034.4a994f81@kernel.org>
In-Reply-To: <20261213215709.286145-1-valentin@devling.xyz>
References: <20261213215709.286145-1-valentin@devling.xyz>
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

On Sun, 13 Dec 2026 22:57:06 +0100 valentin wrote:
>  drivers/net/netkit.c | 7 +++++--
>  include/net/tcx.h    | 2 +-

FWIW

Acked-by: Jakub Kicinski <kuba@kernel.org>
