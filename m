Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435406;
	b=tv51fF3JAsJgnF+Lf/sSYps9HDkA0MZ503GHiJzAOFU8aIl3XeBSdTEhyAXXbmTxve7v
	 DcG5o/n1LY6pOTFCsjnKECWDqtY7D+QWbUQPkP+J+FzXBSDWl1rsmHgXBkmBFPbNTmSaH
	 JEBpnMRPTAPffPhNKU4pZVP2ykuQWdKvVLV6OktsM0KRfeZmUzHjtqDKFWdByik20ZHKJ
	 0NOEa+vb2DOsGeH/mBhrL4tIUEKS/HdZB7SgD1Z/WUVliBAiy2LJdhKOcX0vAGCSLlodp
	 btXeBl8sKJM7+HbRO9JS7lhkW+3CFrNDILLxBFHZCckK7KWuGlTnv2JhpBWOOX2uykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=drcC3y7wzC2iPKx7KIOiacAEuVpswZMwFYycAcUM12I=;
	b=W1vJKGB/QVSWLDmAdHqTyCw1uAR79RTmPAleMVkFRcW2es8f6nRE0od2PXDks1Usc9Kt
	 qIKHtfnWqM0ZL+Bpm52ox6rBNpP4MHM6EPsfMoWfXfxB2e0ci5Colpel6+28NkfbaeBHz
	 2XZfLcHvTC+8r5c0DrYqmgtNBfr8NOKMFuYHL66BZ3fMLxIGu8z5tVQJPmldja2b+dEIW
	 OE+Vb2/iIS6vq1/vF7b7nfmG9b/Qzfkvc2FT/Z5INnws6rGzyIl0fhA2J+ygfuDZ4lOim
	 SImG7Lj8s588TFadaN+t1OixhqlWzCFtqb1db9tdKMx97dOS4j0x6t3hzZNCeWwKzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUG6gGw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288A8606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUG6gGw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00441F00936;
	Sat,  5 Dec 2026 01:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435405;
	bh=drcC3y7wzC2iPKx7KIOiacAEuVpswZMwFYycAcUM12I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gUG6gGw9eTgGI3xxnuIzPB+cLuY5DVP74n6b7PUG5qGwan3y4xEbIi7/Y1phMaZRl
	 eSlC+VcSsT9Tfq24deopvTvgfWCMyixl7I4lPW2WIOmCKK+FPoYCm8VQKE/7l1YLFr
	 +z+ArgSIA8mDCZQ9o4yzFT6nj02BHonkFgtKHU2mVsVgW/XzfeV8EKmT49akwPNWAx
	 ajIbRWmH1XBdZ95h8Eg7dkG8zSBoUPK/yNW/Zu4Q+gwpbJlLUevZha0oev3TtI91lL
	 YBUTeuBJOewd1NubhhPqIcDLz44YdoU5EKzZP6/A67lL0AidDJCRap8Sd4BkDMYq7A
	 1Snpi95SX3wbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96ABD3809A0C;
	Sat,  5 Dec 2026 01:50:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2] bpf: Use isdigit() in bpf_bprintf_prepare()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179643540441.1999419.17124195358931243141.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 01:50:04 +0000
References: <20261204213007.75373-2-blum@kernel.org>
In-Reply-To: <20261204213007.75373-2-blum@kernel.org>
To: Thorsten Blum <blum@kernel.org>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bpf@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri,  4 Dec 2026 22:30:08 +0100 you wrote:
> Use isdigit() to skip the width digits and drop the extra if check since
> the preceding loop already skips leading zeroes.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Changes in v2:
> - Drop the redundant if check (Alexei)
> - v1: https://lore.kernel.org/r/20261121005306.942603-2-blum@kernel.org/
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2] bpf: Use isdigit() in bpf_bprintf_prepare()
    https://git.kernel.org/bpf/bpf-next/c/ddc8b115d299

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


