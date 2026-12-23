Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031250;
	b=QL4PMso9R+PMCPHYbn/Pm+RRpa37CMMcdMRqXvZ/Y6pQPDfhGL4/GqgQ0qxuNhmItsXq
	 Kh/JZsETQHr7wirp0JGCGluhFEwFCbXfDi/9DiuLf35r6q/YDSRVT2grJi5FVnRc8FFDe
	 yynQwplunurbPyDuMgUrj/ETD6CkhJF4wmCV9MqqlAsPYYbiBe0OUKc9KE3dSloOM2AoY
	 rSBF+x9pzTgujWvUDM5AAh8gENbpU2exrqE8xja2YqfrMBAc5TaOumBqHAdhYDaiclJEp
	 8Put/ypDAX3mCIZKKsEqUWj76cFK+RiFMcln9sCAWMsq72CJ/v50Ue6uSq6Va+tWTTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=pePoSscqRhmboeU7E9UywT47IVxAQGmrusxaaqQAlTi8nG3tYyvSxtwANNs61uDXQ7yj
	 gcbU1RSQGmSduYyH3nYrNHH+HFr2OZOgKtutBaInQ3VAko2rZto3Z7MwcTlHGuH6/G50J
	 ixcGHt58jCPoZxvuB1uK0kelex2ut1Vh7GVqkNqXom49N8ZHAKUDHe7+4CG5fyfCqpro8
	 vvx2NRjVYJAEXktK8jPBwtUhZ2mZ05fi/t3xQ29ED6v01xFUSHxOZJZvhma6D79KBmsQs
	 UgiUVeIb0oNBV3oYfJ2NZkGRjUIkaZndaeKZWC91And3eZhjl5rmbSo4t90wbRKRXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DeOXOtp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D4C606A31A;
	Wed, 23 Dec 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeOXOtp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093B91F000D9;
	Wed, 23 Dec 2026 13:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031250;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DeOXOtp/2kd6+idG8Ik3u5XqFFqvnR94OBHpOV/+GzCNQfDjG5vfhUNOeRxrGt6/Y
	 A319eQhyUwf+Da3gZEgIi69NK0K8/MoCZWgqM6Znw19repJVDC25ABRV0Fw+zL1lI8
	 r0u2YZi2LihGrDqlURXTzwcoZkHXCJJZZhUMlu7UocwjpJ0BuLnsAgj0RL8/NbIQU7
	 7AbcORwAn7QLj1ctX3MNsqlYUP2gaIYG2z77at2FMErpmlbvX9QQwsdFfoHi8NZZTz
	 rh+PNQMpwzK53mF7WhnItjJFY1EGPjowrSKe3lsTSzrBG+kXmg82JosEkcisN+NMI6
	 R4VLxOz21R84w==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Ong Boon Leong <boon.leong.ong@intel.com>, Chen-Yu Tsai <wens@kernel.org>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Date: Wed, 23 Dec 2026 13:07:28 +0000
Message-ID: <179803124857.3287.1220194533431381083@kernel.org>
In-Reply-To: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
References: <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
