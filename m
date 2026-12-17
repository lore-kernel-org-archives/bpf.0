Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478207;
	b=swhkWqus6OzyrrZ0KtmiXl0CCR5VqvutVlRbykNd0xjxnenJWqjH+YIJauxhKXNzbhoK
	 a/RZs+yFG9HmXGt0zcCmJ9rKfPzv2pMua9mhnsgh9ZHGvowG5TCkZfCaUt/JZxgQaW2ae
	 EcWNk24E/TBaB+9lijFkw2DBnuiJ1F3y2LMxXEdznKYL5CJqXknxtZ00obH5cWOESrGx+
	 CLPEumZrhMvBTE64aUSfPAX5J5Nzl5GIhl7RfJE1htrsxQ1fyx+8JLwo+/+Vc/H1j6az8
	 HGFwnQMp3Zu1MzO1TzRec+B/q7IYzzBbjuMwgu2kIpeE0vKs1XJfDvObJ2O2mpp4Mvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dDxvVoK/FDTBQofgpSAX+BGxoajK4hbY/aSfm6B0vkA=;
	b=fFpVOUHYdQVyXsQ5JAIVfkRrELdwC/1jSxd2AuA7NflVGbdy/HAJOT1fT+VZYxUNrNLd
	 0uPnmqUkdmDhV/fWGIL60l9Ybsf6J3EnUc9ev2ocZZ4V4A4s2j2DlN0P7M/YCgzqO6Pxn
	 dpI9XL/tEvA63z3XiaKqxg9/Tw7Mqae5SMAgancmsbUq3V16dWe1B32xFNqrUr6PpSdsd
	 DPYxSJRSzkN7z0WlJEjDpnF/E6nFVjlz5W8rIjwCIprk0MTUTkVEpCkh3P3eC9Mu/24m/
	 PXYDZpZInB72kNu5rCfSAM8wsxI2wqvzr8wxv4BqwrHVdAOJTirjDlC6oQfqRzcMTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtAKvr0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE04606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtAKvr0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627B51F00936;
	Thu, 17 Dec 2026 03:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478207;
	bh=dDxvVoK/FDTBQofgpSAX+BGxoajK4hbY/aSfm6B0vkA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HtAKvr0iG0+DqMhOOhN0ZZGP1fdcBAu8fs3EIuQSXLBOKMXqphpqE/7E+ar4NJzLm
	 1qGL3d/lST5QNhN/wrkX2wJhrnRL1K0GlW8peLeXTs+Dx6psS2OJQCoMq2qIduBzyd
	 Ep6rK80SJ3GfR0nZXE3fXBG/Eb5fGteOiq1ujRHg1/T/PJvW1/zOpVELCLi/CMRlKJ
	 RElIkvPaAH28OOQxfy+twOelIqfYf3QDAGSABZk3tfSCkWRaTowdH9uAqVrydWXDP0
	 3WtM1IKXgrb/QvDw0YkWB4DiPdjKswC3sN0rxi8p/4muwrFZPbChbwGS9grsaFNCm1
	 5BYf2CQc8NoCQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A363808236;
	Thu, 17 Dec 2026 03:30:07 +0000 (UTC)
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
Subject: Re: [PATCHv2 bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747820615.2093285.10030094818721959076.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:30:06 +0000
References: <20261216114153.1076562-1-jolsa@kernel.org>
In-Reply-To: <20261216114153.1076562-1-jolsa@kernel.org>
To: Jiri Olsa <jolsa@kernel.org>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, qmo@kernel.org, almagui@kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed, 16 Dec 2026 12:41:47 +0100 you wrote:
> hi,
> this patchset extends the BTF_KIND_LOC_PARAM address location, so
> pahole can describe more parameters of inlined calls:
> 
>   - the address can have a name, which is the ELF section the offset
>     is relative to. That's needed for kernel modules, which are
>     relocatable objects whose sections are loaded separately, so
>     there's no image base to add the offset to:
> 
> [...]

Here is the summary with links:
  - [PATCHv2,bpf-next,1/6] bpf: Allow section name for BTF_KIND_LOC_PARAM address
    https://git.kernel.org/bpf/bpf-next/c/17fb63b1b3a3
  - [PATCHv2,bpf-next,2/6] bpf: Allow dereference of BTF_KIND_LOC_PARAM address
    https://git.kernel.org/bpf/bpf-next/c/5cd0f5e2c7de
  - [PATCHv2,bpf-next,3/6] libbpf: Add btf__add_loc_param_opts function
    https://git.kernel.org/bpf/bpf-next/c/463fc5be4ddb
  - [PATCHv2,bpf-next,4/6] bpftool: Show section of section-relative address location
    https://git.kernel.org/bpf/bpf-next/c/94e5f31e94a2
  - [PATCHv2,bpf-next,5/6] selftests/bpf: Add section-relative address to bpftool btf dump test
    https://git.kernel.org/bpf/bpf-next/c/2584cc454f3b
  - [PATCHv2,bpf-next,6/6] selftests/bpf: Add dereferenced address to bpftool btf dump test
    https://git.kernel.org/bpf/bpf-next/c/52584aa2568c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


