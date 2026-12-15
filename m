Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361206;
	b=2DAIORO0sNdIW4ZW28u07KPmDINmCqUW2/cuisVZDX/mR2V8/9MtLAYPLqvgeqtvVT8w
	 UuMrv7vnHhoSPJUNguMzCi6LTTRX5KKe/aa2LJqhs6EzU4vMv/7esw+xCwymyU4PVXHG9
	 +dn7b2DO2Waqg/Uhj5/kHXaUDlQVyt8cj7YoTKX7OaY9M8G0TC8GaxOvzkpyzYXhN6yGk
	 MaLarvfjsJy4CpwgQDcGW1/mJj/ClCqWA64+3HFnzEGSV/KsHHztjnEoDAXF1G94FTxwl
	 Zl5PUKk6JW1vZkK9oE51TbTxyUwKD65hQKoCD/jR9GcK4KSB9rZidR5QO3Os70scOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u+Ou8kKY4goS2mQNY64Z8I6zG2KjYFX1Y00KbfTZfEY=;
	b=akHLmjWmLuNENILSix7Ts1gsJ8jvJ9F58vuKlvFs3RV0GA5dZGVVXgrHOqhmQzoMcIhN
	 pwWlvQHmG0ZefJDyDKcHJaSumIyNVqJxqjTVbvTCfaR62ss1wR23c3AZVifXJhsi9tzFF
	 J9iE+hv5s3sT2LEhQXpGX2xLoz34XlbqYLx8HhVO3e5eYdYdwpBXKoJGJUudi5/SEaK59
	 CjnzPC+n6yveeIX+8yRO+mQFRJKXL5snzvh8JiO8JWXPiDFvvn41nDU1opTy+pZdqz0Hp
	 3AuKUKVWGsxu9ycg0aqdcryNh5vS77Dyz3TJQpSUwf9LaAVG+mjwJ7wb7xTHYu9NFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGnzYq7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926AD606A31D;
	Tue, 15 Dec 2026 19:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGnzYq7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6654A1F01564;
	Tue, 15 Dec 2026 19:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361206;
	bh=u+Ou8kKY4goS2mQNY64Z8I6zG2KjYFX1Y00KbfTZfEY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UGnzYq7KaL5xCvZtOWhFer9A6ptCcsqZNUe/asjQCnahUqEa71Bq6Z/5twsaclGY0
	 PLvE++vpTiJ9wM8BBscoZlzxZ2yaOrDjIhasHPXFEeXl2p9yKz2JXVzhI+HWen557h
	 O6o5dpJe2OHNd1IIT6BYsT3c4QnkG8ake849SKnfee8MegiaQWVim6Y+yZh8z5aqWX
	 k2QE9PGC10uUZv5XpS8dIK0ogiuvGfiMZYUBD9OI9S8ZY7PRmAz7RYT9p9IsoiWjfl
	 c8DMxiapx+CRUGhOoo/r/WJIm+/IUfwK7ByKR6D1onuofGavkGqRVMvtjkxqZC1mH1
	 lyNKwkSV5TMSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A79392ED15;
	Tue, 15 Dec 2026 19:00:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf 0/2] bpf: Reject a pointer as the offset register of
 BPF_LD_IND
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179736120489.607535.11089707053517981048.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 19:00:04 +0000
References: <20261215112147.1966114-1-luis.gerhorst@fau.de>
In-Reply-To: <20261215112147.1966114-1-luis.gerhorst@fau.de>
To: Luis Gerhorst <luis.gerhorst@fau.de>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, shuah@kernel.org,
 john.fastabend@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, davem@davemloft.net, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 15 Dec 2026 12:21:45 +0100 you wrote:
> check_ld_abs() lets a program without allow_ptr_leaks use a pointer as
> the source register of BPF_LD | BPF_IND. A socket filter then observes
> on its own socket whether the load at (int)(src + imm) succeeds, which
> reveals the low 32 bits of a kernel address. This needs CAP_BPF, or no
> capability if kernel.unprivileged_bpf_disabled is 0.
> 
> Patch 1 rejects such a program with -EACCES, as the other pointer leak
> checks do. Patch 2 adds a selftest, its unprivileged variant fails
> without patch 1.
> 
> [...]

Here is the summary with links:
  - [bpf,1/2] bpf: Reject a pointer as the offset register of BPF_LD_IND
    https://git.kernel.org/bpf/bpf-next/c/fbcf1d1eb51f
  - [bpf,2/2] selftests/bpf: Test a pointer as the offset register of BPF_LD_IND
    https://git.kernel.org/bpf/bpf-next/c/1ab2b4b0c533

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


