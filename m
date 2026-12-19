Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661209;
	b=OiP0POZdAYoRHmqpP8rElnNX82TIl/W8kBEKTzTTjYi8bqOK4lPsTUuROmHWJkTOIvSa
	 DCuTd34ynmzGaj/mTviscSY8vMrUKILoW1LjObcClI2rvo7RiduaSS59lJCDJLv7/9cCB
	 iSEUmwI4SBP/Edhfer60vcwPhYn27a57/YF4ZpuXqZlocFmYR8Z68Z7BV0goUCD12pgPU
	 WCpwj/djndNkrgOGFutj3IIojJ84VTAqy57r1+8lTfmGMs22Xjw7lqm4kUK8YfQnt9TCa
	 FUqJGy3aADfdx3z4PFg/eCgvX+JHvkOXmbFYZ2OodzTp/NcDd63hQE3IYPUyu8OCKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mqYI4vvIh5zQGJQGBuUINHkyHsBR63Yfa0MDaFuad0I=;
	b=FQAW+AIPzLiRc7ZcpIHlboIhS5kbwedLCVbxcxgR5iaPs8ZCXxH5fgwUdC/hO7KzJIvn
	 9PX+36CY1gU8ehvBq1jGMwq9/tDztLHyhAUMOR6D817Y8KiFXHCqz85n39yPZOfMKVXZ6
	 40vu2iIgagAkGjFldlxvFtVamyg7Al565sO9yaZPIaIfm74HhYlVPKY65pOQ9U0qlIbGE
	 J+sbUoa6cw1UTJAoPpyajfvQeD1WhXFLrDzjrtt+lhc0/qLypQkxTugRUmi/P11l8otKy
	 JdiIsTep+jExPfWQCOUvmWZnl3wFIrUUT5EbSpVHIYD0aUqku9nxiNhyWQxqSHfxSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJhrarIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4491606A32D;
	Sat, 19 Dec 2026 06:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJhrarIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8001F000D9;
	Sat, 19 Dec 2026 06:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661209;
	bh=mqYI4vvIh5zQGJQGBuUINHkyHsBR63Yfa0MDaFuad0I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mJhrarIj7IQWDaB7W3zYYwOQkpzbid4ehJhsapD+3xt40vWmTvRxWv9AeaPvrRXyo
	 osUVTQFA3ByoW4kCPFwY/U9lBJ6ZMWfxa9Eo364UuWH7bT76S5fll2U0RMYVxXWdQ+
	 UdS8e0RI61GfsK+QXvnzkuIq3NLvWLxD3JmJikNm91BQ1WSyLEGum67If5CmN9y0eM
	 VQNQAzjjFwxYusmeilOdEPuSP9PPuYRyO1dHBfgFiUIWO3e7oq8xgpkaPNcVLQqXNQ
	 ztze7EyIYEzXSdiUxDiRdlF9mmMFoj/maaAaREuBkMQaignuA3NeTni0IDtyemPyvw
	 1xQSvHkRqCGrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BBA3930220;
	Sat, 19 Dec 2026 06:20:09 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/3] selftests/bpf: a few small follow-up
 fixes
 for perf_event_helpers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179766120800.2173599.11203367433942340686.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 06:20:08 +0000
References: 
 <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
In-Reply-To: 
 <20261217-perf_event_helpers_testing_improvements-v2-0-01a32e058bfa@bootlin.com>
To: =?utf-8?q?Alexis_Lothor=C3=A9_=3Calexis=2Elothore=40bootlin=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, shuah@kernel.org, ebpf@linuxfoundation.org,
 bastien.curutchet@bootlin.com, thomas.petazzoni@bootlin.com,
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 16:57:04 +0100 you wrote:
> Hello,
> this is the v2 of a small follow-up series for the recently merged
> perf_event helpers testing series:
> 
> https://lore.kernel.org/bpf/20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com/
> 
> The bots raised on this former series a few potential issues that look
> legitimate (some of those were already diagnosed for some other perf
> tests, and fixed), hence this small follow-up. This series ignores a few
> points raised by the bots:
> - risk of 32-bit overflow when passing the counter value in the bpf prog
>   return value: the test duration is assumed to be short enough so that
>   it does not end up being an issue
> - risk of skeleton breakage on 32-bit userspace: up to my knowledge, the
>   selftests CI only run on 64-bit userspace.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/3] selftests/bpf: use proper assert on returned fd
    https://git.kernel.org/bpf/bpf-next/c/53c1d8acb321
  - [bpf-next,v2,2/3] selftests/bpf: make sure that the tested perf program had the opportunity to run once
    https://git.kernel.org/bpf/bpf-next/c/988dd9b0ae51
  - [bpf-next,v2,3/3] selftests/bpf: drop duplicate close in perf_event_helpers test
    https://git.kernel.org/bpf/bpf-next/c/104d99fea906

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


