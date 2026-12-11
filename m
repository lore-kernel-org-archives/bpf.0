Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030609;
	b=BZBXlxTjKZLp4hkppp1v2UlKHPAOzQIiEHFuedrCE/637+197NOytCOSMgosxbA0mhFe
	 she6I9NLK5vc//32PzGCrxKfI03gmWr3rWq+H17hFQA7NXK7dHg5OcMBB9PzMp9TiMipY
	 J/DNGYs3w0McQOcvsVUxlYTcMIO9wpXUD3FQ/66tCBzVyCBo/V2lYpOPTjOJ/SRkgUqYm
	 HY1SkKTIhRygcHqJGXklW8w5kh2IpdtclHAWhsz/KhRWUzZOij7JGh4xXMtdc5t0wXYEt
	 ZRELxAiLT0u4pvIq/0SJ0NNhNxtZyPByoNtFQ8blZb98OThCA5LDTtUhEBbI64l/z0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hYp/BImXI5Nh1aaCXRY+yusA9NMZUUbuviaqlTADT8w=;
	b=2XxC4Yd6TIuUMZQ9KUgTjnRhiVpO4+mKeQL6V1agae1u8HeiyETxyHiDB7Dyuu6b7dT2
	 GeptQAce3VRzR20DsS1QqLXtRfQGUTzEG7z71kPWQM2K4PXRaAHmvIlbUKRn/4iVpCKTp
	 2+8zOJ54OYVbYImvgBJOofXCZKGtsDJLp5gyrwDtCwFYf9K5xgWXorw9pej+mIIfQnUvX
	 FQTk4vwQjUa4uWSF57lTFjRj/raKw4fRq1L56jgXnSk0Qymi9LfT/LdJ6IKkNUt3AMBBx
	 aTvf0YfXXj1uOTTkC6lzECUR1OuAEw0zoJczI0njIJVBqsGMiZnEPuVgVQQEK6TWOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga5ktWrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EE5606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga5ktWrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA3C1F01562;
	Fri, 11 Dec 2026 23:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030608;
	bh=hYp/BImXI5Nh1aaCXRY+yusA9NMZUUbuviaqlTADT8w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ga5ktWrdx1CcgObxjzZtYnq/grl3si/aUXoXFNpQnKsmz54aVpbicCodQ4o7iDtH1
	 W+tYYFN4eMoq6Alx2HFbY0GUtmEDCOOkjvmg6wFf6gsRNRZH4vVfkpGqVkVmd/2gH4
	 HXZNf+u6b6X90ANGVbFoYBtJmyCbdYwIBlzNYP9m6MHrJU5qKxnKfQ2Bdn3v2WwfQo
	 OuHAv0bPIoUOO3KktF57sxPvq8iEbySr1fdozGA6uNJJZmZmmJSlBn4Hxv0p2veRUp
	 wwloXeHPzlSe62tsx/bwXmP7RovLCyqwpAAJrdfzZU3yJXYrgdgSonrT4YLlIOSnyr
	 MUnHtfLyAUHTQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3AF83808236;
	Fri, 11 Dec 2026 23:10:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v4 0/2] libbpf: Poison an ALU relocation whose
 value
 does not fit in the imm
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179703060740.1006208.11577288780110447364.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 23:10:07 +0000
References: <20261210030132.45016-1-yonghong.song@linux.dev>
In-Reply-To: <20261210030132.45016-1-yonghong.song@linux.dev>
To: Yonghong Song <yonghong.song@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, eddyz87@gmail.com, kernel-team@fb.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Andrii Nakryiko <andrii@kernel.org>:

On Wed,  9 Dec 2026 19:01:32 -0800 you wrote:
> Clang now accepts the preserve_access_index attribute on an enum [1].
> Each reference to an enumerator of such an enum gets a
> BPF_CORE_ENUMVAL_VALUE relocation, and the relocated value is converted
> to the type of the enumerator, normally int. With the llvm change [2],
> clang loads the value of an enumerator of a type of at most 32 bits with
> a mov instead of a ld_imm64: ALU64 for int, which sign-extends the imm,
> and ALU for unsigned int, which zero-extends it. libbpf patches the imm
> with the low 32 bits of the target value without checking that it fits,
> so a target value out of range, e.g., 0x100000000 for an int enumerator,
> is silently truncated and the program uses a wrong value.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4,1/2] libbpf: Poison an ALU relocation whose value does not fit in the imm
    https://git.kernel.org/bpf/bpf-next/c/e02705d32451
  - [bpf-next,v4,2/2] selftests/bpf: Test enum value relocations of an ALU imm
    https://git.kernel.org/bpf/bpf-next/c/1bc6d2a56d5d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


