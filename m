Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656410;
	b=H5bz2sIo6pujFafURTQHVoaDJ4wio8tdXCR9OMxMWaov0dIl0oTdkTJwafdkmeuUrpP+
	 BhIZP4TmFbPhSW67chlV45oTr33eReF+jbclYgXrsUht/E2oKrs48z/kOjJQspcYjSyhU
	 X9uNV7vsWMkPVcDwTZSTa4wdx5i9O9ki105ocIW6a9FPMC/4kvcQFRajcGr5R6/+GUILh
	 NKfL6Q0UEYoi5LP/1T1R9JJ4sQP+w1+Gxz9S+6QeVoOnNy8ZNfmQu7xmcP4cizLuGeZq7
	 x+78sa2EelYthmMlNZ8A26d9EfOweGduaXmkX0sJtT6KceS0Q+UV09JqqF+f2u4HQfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Zj7CnrvqZOZ7HeEC61YhZWkYZKCfCrj6ysjl+ZHXQh8=;
	b=PyTphDj5Zf5EyE7lFiiopD4fP89n/sq/aJElxORAyPX8tEe5VCD3T905OzGjXiHJAvTF
	 hIA/MKHLuMR17F3R4rCqOHkkB1Vcu68ZCMlFRdl5MFo5XEVW0SZU8zfAzkiDCI9nRO6b7
	 TcO4Kvj4knnrTQGuiECbnE4j3/YgQWXZgWGMZ2m+n9GwRBvwvNljxoKtiHs1WGOK1KeC2
	 mHGTSNa+Mt96UiR1hO5hfsyYCDwuekrsoWTJwFopH14zt2wsmkhd1ETClNRxF1r4ruOys
	 W1FOPPPaX4eBXd9PjzRSSWTC2YCFK+bRHxZ9Fas7/LkCpaJqkfY9K+YuLTaDnRudnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C260pzaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E53606A32D;
	Sat, 19 Dec 2026 05:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C260pzaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD731F000D9;
	Sat, 19 Dec 2026 05:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656410;
	bh=Zj7CnrvqZOZ7HeEC61YhZWkYZKCfCrj6ysjl+ZHXQh8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C260pzaQR0e+6FZsLY30riC+WCQCTWDrN6bvHYT41mTovtj4czuvjKsl5oYBL7JIw
	 YTTOTzr88mffkQQ4hzDwwTWJwAx6EoMItwy/Fwxmv2dSjSF4FrJ1Szh8Ep1F6RPJ52
	 SvRhyBpJ/wh3XGCifdhvZtMnfa6GZyTJjJX4POeTWGItLg0Je8t2C+JTlYyN46KrTa
	 dx7zz6qHDN/PWHE99DnG8W1aq3vk9QdQARvzaUVAtFqpTCs8rV8Tol8PCJ/uJC2C6n
	 +ntA9d59RoAhTqj8ep6kJ6ebmygZ0H2htJSyoXlvkPSlKCEEKVxhKxnCil5yZXVL9p
	 zW6oWzckqUfXw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBDF3930220;
	Sat, 19 Dec 2026 05:00:10 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v7 0/2] bpf: Fix stack overruns by tail call
 targets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179765640907.2150682.16442059873321677272.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 05:00:09 +0000
References: <20261218212936.2353958-1-langston@galois.com>
In-Reply-To: <20261218212936.2353958-1-langston@galois.com>
To: None <langston@galois.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, bpf@vger.kernel.org,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, maciej.fijalkowski@intel.com,
 James.Bottomley@HansenPartnership.com, deller@gmx.de,
 linux-parisc@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 18 Dec 2026 21:29:23 +0000 you wrote:
> From: Langston Barrett <langston@galois.com>
> 
> A tail call target runs in its caller's frame in the interpreter and in
> some JITs, and can write below that frame. Patch 1 sizes the frame of
> a tail caller in __bpf_prog_select_runtime(), as Alexei suggested.
> 
> The parisc JITs give any tail caller a BPF stack of exactly
> MAX_BPF_STACK, and the 64-bit JIT also does so for any program with a
> call, so a program using may_goto at full depth writes 8 bytes below
> its frame even without a tail call. Patch 2 makes them use the program's stack
> depth instead. The bpf-ci review of v6 pointed out the parisc case.
> Patch 2 depends on patch 1.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v7,1/2] bpf: Size the tail call frame when selecting the runtime
    https://git.kernel.org/bpf/bpf-next/c/c36aea9e6103
  - [bpf-next,v7,2/2] bpf, parisc: Size the JIT frame from the program's stack depth
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


