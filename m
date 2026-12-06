Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520608;
	b=WzaGhjFtFBMvbrmVpJu8uLo5th98di0DdaXv+vfwrGlMFmY0TH1EM0Pn9MeXcyMWpG6J
	 QL3nNMpLlyq1kmGVd4PFJqRG7SmXZi18JuyfuHXfWOV3wEas6lAJDSa3/8NMFeHDPzCa9
	 5BKrI2aNrofC+cC6bd3eXIcJV0spfbH5vl8ZP5jT/mzKayFLwqsXYeWsl6B6l4dJsyM8Z
	 FaZHbUICqCk9z4H9MXyymAVELl76JkIcGd1u/AE0/WLgyY7JRKgtYgT3MmkTZn+0hlshB
	 RvnUgx84ge0ETnURXydIEvnxwaUbynp42wKb3tJkSpMGGjUWJaJNGa4XeX2CUp7WKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CP2Yxo6Ks5+FjIB+vCdHIG5m3MVlxB+4bsV7zYfimx4=;
	b=Jg06OTHcQieXGyRvJBoklxogpmEb1gFVSFf0oQ67NZshZeDfWYsKT2APZu77IhM3yJ0r
	 5pbgn2OOJNPF1P9++XOtDsVXS9vHUrbIFv40V0A9EneQCjHlFD5xVikYt/fw4K3XnqMBm
	 LEn39iSURmzaXA8E14TLBLnOzke2yPXhP1u76J27snYaUMNKohYlwVNSdZROpI9rxPYqa
	 4KpFDO1/K0GT3QC2AicjXKszK82mduHRvZZr7zBPnqgOUjPcmsIQ65xd88ine/mTVP4pP
	 L6OJ9EFl/LkD7LHTLmyl0JlIXBEbrtAnJ84nBX7UBFCoQKrurHA4bi0feGv2gqRJbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc095kXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DD2606A31F;
	Sun,  6 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc095kXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C061F0092B;
	Sun,  6 Dec 2026 01:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520608;
	bh=CP2Yxo6Ks5+FjIB+vCdHIG5m3MVlxB+4bsV7zYfimx4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lc095kXBEyQGzRPqqXuaOsXJLI6Ak8nGSmRsARJSXYXn4k+Qnd5m3xCdaMGMeSh/Y
	 1tm7bvZSHsAidfKAg8RTOHfO3nzBpdqYbKkvJWU9VbMJuDtggOdKPMCs3y3LnmYt5o
	 cJgRdhKjinj8r0BIgS2A+6bs7zbRRbaygWK10MbUHxZ6Ce8L4ZPXyhxelTm6rT2Y11
	 5NW+5RZAQp3pUXTchSGPb6N3mOVNNBsWvzofuf3mfEu7xlykw5DgB7/qqkdq6lGxE1
	 CzsvYBmITfts8MNyRv1hakAdylkI/wm20nssa43jnydQzvWG6yuiUzLHiuOhRuIMsO
	 J/5R9+R5hk/Xg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA9B3808236;
	Sun,  6 Dec 2026 01:30:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf 0/3] bpftool: Reject non-autoload programs for light
 skeletons
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652060664.2428268.17171719411523418801.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 01:30:06 +0000
References: <20261125004911.3937193-1-tweek@google.com>
In-Reply-To: <20261125004911.3937193-1-tweek@google.com>
To: =?utf-8?q?Thi=C3=A9baud_Weksteen_=3Ctweek=40google=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: qmo@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, shuah@kernel.org, leon.hwang@linux.dev,
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sidnayyar@google.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed, 25 Nov 2026 11:49:08 +1100 you wrote:
> When generating a light skeleton (bpftool gen skeleton -L),
> bpf_object__load() skips non-autoload programs (e.g. SEC("?...")), but
> bpftool still emits struct bpf_prog_desc and link fields for all
> programs. This causes the loader program to store subsequent program FDs
> into preceding struct fields and leave trailing prog_fd fields
> unpopulated (0).
> 
> [...]

Here is the summary with links:
  - [bpf,1/3] selftests/bpf: Move verifier failure tests out of test_global_percpu_data
    https://git.kernel.org/bpf/bpf-next/c/ffdbdc1d9f34
  - [bpf,2/3] bpftool: Reject non-autoload programs for light skeletons
    https://git.kernel.org/bpf/bpf-next/c/1b1048d8af5e
  - [bpf,3/3] selftests/bpf: Test non-autoload rejection in light skeletons
    https://git.kernel.org/bpf/bpf-next/c/79c87fa4527b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


