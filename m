Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308882;
	b=Se/3uYz4+LTctT4azjeR/k63A0ixdyD2bNf0f1Bjly8pEFwc1X2r10xawfDJeTWlEmbI
	 mnSSr4qnPWEVZKzM85vYL0zwdNrP3lLCcPy5Pv4fVrdR996eH1wfiZ1pDsQeEgv6Pyu6l
	 QR54oMnfSwF2DZYRO3oh93X0Av/p6Kte67SIh33goVK2mgVEoW7S4Rt9HFcCcsE17Ebi/
	 6+U3H9enCQhkLvxKgfyWRrJGt/fhwkJk4+Wi8PfxS3fNA6XhI+lQ1vmdeplEXAjWDYbIo
	 amLw1ZH3aUK4hjLPeJvMklao95vm7rf8+a95enI5AX1TgFYMUHq2jiObH2swuZ+WtEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308882;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=saxqZCkk1kuY3UBBa4lD/7O+V5ZMQoNI8tiva+rdI9g=;
	b=e/cU618i5jdG4qBajpfV/LcSn1LiBS5Zd9RQJd/1PKuFq+JFozBsWB/1oFK4sqZFvkRy
	 c0WyxCLtufWHoEuFyx+9KyBTrluYnt6Yk/P5SmjqyRwybJVaqh4zzQ2OPWJdpsmH+qMIi
	 xAyX01F9Yg2cZXsTO5Ry7uYsXquBGLMXIAjY3U8BsmpNI53rqzKulSNtXMbLyjDY5QRql
	 Oc9shjhMyBjeprl9QF3nxMk8UfCQlEmiPdFWwWmB5QMCKJ0J6BgO714Y+6Mt0RNNBCvmF
	 AsmR0qyGvYMAiRz9yEY7WGre1eyx2VH28Xb5vJKpCuCit1vYS3vSPZoO/5H6cBsCn3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NTeSEF/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F0F606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTeSEF/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E411D1F00936;
	Tue, 15 Dec 2026 04:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308882;
	bh=saxqZCkk1kuY3UBBa4lD/7O+V5ZMQoNI8tiva+rdI9g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NTeSEF/13stEbtPseQKfEId0kyQ2caE3/pF4XX3Xr4t9ICcKnHfhLbqF/triB8j4P
	 83wlhg6Fo+Z36aVSSzS4OKkWvzk1og/culc8FQbqgevNpmcHbpSZ8qagikOq2VMk8I
	 gMffTSTMDhs0F03M5QD0vAm9/FRYy0XCc1poh4qqwCT50T5SDLULZb0lGtCEsfROpb
	 riqOH8DOyh4sG106S7SSszyTDQwYYZphAYN4UjAiCCspqGEAtQs1iPczMmT4rKQwe5
	 PDAy4hz9dPFD5LtqbXWR9kIHSIksVwuvCqUkO2hN1YFxavQgoSdRrreJ8j1kdTrE4F
	 2xEFUJq/jbuPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C513805CF3;
	Tue, 15 Dec 2026 04:28:01 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that
 are unsafe to skip
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730888039.3852554.12563684991277735759.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:28:00 +0000
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, a.s.protopopov@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sun, 13 Dec 2026 22:31:04 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> An fmod_ret program can skip a kernel function and return an errno
> instead. Some skips crash the kernel. With this series the verifier
> rejects many of the unsafe programs.
> 
> 1. How it works today
> 
> [...]

Here is the summary with links:
  - [bpf-next,01/22] resolve_btfids: Ignore padding symbols
    https://git.kernel.org/bpf/bpf-next/c/86f7306aff91
  - [bpf-next,02/22] resolve_btfids: Scan the functions in threads
    https://git.kernel.org/bpf/bpf-next/c/ddc916781b45
  - [bpf-next,03/22] resolve_btfids: Decode compares and conditions
    https://git.kernel.org/bpf/bpf-next/c/38bcbb9bf5c3
  - [bpf-next,04/22] resolve_btfids: Untag functions whose result is ignored
    https://git.kernel.org/bpf/bpf-next/c/14b76dc036a1
  - [bpf-next,05/22] resolve_btfids: Keep the tags of entry points
    https://git.kernel.org/bpf/bpf-next/c/da1be4906b75
  - [bpf-next,06/22] resolve_btfids: Untag functions that must not fail
    https://git.kernel.org/bpf/bpf-next/c/f938485bda5d
  - [bpf-next,07/22] resolve_btfids: Remove the status errnos that a caller tests for
    https://git.kernel.org/bpf/bpf-next/c/a0b41967926c
  - [bpf-next,08/22] resolve_btfids: Follow an errno through a spill
    https://git.kernel.org/bpf/bpf-next/c/dd9aeb2d9d93
  - [bpf-next,09/22] resolve_btfids: Treat a store through an argument as a side effect
    https://git.kernel.org/bpf/bpf-next/c/e72a860c41f2
  - [bpf-next,10/22] resolve_btfids: Check indirect call sites
    https://git.kernel.org/bpf/bpf-next/c/05df0d8094d5
  - [bpf-next,11/22] resolve_btfids: Do not tag functions that return size_t
    https://git.kernel.org/bpf/bpf-next/c/e7a02cf7dcdf
  - [bpf-next,12/22] resolve_btfids: Remove -EINTR and -EEXIST from all tags
    https://git.kernel.org/bpf/bpf-next/c/7df385424017
  - [bpf-next,13/22] resolve_btfids: Move the excluded names to a deny list file
    https://git.kernel.org/bpf/bpf-next/c/2fd55b04a2aa
  - [bpf-next,14/22] selftests/bpf: Test the rules that remove errnos from fmod_ret tags
    https://git.kernel.org/bpf/bpf-next/c/ebbc414d9522
  - [bpf-next,15/22] selftests/bpf: Prepare the fmod_ret tag tests for more rules
    https://git.kernel.org/bpf/bpf-next/c/a6a9ba892402
  - [bpf-next,16/22] resolve_btfids: Untag teardown and completion functions
    https://git.kernel.org/bpf/bpf-next/c/d467b1cbea28
  - [bpf-next,17/22] resolve_btfids: Untag functions that are not expected to fail
    https://git.kernel.org/bpf/bpf-next/c/02d9e07c12e2
  - [bpf-next,18/22] resolve_btfids: Prefer generic errnos
    (no matching commit)
  - [bpf-next,19/22] selftests/bpf: Test the heuristics for fmod_ret tags
    https://git.kernel.org/bpf/bpf-next/c/9a72c79988ee
  - [bpf-next,20/22] resolve_btfids: Untag filesystem transaction and writeback functions
    https://git.kernel.org/bpf/bpf-next/c/eeac4fabeb3c
  - [bpf-next,21/22] selftests/bpf: Test fmod_ret tags in transactions and writeback
    https://git.kernel.org/bpf/bpf-next/c/40ae29673c70
  - [bpf-next,22/22] resolve_btfids: Add more functions to the fmod_ret deny list
    https://git.kernel.org/bpf/bpf-next/c/80ba0e17c277

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


