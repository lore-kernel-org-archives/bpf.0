Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559807;
	b=zh2KI/coWWz7TU2VpdKmaFymh9k+6oHkNT9erh+Rj8OCxaxhliffeJ7Raw+Akj1jQIje
	 JCP8mF5VmZrSBDSqWOJsKmSHLV9fHpvviWvCbzdlRLrg00BQ5M3MVP0G/jeD7IXdEqbxJ
	 XJiYgX2sCwyEUb0aDTVJapHqhxzt1lk6VtPtN7ywG0eX4tXGDpgzLQShBfiFo8JpEAXYj
	 P+B/12kr6orupZIvO2OnCq/PN+Rrm5Azxn8Ta3bI/54j96UY4Q16Oi48sP+WVjvi2w8FU
	 6RR7j7lnQcc30t3HyUftR6kusBV72qDPjJBEcFCQBFvdcOe8KNxZw3QO7dJSFn9Lr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kE9OkGuGBKa+4X1P8cSp2cNTWZnO+eRfDNvasQpWwfs=;
	b=R4nT1hlxEMSVfWBdlCqXOSp5co6urDZFseceyh/EGCmtoN7QFUhKagL7CX6KoVg0xdv2
	 Dx+dO6xc9E5nNmysgY7ayUb/i8FaNX/8RfpMSfNGqEEQpw8pXtGSFMuN+ROzwGoQj3lrJ
	 gTIEzX0NPPwfXj3BCCnOVbZ4++BuwHoXHk865OSvYsyTHdNSD79hL7WvXZ33LG/fDjLjC
	 AuXH1jQjk49Vl5l1cQ/YD8Tyop5c5VtzNYn3oyOuYYCcSIrsOS7Bygz5aEOXtCrhSoORx
	 vQamRDNIUQFBlL4ddzdOzijkZcOcpdn/kxZcAtG566bJjCukpqWL0Zdgklsr2/37V+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c3qZ3/VV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A78606A32E;
	Fri, 18 Dec 2026 02:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3qZ3/VV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD411F000D9;
	Fri, 18 Dec 2026 02:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559807;
	bh=kE9OkGuGBKa+4X1P8cSp2cNTWZnO+eRfDNvasQpWwfs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=c3qZ3/VV/y9TeDBRl3/+OY4URUVs3OTa+ZRTkaT3cbf56kEJrI5jtcu8peG0hO2N2
	 mP8s8UX4ULZkjfSaYpNGRRYSSzl+OGZvJpV4pR9yVDXRhHvDYmOOc0Zin2vuFOCpSp
	 2J34B+pLsInIHLcqWkYWjYazmuUh57C6uNjzpJYRMKcS4LmdhfrUqO60VtG4Al4MqP
	 i0jTZtckxUBmuIAb0nzdq5VdpHOar3WaoWylaxdr60k0Vkr2wf5rei/DF2oEKQ6DH+
	 GQ9z+NZ1XZ1L9nCk2X13e6jAW4enzk0pCk18IzO1BGokTRasa4R/Gi9d0GabGPvly1
	 j0TFsrL1SASug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BBD380823D;
	Fri, 18 Dec 2026 02:10:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3 0/4] bpftool: Make per-cgroup struct_ops
 visible
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179755980599.844774.12200027989303511892.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 02:10:05 +0000
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261217225220.14115-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, qmo@kernel.org,
 shuah@kernel.org, sh_def@163.com, ameryhung@gmail.com,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 18 Dec 2026 06:51:00 +0800 you wrote:
> Since we support per-cgroup struct_ops (e.g. bpf_tcp_ops), we still have
> no way to see where they are attached from bpftool. This series makes
> three commands show it:
> 
>   bpftool struct_ops show
>   bpftool cgroup show
>   bpftool cgroup tree
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,1/4] bpftool: Show the cgroups a struct_ops is attached to
    https://git.kernel.org/bpf/bpf-next/c/763bceef093b
  - [bpf-next,v3,2/4] bpf: Allow querying all struct_ops attached to a cgroup
    https://git.kernel.org/bpf/bpf-next/c/8628a6499787
  - [bpf-next,v3,3/4] selftests/bpf: Test cgroup struct_ops query without type_id
    https://git.kernel.org/bpf/bpf-next/c/350d97fa9932
  - [bpf-next,v3,4/4] bpftool: Show struct_ops attached to a cgroup
    https://git.kernel.org/bpf/bpf-next/c/abd697ff0823

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


