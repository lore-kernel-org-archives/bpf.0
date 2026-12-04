Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360417;
	b=KX7zdpUL/3iZVqwlI0v8EOTeaoBYCw3qAUhuhIpesD8Z/SIx6qomViAtBhnvy8JmvATN
	 elqYcQYsijj296hNtmPYMXmneKuNopyOP4RfeANfHOt+VmpzZq/+Lsh1c0PLCoAsvoCI0
	 g+QvzBe5RAUaxZpPk1bbCKo+GQtx/USCj3BdAv2cWOAkkVxcDb55+EvvDGFcpFbF+vlRI
	 z8JF84xwgcrdS8tGN1R/saQoktj26F84JV/1yt3xMSfmEU+gSqGbBbyP1SY6l56jW/ZGB
	 iF1C7/y8oaYbxN1WYln22BjD78LoEI1h0Y8QhS0ql2gNRae72nc+BOjdgDUKiJFoBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360417;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wmT9FCWVIvhiqOE1K6SGArmFgOPipbRwkdFx3JIPQ+U=;
	b=a29FVB0vWpaaG/1rTJHMauxQiPg9Lwvg2cwE6LP3x7Dq3lhjTAkU+qIF1LZyz1D5+Xqv
	 wgMhwUmCOmq4WMChe8K4KpTXpWNqcnyUyFM0Ein8CJ2nzBxVenCzSH8vC+KkaKNkyeWw/
	 W6KXFoKnI2dg25+oURF5b0Y5rpet382gmouX5MwuYS1X5+PsK5jAa8w4R9gXF/g8eEFU9
	 Esej+wplmQZoA1HSAzZzNZk9B4X7Sa18FHsDedguKm/ir0WUdl4x7MhzabAFaeMzsYnaR
	 QfAMrgo+fTnanv4JRsnJLsH7+b2tdDMKi8dC+bApWeDsE154vnBxPN5J8Z3ip26cznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fQeEY/+v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CAA606A6A9;
	Fri,  4 Dec 2026 05:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQeEY/+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3045C1F000C2;
	Fri,  4 Dec 2026 05:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360417;
	bh=wmT9FCWVIvhiqOE1K6SGArmFgOPipbRwkdFx3JIPQ+U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fQeEY/+vfSMBsyf/3QG+HVv1HSn66Z6rzh67Zyc97mI/ew9Y6rb3N0h1VhRPe46pl
	 OIzw/pbqnDutVzKbJZ314FOJt8avsdqUfFlQhq0he6qilZskqQUGCBBrhccDlpWE/j
	 seB4eAXr46C3XYZQWtCkjAGEQRfTog7fLZBhcUkFKQvTQDtt6UpgUQ7sN+zoxiCX3D
	 y1hYosXaTHEms4Zug6m4rsLs9dkdZ6e00iyCc0YjMR7ETlbgjLjOwrXOaKad7esDKC
	 AcCgkUXyMcraGiyFnujjlUTUOJSUQeDCxLhiOPJ1CTVCvybxmMsxoyj9R8HleqVzW+
	 Fe1VAhxdCkgUQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D83924A7A;
	Fri,  4 Dec 2026 05:00:17 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 0/2] selftests: net: veth: propagate check
 failures to exit status
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636041564.834438.4365092761908559921.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:15 +0000
References: <20261201071206.7311-1-emmaonana18@gmail.com>
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Cc: tianyi@cloudflare.com, hangbin.liu@linux.dev, willemb@google.com,
 kuba@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, skhan@linuxfoundation.org,
 kernel-team@cloudflare.com, tianyi.gao@linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 08:12:04 +0100 you wrote:
> Four checks in tools/testing/selftests/net/veth.sh report failures
> without setting ret, allowing the script to exit 0 even when a check
> fails. Set ret=1 in chk_channels() and the three "bad setting"
> negative tests identified by Tianyi during review of v2.
> 
> Patch 1 fixes the invalid TX channel test, which used nproc + 1
> to determine an out-of-range value. However, nproc can be lower
> than num_possible_cpus() when CPU affinity or cpusets restrict
> a process, meaning the kernel may accept the requested queue count.
> This could cause false failures on a correctly functioning
> kernel once the propagation patch makes failures honest.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/2] selftests: net: veth: derive invalid-tx test value from kernel max
    https://git.kernel.org/netdev/net-next/c/8c7c33b40c10
  - [net-next,v8,2/2] selftests: net: veth: propagate check failures to exit status
    https://git.kernel.org/netdev/net-next/c/912e6e578d91

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


