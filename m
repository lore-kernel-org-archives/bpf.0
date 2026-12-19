Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709594;
	b=kzFjzjQoXWNA9Kvfrp65UICLDrOZUhahwc9o//oe9okuXDTaeJeouigAQ+o4eY38Wt30
	 AH2KL0yWJT8sdF7jrmfQk29oiOvBtNQr7WP7vpr94q7MRmLMjfXTkyRETP19yz1B4CCk1
	 LnlH8ebB66G0sSX7qgdTCd7ql0ylHc0YmCthIiYI3zNOyYmkhu30ndyGUpN2PkBgRBt8a
	 1yOus2NcK3UZA1QAxQy2CrIoNOxofXhlWzJC9SArp5QrditQDxmqZ5je1PQdEcettGVP7
	 +qFrGl14ueGDGCLn66IQ2H9uYO0dmgWn2jAARVZ+1Cqbz3WtHy0m2yRMKLT2bXY+uvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709594;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7bJmklkfiKwTLGqhy62KcNkNzEmw2w1FKNcZ07wzzGo=;
	b=onjwxD+eYLTPNnSq/K7D1vxI3l8QufP1COnslNvwAENTuwxmgRZpKpcbPijNYyB7KE9A
	 tUxtB+TTEss1+UOBWMK212Zzylo8TOHeVfVoysd95R6lgpszhcgfONiMw/HgQRqGII1FD
	 r+EvtgONjFK3hnXXJD08cHTewlrl1DKPcorB3Nc67rkuF4OBCTmXa0u4LQdL53ZYHRk95
	 MZHNeG0Ii44958ZfgySNGCMWSf0pmcFG65OW/xvsLxEimbcI37U9cyK7im7D6qXo7tvut
	 LLIMqau1KByJb0GHyVR44htIujhP9TjUn9Q6AjtdOKtOkrlv2KaHrEnUrwNpHCAkg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNpnDmXF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C5E606A32F;
	Sat, 19 Dec 2026 19:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNpnDmXF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CA01F000D9;
	Sat, 19 Dec 2026 19:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797709594;
	bh=7bJmklkfiKwTLGqhy62KcNkNzEmw2w1FKNcZ07wzzGo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lNpnDmXFeSEm0xupZb3yn/r39QftjH9KkYXgy2jWUQz3OpDQ0cH+uTYee/Ph6zO7c
	 ND61YIAGxIIa2WiDpvOGC3XCe0Y8yudGk7KGN7qNCcKAam+JhuJ60B65iJifRZN19+
	 sRrXlIqVYLj2Kk9ymjfgHR22U1Xwi1dBqpeceVbdYemofdCWJJoppRxH1mr1KcPz51
	 xpWYxMtRjZ96QSYziLDqwQnJjKJs+BeJH7jOI5QKzn8CVRqZluF8xp6sxK3ZlU/rLX
	 BgNG6KEkiozpzWVo1VP28GcYyWoAbNWhZQPgTp0jDjXQn1Rn254TGdMGVotq69vfHo
	 jR3yPgCXndcIg==
Date: Sat, 19 Dec 2026 11:46:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: shirzady1934 <shirzady.1934@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>, Alexei
 Starovoitov <ast@kernel.org>, netdev@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net] net/sched: act_mirred: orphan a prefetched socket
 before redirect
Message-ID: <20261219114633.22c280a1@kernel.org>
In-Reply-To: <20261211204225.478672-1-shirzady.1934@gmail.com>
References: <20261211204225.478672-1-shirzady.1934@gmail.com>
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

On Sat, 12 Dec 2026 00:12:25 +0330 shirzady1934 wrote:
> From: shirzady1934 <shirzady.1934@gmail.com>

kernel patches need real author name for legal reasons
