Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030607;
	b=19T0xusSGwG0+nuAd064WAnKIfBSYfAKycjkfkXexpny80xbzrFdreT6KuZlmVMDnxAf
	 c5Lutj/Tx9xFu8zb4hwTeraQGnTSUslsWQSwm8fleOAEfORrr4nWGUaVstB4fz/Jvs99/
	 lej4OJkntQ1GtcUzc3FFix1P/J16wi9lcSWUHT6VKdnuKVKildyJaAKtd276OoFWSJjw3
	 yZjFm74bnnJbNRKHql858y1HO1camiaE6PdJjByHk3be+tXCJon/3iS/KvKZ7IOV3QrQT
	 LpgyDdzaN/nrYgI5ATWHO/6DvX+5X0z5T+QEWsKdPqDRc1i/gN5MuMUsxJpSVsHsjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z372anCw7onU27mf/mf7+bX0lz/W913KCnjNh7wStKE=;
	b=Jx30baXMCAadZ/PISvQoByBHYD0aB0VywJN8nWV9lvM4Aq7ee5Gh4pj4J1FRM2Pstfd/
	 ArM6IKuR2RELpuknPMLFeTrhodkoeWimMsakY47VddB1xrjbY0VkK6sbQEKLX4CKOxdQz
	 OrLbpDrCTXelLjnI1EkatfL8ceEvr6zJqKrJ5Q+oYhZ6nkn3z0VB4OpO9+y6LrWU1HUFM
	 AUb0mhdW/HE0DLGLXmzmfZXh2ETn/MeM+DyvfpOqMxc9au6ghHUMi2KW9tjtxTsx0H4X+
	 aREIfhganuYI3KN+IVEBzQlDjAnwv1aKkQTv+4+K4S9M/LQGpVQykr+gEpI74zK58Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHBKrhyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C751A606A31A;
	Fri, 11 Dec 2026 23:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHBKrhyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DE81F01562;
	Fri, 11 Dec 2026 23:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030607;
	bh=Z372anCw7onU27mf/mf7+bX0lz/W913KCnjNh7wStKE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nHBKrhyHLuVhaX511sQ2QdwR3TdjXOzW8xDfiHY66AvEmdIbrVgedoU+fRRX14391
	 Sw45+FD9D+4GTgtT9dVCWGi6DQ59eljs59jtKXXdCZcwcg7ll1IEDZ7vGn+xr6463x
	 yH9Ldjg8a8j5593z9n3GytikAB9yQMQBF5vAZ3k+F7oqKZcap1cY7q4xuKHHn31zy2
	 KfboMxuEC2z8KJWqQYnLVTXN3BwcI5UBjtSVXs6qLYviX8U4g5YXnqUlBbe+55P8wX
	 I7/HxhuHlQay25jWi8dnhlIX9GZXOViPmSDALrgDY90pMVZ+VzRwGtvlgBt2hyGwiy
	 Ppr+JlJXM3yPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BAB3808236;
	Fri, 11 Dec 2026 23:10:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3 0/2] libbpf: Fix CO-RE integer type matching
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179703060615.1006208.923601113131053742.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 23:10:06 +0000
References: <20261210083724.1489-1-denghaowen59@gmail.com>
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
To: Haowen Deng <denghaowen59@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Andrii Nakryiko <andrii@kernel.org>:

On Thu, 10 Dec 2026 16:37:22 +0800 you wrote:
> This series lets CO-RE match equal-sized integer types with the same
> signedness across compiler spelling differences. For plain char, whose
> signedness can vary with compiler flags, it requires equal sizes and
> plain char on both sides.
> 
> Changes since v2:
> - Handle integers before the general type name check, as Andrii
>   suggested.
> - Limit the signedness exception to plain char. Plain char matches
>   neither signed char nor unsigned char.
> - Extend the kernel CO-RE selftest to check both explicit char types
>   against task_struct::comm.
> - Rebase onto bpf-next.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,1/2] libbpf: Fix integer matching in CO-RE relocations
    https://git.kernel.org/bpf/bpf-next/c/e68173096e9d
  - [bpf-next,v3,2/2] selftests/bpf: Cover CO-RE integer type differences
    https://git.kernel.org/bpf/bpf-next/c/552516b40240

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


