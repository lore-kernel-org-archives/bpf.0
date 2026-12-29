Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571186;
	b=yBMnmXrcJOroCBxgrBDWhmFxM/1udsWUeAUi8HWp+C4MAE40Sh8mEHiaLiLCJm/Ildk4
	 bWaMrb1R/3AdflCZyX5wq3Q7vQ+npmCdWC9frvxxcM9fowwut4WSvMkblvC7LVt2y33bA
	 z+srZ2r4P5z9a4eRs+fgu4R2ADg6winsLeMJNxEStiC5B4BeYp9+hknk60y9iTxSARWuP
	 R+axqlX8tEmKWJuO5fTOUcszKAgMhIpziriRGg55ioBPNAjOlrmElQhqir4X86gXpj73F
	 X0iCw6HLaiyyPKxTfbXsZnKLy52z6AmFFZVyBq7lGZzDfT1+5RNb8rpvm6wISNRBELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571186;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Ln0Q9btdCaLk0YrTtsgu7MlLCmD1ZsfJWlm9kHk1+V0=;
	b=Meeb/42hQ4kVdlbC6Yp3vSWp+c9uF4KPv98S0zD6ZOwiNlXSJh3oYXFsAD+CaCJwjvYO
	 K7EiuRRg+fCE/3qcf+lCnidzyV/DzpO5irfTlN2JcelZy4jltgyFB5Bj4i7oUxJSzYTu1
	 dlA/iL+W7mEQtZ2heRvwGVIDFlMsykInwg/AdGNGaJmuwLbmXuaFGWKkg1en9sZxjC82e
	 0FRjE+zh6PoHfa4F2PjQBMF94YHcPf31TXXjQ2C2AjceP19FPHSp6/fXPMpwyM+cnRo6B
	 ffd7RR2xZcvwcohBTb71hCAePG+3LeZi7TKn+4w4im7c7NIc1DT2ArvwmNf+25HYcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Q+70no1P;
	arc=none smtp.remote-ip=136.175.108.211
Received: from mail-108-mta211.mxroute.com (mail-108-mta211.mxroute.com [136.175.108.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAABA606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAABA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Q+70no1P
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta211.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c33229fa000b42b.01d
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 19:06:14 +0000
X-Zone-Loop: fb9a85c87f29d08c9ed1455984283fb5da272603dd04
Received: by filter007.mxroute.com (Postfix) id 4jzN374q8bzWZgj;
	Tue, 29 Dec 2026 19:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Ln0Q9btdCaLk0YrTtsgu7MlLCmD1ZsfJWlm9kHk1+V0=; b=Q+70no
	1Pu+YwHSvUaW4v1MpJPesbB8gURNEOaQBrShzuDOwt4bzjoXvwS4j2syPVG8DrY/JwIvJeJaD4RD2
	P6ilREPlxAyojR5TEEchXrCMuRZ5rMcRJ+u8CsnpPaA/8BEsSjzxXl2XwqODMv01vBhbCXQaPF6pJ
	k/jMVk1C5WVxy+cgupnW3GD7tpMwG/xt2SPt37gOfWAkcGxPbC2zI9kOK1pImVat4tMfH72+netJa
	R2YDW7gg9yv0uPz7AYIrpXL0B2luSMTx/mbiH3jmvN/IFHcZhKFG1R5jJEPhZiIcs3K6pyhFtjxrg
	3mjEYOUidmJxVIsUFVcDdyYsKofw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xicWP-000000083Jc-13Ka;
	Tue, 29 Dec 2026 20:06:09 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Tue, 29 Dec 2026 20:05:48 +0100
Message-ID: <20261229190551.1142264-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-2-valentin@devling.xyz> <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Tue, 29 Dec 2026 09:03:16 -0800, Mohsin Bashir wrote:
> Thinking out loud, should we handle the checksum complete case in
> similar manner?

Hi Mohsin,

Thanks for looking at this!

Yes, good catch. It can't depend on the length though: CHECKSUM_COMPLETE
covers the whole packet, so any change can break it. mlx5 and ice already
stop using it when a program is attached.

I'll test this and add it to patch 1 in v2:

	if (skb->ip_summed == CHECKSUM_COMPLETE)
		skb->ip_summed = CHECKSUM_NONE;

Valentin
