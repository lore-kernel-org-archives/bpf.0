Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438407;
	b=JFei1kj899TJGNw5SkFZyCkSLvc70Oz4BTIsJ6IhyFUd4flKnmvmfAyTe9fAGPAQdY5v
	 KuBl8cAw8wf+P/LEc5wpvnLDsiO3+CErDxW6IDEHNn+1VUcxTYNVgs1h8WBmAI77Endeb
	 cQIo+LO3EOeN6xLDs1nYHcKN1wAGNI4kAGJfUpG/oJD30/eClhS06R3QX2NdfG1Urw/pe
	 OZqMyPdzauX7XK+sPXmEii/k5eQf8PVH9VFQ4IFi6R5fjBamdXj1j39Ym3eRtpnqemel1
	 WGyi/cV/fJ1wKE023L5c/x9PUAYt2oN0Q6Spo5tLO8jAGS51vGhYfq/Uvul9uQq4h1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=A0GZQn+4n4EHyk86rpVXyGySb4G+KAok+2TJnmuWTaA=;
	b=m/J+8KwN3NeZQ49t0qLYuH7LwfwiX6IThE3axFGC8fRqEYhnoqTwENqhO/9dxGbPnHpo
	 OUXCzj+NsVTDizKRg+7MV36HLTZvuJAjJA7KX2LskVGj3tALievjPqKBdoPuxqg6E8OEl
	 5Mma2ohNEa05QmABOSFdZBo7Fh3CDZVRIPic0Ma/GRAbK0qtmdo8Q+pLxM2X/5kpPIXWZ
	 9GZuhiN9/UOcCWfrtFR3azWHRSVEYjD3G8myuP4+pIklb1D+I8u+eHUbeD8quULZwW86o
	 b89RdVP+oecG8R57P/g9ngSwJovShFlrl6RAkKdBA8dvqn5gSBsLEFCIdiIHbEGj8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0W418v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC0A606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 02:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0W418v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294761F00936;
	Sat,  5 Dec 2026 02:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796438407;
	bh=A0GZQn+4n4EHyk86rpVXyGySb4G+KAok+2TJnmuWTaA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=m0W418v2ahpUociBvtyhZioTVREu+KAfWwAUqiW1g14fMCDzoJ9j7i4HS5zpkgBQj
	 xsH2oDlEBADNMDFyKmsnXkcEQqlLhO9fSUfXTGTtFrz8yc9sSaqumQbRmlO69WToqp
	 e2Qq7RVwG75cl+uNNCjbfmAmlPAZIeRZjmSx/mK0gvX1g1LgyltvrZ+acXcGhDRW3J
	 lzl3cO4D5kcVIH6+oiqF9M9MCGxYDrw2DJFweN0WjVnCXgaDULRPrKWVQO+/KphgIi
	 XkwDzwJUb/fjRM3CpxowjIn8oKB7qtM9tALqrm5b5y6BmsAEbtpsYVkuDWV9w1xxhn
	 NccAiZPQUVF+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9A03809A0D;
	Sat,  5 Dec 2026 02:40:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/4] libbpf: Fixes for light skeletons
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179643840590.2017259.16815947037918276084.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 02:40:05 +0000
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat,  5 Dec 2026 01:05:15 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> A light skeleton is the way to build BPF programs into the kernel and to
> sign them. Fix what it gets wrong:
> 
>   object has                        light skeleton today
>   SEC("?...") program               fds of the next programs are shifted
>   SEC("?.struct_ops.link") map      the generation fails
>   arena with variables              bpftool gets SIGBUS
>   jump table                        the loader has an fd of another process
>   signature                         rejected with lockdown=confidentiality
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/4] libbpf, bpftool: Keep places of programs and maps in light skeletons
    https://git.kernel.org/bpf/bpf-next/c/a97cd881591c
  - [bpf-next,2/4] libbpf: Do not map an arena in gen_loader
    https://git.kernel.org/bpf/bpf-next/c/dfcad8189091
  - [bpf-next,3/4] libbpf: Clear the stack of a loader without a helper
    https://git.kernel.org/bpf/bpf-next/c/f38bdd419def
  - [bpf-next,4/4] selftests/bpf: Test places of programs and maps in a light skeleton
    https://git.kernel.org/bpf/bpf-next/c/0438727411c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


