Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298206;
	b=qep18rI/NSyFWQYMegSh2H+fj73qFnf2jjTQf436EbGgT59FmDd3gYF7nKLpSOlb9kXr
	 +kvZ63jSHCHTx3yHNrpEHcZe94gV1BkH9+SvYpNY4IKxML2bb6s+GqRsYi372eVJLxro/
	 v7NZrF4nBRtg9qgQVArHyzAazmKPRye8pPHUageK9uWhAmJiwX9w8NI8uI79N8CspuCqE
	 m1tV31012uZ8v2E/zSRqVOGwXo0lgOXNU29sQIk64LrP/vpHuGt0AXNQvGum0W2Ie8Lqz
	 wcAr2vXmZt4dE3RDq3o59UX4BymAUboT8Odbg+GaeRBNV6L4kGxhgful3oMJWDZzjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=smuXQNk8H1Lo2TJOMANC9IqkCjIceTZC3oDTrIEw2cg=;
	b=QjCEbOgQtEZz/Uve8AP7ZNix3EQyiIENecaMREA7usxL3VQ8aa7gcnEFYFB11GBvqlCW
	 lA44Q5fkqLfHSB+E7AQuu1dxZ0BtYCnDH07gZRZNTEfUApIkSPAjJNpOLb7U1IJyUYJXu
	 ruttPeJTo98Rn4MVc0QWwtFjmGdmtvj7fmXiN2xoH/mFZ6r6VSBdEz+3MjWkCsDFTbn/V
	 ify/0LvVXNjTaPATmppg5bO1zp9B9nQvK/yc5kOLkjt84PtjFLu15pN6NlNLJlcrAzqdp
	 6RCwHb80KIjJTkWPszWTAnAW0xeTrUaWgg/2/ZpVmAD5XyhdRqgE3jGqMbRX6+FsMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NCATFj6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00249606A31D;
	Tue, 15 Dec 2026 01:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCATFj6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB2A1F00936;
	Tue, 15 Dec 2026 01:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298205;
	bh=smuXQNk8H1Lo2TJOMANC9IqkCjIceTZC3oDTrIEw2cg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NCATFj6/4SOGeQdOMPQsXcLGY2P2bHkAEb8tin68aHhYhKuPKUEXkAtNVwdYkKLEk
	 8gM6kZf2npFXtD8U+yBn4L2BMxM48Od5o8OGDyyeRob9u3q1+zjv2lbm9xLVzhy4gU
	 WnA6KvzPJYzHW665GCF5L9lyemiWgaBt20VKK7CuRCL/3nnTRwDxmkcSM7qLRZH7W0
	 7OaC9yIkZ141KBxUWC+ad6ItzFK7fG1XXvweqr15SndPRMTRyevtSR7c1kNZf0LT8f
	 DYJoTXHW0BardCjrENRCq6u8UVZ5oWjgZTyl00Rd30DqDeMW9J971T/WCfSSx1GM92
	 EZ3SaOwilyQtw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C463805DAD;
	Tue, 15 Dec 2026 01:30:05 +0000 (UTC)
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
Subject: Re: [PATCH v2] bpf: rename sysfs BTF .inline to .extra
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729820416.3783616.5740266014298091556.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:30:04 +0000
References: <20261213062634.1865373-1-stephen.s.brennan@oracle.com>
In-Reply-To: <20261213062634.1865373-1-stephen.s.brennan@oracle.com>
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, ast@kernel.org, akpm@linux-foundation.org,
 andrii@kernel.org, almagui@kernel.org, daniel@iogearbox.net,
 eddyz87@gmail.com, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 jolsa@kernel.org, memxor@gmail.com, martin.lau@linux.dev, shuah@kernel.org,
 song@kernel.org, yonghong.song@linux.dev, nsc@kernel.org, nathan@kernel.org

Hello:

This patch was applied to bpf/bpf.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat, 12 Dec 2026 22:26:33 -0800 you wrote:
> The ".inline" BTF may soon contain more data than just inline function
> call sites, so its name should not be so narrow. Rename the sysfs files
> before v7.4 so the userspace interface won't need to change. The rest of
> the renames (kernel config, linked filenames, variable names, etc) will
> be done in bpf-next.
> 
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> 
> [...]

Here is the summary with links:
  - [v2] bpf: rename sysfs BTF .inline to .extra
    https://git.kernel.org/bpf/bpf/c/cbea40d5e08a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


