Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094607;
	b=cmTgdJV6lYiJkrQpUs5wRXn/3jnSMWTXh2dfGe/jGPM7Y8pEf6wbp9ncGw4ZgGiDxUa2
	 w4xfIqbNe4x/nKci3+d/rlQirC4cUTzfEK9tzkfYyl+0S5CkutQN5zW7YrgtEdUyvCfSs
	 2CLeOcOKAKqqHq22hfV0XYdTPdQuWdbPBoyJi2OlQG8qXnxEJNHykva9wnabIIFi+6SQi
	 bSy2a6+a8gJwaH/Xneym9xypW1hx7tiQ0W84W8YflBH9d/7BKbXbqTpoq8a/jbi1Bq6Pg
	 E9/4Fo7X3GCB9e6sRzM8Xu02nFRI572CGgFSRYFnIXlPyrSZx4iHBI4MumutJfuaa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Xz9U/gIc6dcnMHm769jOr2Ucgt4iQgTObk1w+vArBuI=;
	b=r6KKrLcZQOydQ7Wn8HAlAsjWS4YQJi/G+A9zpuKlrlyTd/GWy/FhsG9NZS3uVc2R3ED/
	 MyMTYFwU6WwBVtwQaSOLntv3Atfkv8Gk62bh0uA33Ayh8NLPhaske9JmqwWSaJYBYsBrj
	 IunPr5lEzj0Zm5zMiSgAJBn65eaTFKRc96TFO58TgUrYGlMWzb4iCYzFYIpOiEIuJrk4t
	 4pysFRLxK9vXCgbzNs7nyVtbXYAw0cNBrh7/a54trcxbUHWdHz5SV8GjaLV8JDKOMhw0g
	 JoJ4zJfljB4nskb7+AIafa4vQIoJ5b6P93u31yzEINu5Q2QADFXJtrHUYSVF+qYBlkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JA4VqBgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF9A606A31A;
	Tue,  1 Dec 2026 03:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JA4VqBgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0501F00897;
	Tue,  1 Dec 2026 03:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094606;
	bh=Xz9U/gIc6dcnMHm769jOr2Ucgt4iQgTObk1w+vArBuI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JA4VqBgp3AZrF/cGMQffpdGRvRn+jSAjOw0sHmjCMhVAIPOeVIMewc+nRy3DyijqR
	 9EKzy23UwWpmlOmGjEUrPtAYhAML9/ospDIORLEJ6pRMimOBl+1Pxu4JdSQ2FWuYbP
	 W+zZSMZkMITRH8+RERgWW8c/NcD7rDephSNjJr9kFTx/S0b50+bxeQ9cld3H1XZj7O
	 r7MqABWt0PSFaPH12AKaPOyf+e3IFaMinlB6afKzQBG7m3iwXVq+Xb/rc8x5iKqswG
	 3PLueoyg991JjgKJ2dCK/L7EQdneZ/LntQn/kJc+u0XLYFc3V+i5H6V+2pzb8xgL54
	 ewMaVUB5AKQQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718B938068C0;
	Tue,  1 Dec 2026 03:10:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/3] bpf: account for local storage map
 elements
 memory
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609460525.4156623.5964409028968873806.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:10:05 +0000
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
To: Mahe Tardy <mahe.tardy@gmail.com>
Cc: bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
 ihor.solodrai@linux.dev, ast@kernel.org, daniel@iogearbox.net,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 linux-kernel@vger.kernel.org, john.fastabend@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon, 30 Nov 2026 20:14:01 +0000 you wrote:
> We started using task local storage within Tetragon and realized memlock
> omitted the memory used by map entries[^1] which is significant in our
> use case, this aims at making the memory usage more accurate.
> 
> v2 changes:
> - use map->elem_count instead of walking the elements (alexei)
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/3] bpf: reuse local storage map link and unlink helpers
    https://git.kernel.org/bpf/bpf-next/c/201c7e65f053
  - [bpf-next,v2,2/3] bpf: account for local storage map elements memory
    https://git.kernel.org/bpf/bpf-next/c/dfc29b069aca
  - [bpf-next,v2,3/3] selftests/bpf: test task storage memory accounting
    https://git.kernel.org/bpf/bpf-next/c/a6ba8c5d6d81

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


