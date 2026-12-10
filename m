Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873407;
	b=v+z3wsY6MtMLhxwuE6Xjns+oFgS9picHFdSBeRybghXxCxGJbYqEp3b/T7wC5smhW8N1
	 ZgMqMBrePD15GjWV/rbv1npmHiUUrUsylfZQho2LQcPIdmVJaXL2bPfEKHmR4FifQJySh
	 S77c1Rclnr22NMIvNoGUFGbXKLc+Sg2yconIWNMHZ4ISFdRwxGw0ig73wnkuWqeDJp4Tg
	 R3XmQ2HvhWzc1AKBbWZFcRKf1f11z8bqpw2TgVNBw2S6m3jm6LLfVHTVfOq6zzCGlBZL6
	 MAjK8edu+BnHHsBCmMeoYgkLNL1GAXWYmoHRDE4ClwaTuaq5hJpBOdvEG6JsztTzwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=els4Zuc9WfYNf/KSQEDasuKbcOZdo9+xEhVi7iIJwSo=;
	b=jmLNlESPFme0FW09I7wk6R/U93mZvfKYwI8bkm1EOBH/uS78b3DrhsA/VMeYzGMPW4Y3
	 QZaCRsbAs7vX1aOjMjCzgzSnmVJJl2U4hgvWt8TrVINwZNIYSHHIC9bGv16F6TshwT7rl
	 7TycxnhdCiULi+/J6/t2XB8IUBlhJoaCh+gVMATiZvxsWXacrJq1Mnx99er1ghTd4TcMy
	 6VGBcOElXed21ycKqe47X9YMndFdSCYV3P44Y7aD5owmPUsIBkgt2FoOhlrMqbX2d3B2J
	 vUy0rofxfiqeF60i7o8B/nzYAtpD+EXb2ubYZRCP7j1OCip0a7Tnqt3LEq6QC/zIgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFyq8WtI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B28606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFyq8WtI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3491F00936;
	Thu, 10 Dec 2026 03:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873407;
	bh=els4Zuc9WfYNf/KSQEDasuKbcOZdo9+xEhVi7iIJwSo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OFyq8WtISY6GLdIoVGb7lnyX7lGa05pIEvoYVLw+F+kRfSLxIUpoljamGyNrblpix
	 bN23B4mTUDQ5YjkJyQxhRmKMooeDpEQpSgKjF2z+CD/b14ACBTRvbnLczUkWYk515p
	 KoKLQFxtYl6rNo3D9JghGnZJNbCyV3tusMIWBF9OPIs32dwTT6+59wZZBbJhNaZuSF
	 okz5Yn10x9EWZ1qfit33+TQDFzAS+lgdwRas2JIZuvPg+8oZOMijkh/sakSf7RIh9j
	 TJn7n2NmileZYcZepDitk3qYwg3bSKs9otC8OjYwIMsS22Jlf8hiBCnhpdJC+Bcw+2
	 +ChE3Mn7GqLtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6F9D1380AADD;
	Thu, 10 Dec 2026 03:30:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/5] bpf: Call struct_ops programs without
 trampolines
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687340631.2802092.654471512438383895.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:30:06 +0000
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  9 Dec 2026 22:58:02 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> A struct_ops program gets its arguments in an array, since a BPF function
> had five arguments at most. Hence BPF_PROG(), a cast that hides type errors,
> and a trampoline in each call. Now functions can have more arguments, and
> on x86-64 and arm64 these are where C code passes them. So let a struct_ops
> member point straight at the program:
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/5] bpf: Factor out the state of a register loaded from ctx
    https://git.kernel.org/bpf/bpf-next/c/3b8457311651
  - [bpf-next,v2,2/5] bpf: Let struct_ops programs take arguments
    https://git.kernel.org/bpf/bpf-next/c/ebea6a17f06c
  - [bpf-next,v2,3/5] bpf, x86, arm64: Emit the CFI hash of a struct_ops member
    https://git.kernel.org/bpf/bpf-next/c/96dccb3aee59
  - [bpf-next,v2,4/5] bpf: Call struct_ops programs without trampolines
    https://git.kernel.org/bpf/bpf-next/c/cbcb676c6a68
  - [bpf-next,v2,5/5] selftests/bpf: Test struct_ops programs that are called directly
    https://git.kernel.org/bpf/bpf-next/c/1415a0a87162

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


