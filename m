Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027013;
	b=rdMKxlaZRDZk7iwqITTRCLsrmGSHxXe/hofoaanfsonaTK7fny5IEhxMwLtL3AnfpG+y
	 hasB2yBnLFitSjVbDf14EKE8j93xEX7aB9VEaZcqSVDDDeHyizEzdcnnFJa+/LOMEIy2r
	 OrTlKF2wJ85ABS3l6YJn3A4GheV0rs8t+QgmXgUTs72mQD9vxCebcQnp/AcCSG2aLtV3W
	 4ecGzEp7IzKwRE7w+L7GsOkXSFUulvkBaOnicnHSgbOytrpxVzG/89Nhtv7jhgoaTO928
	 FkI65m5jnCCf6YeWIK4W2oAoH0cJ92tirb90L2qD/jKWj9Y7KynmYEuFn2PbOMGVpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JDoG7YWBKX7OoLCopqcbgTuGd4H9csmsBTAiNd7S9pQ=;
	b=sFayqCBok3So0mmoEnhXYAnhBEkAyyYlkM+hhnmNJsStw94hCdsIo5yMc7Lkohqoy5Ac
	 cA+2lFk54oixKK0a7rzizeZEUB0UkZVeq8rieeyhqxNp8KXMQnJBqQeylEk+Hm9nmFXPj
	 Wg9Vvm8myyKMnunHGauxTeGKL6VBVcxftN/9e3gERiE1YRt1W19OkHh/BfWP08vhbwM8u
	 m7KVTAMUz2SA7OqMtAvhljVbFpzjchXcGe4BaXurJeDx07aH5O6zZYywtp1k8EAZw4Yor
	 w5jQNiZts1qtknF16CQ84ggzy0H7uMFckZmsCB7DEnXUn8bio41RrsM7T/RDSNUjh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDz6IkcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FF9606A331;
	Fri, 11 Dec 2026 22:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDz6IkcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653071F01569;
	Fri, 11 Dec 2026 22:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027013;
	bh=JDoG7YWBKX7OoLCopqcbgTuGd4H9csmsBTAiNd7S9pQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IDz6IkcXvS0mQ96kpgYeEGtfgHju5il4LfdqtOyHeSQFX5jG4Mu4kkpGDLOhiHp4C
	 9E3f11wpMGIWAlgknMgYt5wFJfjSfjtZi1rvO2j8Iwi53cvSeS8r2Qt1K/lr3OpmFt
	 vrePBPfepPC7bhuRonkby5rTCKakmEV3KFpB8TNzrcRXdABq4i/ncBWmrfmdOTzGpw
	 zKsMiXH/jOt0C+k7I0Rg0u0ufAWRUrlyX682e+/kgv2leCf+SlJSxpx6itvapbmzB6
	 usZdO1T+kH/QFea0rCLN/Xys0TUfG9924ATtL2Mnt4WZIzW5GzR6F5sKOmPHYHmb9e
	 Y0nH/KkNG7knQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B983808236;
	Fri, 11 Dec 2026 22:10:13 +0000 (UTC)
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
Subject: Re: [PATCH net] tun: release BPF program reference when attaching it
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701189.976783.11018396782740980618.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:11 +0000
References: <20261208051013.17645-1-yigejiang86@gmail.com>
In-Reply-To: <20261208051013.17645-1-yigejiang86@gmail.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, gregkh@linuxfoundation.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, xuanzheyu6@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 13:10:13 +0800 you wrote:
> tun_set_ebpf() takes a reference on the BPF program with
> bpf_prog_get_type() and passes it to __tun_set_ebpf(). If allocating the
> struct tun_prog wrapper fails there, __tun_set_ebpf() returns -ENOMEM
> without taking ownership of the program, and tun_set_ebpf() returns the
> error without dropping the reference. The program is then never freed,
> even after its file descriptor is closed and the device is destroyed.
> 
> [...]

Here is the summary with links:
  - [net] tun: release BPF program reference when attaching it fails
    https://git.kernel.org/netdev/net-next/c/b609913d011f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


