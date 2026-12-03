Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270409;
	b=Nk6Npqw+ZO85uSeag2WeL6iue1F496cQ5Qc0yQSiRG3n9d0UDblqv9M/6Dk49nw5EtR+
	 RHacayipCjCOk5QTZwHNj7Z7QgIcqAzgLLcM1jAl6aQOvQY+Sw5100nv4RT1e/pJA8f/I
	 CNvOnBvgLpVCdEDVqwVzpFl59wN5pvgGkiJYhlOX/aJhUe3iffGPzZ6zHdNbRWwHuvqFd
	 wI+3i8KwBFEPyaj0l9iPoQUBV4zJ+GRRlHxGvsfSheY1iqYVq7tkGB4FjAagLq0r9DQW1
	 4qKrTnaa/o1wt+uoxueXTrEWFOM3eFigU+xmHNt2qaXfln+mJleAixJ1W8vM94Us36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7NunC/ZT73AJzg4d0L8Q58O1xbzHyLG5wPq2KjIoD5A=;
	b=qZqbTrZd0uVYE6FcPt25bBIjKhvl8bgRYTe/SJTC7h9TtD+TbR4GlMxrTFBfhVTCd+B+
	 W3dp6HgHpGURI8etsRynywV86iAIzk9TUpwQ0jgJoMSKHTfc/ekl7r4paDEsyIMIvTJnB
	 kvIk0lSBwfkTwhOdKOlvbyz8guH0I+jW5OZ2su+gjC6ZbDGFU5ne2luJCmtggiSC1uY7z
	 tZ/yzHIkhOBO+Jb7aRMNmwsqVPkUNuP4tOyN8hSC6TISQ4uQmBblRCehb2EJ2NN4QlCMG
	 pm7VbLOTN3tUA9bIrVZ55Z32R1NTC90E9I9Tc+sAQ26uYe2wCylooXMmYHz9Dy1/pwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eATdWnfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3F9606A32C;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eATdWnfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9331F000C1;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796270408;
	bh=7NunC/ZT73AJzg4d0L8Q58O1xbzHyLG5wPq2KjIoD5A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eATdWnfZF4lpXYdX0yW5t92gH8xiySXKiPbvD0nkmEaSM6v/zb8p7N+DEStGvtVLc
	 TM/JnYI87SvunN2RT9WCsEQ/bZbfHYrDRi++i4OX8P1Jd0Ft+OuTGLVupjC3j7z3Ar
	 l5zjevIQUSIenQyWjv/fcPVVSOzo42kGv3Q0xByabyFYJVkcCaP+hXoJ0pyTEt7Jtg
	 siT6vBRqOEbPtRgrw9P/Zjx5Hj/neAn+oPXvU3qB7Pv5uVImmZZuBi07x5xNlNODeD
	 JL0hw/Bk6AD8Bo+sSNE4SlT+aly26RC2jCFlq1gmDY2UiQbPQuxIFxzlujGB7BiLnS
	 9W3HqUlcRTm5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8AC3808236;
	Thu,  3 Dec 2026 04:00:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/4] riscv,
 bpf: Miscellaneous JIT optimizations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627040724.2349450.3726702749123666897.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:00:07 +0000
References: <20261202023237.3775024-1-pulehui@huaweicloud.com>
In-Reply-To: <20261202023237.3775024-1-pulehui@huaweicloud.com>
To: Pu Lehui <pulehui@huaweicloud.com>
Cc: bjorn@kernel.org, bpf@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, puranjay@kernel.org,
 pjw@kernel.org, palmer@dabbelt.com, alex@ghiti.fr, pulehui@huawei.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  2 Dec 2026 02:32:33 +0000 you wrote:
> From: Pu Lehui <pulehui@huawei.com>
> 
> This series brings four improvements to the RISC-V BPF JIT:
> 
> - Patch 1 fixes forward jump offset calculation across JIT passes so
>   large programs (e.g. no_limits/dump) converge in 2 passes instead of
>   hitting NR_JIT_ITERATIONS.
> - Patch 2 reuses the tailcall epilogue across multiple bpf_tail_call()
>   sites on RV64 to shrink JIT image size.
> - Patch 3 introduces a per-image PLT on RV64 to eliminate stop_machine()
>   in bpf_arch_text_poke(), reducing trampoline attach/detach latency.
> - Patch 4 removes the now-redundant RV64 arch_bpf_trampoline_skip() and
>   4-byte-aligns the skip nop in invoke_bpf_prog().
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/4] riscv, bpf: Fix forward jump offset calculation during JIT passes
    https://git.kernel.org/bpf/bpf-next/c/98e822f5f824
  - [bpf-next,v2,2/4] riscv, bpf: Reuse tailcall epilogue across tailcall sites
    https://git.kernel.org/bpf/bpf-next/c/d8a32701ba53
  - [bpf-next,v2,3/4] riscv, bpf: Eliminate stop_machine in bpf_arch_text_poke with per-image PLT
    https://git.kernel.org/bpf/bpf-next/c/583227375d0e
  - [bpf-next,v2,4/4] riscv, bpf: Remove arch_bpf_trampoline_skip
    https://git.kernel.org/bpf/bpf-next/c/c3b1e2d1221e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


