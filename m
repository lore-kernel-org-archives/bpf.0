Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033607;
	b=VLQ+qkyDxkRMGVakD5Ia4D8+nTI1ZpirzQT/uOtoeiruTBlphEa/kldvQVtPhCnbLUqw
	 2cMwIfDw+lFtVVE9o+rHFDwRd0D9ZRlPM3fkkCk/MuVgZEKWkHfA9ILydORI9UgJFVJ8S
	 dcyd4G3kd9mjvR/8fQEUNvd/LxnumLMEj0LIL4MWmwgZMbJBhLQcmU7dQ68H+opw1JPfl
	 hDRjGG9FSNaMxzENOzjkzo1ixa8KbA2Us4jprkM6M00uJMZaPy0ACWcn04YD8zKwLXAOb
	 FF+Vx4kMLrhF0odXFESEOakgXcXTkGuHSA+7Xqg5nvpc1EXz2jYj1NA1glCeKKfS+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FSENZ2fEJMF3PIY34VKsSvCQJwsUKsFrnck0kYCVFdc=;
	b=HzsPx4TuGHqtG1RSnPkgPeGqP4YarAxH/RYC0VVR+ZZ34t7ykB/QgbFzBtPwywusFmV+
	 V8idUDP9ylXIZcHSr4Fq9IonM+V5kadGuvtsodEMjJ7+Ucvo6aBeLwj33g2I9AKRYjAAL
	 0/FQlEvhR9eLt1qt3jWO2j1QyhTJosyw/NKBoZbEnGj5CYXqINbriXnALJlDDA8Vw5gY1
	 Q8gI5IkgC3VdQxYZBoPK9/v+wulyS0MqL46fL0B+OsRpICoWQacpRxN+qs4bToP0IldUB
	 /ibnjDDiTV04wJOQl6/BBzR2c4JA1lfnn3++/sosiI9iXW1mRijqpAKnIlTcDnMdgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgaVDTNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE89606A31A;
	Sat, 12 Dec 2026 00:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgaVDTNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87BB1F00936;
	Sat, 12 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033606;
	bh=FSENZ2fEJMF3PIY34VKsSvCQJwsUKsFrnck0kYCVFdc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IgaVDTNwzKbvBTVwVy6pP3hp3FsqdtqtjtOZ1WvbbAvHda3TEPueLO29xyE5aCepo
	 Zx31H3mB8pnhfSPYYFgHQM0UHIDi6+t9ZjzHUO9Ne7CGI1nN3+P7Ko6k4T4Azy6e9b
	 pk0ufyCAktFPG/AIbHY88OUQZBsJP0VgldNtv1hHsG/Prf2+sDVQF3wVHgJn813Oif
	 wtrfTuh4mvjUBmbikBbIWAW11nI5J1F6PLwuTqhxGK31Xa3CUKrXR6rE5/NRaWddkV
	 e/Qfg2djmzcZWyB4x3Eh0Thp837YRKiu8ZI1mKbMznJpfa1hKTZe7o0pM2+ajfSFnw
	 STI81Fykh6OZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D173808236;
	Sat, 12 Dec 2026 00:00:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179703360516.1032468.6179291970351063375.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 00:00:05 +0000
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 bpf@vger.kernel.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name,
 acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
 martin.lau@linux.dev, nathan@kernel.org, nsc@kernel.org,
 linux-kbuild@vger.kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev, linux-kernel@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 11:26:55 -0800 you wrote:
> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
> declaration specifier position on the variable's own type.
> 
> arch/x86/include/asm/processor.h has
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3] percpu: do not put btf_type_tag on per-cpu variable declarations
    https://git.kernel.org/bpf/bpf-next/c/a529b3e3a518

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


