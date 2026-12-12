Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043809;
	b=K1cya8JfwBmiao/7MQ/0KXnrAMWhwzIcDMl/qRr6jlSJb0YHGJM2ehdC/BIc9Q5lATWJ
	 Vxb3w2wJ62X3jV1i06mIGljnESzc63W9K0vQePLD7lE3NYMZuk8d+XqfESIrArxafhjpm
	 rmTStRp0y9hBfoXQZErieVnMmdXKeDobwfabSFoVPJDjAY0A8IC3HBCZpZrl/UrYIyXaG
	 Rq6aohVBBY/kNDwaym+NtY5FthigMheiGCdQ+U301pSiYkk58RC5x9GeOedGIRq92I590
	 lt94M0+lAt3sr/DxGYLFCUtHpdEu9u00x0kxz1f2dPcXf90aXevShZbh6CuPMCAJtbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Dr2xYd0R3x/to1BCtV0mGbzv1nQ008HhyJ6w50E64bQ=;
	b=MxIYoty6uaPafbF+a4Fvq2CWscVx+tRV8kLU48TsmaoGLbqvDN7GE/4XbS8KYvLOLNPY
	 ilVdby/Sw4fGYxPZYfAoEiaeiR+8+CaPhDv4VUz8BRmDEQp/UlbhYh7alLi19eaIoVwUe
	 OYswctnQ47XO9Ey2QOFFg9AbDTm8OsSnMXIeP5CGf+i0mqq1Jo1a5ahxvXU47sPsIwPxD
	 jahEDHMC0eKz0OPGEGcPMhKRDtwXusWE7XZ8LCeCm1sAA0giHMCCd/fUDnuMtqI5zNkce
	 q9vXIvFsFplQ6uyvMEZjVQ7idtHbbOTfJGNvrVwqHfs+r6wipj7J3e/JG0W7mZV+J2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxvLGSsT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED15606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxvLGSsT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4721F01562;
	Sat, 12 Dec 2026 02:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043808;
	bh=Dr2xYd0R3x/to1BCtV0mGbzv1nQ008HhyJ6w50E64bQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bxvLGSsTdQ2Z+B07YTxTo/ORZW8qI7+gZkOMAI05uf9F+LBYmAmGgW8Za8W9BaP3Z
	 B1xisI9gaCou/y/+iP3loqcA+6zCw75709seUBMeCBN8OEOyeNhd6X1qaT4HiDT4kT
	 Ns75ekPS6GtCGXy2PkFr1D463WAUkK7P+UTbeaxWs/9o+5T+XLisASyRTDX03lWtIj
	 ZajtBHMQeR+6RnQDhPsV9fSByslwwS7Pazq6ZylF3YVEOleIJBO5ndJZATZwTxAoix
	 /jYMUmPgHZ2cf12/ke5jiwyv5CsdRprtIaX/lOZOCneSMc+jLzRQESG4WBmJUAAkF4
	 4Yp3386bkWsEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D303808236;
	Sat, 12 Dec 2026 02:50:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3 00/12] Follow ups for cancellations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179704380765.1092046.4229572332707014234.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 02:50:07 +0000
References: <cover.1797033492.git.memxor@gmail.com>
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, kkd@meta.com, kernel-team@meta.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat, 12 Dec 2026 01:09:34 +0100 you wrote:
> A bunch of miscellaneous fixups and improvements.
> 
> Changelog:
> ----------
> v2 -> v3
> v2: https://lore.kernel.org/all/cover.1796973424.git.memxor@gmail.com/
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,01/12] bpf: Don't repeat a pass because the main program can be cancelled
    https://git.kernel.org/bpf/bpf-next/c/6948d073fdce
  - [bpf-next,v3,02/12] bpf: Mark R0 as a scalar after a void global subprog unwinds
    https://git.kernel.org/bpf/bpf-next/c/8867702e0b9b
  - [bpf-next,v3,03/12] bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
    https://git.kernel.org/bpf/bpf-next/c/5c93437c07ce
  - [bpf-next,v3,04/12] bpf: Don't log a limit that a failed pass did not hit
    https://git.kernel.org/bpf/bpf-next/c/5e3a760e8536
  - [bpf-next,v3,05/12] bpf: Keep the cache of checked unwind labels across passes
    https://git.kernel.org/bpf/bpf-next/c/a354c44d6924
  - [bpf-next,v3,06/12] bpf: Fix the reason logged for a callback that cannot be cancelled
    https://git.kernel.org/bpf/bpf-next/c/d8cc2bd7846e
  - [bpf-next,v3,07/12] bpf: Fix kCFI failure on bpf_prog_report_cancelled() in the interpreter
    https://git.kernel.org/bpf/bpf-next/c/884037461173
  - [bpf-next,v3,08/12] bpf: Drop the unused state argument of sub_no_slots()
    https://git.kernel.org/bpf/bpf-next/c/9a2e252a86b0
  - [bpf-next,v3,09/12] HID: bpf: Fail the operation when the kernel cancels a program
    https://git.kernel.org/bpf/bpf-next/c/798674e6484b
  - [bpf-next,v3,10/12] selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
    https://git.kernel.org/bpf/bpf-next/c/8b64000386d2
  - [bpf-next,v3,11/12] bpf: Drop the unused aux data buffer of bpf_insert_sites()
    https://git.kernel.org/bpf/bpf-next/c/462670de1744
  - [bpf-next,v3,12/12] bpf: Raise the limit of releases in a landing pad to 64
    https://git.kernel.org/bpf/bpf-next/c/bc45d07706ff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


