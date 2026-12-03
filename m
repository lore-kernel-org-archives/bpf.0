Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275807;
	b=rSebRDvx1bK3ZqGN9XCoA4DJb7Ye/VGiyka4S1bx4WAAmtRBp0D7Erb9uwzgiqbve4Gn
	 x+wsoFW9z9x4yo1CXabh9N/fK4IAW1OFyHZypwcqcb6iVCtCTbhDVB3egRoqUxBTc9ZWu
	 0JXnATqiB0ghsRYJULzxmKbdmuuXuTrUpKWIPjtCTF8nRCbqf0ibcveNkNKmrtGfZvCLZ
	 bizWXWakYFX5jIj63ZACP6KJiSRmqOPD6bc6u6qfcTsZCyGOCp4JOmYsTuxBKS7tYa/9Y
	 xqysKuErfEpeCANqaR7diYBnQQo+dPLnDByzhz6JcM4fWK+tPNzPUA/IVRr5S5z3DlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vRQwfuyyhHIIjy+Yrrsu2ik8AT7rhrjCLJTl5rXSSII=;
	b=g7oV7EJc0MKa0009Qy663lrOP3Ll4nnYAGFcMJaocUalK95HZcM7gYwlwBEmh4jo8G6W
	 tFTbyscaGSQx6pj5y/vMonNY0saKdjEJ4e29/3dmrPj6OCvDEop7TkzVeWflB6FPMSBPh
	 qXeO9kkxi2C782muY0U3we5Vkfr9RxOMfuypRYojfe2hz7TVRfd+o+BTIGneyrvGea7MP
	 WQEncZJT2eTGWXM8gN+17zHImv9w4ZSK5NzFCYfpS4wOOnQRWvXuLcXlK/dceG5VqQk6q
	 2PSCbI1di/F039768IJo80znyLHvuA2am9rqhWOao8+9oEImUyOxW6Uoicddr9brfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfkRDwPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FB5606A333
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 05:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfkRDwPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3CDE1F00893;
	Thu,  3 Dec 2026 05:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275807;
	bh=vRQwfuyyhHIIjy+Yrrsu2ik8AT7rhrjCLJTl5rXSSII=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NfkRDwPuAdfbMuvSPOwO2xsmpFqe0dd2AE51P1vA1xhYMn4vAO2FQFh0deUgEMJK9
	 EhKZsVQUIbAUgElBEFqu5P5gpAG2VJYz7I/8uLdc4NE1ObVqWkI6ZZoop5/LAHk/0A
	 Mh839GxQByzVLdwejEoClCynEVFNEj/ZCMiTGOKqXgJR6iPJZjCi8HBy+jnR3m1SUS
	 dXOZb9yicbiBcwb+XKPbuygFulGiV8+k6Wq69douHWSxdXU8OkZN5El8eud7YEXsdY
	 eycIAGAyp5VzfiJu16a5wzCIb7hhkB3fuQ9skqt+kRWcUk81XWpt5r6ZRkaqegvID3
	 ZWIOfEQekbSyg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8F13808236;
	Thu,  3 Dec 2026 05:30:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/3] bpf: Speed up loads with entries
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627580575.2375630.374279375850377170.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 05:30:05 +0000
References: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261203012720.2449662-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 01:27:17 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> Follow-up to "bpf: Share subprogs between programs".
> 
> The time of a load with entries grows with the number of main programs
> times the size of all code. Patch 1 cuts the work that each main program
> does over code that it doesn't get to. Patch 2 checks global functions
> once for struct_ops, kprobes and tracepoints too.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/3] bpf: Limit the passes of an entry to the functions that it calls
    https://git.kernel.org/bpf/bpf-next/c/335a63d76580
  - [bpf-next,2/3] bpf: Check a global function once for all entries
    https://git.kernel.org/bpf/bpf-next/c/88c4279999ca
  - [bpf-next,3/3] selftests/bpf: Test global functions that are checked once
    https://git.kernel.org/bpf/bpf-next/c/f9cf93ec0217

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


