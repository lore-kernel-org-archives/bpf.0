Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525608;
	b=lzStnVeTY+J/BbOMcz56MPe1gwTp57y9Zb+cHJUPdIZH6pfRQ4/u8+ktjVxDdbCdiV4k
	 j0HJOeXgirGCAXw2UFTWZSIBe4dZkiN5PSDfGODElOaTbonXTYKlGSyPRhvoHIJvxVbo/
	 DLPBtTxCjQuq7uVg+yHfvzOUrMcSpJvnXiT54El7w9QwPX4O+xNvVNQfoauwfekA4bfiS
	 ox8oR2XJhio2z/SSxkCxVZtW8vx1gz1RgpZQyubgvOWC/gtuzYG8Qb/TqqYrhAtMAzVHm
	 hZ1I8YGREj/MTVgIoPkq/sM/OBBczV9b4PUV42ddhWgaSoIPI70Giw/lbEId7uW2+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Gcp1vdzsCxKEisHNaZqvvnwDPv5+dohnK8Bb5xrcZWg=;
	b=gsr28RiQw5o2qMjE7LkyIIzxb0c516RyA66FJsXCvX4/ZDYlYS5HXD1yVjNjDLE4hQ43
	 SSCpUvxrvjN3nk4Zlu5tvuGbZ7Y//NP/G9K983i02Oc8EIoe7o7FE2e6GrphhUR41amfh
	 FnuGux5GMa/sifNQLbM20KLNsOdYySEuKB+6Tl0gKsE/Q/VmIyKI/0yeaAbFF2hyxSQMi
	 2Wi3OU77kaaQsxDZ1mmuQLehfeZrYuk1ec8+qdeuj/dsOz2zxPIVo+rIa0EwVQlu8hcux
	 zWvlviWlJSCUDlN9/Nnqltqps2PS8lcQesO407if8+eu07wbeepRBYl69UekrRMT3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KC85x8kd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8286606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KC85x8kd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322441F000DA;
	Thu, 17 Dec 2026 16:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525608;
	bh=Gcp1vdzsCxKEisHNaZqvvnwDPv5+dohnK8Bb5xrcZWg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KC85x8kdVvHgYL1Yp4+atYitxji8L7E1VdodVDBdtpm5lbZoMHqmyLFZyyOcVwOlU
	 C5rVCUV9RMF5NVbDBI2KkeU2TslZ+fcnwVfQVex742odO5LQVb9tCfybz9sxguCkBB
	 c61FbFqiJ77l72Zj1nyA1dpB0peTU8HnMcnkq+ijiqsBD+K7SpCfYk6sPnMPYBmJrF
	 cNXlrmwaKh2ig51OL4y2venAJAJq462a0H/Q1pbu168ZMK02CGqntlw7yBcRG/6yjp
	 wSh284w8YzJysrVCM6S1MDX//CSUUqp/jpH6ngO/kmk/eCVlJoy+i/wkI6Mywb1UKz
	 PjpHLcvw6wHoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 29282380823D;
	Thu, 17 Dec 2026 16:40:08 +0000 (UTC)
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
Subject: Re: [GIT PULL] BPF fix for 7.4-rc7+
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179752560698.547920.16376424547599505103.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 16:40:06 +0000
References: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Wed, 16 Dec 2026 16:54:40 +0000 you wrote:
> Hi Linus,
> 
> The following changes since commit 741be8d29b7ed4f9410ff8e70589e93b816f150a:
> 
>   Merge tag 'for_linus' of git://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost (2026-12-14 08:15:40 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] BPF fix for 7.4-rc7+
    https://git.kernel.org/bpf/bpf/c/db76e4b3b62c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


