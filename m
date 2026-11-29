Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921285;
	b=yyvNUmRy50een+cfl9m3MWg2mxBq25u/NZxbnlodAASQ2IpXUYnEAek9aF+jV6iqARqD
	 D9Mlsx358dXtxxz4R86zWfxL2pzErtSqcem1a+gRGrofJ/45EEw2QRPsSqDI4bee1HXiG
	 gzm38UiSU1HMUCRi/RDE4NofrSiFEnlnTUFGdOVBAHXyepUt/TDYlRkQeO5miBPCJCNzM
	 g6dJLG5xmHMYKuoKjPeO0I1hirOB04nZryw2vdCldIar0ja059WlwbMQmbubU53iMxFi0
	 C0oZqzoS+WSat3enDQUJ+2fCsPyRsgpauNHT4GFlf+Fx2CoYFXuRph85n7fYgUu0sbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921285;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xg3Fv3vmO2b+DLB06euqXKUHGT/PRW4nQfc5wydXYJQ=;
	b=uh2D4gxy4XK0/SdlEB7Sf2h/I5BQlmOeZDstLjgIAaUrCo7rsslkpJdhU6IaUlnVLIXt
	 6cpbLqviId51jD/nI6HJ4KAft983PvkLT3ASfUDZa4LTAxQmugW4DGMV6fvHG8ruWHEZF
	 MM7j7xqjQ5ssUgj5DxOkY9cCqQ5G9AMQHKO9G6HVfUovH7u/EgOq0Vz+7hRzsrj2pBnvw
	 zeo95oA5sw7BCHB30BoPFiddQEOGWK6T6HVEWYyPS9qrnVf2vHxBPPBoNKKMEtPzYCCtJ
	 PCG3faliX1beJNrTZFk2ORCRA6cpi4eqvggYOpZyLjcOu3PF7oISpPyFhhQg8F0KaZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNi3Gu7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D78606A337
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 03:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNi3Gu7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C07B1F0089B;
	Sun, 29 Nov 2026 03:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795921285;
	bh=xg3Fv3vmO2b+DLB06euqXKUHGT/PRW4nQfc5wydXYJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UNi3Gu7bK0loj+1mZmKVBayZeWpAI6XizpwDJIWVzHD4elYMRYHBESqfNsWzv6vzi
	 bpq8Ae3rzBjIokf1ehvdok9TGjSIsM96sISAzPHrXp5VOHwqJnv1oxAQaaZOcU9dTp
	 Xe81YvX0z2jdOmxrI9rWkRj0j2Q/X1pmuTXLjvNnk6rMc5qotIKAG3XA1peY+/UaG9
	 TnY4iXNMnG76P240J4KoDFRzNktB8uzyPqGAee3pXygCP+VTjY2v4K+35HiY1I6Qnh
	 aY/EbpyMI+xxb4Mriyv4iUmsG2joS5Fnk2gR1GBxeop5XbM1jn9Wj1NUqYAashh0Vx
	 QtZdvKNYhr/Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7193F392B1D8;
	Sun, 29 Nov 2026 03:01:25 +0000 (UTC)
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
Subject: Re: [GIT PULL] BPF fixes for 7.4-rc5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179592128400.2140792.10500212916155864019.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 03:01:24 +0000
References: <20261127224422.3451200-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261127224422.3451200-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Fri, 27 Nov 2026 22:44:22 +0000 you wrote:
> Hi Linus,
> 
> The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:
> 
>   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] BPF fixes for 7.4-rc5
    https://git.kernel.org/bpf/bpf/c/d3a5ea8a82fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


