Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274007;
	b=wHFnDRAqyhodY7ZypI2muTq4nysp9Bs7MI4ZaVP1fmbiZlfSUVBXX2jn+F6ggfOa6+IG
	 OPSIEBX3GMbNxUwYoRgXbF4XzTCdV3JDlI2EGhyuFUKNRFz//uGyIVrEdD0AkNuMqQ630
	 vGiWyfykDwFRGPjtVEU8tTe4Cy4nBK00nujhS79HZvOx+MemhVvKQWRXYMU/NiZxOAPMl
	 3KWZrG6XpidsHMf5vJmGEnNAmMP+FNFWMThJeonOJMqA/pVZwnNjkNP6JJ4kMsrazXlHh
	 geBZkumU32wLrAQVFjrLBKJAgfQezsbEEoHr6NZQVJHsiATPpCoNWTo5ylLJMbqvXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LY/GXinvw03AVpD0iOaZ8LOgcjcYUyl2xfoGRazCXXo=;
	b=HUZqPV9KrdkYX9V4z8ulX7nkgk0TNz2XwZpYz4lgU6gt2PKW4VanNgwBjswz6H3OYEWR
	 JXaE0GAI9saWk8u+Ad+MML04yYtsxyveHaWF8j6ZwPIjYkqisfQSuwkeMb2a0LH/MCc7D
	 1tO7YTts9mRaQOrLpKYkF4078jxqe+n5QLBMB1HGH24Yo2UsqEmHatuQKVJ9L6cvvPzBj
	 V87qzjTpDCRItPWyV7wJMe3oR5gB40FDCT1wceLZICryp14Fdiyx4vU6C/YDjneLopgtr
	 1Oa4yUaR88v5p241DqYXxJ+BJoTiyggIOUH1j0kwEaqYYo2ClOg2OcW8ejsEFNwtfNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkAo7jXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAED606A33B
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 05:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkAo7jXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049A71F00898;
	Thu,  3 Dec 2026 05:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796274007;
	bh=LY/GXinvw03AVpD0iOaZ8LOgcjcYUyl2xfoGRazCXXo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gkAo7jXnVd+Und3odknve7Ale7GNgGxyL6R7pQNKuSaDRcpvU0v8lE94Bm45pFzfY
	 7gkmNPWtSY65W9n8zvrAZ9CT44MZMkuOPoA/q8d/CVRwEEbxC2Tt5PeGA0OKJ6qpG2
	 nu+4nXoc4qEILNY7k8oiJTG1xs+l+B0FHBo14xzUEtx3tSqV8Ys90hWmlt+pBWfuAv
	 Iyq/lLRtS6KkBUBFihTWFmwJrxjfWGWxY6TgwkFRzGtgF2qvdkOhaz1u1zRknlwH9a
	 zzKPZCMv20jn5I5C56MCHhFZ+kjP37/yK8n8Ll4/z/OvJO7TVxV/8FMy0HKk3nlBJr
	 EOsSSMJV7FVuQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBA003808236;
	Thu,  3 Dec 2026 05:00:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/2] selftests/bpf: Fix flaky
 verifier_arena_large/big_alloc3
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627400574.2366654.16318320246850761864.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 05:00:05 +0000
References: <20261124-arena_big_alloc3-v1-0-141c26210bff@meta.com>
In-Reply-To: <20261124-arena_big_alloc3-v1-0-141c26210bff@meta.com>
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com,
 ihor.solodrai@linux.dev, yatsenko@meta.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 24 Nov 2026 09:08:07 -0800 you wrote:
> big_alloc3 allocates 1025 arena pages in a nonsleepable program. That
> allocation does not reclaim, so it can fail when memory is low. BPF CI
> sees this as a FAIL on aarch64. When the allocation fails, the test
> cannot do its check, so the correct result is SKIP, not OK or FAIL.
> 
> Patch 1 lets test_loader report SKIP at run time: __skip() with a
> __retval() right after it, like __success __retval(0).
> Patch 2 uses it in big_alloc3 and runs verifier_arena_large serially.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/2] selftests/bpf: Let __skip() report SKIP for a return value
    https://git.kernel.org/bpf/bpf-next/c/afb01da47e16
  - [bpf-next,2/2] selftests/bpf: Fix flaky verifier_arena_large/big_alloc3
    https://git.kernel.org/bpf/bpf-next/c/9cc066395b82

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


