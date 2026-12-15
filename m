Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352808;
	b=kG77jcVGZhR6ewcSuPezzFWOcM1l+BORw4AwGe0pWo2EL4FoNJGQuN6CPe1zy21jOpEv
	 2xgzyBXwNJhoLG2mJXppSsR5H5RyTTulIphd8qbwqJNrDFVWf5ArPtxEMrIn8Lh9btqec
	 Hq28LugrThgkSVgVsDqzaqTChiEhGI88DIXPncM3jBO2tolCmklfMElK5VpGDavEACAPi
	 3NukcV08CZPE8i2vPel4yhK6kHF8sDlyaXCkIBT1jfXUBTczJBp0epTlB1lTgyj1IKsID
	 /cfuQkBfiQIubpaNCkUP8+LEQz+TAnkGg/mUDlqblcxGRO2CE2pIopUMkIeUHGSx5+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fwKPvMxg+XTfQZCpTBYIN1Lnte9CBWdpBOyLYA07o8Y=;
	b=1grDDTdd5aUQwhFVuT3xQKpCvT+aD+DiYpFEApNB6MGgrix6ji8dBC94ZuixpX0eMlZR
	 UTTz6nUCT/c1yPyO9GLokrCNf/FoLfG0yE6i88Ca8PlIXPkawd6rB/uCHZNDhWbd0YScW
	 0t3nrvg87omGJh0e9Zn9prG3WLczYOojbqpxCtOKjMcgM6yQ+uZT+VdN07sGwuqIzrZAi
	 daUmJfj49wQszOEYlbnBQzILpIE61ikQ1vDtcFy3eJokE/Rq2jQW8PsQgRSDtL07R/BEy
	 he6TviS5eHjGchQBXxzHLcSqRPqp7j2H4wWC4RsG6fxmSn447TGzRDxs6qicqV4f62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5PoKPuY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F71E606A31D;
	Tue, 15 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5PoKPuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271D41F01567;
	Tue, 15 Dec 2026 16:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352808;
	bh=fwKPvMxg+XTfQZCpTBYIN1Lnte9CBWdpBOyLYA07o8Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=F5PoKPuY6qAbTxJySevjqmqalaI2w4LgXw8yDGXwnx1/hJwAVzcpafxArti1An199
	 7J/QwIPjS/eJaS7QBRFjIdhotvchWWhj6Gcm4xoN3Qk9AgAYFRJKDj+VhtaUzjmATV
	 X9L2xqDDSE4nickm4HxHgu4xrDAmgQkLkeKrd9OwbW7Wk1p6XrYOwzl45UTf1kcDG1
	 Cb2h/OMAA+d0x17l5eAIEvlrmglHMR8qFUpZ82WscpCyZ5sKfBSswFuD+uaylLzV/5
	 gxRS2z5RQ+rVRq8DrGwRh84n/fGI2BwCWamGYPmheh8CEPYWe+obqTaCWvrlkTmt61
	 gYkq8oVDqX/IA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB38392ECFE;
	Tue, 15 Dec 2026 16:40:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/6] samples/bpf: drop perf event samples
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179735280690.535670.1368456377962687275.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 16:40:06 +0000
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29_=3Calexis=2Elothore=40bo?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?otlin=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, danieltimlee@gmail.com, shuah@kernel.org,
 ebpf@linuxfoundation.org, bastien.curutchet@bootlin.com,
 thomas.petazzoni@bootlin.com, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 15 Dec 2026 14:57:52 +0100 you wrote:
> Hello,
> following the large conversion effort in the tools/testing/selftests/bpf
> directory (porting any isolated test located in there to the test_progs
> framework), this new series is the starting point of a large cleanup of
> the samples/bpf directory, with the larger goal to eventually completely
> get rid of it.  There are indeed many overlaps between this directory
> and the selftests directory. Any new feature or important modification
> in the BPF subsystem nowadays is expected to receive a corresponding
> test in the latter directory. This first series focuses on perf-related
> samples, porting the missing parts to selftests before dropping the
> corresponding samples.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/6] samples/bpf: Drop stale test_overhead build rule
    https://git.kernel.org/bpf/bpf-next/c/1e5777ea0cbd
  - [bpf-next,2/6] selftests/bpf: Rename pe_preserve_elems test to perf_event_helpers
    https://git.kernel.org/bpf/bpf-next/c/49bab7299bc2
  - [bpf-next,3/6] selftests/bpf: Add tests for other bpf_perf_ helpers
    https://git.kernel.org/bpf/bpf-next/c/b6ccf2c4f361
  - [bpf-next,4/6] samples/bpf: drop the trace_event sample
    https://git.kernel.org/bpf/bpf-next/c/afe1dbe043a6
  - [bpf-next,5/6] samples/bpf: drop the tracex6 sample
    https://git.kernel.org/bpf/bpf-next/c/ad7cb15a5045
  - [bpf-next,6/6] samples/bpf: drop sampleip example
    https://git.kernel.org/bpf/bpf-next/c/76d8df26b57b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


