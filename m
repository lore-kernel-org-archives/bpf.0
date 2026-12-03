Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269206;
	b=CpOlGaVxIip/BjILSTr+qQRq6I71l8yyA9n9FF9Osc0waE/1dGlIBSpfj1lPHFXmwgmT
	 QDS+Mt7pFE3F5NcUVLCZhezHAg8PiBsuOGwsp78MlAV8MEtmPpDDXdooolo2gfg/48KhD
	 dFhEYjlLQlvOojNRkd9jvf++VLc4seXCyUF9aWjRtryU6gmxW5BriwcQzuOF5uyxSJEgY
	 UKRDZMhB537/cKnPQaNlvLOiLVwjXDFSifCDd4Fl1gzp8XJk29i8r3sN56HfQLKjX0eqI
	 sLqJ0pwuAaDd4201mwxm9g89sAqosoo8CFynpsooBiT2ZgR3cZJCo16b0gaufiBg+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FUp94n84Yp0d766lcIOz9pRAfa1w4vTsanmklkcXhZQ=;
	b=iCGBrE1AmFi9DVfoYOe9RCw++9qjG1XcIu4uBQ3yf+Pv9G56ipTtJPbd+M+SDzNqaVSn
	 AE2tyTtbjxNXesv/+XT4zX5mptzRTgoVAcqUoz1mT9tonP9om8tALrXC7Iz5VMShJcH9t
	 MWdh2w53SGVYBPUU6MN6nuNbpERMv0re44T8AQFHNvg0/3ptRSXdh6zLVNpRE0ujHxfIf
	 oYk9v709CI9zJPMj/EP+R8RgQlbU0VPFlQb0iByknDUdqAmA00hPnMSB68qO6t7yl7uRH
	 ENWv+Pr0iS0Lgew0JV72u0hApLMkMh7RMzS6TRxaMsQPw16jPMII+Nd2xUuKd53Ws1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feecpFu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7F9606A32C;
	Thu,  3 Dec 2026 03:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=feecpFu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5831F000C1;
	Thu,  3 Dec 2026 03:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269206;
	bh=FUp94n84Yp0d766lcIOz9pRAfa1w4vTsanmklkcXhZQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=feecpFu9ACv1hrI63hbWoNhXeQOMLLSEO9i63cGOnq31EeoGjxREU0yZQBAmLE9zz
	 3oqNtE0/9zU84aovafzXw6BjVhUF9Y4F4Oq8fd+jDREClBhZtwPsN57LT+pdr4214/
	 FxC7f10g7MI8JlwJO/s3yXx7IQw3w4pRtEq3iLYbV9anSrOECLSH0nxZB9bUB8wXbn
	 ucl8RoZ2nPveY9RPE3GFkL+YjnujPZzVcDclzBFyZafFZQugIKryttn7otqc9u7V2O
	 0Rn5k9FNqWIGs7gOLjOpMs3IdSQnbk1U6NBh++5UtfC8cjiT1eG+uHvWn/ZCP/8LF/
	 p3bkr18o/rMag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 349F83808236;
	Thu,  3 Dec 2026 03:40:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf] libbpf: fix return value on memory allocation failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179626920500.2339381.8804018354441726136.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 03:40:05 +0000
References: <20261202180700.3830233-1-bgardon@google.com>
In-Reply-To: <20261202180700.3830233-1-bgardon@google.com>
To: Ben Gardon <bgardon@google.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, roman.gushchin@linux.dev, laoar.shao@gmail.com,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  2 Dec 2026 10:06:59 -0800 you wrote:
> From: Roman Gushchin <roman.gushchin@linux.dev>
> 
> bpf_map__attach_struct_ops() returns -EINVAL instead of -ENOMEM
> on the memory allocation failure. Fix it.
> 
> Fixes: 590a00888250 ("bpf: libbpf: Add STRUCT_OPS support")
> Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
> Acked-by: Yafang Shao <laoar.shao@gmail.com>
> Signed-off-by: Ben Gardon <bgardon@google.com>
> 
> [...]

Here is the summary with links:
  - [bpf] libbpf: fix return value on memory allocation failure
    https://git.kernel.org/bpf/bpf-next/c/95d104a5e26f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


