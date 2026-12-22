Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979447;
	b=oHTw6cEBIEg3321GkESrzQVrQwfe9hoiDyy4cV4wmKD3HFdQ3z/cupx5Bng4qIk+CVzf
	 P2puAXT3dqjBF3ra8zq8zvOxKbA3o/kGsqaEz7NIolsOuOFbVPMmIpBVLJhN6SqiEYN/A
	 HPHes3NWU80L5uJS2x2elI+Uqg/1UlNWhLU8klyx3EcnR1gZOBoucVCtYxfVXiV8jpwE/
	 VFnuLkPY9t0q568jIZcl/ixHP5jVs956p6Tj0vGLW9vFw1JPZrncwrJb5VR73t7/Ofngc
	 ZQd7d9YTBTpYjBokfbBWgBzOMwlhiAtK6x0zVCEtRnIP4ENiBTQ/i06A6eIP5VZFNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TJsA/f6P9c4ZNnHzkX18KWOOcbrz8IODOpuc1utzDZg=;
	b=IQhGNFBlkYj08eL2NDvXcxQLII2HAFmOk2oHY1fMKD1LAil8cu22n20s5N6xsnBt9dn+
	 sFflJkFJP8Y+tJ3ZiwXUSwDsYV6Plpf4EbuJKx4K/BhxODx5SVeELx42eJRGNxP1uh0Fg
	 +yfJ49JU9BDG5z8BXB05qdhjlQVHBrzdQdMCOGAK//EfHOcqsA7f2SmZLWG1tQtb3naM7
	 gcir9+rvVGMy3qXMkrAJXJvpnXufcE3t5Od29ky5Ybwbag82Ivts9AM6VxSLHK4E1hTo2
	 dyTPLIH5msdR/XafiWgm0ayZNFOHshcQ66fXnjjWRCgACY+NvXnhAS2Fu2Fn8FB9okg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7m9EcJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EB9606A31A;
	Tue, 22 Dec 2026 22:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7m9EcJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163D81F000D9;
	Tue, 22 Dec 2026 22:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979447;
	bh=TJsA/f6P9c4ZNnHzkX18KWOOcbrz8IODOpuc1utzDZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E7m9EcJlyhQ+2j7c3dlx4MbYQcbdjQ3z9tSKm09/f1cE6WMDQfRgSQZlhiZYbiTNr
	 VqmioiX3uL/NyhYGGT7DI02borCgHlp1aaMmkJ6Q1U3k5BHLdG3tBxIvGWfjLUvcxY
	 OILy1GxbimCnx5JG1RYGrw+KLdjBGHk7iAmrbGRucjxsAHwDeQaMfV9Np0OSJ0K7Yc
	 njb98Rz/e1aSLkRUBYo9+bRhZa4FtH39DDzCSPfbcvzT7h2jklPGI0i9xaIpCQRaEU
	 pEimYdBR+sYant3MgNVCpLlXWjB6ppyujk46uTjQzaRWj8SY23D0/flSS9vsmnlHWO
	 CDieBTeZ0CeRQ==
Date: Tue, 22 Dec 2026 14:44:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev-bot+sinfo@kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <20261222144406.278e8e8c@kernel.org>
In-Reply-To: <ayEEX-6Dr-4Mw2F_@lore-desk>
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
	<179732471391.3294.17878501813801075374@kernel.org>
	<ayEEX-6Dr-4Mw2F_@lore-desk>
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

On Tue, 15 Dec 2026 10:11:59 +0100 Lorenzo Bianconi wrote:
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.  
> 
> This is a real issue reported by sashiko

You're not really answering the question.

The patch no longer applies
-- 
pw-bot: cr
