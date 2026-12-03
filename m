Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262607;
	b=dFxhFHr8FlIuCrstQbyerGXI6wTetEY/Z7XLlfqMQ3iiB/oK4CMEOvAx7pKodfUiBRZ5
	 7jODUSktzi8bk0s48AgBODBCa19TNe9v/5e/2jB7EHjk6HB9Q5udCotup8tZO3gokpb/O
	 IYOiz1612Q1GF6f7uK5EhWd9n/nMMOnlseptJE39JI/vfEnRED9wIGP1jXcLOF60dvr9M
	 Feho1vFD5gbsAJvDaLnQPNu1NT76/7iZ2Yu6Tzlzvf3A6FeZ2YBu6fhVW6iL4wVBARU0Z
	 +hPjYu/pATreTZB7wEy09EyYAjdcsuJ5JS7+jLoAy/KCYDvGZ2pYvqVcXjk24MfbT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EDkdWzIx3zosRG2P7FuLTgoK28a3VNAc71/NzN0Cfpg=;
	b=c4Pt2w79yqanrrOAGMwFWxHRZK8FKDPTW5Q/EQs1L1K4lrT4q3bL3yRZrgmdprIguS6C
	 3/Xin4QEfT9Q9SrSW/a++LGZCfRNBFNNc7rXyvOr4qEnbdty0tscvyvjARSGI4oImUZC0
	 X+fLHh4nxcWKICAGeNsmoZpvWPydTcFZs/lQfauOmfdwF9/p1xwn9mtW9y+AeItoDcK+9
	 qLVOoHrJWDknlt2yZ1ygJcHaRBKKXy58jT7P9p803KGFrZ5BMyBkGg1d1XZ7SMHnL4pqK
	 V+uY/dRMFcPIR+2D0QlQ4dIBOWQbjzvMOsFoE4LKDaLjZ/8dTgE4Fr4mJIWdcBH2koA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muyZhw28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FA6606A32D;
	Thu,  3 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muyZhw28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015601F000C1;
	Thu,  3 Dec 2026 01:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262607;
	bh=EDkdWzIx3zosRG2P7FuLTgoK28a3VNAc71/NzN0Cfpg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=muyZhw284YJQnb4PGyMUq8RhIsT1sX6Gc7LsR2vS3y7NoYuUrrZfeeeneNS3mTXVa
	 tDelcWQnzIy1/Mxn+kLz+a1oL40pm14ietcZL5r7xged3xivKpO3eqnhFVJHY+j/M7
	 JYe66cSYQuxVSzRfB1n0K6yz/Ldz4VPeqvZFKut7H0XR7wljwNoGcgS5FoWn4w60so
	 5CqXBpR3Dc7MmpzJAqUne13DNaEHUtDS+PzXgtJdXLP7faZNyFcljaGMMbpZuNqx8n
	 0sETdwfuRdkDXeVw7aTm1wmlXKobNqD2groY2cbGxhdTa9Ls5FLE8LmQ0KiQgo+9s5
	 pMRd3hs4UTjHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9623808236;
	Thu,  3 Dec 2026 01:50:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/2] libbpf: Skip host /proc/kallsyms for
 typeless
 ksyms in gen_loader
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179626260575.2292292.3404980986586755279.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 01:50:05 +0000
References: <20261202212151.1288936-1-tweek@google.com>
In-Reply-To: <20261202212151.1288936-1-tweek@google.com>
To: =?utf-8?q?Thi=C3=A9baud_Weksteen_=3Ctweek=40google=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, shuah@kernel.org, sidnayyar@google.com,
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 08:21:49 +1100 you wrote:
> When generating a light skeleton / loader program via
> bpf_object__gen_loader(), libbpf is supposed to defer kernel symbol
> resolution to the target kernel at load time rather than consulting the
> build host. Typed ksyms and kfuncs already short-circuit on
> obj->gen_loader in bpf_object__resolve_ksyms_btf_id(), but
> bpf_object__resolve_externs() still reads the build host's
> /proc/kallsyms for typeless ksyms.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/2] libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
    https://git.kernel.org/bpf/bpf-next/c/27e9c99f6fef
  - [bpf-next,v2,2/2] selftests/bpf: Test missing strong typeless ksym in light skeleton
    https://git.kernel.org/bpf/bpf-next/c/e4e3d66b5e5d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


