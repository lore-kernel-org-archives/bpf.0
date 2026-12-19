Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698448;
	b=o4WYNrmHzMQLNkJ4csa5pC65FvlU1dW7harsl8+aFZCDZWOsjdG7/mOXRLVHlnzPyKeK
	 gNIc5GrI8G/iF1n/AzqyHusaZRT2+ciy/Q20bo/Ss0sIxIwfYkxsmbD+3YLbmvTX04w7O
	 WEvmJJ3hbTn+TEz2VikCmDQ31vOnmw/w7jRuHWPSYrjG+6mxfy2gnCskeFYloMQh0YkYY
	 tQZLnoL7alvi2JfJodnW+Igm5UC5C/Vclw7fZQ8M8HONuEKmbEGGMF9EwUMoCfsH6MP9S
	 5Rsvrht/F7sKApwaheF5YAiSreUo/K9tXSg8NXNq4dcRK4PsrqcL3MRwajlFHtHfYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698448;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=d+4JirOoVpaKfz52HViscXxaZbFEXwcRHtm//JjN2Es=;
	b=qv/3/BESe4cCVUapKARoPF0meo3NvydntaYBszUc5Ur65iPiUxxH/rK8gNvnbHlNcbbf
	 BJl7P9diiD4rhlu2hNqaVtFVrKlivYoSO/8qtWS5bCQvgAbVEpzyPMnPdQzlvm+QBp4y3
	 nEgmxZL0cvH0UdgPy+Q4Cfucwd5c6lu1h3XtS6dCH/g16FrS2iAmhN4jZuh2/b5ZtMM0v
	 A19T67dHQWKHZdjMkEbAh3fuC0EZgcNtwPZURW4zNRxs9Ryv9wiK27RgUhRnTYvHU6pi0
	 lQEsAbycioZ6v6iFvmWT+eumU2AF5Ex9GzKNVCIQ+fe7C0E9mEnnWMXTakORqb00EFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="irSAmZK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1CB606A6AD;
	Sat, 19 Dec 2026 16:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irSAmZK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B636A1F000D9;
	Sat, 19 Dec 2026 16:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698448;
	bh=d+4JirOoVpaKfz52HViscXxaZbFEXwcRHtm//JjN2Es=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=irSAmZK/o7RQz7ueMstjuJBIRvFzfz3j/gIZmcCeQw9YKuVSxL6glAcYNwhmxaJpe
	 SKlAd9pURFJtkzDWofqavLBwQ02uSapwqGS/VPPEO1ARAQrH5PenxgAaXrlWdI5wkm
	 Ja6DMrUm4/YPjezsAjMPQQPnP1ZBKhjvMhpeVpHETBuW/y9yk+rRBD491r4ykL0XUA
	 KBN2gs5T9t42pcWWsx2xGikMSTvLQwr8m6CgYxmOdRszTD3I9r3VahCWC+EfL/6/a5
	 T/NhF9Tcqp/HdXHTQeYPspZOOMsGVgOkK8OA1q6PKP8g62/7374XYLU3MCTSUUaaqN
	 HeztA88tH8KLw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB8539D0C2D;
	Sat, 19 Dec 2026 16:40:48 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next] selftests: net: Add missing system defines for
 mips
 to bpf.mk
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769844731.2390732.13994690603761803315.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:47 +0000
References: <20261216151102.623525-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261216151102.623525-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, skhan@linuxfoundation.org, tony.ambardar@gmail.com,
 bjorn@kernel.org, tsbogend@alpha.franken.de, matttbe@kernel.org,
 paul@crapouillou.net, thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, linux-mips@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 16:11:01 +0100 you wrote:
> Trying to compile programs such as nk_forward.bpf.c for a MIPS platform
> fails, as get_sys_includes is missing some MIPS definitions and fails
> with:
> 
>  In file included from nk_forward.bpf.c:5:
>  In file included from usr/include/linux/ipv6.h:9:
>  usr/include/asm/byteorder.h:17:3: error: "MIPS, but neither __MIPSEB__, nor __MIPSEL__???"
>     17 | # error "MIPS, but neither __MIPSEB__, nor __MIPSEL__???"
>        |   ^
>  In file included from nk_forward.bpf.c:5:
>  usr/include/linux/ipv6.h:126:2: error:  "Please fix <asm/byteorder.h>"
>    126 | #error  "Please fix <asm/byteorder.h>"
>        |  ^
>  2 errors generated.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: net: Add missing system defines for mips to bpf.mk
    https://git.kernel.org/netdev/net-next/c/df7950924851

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


