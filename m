Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848208;
	b=wW44r0+9u4jaW0QzeMZBDd+aI/aLxpUbSMmw7h373kkVk5WPigJnBvCFMyitxBFly2zV
	 WF4IedHn2yyvWhjYOEpZgLDO65x1mXk0OdYZENWCkYKdA9HQQqjer3aebcp17OaMuntOv
	 /9Mp0JOrv1i+7Z+JcBNXhEtJiYLmCYv5nFgOENCHHnN5+mKekBg3FFkVy1pd6mHO0uYuz
	 JdF0Glwi1TV859BmZY44CV22IFD+2nMXyFV2l2qeGWdea/gESh6J42fE3j8lxlePt3rh7
	 9QJdC5I+ytGPc5Z+LAv8OQMgfgHbor6RajcMEs32UfzI35N+9smf/w3/nEYythSOZ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OgOEJbndgeH3WWa4EUWqwKTIo31lkAdXn4na1RNs4lA=;
	b=BsNo7Eeu6B1mbYLcty5G/LJcjPKetGFDcekmfsaCZlsM9kQpiKMQaOTf6wwAuRXioc0z
	 Ue5CXdJQOw3VUj98fLIUfvNuarjWTVFrl7K3itcPlRP5G+2yOqk4DQxGCF3zHvSg3D7AR
	 MWREDYLK+cfsDnv0Pbv8F63lmTLVPk9a+X6xAqOlPa6rqnPRwOFQnWz+oYoHwum+2AQdR
	 uGk2s51zy6+ArPAPheWCtFyzIMEfbkksUn7/z1cE25ITIpm/39rskd7O2Ht5cW9RCXMob
	 4W7cG7s8TSzFhEDW/BM5wqztjvdiDNIQdmPljHuKVYRoCoQsac6KAXvCr57ve17LTAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0xPAk9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E7606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0xPAk9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2975A1F0092B;
	Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848208;
	bh=OgOEJbndgeH3WWa4EUWqwKTIo31lkAdXn4na1RNs4lA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l0xPAk9X0Cfde8al0Q9XOD+6DhynXL2S5SWwYlNpsnCmZgoey0yaoews+PnKtZRNp
	 jLEKZNYNIH7XzvfOLuMWUmaj1gbfJKUNEvVbRPM9DUccYitqtGojQ/6+HQbOp6bOj/
	 uAL22vPARY2schv1M/0rzTN6YRMsWJ37aXE5jKFy9QZmxhiVyBIcdULUD9T+f5tLzd
	 fElCTaTmQkl1+uv2XIlN4ZJ+cyfjjfSH6SI2dhyV+lMNfJe/9UN5XEFBoELHNGz0B4
	 r6DRuvefGY1JCDDr5eTLUU8UimqOG51eNwuhD8pizH1q9XSa/SGdqaPLADgGDKTlSz
	 HXbTphoY2PaXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC643809A8D;
	Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/7] bpf: Make calls of subprogs cheaper on x86
 and
 arm64
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179684820690.2611242.24677919979573062.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 20:30:06 +0000
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, puranjay@kernel.org,
 xukuohai@huaweicloud.com, linux-arm-kernel@lists.infradead.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 03:04:47 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> Programs are split into more and more small functions, and most of their
> data is in arena. JITs still treat each function as if the kernel could
> call it at any time: CFI hash, ENDBR, room for tail calls, a load of the
> arena base and a full frame.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/7] bpf: Load the arena base once per invocation
    https://git.kernel.org/bpf/bpf-next/c/d6785657aff3
  - [bpf-next,2/7] bpf, x86: Emit short prologue for subprogs
    https://git.kernel.org/bpf/bpf-next/c/d5db017c0c8b
  - [bpf-next,3/7] bpf, x86: Turn calls in tail position into jumps
    https://git.kernel.org/bpf/bpf-next/c/2168e4adbd4b
  - [bpf-next,4/7] bpf, x86: Use return thunk for ITS only where it's needed
    https://git.kernel.org/bpf/bpf-next/c/8be7f373bff7
  - [bpf-next,5/7] bpf, x86: Combine pairs of insns
    https://git.kernel.org/bpf/bpf-next/c/474b13e1a2f7
  - [bpf-next,6/7] bpf, arm64: Emit short frames for subprogs
    https://git.kernel.org/bpf/bpf-next/c/9a560239f15f
  - [bpf-next,7/7] selftests/bpf: Test JITed calls of subprogs
    https://git.kernel.org/bpf/bpf-next/c/dae273fc1747

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


