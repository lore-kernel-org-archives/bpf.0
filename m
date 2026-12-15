Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324715;
	b=fZlMep3iwRGE8vA7wNBGPmNrcrjLxsYH1Pzpuy+qPnbkroZe8mq2HN/SlLfGn6Cup4e3
	 U8VHz1Sw4+A9cXz/68P6uDw1eckZ8rmSkph1o0pvrPF0p/UWxLWHxTjB1Xfbob2FN2jT6
	 T4kH9adPFKkq4qON4ZXkv4U4re1Pao+m1JY+7UOXV1wyA0bJnCIZ+9UyBWipgzop83Ce1
	 qPwwfNyaZzbnRmH9TjQAowWAvgBL+UiYNK3NFI5NtenHEhZPQ9fltAM0cHT3i1Ydq+0RG
	 OEYEMSXzk6bXRhIN+MqNGAZzJz2NcX69awkDWRLecCM2/0hztnTi6VQFXGnu4M4wT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=YIP9sEwIu7ZBG1yuY372AMB058f2M0vb2KQbJLtGRuAhY6hyNysAMNPDWweL12wnLZCq
	 a49SrUCgpJejwEIow7Gi7md+YIXNqY2ek2FxNCbGzNHjW7v4miCetAhw/LbvqzAf4oGKd
	 9GIn+xjY31bb4UZNudMhQdHZgmW3aWnxCzai8WI00VN5gSFxGurtNUdIICEMuIMlfq6Xg
	 cjc48NmNCEDK7JOD3syAzAA2CrSzt09P6qBuakhV4zGFHPeDguMkzkiiwwwE2N4pB7B9M
	 GPSOtVryOV/8FLpQHVFB5pm8q1jNpplajsE6Ahv519etXtseaVadx7xZ1RqeaoGhwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC3fapEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5ED606A322;
	Tue, 15 Dec 2026 08:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC3fapEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5881F00936;
	Tue, 15 Dec 2026 08:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324715;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SC3fapEW2uNFC6+R1ov0zzYJT8M5v1331jY4dNeFwc5qGnXSoq0/JeTy8OwOchFwn
	 zs5/mxKnZJnFsPhtbsWEZjvUW4xSpIVEycRQVqH85c61UWjIY33u6DfJHJURe17bVK
	 vLWpeofehVCWIGErYq41v3BuzraHzePBsQk5h5BJbOIWXG8Vu99T6wgsxYE3sErJxy
	 9qUXcql3MAWjK4PXuBTzJs9XT0l3w51op/UzHQZCGQQIMHxxdv/fHo14M4S/vvghti
	 vB2nRDXziVW+sD5mIWhbOln81fb6bAtiem90u7s8V0UuTdg6lCIlCN5d3JwwDp3+0l
	 y20pYZxsw6yfA==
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
 Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Date: Tue, 15 Dec 2026 08:51:53 +0000
Message-ID: <179732471391.3294.17878501813801075374@kernel.org>
In-Reply-To:
 <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
References:
 <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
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
