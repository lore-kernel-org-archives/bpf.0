Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101806;
	b=t8BPvaiTMK3BFZ5OIexi7c5lXN04mL5/eGJH51cMSpMu5BTO6TtRHwA+bONIauPNHHPV
	 LanME7lI+VqWurIRYdkr0rY3vLbCVbQUmcx52SL4RMHQ0XtxZiIjq2cCs55JTSzaeuZC9
	 1LsLPOrSO491sFG9uWqnJt+dwOJE8jqg4dk90ATKHeLXz676U9zPuudUSJgvQ1epbwljd
	 la4Jk5D0SLjroPZtEy5EJRWe61aPJq//93DBOKZLYoKRbwJ+E7ekqGhr+eHxRjkU+ns5f
	 HUQf6qlF/+gIAfpeXWWgUKvSY/SEwDDmH8LYoj0HPSFrIDTFd6g5Vv7cDFJDqOj0BjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YwBPtwklxi2sF+pkv+eRUvOgA34leVLPglv9QviUaG4=;
	b=osMPOKI2fi6yqBSFnOIxGTdfeGFGWjmdyNNi3k0dWliAA2w7CTXRXjqhtgGw4YBJPN7z
	 OLLsa4r7hB4zVLbTGAueqWX5xTKxoIO8ttBpZSiN2A1XPbKIxsOBx4oHxwPa9CUYTNSaw
	 aPHIoGsHwFgwOjiYkWpAUQJcdFk2rDrOQkhMPjw+PFnP9fbL73iiQcSxCkeDT5+ic+pHI
	 E1hFA7wjeD13Cnm1dLecojs5auBNiojRkyLdh/xNiTufZZS09bX7e1gzBJA+6f/SuL0XZ
	 qW3E3bFxwEpkN5ksVORVln/1GuD5LvGjgKpoAAgk8upu3KRZ2RKhFQIm1xw/1Kbmwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5KgKUXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50DD606A31A;
	Tue,  1 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5KgKUXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD741F00893;
	Tue,  1 Dec 2026 05:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101806;
	bh=YwBPtwklxi2sF+pkv+eRUvOgA34leVLPglv9QviUaG4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N5KgKUXwiQrYtG2tukrh8CnR3VugcAtEuHXFT2dD1ZC9CHihT3IvrDA/TiqPuZoxW
	 TVhLZW9MHNB3rGHqSC5gCgmpuVMeMiRXxMcYYCS0GbkNpWSsxd+FHnKNFCmD7fo4ym
	 sOkT6ZxuRMctdYVtKibhkkQM/MoJESPVchtkr5feCtnhxz7zgyeTvCbSoHgnPJsu14
	 fNHHmr02LWIqKjn8zIn4py8XvQ/NGpRKgMmuc9dyqTMRZJMTybAQcp4HSIgDLqwnH/
	 Rm3aQVShBI7TZZFdYcduLEpVXVTZuucGc93BwGTrvzuxx6LyPku/bfOrQmUIfcOdJO
	 0hnT2jObSjyQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3479D38068C0;
	Tue,  1 Dec 2026 05:10:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3 0/2] selftests/bpf: Fix uprobe_autoattach test
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179610180500.12960.2289884969776387004.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 05:10:05 +0000
References: <20261130050528.21781-1-yangtiezhu@loongson.cn>
In-Reply-To: <20261130050528.21781-1-yangtiezhu@loongson.cn>
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon, 30 Nov 2026 13:05:26 +0800 you wrote:
> Changes in v3:
> - Remove bpf_arch_regs.h and Makefile.skel changes, relying on the
>   skeleton taking the size of a[] from BTF instead, as suggested by
>   Alexei Starovoitov.
> - Use snprintf() to keep the original "arg1".."arg8" subtest names
>   in verbose output.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,1/2] selftests/bpf: Fix uprobe_autoattach test
    https://git.kernel.org/bpf/bpf-next/c/2341687760ff
  - [bpf-next,v3,2/2] selftests/bpf: Define FUNC_REG_ARG_CNT for LoongArch
    https://git.kernel.org/bpf/bpf-next/c/c71d903b5764

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


