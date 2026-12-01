Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095207;
	b=puMWqX4PdpddqDPY6xxplDLjjmoRkhZMsIExliyFDfjD4jj7n1oGU01dOCczaV5+FYpW
	 AdSemFjz5Rdu7rNhrvkT1f+abm3zagZmr31Y2+BW5DtB0R+Ll7wMuvUtk8g77gU2YcpUc
	 bpCz6n/lEUEF2zcC8bRTDCT08FUtxDaDaFK6eXyA0I55UrTHonBDAmBxu9NoXJ8X18KT7
	 s0+ExghcgHd3QAQGLARAHsu37xDbbggf1lORV1d+x6y+rbgEd6nBpAgJAXFrdJCD5ZvxE
	 t9AdmhViNNGZw0a4tbt6zsiMBfCx3tIwXCROvpaslWwKMyKAKqSBO8P5uMrOdyWFAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6xLTxASkfH88/H9wS0Ih7x7RdSYtvBZMQYXWifKxCBE=;
	b=QYCnAcd+Y8DrPkevlCLdEtOAdJhBnbs0T9g5/qOaJk2rbXfzn/6DZy5WZLzPVxX2wvDP
	 OiAfelx8cC2ZNjbGQn8Sk3DJFTAKG3boJzyVhefQTa7qBZ2UxJJgiF7aGDZPm29TF1AWV
	 oiFtMg4jJfQPJZw04J3fJOPgjJ8v3YSzFaFqQ2lJPTJVof6hr59h2NJ4eXD3ks8YAzML8
	 UmWPXqA3P1VobISCK/b1L1X27yWMwAm8SzeNXtxBNn1yailTNetL6x9kud5wa0mVgEcjp
	 ZtLUpfD/0Z6PBZkhKTwtu0AGLpIdvQv0hnA3jbG+dnmU2YFEIgkquSfxgCuH4+Co70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0HNXBGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05744606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0HNXBGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8271F000C1;
	Tue,  1 Dec 2026 03:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095206;
	bh=6xLTxASkfH88/H9wS0Ih7x7RdSYtvBZMQYXWifKxCBE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e0HNXBGrRerVWaPmV9OAc0Gytr+W3TAWSQnc3WnI5Wd9OhiRsw76v2XutQ0ET8PYZ
	 hTI3QwCT9ERIQS9M/I4DEEAZDSXiq3PpC7gM/B9ZIXZiDrDmP0LO6Zd8i5wk3AM70h
	 N75PQWLW1tWBdLPx4VYQcRgQgqGge7B38Ox91NmvLW43kUabz8WNijtDd1cKLhOKCt
	 RUDzH861WR9wOHfwtMagDU9UeXlGOzQ4ijhWPjxJl5WfydxdCJhTE9mmpopkdutdmK
	 A998wIRBifPIZOWX8TYI8zoeEN6NlicC+dPxvD5b0W5emyoUw3/VbxaOLtfOXHYZjE
	 R3DnzRoLcMXyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE81D38068C0;
	Tue,  1 Dec 2026 03:20:06 +0000 (UTC)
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
Subject: Re: [PATCH v2 bpf-next 0/5] Tag fmod_ret functions that return
 ERR_PTR()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609520550.4164626.300121875512037958.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:20:05 +0000
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261130180425.150703-1-a.s.protopopov@gmail.com>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, almagui@kernel.org,
 john.fastabend@gmail.com, bpf@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon, 30 Nov 2026 18:04:17 +0000 you wrote:
> With CONFIG_BPF_FMODRET_SCAN=y the build tags the functions that
> return errors, so that an fmod_ret program can attach to them.
> But it looks only at the functions that return an integer.
> This set tags the functions that return ERR_PTR() too.
> 
> The verifier part of v1 (patches 1, 2, 3 and 5) is in bpf-next now.
> This is the resolve_btfids part.
> 
> [...]

Here is the summary with links:
  - [v2,bpf-next,1/5] resolve_btfids: Do not count errors translated to NULL
    https://git.kernel.org/bpf/bpf-next/c/91f67df92a9f
  - [v2,bpf-next,2/5] resolve_btfids: Tag the functions that return ERR_PTR()
    https://git.kernel.org/bpf/bpf-next/c/d0936abacd09
  - [v2,bpf-next,3/5] resolve_btfids: Do not tag seq_file operations
    https://git.kernel.org/bpf/bpf-next/c/97daa13a8539
  - [v2,bpf-next,4/5] resolve_btfids: Do not tag functions whose callers break on a skip
    https://git.kernel.org/bpf/bpf-next/c/71536a9cb741
  - [v2,bpf-next,5/5] selftests/bpf: Test fmod_ret on functions that return a pointer
    https://git.kernel.org/bpf/bpf-next/c/464d2a9f025a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


