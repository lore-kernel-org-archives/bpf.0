Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477607;
	b=bLGQaJY0y1PHCOgCmdi5gyQKc7whZRRTrDwtZF2syh0AgwAvx2ZWozcGS+22xCUOG+DR
	 TBOfwSJ/4JeRRcRYbh0Be0ZKZXfzZDa+ouoAkJQc8zU6AEOAAt90jTrZGVjRJ6Ld8M7C9
	 hHO/GkxCgOnAI9D7/jCs5bu0qFfsvj+mJ7J6GF/N9N5O02FGY6qhepunXW13tLMOnZB2M
	 WlLSEfw06G8QjMLImVYF/tBJAKbBiSq85CRHNDIdx4Uf5UESJJCsAazbbg/ES2lOM2nP9
	 cIQEFg0HWH5gAWLHXGyDTVC203AW4F9twqNyB+hsjy+JYvULgmAJsUiOS332cUM3ZuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0vYy+87q5u2YOI/Zhx4kl3OHFNLz44UF0JNJoZKzz5o=;
	b=Nx2vOYP0g6UkjLkA2PV8KzMGNfiHnhfpS1Do+dw6tPsvg0zK01qFmA6ZFUrt7BCYxlQP
	 Y17QGdFtYIGv/VgDM+fHICCrpHURfv5ksAkwhl7lQ3qTvOIfAZDeOVmKTe+1TnrqVQbrZ
	 yviYWb9pLEllI7S8XL9rl1RjXFsZ6PzZbS+nlY6+S4uREhZvp9nxt/oukD2u4V5E4ZvS3
	 +V4+3s95948JLFC0HwD6oxI4+uMfyw5pRq5K/SGKImWvL4r2nxC90mmgxHC0je4WX3y0R
	 aqURSHJxKvFb80BGSpwPjO7aSvmGw90BmSYnuNhHEtAtAJtbL7NEJoX/0lPbhIMvMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSun8WbZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B2C606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSun8WbZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19E11F00936;
	Thu, 17 Dec 2026 03:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477606;
	bh=0vYy+87q5u2YOI/Zhx4kl3OHFNLz44UF0JNJoZKzz5o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KSun8WbZ1K7db53dosG/naTI6IXm6KcUIzFfFQbHeQ9+dk/XPVPk/rhfmWqiPcK+9
	 wwPqZbTmo6Ot5HKFyAlB9YxrJFflpTdhbI84nSg77pGcGsxmy9xgkk7cJA3C+ps/Zr
	 JBz1ToYGqSzfIjfua18K/ig2cYf0ifrZ2wDfWBWZL+IiK4sUYBQJwxgiyi8HYNSKmx
	 UMbRuXkHsOf74ev/kihrzKvgtAcOkKwmwQvj6StBfJTmmRShBXO9vO4B1F3SNsvJMJ
	 lkqzCbO7Zp2VnOO2QX7Uzih3jKuWDotqSCBVH0qoDRRjyJ6prx4b1OWMLYn5n5spQH
	 7WhCXh/2KTWAg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BCE3808236;
	Thu, 17 Dec 2026 03:20:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/3] libbpf: Set map-in-map slots after all
 maps
 are created
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747760540.2088596.5160033686906572277.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:20:05 +0000
References: <20261216223623.1795514-1-vineet.gupta@linux.dev>
In-Reply-To: <20261216223623.1795514-1-vineet.gupta@linux.dev>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev,
 andrey.grodzovsky@crowdstrike.com, jemarch@gnu.org,
 david.faust@oss.qualcomm.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed, 16 Dec 2026 14:36:20 -0800 you wrote:
> libbpf sets the slots of an outer map right after creating it. When the
> inner map comes later in .maps, its fd is still a placeholder and the
> kernel rejects it. GCC puts the outer map first, and so does the BPF
> static linker when the outer map is in an earlier object.
> 
> Patch 1 creates the outer maps with static slots after all other maps.
> Patch 2 gives a clear error for a slot that holds a map not created.
> Patch 3 links an outer map ahead of its inner map, so the bug shows
> under clang too.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/3] libbpf: Set map-in-map slots after all maps are created
    https://git.kernel.org/bpf/bpf-next/c/f96f62996316
  - [bpf-next,v2,2/3] libbpf: Reject a map-in-map slot that holds a map not created
    https://git.kernel.org/bpf/bpf-next/c/ce6e9d3c1094
  - [bpf-next,v2,3/3] selftests/bpf: Link an outer map ahead of its inner map
    https://git.kernel.org/bpf/bpf-next/c/f30eb1f05345

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


