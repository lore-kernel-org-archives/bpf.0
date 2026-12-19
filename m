Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656409;
	b=Z0iPdg06LKz8i/FjItEI9o8WMjwGK5xja/NJOfnJbFBZPPPNbHFwVj03VcmUM4qzk/ha
	 p2lYeBWdgXZyRwo2kMwOQHadrsy50wA8e9U/+6cXrCHNK/ya0TwHNWfgho1ZAHyk7SYR/
	 NaOtcTLI3ee7vbBk6fyIeBYI1Ls3sBq22rIudnAja478m2Jq8eNR9Oj2D2oAxaHmkHeJV
	 r8RD2RzObWTMfGM84K7Z9mvH9n72oLUh65uQIHu64K0CvmPbtrVbC6ZKCBuLeTBoGSilp
	 k7BgBldpZxYbAg8XFjfG2TBw3AlIzKws5Of01Wcx7Hm40jPku5LwodRc/QiFXjp3cuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZVhpVbcX7JIsrfOXLwKV4O4oOgVAcHtL1C18kHHp5ws=;
	b=oM0iLq03O4tyz/ZHfu/WcnYK6DMl/Cimj64MNCCN2uHMsuFOGeyprr8CtQa7M+RAPuRo
	 iX01jX5ZL9vvvW/JSKiNdd73EG6gIX04am0XB/ItN/vr3Psh1H3GpuI5xCrv7Mnn9Sfq6
	 gLg1cmIbY4eYOschuo89oXsKFVuwygOamx+n/KzfollKnUd14Mjjrp3Os0ru6eb2CWKIc
	 6B5k+P9lhZRpKCdj9ZVS20dbZ3aNRku1UMlLeuFj9Uce9PzdQ14Igg9O26Q8hr44z21Dq
	 d4MgNkZMH2hTIIcUjGvU8/5ijTPRtMZktEsYo7pWyn2PkNoXDpwgM+Oej1O1RVjbxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeKgGgCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8BD606A336
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeKgGgCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147601F000D9;
	Sat, 19 Dec 2026 05:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656409;
	bh=ZVhpVbcX7JIsrfOXLwKV4O4oOgVAcHtL1C18kHHp5ws=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UeKgGgCL9N1OasPYSY7bGxdYuyf794BL/a4gNzdnFwrpuiVdx431t0NY0xuuGrxpr
	 nOD6Dt3NWGW8P3AVeehZ4LuV83Lraqe+HPUPB2nqOaDtDa0+ZcOqBkwV8w+LMcxRMw
	 QRvLY/G5OOYoCg+tPR2FtxpsdATlAKLauwn+r8q3cepnbR9DgNCvZw+ccI1HsiBVFJ
	 QTjVRxt7ioHq9TkAW1oZDLgXeFsV++nhUB+iwUf+Rr6k5rWjoyPx1waIQQJYRBcXs3
	 sT+YL98Ynwt893TaDsLoi9hCDbbzTJit18oE9n8srBBDaPconNnxTxY4fEG/5690C+
	 n3cxB6utL85kw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 07C213930220;
	Sat, 19 Dec 2026 05:00:09 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v6] bpf: Size the tail call frame when selecting
 the
 runtime
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179765640776.2150682.7040996534276310337.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 05:00:07 +0000
References: <20261217231316.3596227-1-langston@galois.com>
In-Reply-To: <20261217231316.3596227-1-langston@galois.com>
To: None <langston@galois.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, bpf@vger.kernel.org,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, maciej.fijalkowski@intel.com,
 langston.barrett@gmail.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 23:13:05 +0000 you wrote:
> From: Langston Barrett <langston@galois.com>
> 
> A tail call target runs in its caller's frame in the interpreter and in
> JITs that don't support tail calls from subprogs, such as x86_32 and
> arm32. do_misc_fixups() reserves MAX_BPF_STACK for a tail caller, but
> the depth is later overwritten with the caller's own. A target can then
> write below the caller's frame. With the interpreter:
> 
> [...]

Here is the summary with links:
  - [bpf-next,v6] bpf: Size the tail call frame when selecting the runtime
    https://git.kernel.org/bpf/bpf-next/c/c36aea9e6103

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


