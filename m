Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045006;
	b=BKHgQwDWLKA05s+vpFqyLOD46gVp/LWiSR9sJkyvvudAlCyW9PWSJNK4dhPcoxbOc26e
	 KPtHt8zGgg9jocLz/mm9hmyMIaD88NH3V8szSJX9opHjalE2alirPu2m7d330QsE4ZWG0
	 54LG4ehFw15pj5AZux0BsfImUOZ8HvAcj0hs8aTWJGT/agOn6lnE4liY0/PhhmjsbTAiq
	 oUVR8siB/ejRY3DQzp7KzuQ9hRJ1z5crHymTRCI5uuYgmn34JGruTEa3Jpp0Ra9sl/wGE
	 Y8ojlEgDtA9dTWbCkquZQ5DCU6YCm1va7GQmLJZ/8XkfGifuMwaKm0a71zVshpIGZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XF64toMm9qacFyLJaMr9FrktpH3/WYYBkGrgXP9T7Xo=;
	b=gzJsIrmIC86TllGEeGY8tozfd3KehjwN+z3NkObei9cCgGl3ODxIhlwV7APlPsP5z0F1
	 JMoLGz6Cmivr8lpzaibuUtaPMW/TggWmQoHyliQEHzC4/T/FCVXqII/pbp0QI/00FDsMs
	 cO4sYIz2lVORhNhe57RfjbxHFjmAduxsicajeB6jh8TYZZM9ftmd7FcmVDbIgtThLKg3F
	 dtZ6uLbFpshK6OHSjiWTeVBLZnC2AE1IcJXoiOiAryrcwTWNA9bEe2yp07fG7DP1ypRBU
	 ilNp1vzzMdyv8Vl6KbOUJ/6SAdskUFcy2ATtoDKkHmdNQtxxb8+GxD8nNAY8/Pb7LSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNcx+BxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221A3606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 03:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNcx+BxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1ADA1F01562;
	Sat, 12 Dec 2026 03:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045005;
	bh=XF64toMm9qacFyLJaMr9FrktpH3/WYYBkGrgXP9T7Xo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SNcx+BxKIWsPEapwNcOGRQ384DT5uwd1ZT4qyeJT+K1pia41GcPFDCIfTFzkX07n9
	 D2cguNMWrptIOUIYgqBr9Yg/o++M59bKzD90gtswm/2dsjVSkuhKiOsC8TyCJCSzah
	 RjsLowHiuIrbSQmzZyDMjetQ0Le66SEk3m1b4dEpXDtr2BSRklfdi+050MRZYmtGF8
	 Z5T2uq5epaj5DIyzbie3fUEXDE43SOz/ZrsQ4Onxv+FOqxLDHAdAujJlgfQjpvlzhh
	 1Dd4sJYIVenly3+MwIkr6IpmXy2WDH/FtHdJJQ/R/tD4dHrWCDIOE/hFp79rxk0q7H
	 F+AVtoavFZElA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D1E3808236;
	Sat, 12 Dec 2026 03:10:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 1/2] bpf: Recover from misaligned atomics on
 PTR_TO_MEM
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179704500441.1097820.14486369660115545960.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 03:10:04 +0000
References: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 11 Dec 2026 23:31:26 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> The verifier checks that the offset of an atomic insn is aligned and
> assumes that the base is aligned too. But the program chooses the base of
> PTR_TO_MEM. This loads:
> 
> 	__noinline int inc(u64 *p) /* global function */
> 	{
> 		return p ? __sync_fetch_and_add(p, 1) : 0;
> 	}
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/2] bpf: Recover from misaligned atomics on PTR_TO_MEM
    https://git.kernel.org/bpf/bpf-next/c/64a7516ebb9e
  - [bpf-next,2/2] selftests/bpf: Test a misaligned atomic on PTR_TO_MEM
    https://git.kernel.org/bpf/bpf-next/c/54e3802a0d7f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


