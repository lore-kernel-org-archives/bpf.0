Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859009;
	b=4uz57DyjGbAWqR7IPbLix7orm0GYDOY9q3xvwBES13V5wfk7QW/3elpu6lOdea8KhS+b
	 KSRRxkgwlGhXawI6rV8ZmgSJdyJFNB+QGqetHyfVqTjEebf9xLr3TrzFT/v9hDFnLVPCM
	 +F/sO6gl0PjTtVirZ10k+xUOwbH4PDa7BIOI5B3JMJj0uumxlNnux5MOYVm2Uw1poNpLc
	 54uUi1aEWbupvCt9SaPfPf4FO0h6Te4Q3qGWf4aF93cpHPQewK4QkxgTc7bpYH0L2g5H8
	 mCe3OYhgjoVUjlviKcPZF1JguBaXER1X1j4IRSaXba4kWqMKFjcM3oCGfOcfiwaLRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5TVjAr3rvtJtyNuQP8B8OVEnbgqbI6bs8+sML2EA0D4=;
	b=OD1ImdaOhoFIaektlOYCknX8LW1GQy3Nd5YD4SjubKY3BxEJOy8uhyZ95KkJmXoJwWQT
	 rHv1fKb/l/bKFmGZT+LmOkjANJ6B8OmKS4BQwV6c/Oi68R5jWTWbL6k63bJipyDss30oq
	 L1WRpMn8nC3HjNJNGfy9dfo/+KYuSdPfl0nEFKx/7HxzLiIEd8XZobGJG7Plq/5PGK1dI
	 UnsVGT8xvuQFMXnVp8DUBdsZZz0OSbrl9WGcrxMeDx6AQtUubMPmLQCJAnh4Nl31cbvO2
	 JIwgRlxPiTkM4xBfHeWV/W9LNViXBIur9xc0eK3EkzJVZD5kuoVSTtT7VUBcEAUq+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aptyQGSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93687606A32E
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aptyQGSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0AC1F00936;
	Wed,  9 Dec 2026 23:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859009;
	bh=5TVjAr3rvtJtyNuQP8B8OVEnbgqbI6bs8+sML2EA0D4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aptyQGSc5mFF6Zzq1AMc/anD8WlACFtf1GaPoJgGQwuza6gZBVJdhAVdusxch98Xv
	 PPOjIg+qNOHEyWzaO1jloSRxLo2njizFPL6J4RovUKKwNCtkJaWBMSCHewAQSqoC6Y
	 euhJ8LyoMfzyobecwBRB+CEEWW1kBZ+3Mhqq4H546uRruXNNaOC2NXy9ANCzqqAjQO
	 U6utWR5Q/NFXgZ1rYt4YpakkQaTPpIPAZMFOQ7YkZSTRe20bMg2MnNmzrL7hp6yjMo
	 yofbvDcJrL4Dn8Ow+pNJwiArTcpvAUosOZYani2vJvd+DozSl609PojxoIEwhNZKZ2
	 OtJj9OcB0NcwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAE4380AA4F;
	Wed,  9 Dec 2026 23:30:09 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v7 0/6] Improvements to access module BTF with
 bpf_token
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179685900790.2693228.8886928552210247129.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 23:30:07 +0000
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2VuIDx0b2tlQHRva2UuZGs+?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, john.fastabend@gmail.com, bpf@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Andrii Nakryiko <andrii@kernel.org>:

On Tue, 08 Dec 2026 19:04:55 +0100 you wrote:
> This series helps seamlessly run an application inside a user namespace
> with a bpf_token delegation. The need for these changes was discussed at
> my talk at this yeas's LPC:
> 
> https://lpc.events/event/20/contributions/2441/
> 
> The problem the series aims to fix is one we discovered while developing
> the bpf-rbacd application discussed in the talk: when delegating
> permissions with a bpf_token, a libbpf-based tracing application works
> seamlessly when it is attaching an fentry program to a function that is
> in vmlinux, but fails if it tries to attach the same program to a
> function that's defined in a module. There are two reasons for this:
> 
> [...]

Here is the summary with links:
  - [bpf-next,v7,1/6] bpf: Allow BPF_*_GET_NEXT_ID permission checks to pass with bpf_token
    https://git.kernel.org/bpf/bpf-next/c/e4dd6c7a11fa
  - [bpf-next,v7,2/6] libbpf: Add bpf_get_next_id_opts() function
    https://git.kernel.org/bpf/bpf-next/c/8a577a696d83
  - [bpf-next,v7,3/6] libbpf: Call bpf_object_prepare_token() when setting attach target
    https://git.kernel.org/bpf/bpf-next/c/cd7374135fbf
  - [bpf-next,v7,4/6] libbpf: Pass in token_fd when iterating kernel BTF objects
    https://git.kernel.org/bpf/bpf-next/c/5a799effd111
  - [bpf-next,v7,5/6] selftests/bpf: Explicitly disable token in token/obj_priv_freplace_prog_fail test
    https://git.kernel.org/bpf/bpf-next/c/e64ecfef9bb3
  - [bpf-next,v7,6/6] selftests/bpf: Add test for attaching fentry to a module with bpf_token
    https://git.kernel.org/bpf/bpf-next/c/bcfd0b4e8944

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


