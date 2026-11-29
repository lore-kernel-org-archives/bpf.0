Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917008;
	b=DHnwDGsBOHgTkP/XEclzoBePwrHsKD1V1TV9ZHSA3DQnfCHhP44iwcTQad405r3DTapw
	 0cuiQzzaNxR/vMiXqhaWowTxcYzLgcZp8QymXXgLn8ZdOSXi3hJnEy3+ALJxKYJDpiGJl
	 Xmc8X9N+GKR6/y3516+eArVauT5FvNcwTOnhSSIJ4/bF47Vv7G6Y2aL2bZF0WpV43Irrl
	 4C0qnxhs06hnkfPkwrn4SC95R+AzIreMUDntDzpnlPoIRs1XI8UuomI3Wlan9QX/rgHSR
	 X+lOm6qQVW56UhYRXKWzoV0LVkzEFbisQ0Cs6oAXwVJY88OUwpHJLHt/vi+7k03mXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0oxoCGLx/b1xlamN7g6bksDlWMJwazYnzkdZnDRYvJI=;
	b=x82IK95XC1IGczmdaO0v6bbI6z5Wc37PG+iHrUtGtejYVtdPuzyS0+NFVK10h9EFz3bR
	 hstGfPo+cl12EnX1XXfKsvwynbqvlW+69KLVqogZiwHqxTiQKN1WzPLTbREfOxvSPE2T8
	 h7MD7HWZT+xvUsKrxEDrr7bE5I5mzncL28zHOBhfZREeV7qQLxgfgb0rmyVBvFblTsqf0
	 aSCHFAt1zjr+xfjl8pOnEvZWh1xoUs12LROVczzOPcIOUH2aXJQFNHQTKIiwIoWNU9onB
	 Qw9xXDHSXCdhr0C8V0HIICMXSheFfSFHLrSVhVeIL9qIrWMMacPYxHKnPawGI4uOMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cobt9pg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F234606A31C
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 01:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cobt9pg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A0B1F00896;
	Sun, 29 Nov 2026 01:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795917008;
	bh=0oxoCGLx/b1xlamN7g6bksDlWMJwazYnzkdZnDRYvJI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cobt9pg5b1nkd830H/ZF3uw9PwTFz96e/RTzKfEpw4bqUks5WzK+5Bv7QbLgGxzPH
	 wpqA8buOXPYUFr97t9CBQAONnYw/o4jZhkz5x/q3rgc5q0zjqX3p0kyucft5vGqdXH
	 RGbooR5Y7ylf3dGHjD49AR1sh0rB8tbo4pT54j9da6YvcGVnFVgKU3Fxw3So8JQ7wI
	 nPtHO0Tkv75ar8opMO1FM6nVGf88kAKQtVcQrTIlzrwteP4XbD7LoPG5mp8XtAhfpw
	 4pI8CggQOZ1hzSInA4ZJXx9IfpIOCVIb6iqWMow7gL6LU5A9dD9ARgPHWtG6dnkGOq
	 bAY7JsPZyvOnQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346D7392B1D8;
	Sun, 29 Nov 2026 01:50:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v5 0/6] bpf: Fix async callback use-after-free on
 map
 deletion
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179591700700.2121336.10704856039506355433.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 01:50:07 +0000
References: <20261125053132.444234-1-luyun_611@163.com>
In-Reply-To: <20261125053132.444234-1-luyun_611@163.com>
To: Yun Lu <luyun_611@163.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, yatsenko@meta.com, bpf@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed, 25 Nov 2026 13:31:26 +0800 you wrote:
> From: Yun Lu <luyun@kylinos.cn>
> 
> This series fixes a use-after-free when a BPF program schedules task
> work, workqueue work or a timer through a value pointer retained across
> map deletion. Review of the earlier task-work series [1] pointed out
> that cancellation can leave the deleted value open to reinitialization.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v5,1/6] bpf: Mark task work FREED before detaching it
    https://git.kernel.org/bpf/bpf-next/c/f4f2ceff2916
  - [bpf-next,v5,2/6] bpf: Check task work value membership before scheduling
    https://git.kernel.org/bpf/bpf-next/c/820b9eee1ec5
  - [bpf-next,v5,3/6] selftests/bpf: Test task work scheduling on a deleted value
    https://git.kernel.org/bpf/bpf-next/c/5b301bd3322a
  - [bpf-next,v5,4/6] bpf: Invalidate async callbacks before detaching them
    https://git.kernel.org/bpf/bpf-next/c/7d35bcf78d08
  - [bpf-next,v5,5/6] bpf: Check async callback membership and user references
    https://git.kernel.org/bpf/bpf-next/c/8cad8ee1a6c1
  - [bpf-next,v5,6/6] selftests/bpf: Test wq callback setup after deletion and user release
    https://git.kernel.org/bpf/bpf-next/c/1bdb7ee333d0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


