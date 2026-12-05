Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455213;
	b=P6sLP3sgr7/se5guZcAi3mhuCUnmeJFrVwE11yHd9YGiLMMQfl1JyqKB/p3bmZYOBjhK
	 uzIoJ0hLBOPIxdtrmdXPlXW/i0ELXo6w/761DA9q1L/q05/TiM1TRac6xzWPloYNqAe/8
	 kCppm+QWsr7/DMDo4YPmpG7MPQpc03L7eiSF9eMEWy0hX1/aQTYq6MPw5hhL/kg9o6roi
	 RUn0GHFHOBIuH+1Djw0MIN7gKRqAmhbL19ZIozrh352U6Yek9LLhk54caBLdd07GxHHgW
	 x7c7YDCD8VnmSx1uxWNyzK3EqHYZ/ODoWOiSjME34Rng7XpHtL90q7V2AukjOHrrEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3MIAEialYBgxvON7ySetddq1AmtxY5nphIsIqG11RJ0=;
	b=Cj6Kcj+h0BQUOs7JJF9L4VGWJUkM5dF5KlfDRuxAihv/gRxk1YPhSh6kc7AIc1Te9bqh
	 tfoexwgGN16X0V/ZJTC0CUIju6Ex280XPC4BJOg2nNeTBsvnvm9Nm5VQrTpIr8otumXxt
	 6lUg/alYq03DPQrVQZcb6oyQOK7fG/4yBlj+B9G9J9p5R6ZLNOpKcHvq/9hH+7zC+IaAt
	 H4q9eEYC9OqQ7RB4JMCkTiYQX/+ebp6AUe1rMogEUVejDB86f5LxGwQAMNeBh5uWjO8C2
	 Fkypgoahra08q0KhpYPuRwnH/EOItv30WCI2p8RYjHgkZP4I0z8ex0T2BhISINyoqVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQH2OQns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2124606A32F;
	Sat,  5 Dec 2026 07:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQH2OQns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655AB1F0092B;
	Sat,  5 Dec 2026 07:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455213;
	bh=3MIAEialYBgxvON7ySetddq1AmtxY5nphIsIqG11RJ0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bQH2OQnsr5DnfLG3ANuyuWMV/odk8zPbM0z6xZ6c65nhZOkJcS9AJ8gAa/ciEbrNY
	 I246fObmsadYc0r90xCHRaQZ8hjIoKFaGSe5VOw+3DpUW/Hmq4j757jyrgXXua2i+m
	 YHwlAv7emFunXEgvhw6s4iTH87Yt3C63j0bFGMNJElLhPJQw8S07qPVudUDHPdFpne
	 mR1RH4ycsD6MSdNfyS/aviV/J/mqZFRr3bN8sA40JDxrKl6Sv8XmSq9noH4+VT3Oo6
	 ntMXPSgNtVutcrTUvD8ecODKkbGlV0BbQ2saUOiAm3xVIUPAOl8YmOPBV5a7kdCGJP
	 YcOS9yP9tNgPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B133808236;
	Sat,  5 Dec 2026 07:20:13 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Remove unused arch macros in
 bpf_misc.h
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179645521217.2109853.610310422690367214.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 07:20:12 +0000
References: <20261203122108.4932-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261203122108.4932-1-yangtiezhu@loongson.cn>
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 20:21:08 +0800 you wrote:
> The header progs/bpf_misc.h is only meant to be included by BPF programs
> compiled for the BPF target, where architecture macros are not predefined
> by the compiler.
> 
> Instead, the build system explicitly passes -D__TARGET_ARCH_$(SRCARCH) via
> BPF_CFLAGS in Makefile.buildvars, where $(SRCARCH) is "x86" for 32-bit and
> 64-bit x86.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2] selftests/bpf: Remove unused arch macros in bpf_misc.h
    https://git.kernel.org/bpf/bpf-next/c/653033585181

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


